document.addEventListener("DOMContentLoaded", function () {

    const btn = document.getElementById("themeToggle");

    if (!btn) {
        console.log("Theme button not found");
        return;
    }

    btn.addEventListener("click", function () {

        document.body.classList.toggle("dark");

        if (document.body.classList.contains("dark")) {
            btn.textContent = "☀️";
        } else {
            btn.textContent = "🌙";
        }

    });

});