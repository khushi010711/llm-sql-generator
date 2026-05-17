from flask import Flask, render_template, request, jsonify
import sqlite3
import requests
import os
import re

app = Flask(__name__)


# ---------------- DATABASE CONNECTION ----------------
def get_db():
    conn = sqlite3.connect("database.db")
    conn.row_factory = sqlite3.Row
    return conn


# ---------------- INIT DATABASE ----------------
def init_db():
    if os.path.exists("database.db"):
        os.remove("database.db")

    conn = sqlite3.connect("database.db")

    with open("sql/schema.sql", "r", encoding="utf-8") as f:
        conn.executescript(f.read())
        conn.commit()

    conn.close()
    print("Database initialized successfully")


init_db()


# ---------------- GET TABLES ----------------
def get_tables():
    conn = get_db()
    cursor = conn.cursor()

    cursor.execute("SELECT name FROM sqlite_master WHERE type='table'")
    tables = [row["name"] for row in cursor.fetchall()]

    conn.close()
    return tables


# ---------------- GET SCHEMA ----------------
def get_schema():
    conn = get_db()
    cursor = conn.cursor()

    cursor.execute("SELECT name FROM sqlite_master WHERE type='table'")
    tables = cursor.fetchall()

    schema = ""

    for t in tables:
        name = t["name"]
        cursor.execute(f"PRAGMA table_info({name})")
        cols = cursor.fetchall()

        col_names = [c["name"] for c in cols]
        schema += f"{name}({', '.join(col_names)})\n"

    conn.close()
    return schema


# ---------------- EXTRACT TABLES FROM SQL ----------------
def extract_tables(sql):
    sql = sql.lower()
    tables = re.findall(r'from\s+([a-zA-Z_]+)', sql)
    joins = re.findall(r'join\s+([a-zA-Z_]+)', sql)
    return list(set(tables + joins))


# ---------------- LLM CALL ----------------
def call_llm(prompt):
    response = requests.post(
        "http://localhost:11434/api/generate",
        json={
            "model": "llama3",
            "prompt": prompt,
            "stream": False
        }
    )
    return response.json()["response"].strip()


# ---------------- ROUTES ----------------
@app.route("/")
def home():
    return render_template("landing.html")


@app.route("/app")
def app_page():
    return render_template("index.html")


@app.route("/docs")
def docs():
    return render_template("docs.html")


@app.route("/features")
def features():
    return render_template("features.html")


# ---------------- GENERATE SQL ----------------
@app.route("/generate", methods=["POST"])
def generate():

    user_query = request.json.get("query")
    schema = get_schema()

    prompt = f"""
You are an expert SQL generator.

Database schema:
{schema}

Rules:
1. Use exact table and column names if present.
2. If query is unrelated to schema, assume logical table structure.
3. Return ONLY SQL.
4. No explanation.

User Query:
{user_query}
"""

    try:
        sql = call_llm(prompt)

        sql = sql.replace("```sql", "").replace("```", "").strip()

        return jsonify({"sql": sql})

    except Exception as e:
        return jsonify({"error": str(e)})


# ---------------- EXECUTE ----------------
@app.route("/execute", methods=["POST"])
def execute():

    sql = request.json.get("sql")

    existing_tables = get_tables()
    used_tables = extract_tables(sql)

    # ---------------- CASE 1: REAL DB ----------------
    if all(t in existing_tables for t in used_tables):

        conn = get_db()
        cursor = conn.cursor()

        try:
            cursor.execute(sql)
            rows = cursor.fetchall()

            data = [dict(r) for r in rows]

            conn.close()

            return jsonify({
                "mode": "real",
                "result": data
            })

        except Exception as e:
            return jsonify({"error": str(e)})

    # ---------------- CASE 2: LLM SIMULATION ----------------
    else:

        prompt = f"""
Generate a realistic JSON result for this SQL query.

SQL:
{sql}

Rules:
- Return ONLY JSON array
- No explanation
- 5 rows max
- Use realistic values
"""

        try:
            fake_result = call_llm(prompt)

            fake_result = fake_result.replace("```json", "").replace("```", "").strip()

            return jsonify({
                "mode": "ai",
                "result": fake_result,
                "note": "AI generated result (table not in database)"
            })

        except Exception as e:
            return jsonify({"error": str(e)})


# ---------------- RUN ----------------
if __name__ == "__main__":
    app.run(debug=True)