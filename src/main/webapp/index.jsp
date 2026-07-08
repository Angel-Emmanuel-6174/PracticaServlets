<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro de Productos</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <h1>📦 Registro de Productos</h1>
    <p>Completa el formulario para registrar un nuevo producto</p>

    <div class="alert show" id="errorAlert">
        Hubo un error al procesar el formulario. Verifica los datos e intenta nuevamente.
    </div>

    <form id="productoForm" method="POST" action="producto" novalidate>
        <!-- Nombre del Producto -->
        <div class="form-group">
            <label for="nombre">Nombre del Producto <span style="color: #e74c3c;">*</span></label>
            <input type="text" id="nombre" name="nombre" placeholder="Ej: Laptop Dell XPS 13">
            <div class="error-message">El nombre es requerido y debe tener entre 3 y 100 caracteres</div>
            <div class="info-text">Min 3 caracteres, Max 100 caracteres</div>
        </div>

        <!-- Descripción -->
        <div class="form-group">
            <label for="descripcion">Descripción <span style="color: #e74c3c;">*</span></label>
            <textarea id="descripcion" name="descripcion" placeholder="Describe las características del producto"></textarea>
            <div class="error-message">La descripción es requerida y debe tener entre 10 y 500 caracteres</div>
            <div class="info-text">Min 10 caracteres, Max 500 caracteres</div>
        </div>

        <!-- Precio -->
        <div class="form-group">
            <label for="precio">Precio (USD) <span style="color: #e74c3c;">*</span></label>
            <input type="number" id="precio" name="precio" placeholder="0.00" step="0.01" min="0">
            <div class="error-message">El precio es requerido y debe ser un número válido mayor a 0</div>
            <div class="info-text">Ingresa el precio en dólares</div>
        </div>

        <!-- Cantidad -->
        <div class="form-group">
            <label for="cantidad">Cantidad en Stock <span style="color: #e74c3c;">*</span></label>
            <input type="number" id="cantidad" name="cantidad" placeholder="0" min="0" step="1">
            <div class="error-message">La cantidad es requerida y debe ser un número entero mayor o igual a 0</div>
            <div class="info-text">Unidades disponibles</div>
        </div>

        <!-- Categoría -->
        <div class="form-group">
            <label for="categoria">Categoría <span style="color: #e74c3c;">*</span></label>
            <select id="categoria" name="categoria">
                <option value="">-- Selecciona una categoría --</option>
                <option value="Electrónica">Electrónica</option>
                <option value="Ropa">Ropa</option>
                <option value="Alimentos">Alimentos</option>
                <option value="Libros">Libros</option>
                <option value="Hogar">Hogar</option>
                <option value="Deportes">Deportes</option>
                <option value="Otros">Otros</option>
            </select>
            <div class="error-message">Debe seleccionar una categoría</div>
        </div>

        <button type="submit">Registrar Producto</button>
    </form>
</div>

<script src="js/script.js"></script>
</body>
</html>