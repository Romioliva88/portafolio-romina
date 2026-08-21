<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.PreparedStatement" %>

<%
    request.setCharacterEncoding("UTF-8");

    String mensajeEstado = "";
    String tipoMensaje = "";

    if ("POST".equalsIgnoreCase(request.getMethod())) {

        String nombre = request.getParameter("nombre");
        String correo = request.getParameter("correo");
        String mensaje = request.getParameter("mensaje");

        if (nombre != null && correo != null && mensaje != null
                && !nombre.trim().isEmpty()
                && !correo.trim().isEmpty()
                && !mensaje.trim().isEmpty()) {

            Connection conexion = null;
            PreparedStatement sentencia = null;

            try {

                Class.forName("com.mysql.cj.jdbc.Driver");

                String url =
                    "jdbc:mysql://localhost:3306/portafolio_romina"
                    + "?useSSL=false"
                    + "&serverTimezone=UTC"
                    + "&characterEncoding=UTF-8";

                String usuario = "root";

                /*
                   IMPORTANTE:
                   Reemplaza TU_CONTRASENA_MYSQL
                   por tu contraseña de MySQL.
                   No me la envíes por el chat.
                */
                String password = "Romina2026!";

                conexion = DriverManager.getConnection(
                    url,
                    usuario,
                    password
                );

                String sql =
                    "INSERT INTO contactos (nombre, email, mensaje) "
                    + "VALUES (?, ?, ?)";

                sentencia = conexion.prepareStatement(sql);

                sentencia.setString(1, nombre);
                sentencia.setString(2, correo);
                sentencia.setString(3, mensaje);

                sentencia.executeUpdate();

                mensajeEstado =
                    "¡Mensaje enviado correctamente! "
                    + "Los datos fueron guardados en la base de datos.";

                tipoMensaje = "success";

            } catch (Exception e) {

                mensajeEstado =
                    "No se pudo guardar el mensaje. "
                    + "Revisa la conexión con MySQL.";

                tipoMensaje = "error";

                System.out.println(
                    "ERROR contacto.jsp: " + e.getMessage()
                );

            } finally {

                try {

                    if (sentencia != null) {
                        sentencia.close();
                    }

                    if (conexion != null) {
                        conexion.close();
                    }

                } catch (Exception e) {

                    System.out.println(
                        "Error cerrando conexión: "
                        + e.getMessage()
                    );
                }
            }

        } else {

            mensajeEstado =
                "Debes completar todos los campos.";

            tipoMensaje = "error";
        }
    }
%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Contacto - Romina Oliva</title>

    <meta name="description"
          content="Formulario de contacto del portafolio de Romina Oliva.">

    <!-- Bootstrap -->

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <!-- Google Fonts -->

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=JetBrains+Mono:wght@500;700&display=swap"
        rel="stylesheet">

    <!-- CSS -->

    <link rel="stylesheet"
          href="../css/style.css">

</head>

<body>


    <!-- =========================
         MENÚ
    ========================== -->

    <header>

        <nav class="navbar navbar-expand-md navbar-portfolio">

            <div class="container">

                <div class="collapse navbar-collapse show"
                     id="navMenu">

                    <ul class="navbar-nav ms-auto">

                        <li class="nav-item">

                            <a class="nav-link"
                               href="../portafolio/index.html">

                                inicio

                            </a>

                        </li>


                        <li class="nav-item">

                            <a class="nav-link"
                               href="../portafolio/proyectos.html">

                                proyectos

                            </a>

                        </li>


                        <li class="nav-item">

                            <a class="nav-link"
                               href="../portafolio/habilidades.html">

                                habilidades

                            </a>

                        </li>


                        <li class="nav-item">

                            <a class="nav-link"
                               href="../portafolio/experiencia.html">

                                experiencia

                            </a>

                        </li>


                        <li class="nav-item">

                            <a class="nav-link active"
                               href="contacto.jsp">

                                contacto

                            </a>

                        </li>

                    </ul>

                </div>

            </div>

        </nav>

    </header>



    <!-- =========================
         CONTENIDO
    ========================== -->

    <main>

        <section class="contact-section">

            <div class="container">

                <p class="hero-tag">
                    // CONTACTO
                </p>

                <h1 class="page-title">
                    Hablemos
                </h1>

                <p class="page-description">

                    Si quieres contactarme,
                    puedes completar el siguiente formulario.

                </p>


                <div class="contact-layout">


                    <!-- =========================
                         INFORMACIÓN
                    ========================== -->

                    <div class="contact-info">


                        <div class="contact-card contact-purple">

                            <span class="contact-label">
                                email
                            </span>

                            <p>
                                romina@email.com
                            </p>

                        </div>


                        <div class="contact-card contact-blue">

                            <span class="contact-label">
                                ubicación
                            </span>

                            <p>
                                Santiago, Chile
                            </p>

                        </div>


                        <div class="contact-card contact-green">

                            <span class="contact-label">
                                disponibilidad
                            </span>

                            <p>
                                Disponible para nuevos proyectos
                            </p>

                        </div>

                    </div>



                    <!-- =========================
                         FORMULARIO
                    ========================== -->

                    <div class="contact-form-card">

                        <form method="POST"
                              action="contacto.jsp">


                            <!-- NOMBRE -->

                            <div class="mb-4">

                                <label for="nombre"
                                       class="form-label">

                                    Nombre

                                </label>

                                <input
                                    type="text"
                                    class="form-control"
                                    id="nombre"
                                    name="nombre"
                                    placeholder="Escribe tu nombre"
                                    minlength="2"
                                    required>

                            </div>


                            <!-- CORREO -->

                            <div class="mb-4">

                                <label for="correo"
                                       class="form-label">

                                    Correo electrónico

                                </label>

                                <input
                                    type="email"
                                    class="form-control"
                                    id="correo"
                                    name="correo"
                                    placeholder="nombre@correo.com"
                                    required>

                            </div>


                            <!-- MENSAJE -->

                            <div class="mb-4">

                                <label for="mensaje"
                                       class="form-label">

                                    Mensaje

                                </label>

                                <textarea
                                    class="form-control"
                                    id="mensaje"
                                    name="mensaje"
                                    rows="5"
                                    placeholder="Escribe tu mensaje"
                                    minlength="10"
                                    required></textarea>

                            </div>


                            <!-- BOTÓN -->

                            <button type="submit"
                                    class="btn-contact">

                                Enviar mensaje

                            </button>


                            <!-- RESPUESTA JSP -->

                            <% if (!mensajeEstado.isEmpty()) { %>

                                <div
                                    class="mt-4 alert
                                    <%= "success".equals(tipoMensaje)
                                        ? "alert-success"
                                        : "alert-danger" %>">

                                    <%= mensajeEstado %>

                                </div>

                            <% } %>

                        </form>

                    </div>

                </div>

            </div>

        </section>

    </main>


    <!-- Bootstrap -->

    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
    </script>

</body>

</html>