<%-- 
    Document   : mostar
    Created on : 01/04/2026, 09:30:43 AM
    Author     : Estudiante203
--%>


<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="conect.conectar" %>


<html>
<head>
    <link rel="stylesheet" href="css/style.css">
    <meta charset="UTF-8" />
    <title>Clientes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        thead th { background-color: #4CAF50; color: white; }
    </style>
</head>
<body>

<nav class="d-flex gap-2 p-3" style="background-color:#4CAF50;">
    <a href="index.html"    class="btn btn-success text-white">Inicio</a>
    <a href="mostrar.jsp"   class="btn btn-success text-white">Clientes</a>
    <a href="productos.jsp" class="btn btn-success text-white">Productos</a>
    <a href="usuarios.jsp"  class="btn btn-success text-white">Usuarios</a>
    <a href="ventas.jsp"    class="btn btn-success text-white">Ventas</a>
</nav>

<div class="container-fluid p-4">
    <div class="row g-4">

        <div class="col-md-3">
            <h5 class="fw-bold" style="color:#2E7D32;">Agregar Cliente</h5>
            <form action="comandos/guardar.jsp" method="post" class="d-flex flex-column gap-2 mt-3">
            <input type="text" name="dni" class="form-control" placeholder="DNI" required>
            <input type="text" name="nombre" class="form-control" placeholder="Nombre" required>
            <input type="text" name="telefono" class="form-control" maxlength="9" placeholder="Teléfono" required>
            <input type="text" name="direccion" class="form-control"placeholder="Dirección" required>
            <input type="date" name="fecha_nacimiento" class="form-control" placeholder="Fecha de Nacimiento" required>
            <button type="submit" class="btn text-white" style="background:#4CAF50;">Guardar Cliente</button>
            </form>
            <a href="index.html" class="btn w-100 mt-2" style="border:1px solid #4CAF50; color:#2E7D32;">⬅ Regresar</a>
        </div>

        <div class="col-md-9">
            <h5 class="fw-bold" style="color:#2E7D32;">Lista de Clientes</h5>
            <table class="table table-bordered table-hover mt-3">
                <thead>
                    <tr>
                        <th>OPC</th>
                        <th>DNI</th>
                        <th>Nombre</th>
                        <th>Teléfono</th>
                        <th>Dirección</th>
                        <th>Fecha Nacimiento</th>
                    </tr>
                </thead>
                <tbody>
                <%
                try {
                    Connection con = conectar.getConection();
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM clientes ORDER BY dni ASC");
                    while(rs.next()) {
                %>
                    <tr>
                        <td class="text-center">
                            <a href="comandos/editar.jsp?dni=<%= rs.getInt("dni") %>">
                            <img src="img/editar.png" width="20" title="Editar Cliente" alt="Editar">
                            </a>
                            <a href="comandos/borrar.jsp?dni=<%= rs.getInt("dni") %>"
                            onclick="return confirm('¿Seguro que quieres eliminar este cliente?');">
                            <img src="img/borrar.png" width="20" title="Eliminar Producto" alt="Eliminar">
                            </a>
                        </td>
                        <td><%= rs.getString("dni") %></td>
                        <td><%= rs.getString("nombre") %></td>
                        <td><%= rs.getString("telefono") %></td>
                        <td><%= rs.getString("direccion") %></td>
                        <td><%= rs.getDate("fecha_nac") %></td>
                    </tr>
                <%
                    }
                    rs.close();
                    st.close();
                    con.close();
                } catch(Exception e) {
                %>
                    <tr>
                        <td colspan="6" class="text-danger text-center">ERROR: <%= e.getMessage() %></td>
                    </tr>
                <%
                }
                %>
                </tbody>
            </table>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>