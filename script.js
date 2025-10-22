document.addEventListener("DOMContentLoaded", cargarOpiniones);

document.getElementById("opinionForm").addEventListener("submit", async function (e) {
    e.preventDefault();

    const nombre = document.getElementById("nombre").value.trim();
    const correo = document.getElementById("correo").value.trim();
    const carrera = document.getElementById("carrera").value.trim();
    const platillo = document.getElementById("platillo").value;
    const valoracion = document.getElementById("valoracion").value;
    const comentario = document.getElementById("comentario").value.trim();

    if (!nombre || !correo || !carrera || !platillo || !valoracion || !comentario) {
        alert("Por favor completa todos los campos.");
        return;
    }

    const nuevaOpinion = {
        usuario: {
            nombre_usuario: nombre,
            correo: correo,
            carrera_universitaria: carrera
        },
        platillo: platillo,
        valoracion: valoracion,
        comentario: comentario
    };

    console.log("Datos enviados:", nuevaOpinion); // 👈 esto mostrará en la consola qué se está mandando

    try {
        const response = await fetch("guardar_opinion.php", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify(nuevaOpinion)
        });

        const data = await response.json();
        console.log("Respuesta del servidor:", data);

        if (data.success) {
            alert("Opinión guardada correctamente");
            document.getElementById("opinionForm").reset();
            cargarOpiniones();
        } else {
            alert("Error: " + data.message);
        }
    } catch (error) {
        console.error("Error de conexión:", error);
        alert("No se pudo conectar con el servidor.");
    }
});

function cargarOpiniones() {
    fetch("obtener_opiniones.php")
        .then(res => res.json())
        .then(data => {
            if (data.success) {
                mostrarOpiniones(data.data);
            }
        })
        .catch(err => console.error("Error al cargar opiniones:", err));
}

function mostrarOpiniones(opiniones) {
    const lista = document.getElementById("listaOpiniones");
    lista.innerHTML = "";

    opiniones.forEach(op => {
        const div = document.createElement("div");
        div.classList.add("opinion-card");

        div.innerHTML = `
            <strong>${op.nombre_usuario}</strong> (${op.carrera_universitaria})<br>
            <em>${op.correo}</em><br>
            <p><b>Platillo:</b> ${op.platillo}</p>
            <p><b>Valoración:</b> ${op.valoracion}/5</p>
            <p>${op.comentario}</p>
            <small>Publicado el ${op.fecha_publicacion}</small>
        `;
        lista.appendChild(div);
    });
}
