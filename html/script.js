window.onload = function () {
    const container = document.querySelector(".container");
    container.style.opacity = "0";
    container.style.transform = "translateY(-50px)";
    container.style.transition = "opacity 0.4s ease, transform 0.4s ease";
    container.style.display = "none";

    window.addEventListener('message', function (event) {
        const data = event.data;

        if (data.action === "open") {
            container.style.display = "block";
            void container.offsetWidth;

            container.style.opacity = "1";
            container.style.transform = "translateY(0)";
        }

        if (data.action === "close") {
            container.style.opacity = "0";
            container.style.transform = "translateY(-50px)";
            setTimeout(() => {
                container.style.display = "none";
            }, 400);
        }
    });
};

function applyPlate() {
    const plate = document.querySelector("#plate").value;
    fetch(`https://${GetParentResourceName()}/plate`, {
        method: "POST",
        body: JSON.stringify({ number: plate })
    });
}

function closeUI() {
    fetch(`https://${GetParentResourceName()}/fade`, {
        method: "POST",
        body: JSON.stringify({})
    });
}

document.addEventListener("keyup", function (e) {
    if (e.key === "Escape" || e.keyCode === 27) {
        closeUI();
    }
});
