<%-- 
    Document   : ventas
    Created on : 01/04/2026, 02:04:45 PM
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
    <h1>Agregar Producto</h1>
<form action="comandos/guardar.jsp" method="post">
    DNI:<input type="text" name="dni" required><br><br>
    Nombre: <input type="text" name="nombre" required><br><br>
    Teléfono: <input type="text" name="telefono" required><br><br>
    Dirección: <input type="text" name="direccion" required><br><br>
    Fecha Nacimiento: <input type="date" name="fecha_nacimiento" required><br><br>
    
<button type="submit" class="btn-link">Guardar Cliente</button>
</form>

<h1>Lista Productos</h1>

<table border="1">
    <tr>
        <th>Dni</th>
        <th>Nombre</th>
        <th>Teléfono</th>
        <th>Dirección</th>
        <th>Fecha Nacimiento</th>
    </tr>

<%
try {
    Connection con = conectar.getConection();

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM clientes");

    while(rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("dni") %></td>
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
        <td colspan="5">
             ERROR: <%= e.getMessage() %>
        </td>
    </tr>
<%
}
%>
</table>
</body>
<br>
<a href="index.html" class="btn">⬅ Regresar</a>
</html>