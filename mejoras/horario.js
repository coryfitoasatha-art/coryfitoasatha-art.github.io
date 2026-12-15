/* Resaltar todas las celdas que pertenecen a la misma asignatura */
document.addEventListener("DOMContentLoaded", () => {
    const celdas = document.querySelectorAll(".horario-curso tbody td[class]");

    function resaltarAsignatura(celda) {
        const asignatura = [...celda.classList].find(nombre =>
            ["prog", "si", "ed", "bd", "lm", "ipei", "sost", "dig"].includes(nombre)
        );

        celdas.forEach(otraCelda => {
            otraCelda.classList.toggle(
                "asignatura-activa",
                Boolean(asignatura && otraCelda.classList.contains(asignatura))
            );
        });
    }

    function quitarResaltado() {
        celdas.forEach(celda => celda.classList.remove("asignatura-activa"));
    }

    celdas.forEach(celda => {
        celda.addEventListener("mouseenter", () => resaltarAsignatura(celda));
        celda.addEventListener("mouseleave", quitarResaltado);
        celda.addEventListener("focus", () => resaltarAsignatura(celda));
        celda.addEventListener("blur", quitarResaltado);
        celda.setAttribute("tabindex", "0");
    });
});