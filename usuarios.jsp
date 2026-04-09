<%-- 
    Document   : usuarios
    Created on : 01/04/2026, 02:04:37 PM
    Author     : Estudiante203
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="conect.conectar" %>

<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="css/style.css">
    <meta charset="UTF-8">
    <title>Clientes</title>
</head>
<body>

<header>
    <nav style="background-color:#4CAF50; padding:10px 0;">
        <a href="index.html" style="color:white; text-decoration:none; margin-right:20px;">Inicio</a>
        <a href="mostrar.jsp" style="color:white; text-decoration:none; margin-right:20px;">Clientes</a>
        <a href="productos.jsp" style="color:white; text-decoration:none; margin-right:20px;">Productos</a>
        <a href="usuarios.jsp" style="color:white; text-decoration:none; margin-right:20px;">Usuarios</a>
        <a href="ventas.jsp" style="color:white; text-decoration:none;">Ventas</a>
    </nav>
</header>

<h1>Agregar Usuario</h1>

<form action="comandos/guardar.jsp" method="post">
    <input type="text" name="idusuario" placeholder="Escribir ID de Usuario" required><br><br>
    <input type="text" name="nombre" placeholder="Nombre del Usuario" required><br><br>
    <input type="text" name="login" placeholder="Nombre de Login" required><br><br>
    <input type="text" name="password" placeholder="Contraseña" required><br><br>
    <input type="text" name="rol" placeholder="Rol (Admin/Usuario)" required><br><br>
    <input type="text" name="estado" placeholder="Estado (Activo/Inactivo)" required><br><br>
    
    <button type="submit" class="btn-link">Guardar Cliente</button>
</form>

<h1>Usuarios</h1>

<table border="1">
    <tr>
        <th>DNI</th>
        <th>Nombre</th>
        <th>Login</th>
        <th>Password</th>
        <th>Rol</th>
        <th>Teléfono</th>
        <th>Estado</th>
    </tr>

<%
try {
    Connection con = conectar.getConection();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM usuarios");

    while(rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("dniusu") %></td>
        <td><%= rs.getString("usuario") %></td>
        <td><%= rs.getString("login") %></td>
        <td><%= rs.getString("password") %></td>
        <td><%= rs.getString("rol") %></td>
        <td><%= rs.getString("telefono") %></td>
        <td><%= rs.getString("estado") %></td>
    </tr>
<%
    }

    rs.close();
    st.close();
    con.close();

} catch(Exception e) {
%>
    <tr>
        <td colspan="7" style="color:red;">
             ERROR: <%= e.getMessage() %>
        </td>
    </tr>
<%
}
%>
</table>

<br>
<a href="index.html" class="btn">⬅ Regresar</a>

</body>
</html>