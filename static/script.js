let generatedSQL = "";

async function generateSQL(){
    let query = document.getElementById("query").value;

    let res = await fetch("/generate", {
        method:"POST",
        headers:{"Content-Type":"application/json"},
        body:JSON.stringify({query})
    });

    let data = await res.json();

    generatedSQL = data.sql;
    document.getElementById("sqlBox").innerText = generatedSQL;
}

async function runSQL(){
    let res = await fetch("/execute", {
        method:"POST",
        headers:{"Content-Type":"application/json"},
        body:JSON.stringify({sql: generatedSQL})
    });

    let data = await res.json();

    let resultBox = document.getElementById("resultBox");

    // 🔥 HANDLE REAL vs AI MODE
    if (data.mode === "ai") {
        resultBox.innerText = data.result + "\n\n⚠ AI Generated Data";
    } else {
        resultBox.innerText = JSON.stringify(data.result, null, 2);
    }
}

// Copy Icon
function copyText(id) {
    let text = document.getElementById(id).innerText;

    navigator.clipboard.writeText(text).then(() => {

        const msg = document.createElement("div");
        msg.innerText = "Copied!";
        msg.className = "copy-toast";

        document.body.appendChild(msg);

        setTimeout(() => {
            msg.remove();
        }, 2000);
    });
}