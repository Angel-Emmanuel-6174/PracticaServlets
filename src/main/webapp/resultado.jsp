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
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            max-width: 600px;
            width: 100%;
            animation: slideUp 0.5s ease-out;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }

        .header h1 {
            font-size: 32px;
            margin-bottom: 10px;
        }

        .header p {
            font-size: 16px;
            opacity: 0.9;
        }

        .content {
            padding: 40px;
        }

        .product-card {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 25px;
            margin-bottom: 20px;
        }

        .product-name {
            font-size: 28px;
            color: #333;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .product-category {
            display: inline-block;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 6px 15px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            margin-bottom: 20px;
        }

        .product-description {
            color: #555;
            font-size: 15px;
            line-height: 1.6;
            margin-bottom: 20px;
            padding: 15px;
            background: white;
            border-left: 4px solid #667eea;
            border-radius: 5px;
        }

        .product-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }

        .detail-item {
            background: white;
            padding: 15px;
            border-radius: 8px;
            border: 1px solid #e0e0e0;
            text-align: center;
            transition: all 0.3s ease;
        }

        .detail-item:hover {
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.2);
            transform: translateY(-5px);
        }

        .detail-label {
            font-size: 12px;
            text-transform: uppercase;
            color: #999;
            font-weight: 600;
            letter-spacing: 1px;
            margin-bottom: 8px;
        }

        .detail-value {
            font-size: 22px;
            color: #333;
            font-weight: 700;
        }

        .price {
            color: #27ae60;
        }

        .registro-info {
            background: #e8f4f8;
            border-left: 4px solid #3498db;
            padding: 15px;
            border-radius: 5px;
            margin-top: 20px;
        }

        .registro-info .label {
            font-size: 12px;
            color: #2c3e50;
            text-transform: uppercase;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .registro-info .value {
            font-size: 14px;
            color: #34495e;
        }

        .actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }

        .btn {
            flex: 1;
            padding: 12px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            text-align: center;
            display: inline-block;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }

        .btn-secondary {
            background: #ecf0f1;
            color: #333;
            border: 2px solid #bdc3c7;
        }

        .btn-secondary:hover {
            background: #d5dbdb;
        }

        .success-icon {
            font-size: 60px;
            margin-bottom: 10px;
        }

        @media (max-width: 600px) {
            .product-details {
                grid-template-columns: 1fr;
            }

            .header h1 {
                font-size: 24px;
            }

            .product-name {
                font-size: 22px;
            }

            .detail-value {
                font-size: 18px;
            }

            .actions {
                flex-direction: column;
            }
        }
    </style>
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
                📁 <%= producto.getCategoria() %>
            </div>

            <div class="product-description">
                <strong>Descripción:</strong><br>
                <%= producto.getDescripcion() %>
            </div>

            <div class="product-details">
                <div class="detail-item">
                    <div class="detail-label">💵 Precio Unitario</div>
                    <div class="detail-value price">$<%= String.format("%.2f", producto.getPrecio()) %></div>
                </div>

                <div class="detail-item">
                    <div class="detail-label">📦 Stock Disponible</div>
                    <div class="detail-value"><%= producto.getCantidad() %> unidades</div>
                </div>
            </div>

            <div class="registro-info">
                <div class="label">⏰ Fecha y Hora de Registro (6to Atributo - Generado Automáticamente)</div>
                <div class="value"><%= producto.getFechaRegistro() %></div>
            </div>
        </div>

        <div class="actions">
            <a href="index.jsp" class="btn btn-primary">➕ Registrar Otro Producto</a>
            <a href="java:history.back()" class="btn btn-secondary">← Atrás</a>
        </div>
    </div>
</div>
</body>
</html>

