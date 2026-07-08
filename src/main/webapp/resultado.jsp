<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="utez.edu.mx.practicaservlets.Producto" %>
<%
    Producto producto = (Producto) session.getAttribute("producto");
    if (producto == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Producto Registrado</title>
    <link rel="stylesheet" href="css/styleRes.css">
</head>
<body>
<div class="container">
    <div class="header">
        <div class="success-icon">✅</div>
        <h1>¡Producto Registrado Exitosamente!</h1>
        <p>Los datos han sido procesados correctamente</p>
    </div>

    <div class="content">
        <div class="product-card">
            <div class="product-name">
                <%= producto.getNombre() %>
            </div>

            <div class="product-category">
                 <%= producto.getCategoria() %>
            </div>

            <div class="product-description">
                <strong>Descripción:</strong><br>
                <%= producto.getDescripcion() %>
            </div>

            <div class="product-details">
                <div class="detail-item">
                    <div class="detail-label">Precio Unitario</div>
                    <div class="detail-value price">$<%= String.format("%.2f", producto.getPrecio()) %></div>
                </div>

                <div class="detail-item">
                    <div class="detail-label">Stock Disponible</div>
                    <div class="detail-value"><%= producto.getCantidad() %> unidades</div>
                </div>
            </div>

            <div class="registro-info">
                <div class="label">Fecha y Hora de Registro </div>
                <div class="value"><%= producto.getFechaRegistro() %></div>
            </div>
        </div>

        <div class="actions">
            <a href="index.jsp" class="btn btn-primary">➕ Registrar Otro Producto</a>
        </div>
    </div>
</div>
</body>
</html>

