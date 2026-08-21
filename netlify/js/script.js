const terminalText = document.getElementById("terminal-text");

const lines = [
    "cargando perfil...",
    "nombre: Romina Oliva",
    "rol: Estudiante de Ingeniería en Informática",
    "stack: HTML · CSS · JavaScript · Bootstrap",
    "status: aprendiendo y creando nuevos proyectos"
];

let lineIndex = 0;
let charIndex = 0;


function escribirTerminal() {

    if (!terminalText) {
        return;
    }

    if (lineIndex < lines.length) {

        if (charIndex < lines[lineIndex].length) {

            terminalText.innerHTML +=
                lines[lineIndex].charAt(charIndex);

            charIndex++;

            setTimeout(escribirTerminal, 40);

        } else {

            terminalText.innerHTML += "<br>";

            lineIndex++;
            charIndex = 0;

            setTimeout(escribirTerminal, 250);
        }

    } else {

        /* Espera y vuelve a comenzar */

        setTimeout(() => {

            terminalText.innerHTML = "";

            lineIndex = 0;
            charIndex = 0;

            escribirTerminal();

        }, 3500);
    }
}


escribirTerminal();
const contactForm = document.getElementById("contactForm");
const formMessage = document.getElementById("formMessage");

if (contactForm && formMessage) {

    contactForm.addEventListener("submit", function(event) {

        event.preventDefault();

        const nombre =
            document.getElementById("nombre").value;

        formMessage.textContent =
            "Gracias " + nombre +
            ", tu mensaje fue enviado correctamente.";

        contactForm.reset();
    });
}