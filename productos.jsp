<%-- 
    Document   : productos
    Created on : 01/04/2026, 02:04:13 PM
    Author     : Estudiante203
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="conect.conectar" %>

<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="css/style.css">
   
    <title>Productos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        thead th { background-color: #4CAF50; color: white; }
    </style>
</head>

<nav class="d-flex gap-2 p-3" style="background-color:#4CAF50;">
    <a href="index.html"    class="btn text-white" style="background:#388E3C;">Inicio</a>
    <a href="mostrar.jsp"   class="btn text-white" style="background:#388E3C;">Clientes</a>
    <a href="productos.jsp" class="btn text-white" style="background:#388E3C;">Productos</a>
    <a href="usuarios.jsp"  class="btn text-white" style="background:#388E3C;">Usuarios</a>
    <a href="ventas.jsp"    class="btn text-white" style="background:#388E3C;">Ventas</a>
</nav>

<div class="container-fluid p-4">
    <div class="row g-4">

        <div class="col-md-3">
            <h5 class="fw-bold" style="color:#2E7D32;">Agregar Producto</h5>
            <form action="comandos/guardar.jsp" method="post" class="d-flex flex-column gap-2 mt-3">
                <input type="text"   name="idprod"  class="form-control" placeholder="ID del Producto"          required>
                <input type="text"   name="codprod" class="form-control" placeholder="Código del Producto"      required>
                <input type="text"   name="descrip" class="form-control" placeholder="Descripción"              required>
                <input type="number" name="precio"  class="form-control" placeholder="Precio"                  required>
                <input type="number" name="cant"    class="form-control" placeholder="Cantidad en Stock"        required>
                <input type="text"   name="estado"  class="form-control" placeholder="Estado (Activo/Inactivo)" required>
                <button type="submit" class="btn text-white" style="background:#4CAF50;">Guardar Producto</button>
            </form>
            <a href="index.html" class="btn w-100 mt-2" style="border:1px solid #4CAF50; color:#2E7D32;">⬅ Regresar</a>
        </div>

        <div class="col-md-9">
            <h5 class="fw-bold" style="color:#2E7D32;">Lista de Productos</h5>
            <table class="table table-bordered table-hover mt-3">
                <thead>
                    <tr>
                        <th>OPC</th>
                        <th>ID</th>
                        <th>Código</th>
                        <th>Descripción</th>
                        <th>Precio</th>
                        <th>Cantidad</th>
                        <th>Estado</th>
                    </tr>
                </thead>
                <tbody>
                <%
                try {
                    Connection con = conectar.getConection();
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM productos ORDER BY idprod ASC");
                    while(rs.next()) {
                %>
                    <tr>
                        <td class="text-center">
                        <a href="comandos/editar.jsp?idprod=<%= rs.getInt("idprod") %>">
                                <img src="img/editar.png" width="20" title="Editar Producto" alt="Editar">
                        </a>
                        <a href="comandos/borrar.jsp?idprod=<%= rs.getInt("idprod") %>"
                        onclick="return confirm('¿Seguro que quieres eliminar este producto?');">
                        <img src="img/quitar.png" width="20" title="Eliminar Producto" alt="Eliminar">
                            </a>
                        </td>
                        <td><%= rs.getInt("idprod") %></td>
                        <td><%= rs.getString("codprod") %></td>
                        <td><%= rs.getString("descrip") %></td>
                        <td>S/ <%= rs.getDouble("precio") %></td>
                        <td><%= rs.getInt("cant") %></td>
                        <td>
                        <% if(rs.getString("estado").equals("1")) { %>
                                <span class="badge" style="background:#4CAF50;">Activo</span>
                        <% } else { %>
                                <span class="badge bg-danger">Inactivo</span>
                        <% } %>
                        </td>
                    </tr>
                <%
                    }
                    rs.close();
                    st.close();
                    con.close();
                } catch(Exception e) {
                %>
                    <tr>
                        <td colspan="7" class="text-danger text-center">ERROR: <%= e.getMessage() %></td>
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
</html>