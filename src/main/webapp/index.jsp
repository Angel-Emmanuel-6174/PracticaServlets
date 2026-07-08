<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro de Productos</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            background: white;
            border-radius: 10px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
            padding: 40px;
            max-width: 500px;
            width: 100%;
        }

        .container h1 {
            color: #333;
            margin-bottom: 10px;
            text-align: center;
            font-size: 28px;
        }

        .container p {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
            font-size: 14px;
        }

        input[type="text"],
        input[type="number"],
        textarea,
        select {
            width: 100%;
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            font-family: inherit;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus,
        input[type="number"]:focus,
        textarea:focus,
        select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        textarea {
            resize: vertical;
            min-height: 80px;
        }

        .error-message {
            color: #e74c3c;
            font-size: 12px;
            margin-top: 5px;
            display: none;
        }

        .form-group.error input,
        .form-group.error textarea,
        .form-group.error select {
            border-color: #e74c3c;
        }

        .form-group.error .error-message {
            display: block;
        }

        button {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            margin-top: 20px;
        }

        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }

        button:active {
            transform: translateY(0);
        }

        .alert {
            padding: 12px;
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
            border-radius: 5px;
            margin-bottom: 20px;
            display: none;
        }

        .alert.show {
            display: block;
        }

        .info-text {
            font-size: 12px;
            color: #666;
            margin-top: 3px;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>📦 Registro de Productos</h1>
    <p>Completa el formulario para registrar un nuevo producto</p>

    <div class="alert show" id="errorAlert">
        ⚠️ Hubo un error al procesar el formulario. Verifica los datos e intenta nuevamente.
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

<script>
    const form = document.getElementById('productoForm');
    const errorAlert = document.getElementById('errorAlert');

    // Validaciones
    const validaciones = {
        nombre: (value) => {
            return value.trim().length >= 3 && value.trim().length <= 100;
        },
        descripcion: (value) => {
            return value.trim().length >= 10 && value.trim().length <= 500;
        },
        precio: (value) => {
            const num = parseFloat(value);
            return !isNaN(num) && num > 0;
        },
        cantidad: (value) => {
            const num = parseInt(value);
            return !isNaN(num) && num >= 0;
        },
        categoria: (value) => {
            return value.trim() !== '';
        }
    };

    // Validar campo individual
    function validarCampo(campo) {
        const valor = campo.value;
        const esValido = validaciones[campo.name](valor);
        const grupo = campo.closest('.form-group');

        if (esValido) {
            grupo.classList.remove('error');
        } else {
            grupo.classList.add('error');
        }

        return esValido;
    }

    // Agregar listeners en tiempo real
    Object.keys(validaciones).forEach(fieldName => {
        const campo = document.getElementById(fieldName);
        if (campo) {
            campo.addEventListener('blur', () => validarCampo(campo));
            campo.addEventListener('input', () => {
                if (campo.closest('.form-group').classList.contains('error')) {
                    validarCampo(campo);
                }
            });
        }
    });

    // Validar al enviar
    form.addEventListener('submit', (e) => {
        e.preventDefault();

        let esValido = true;
        Object.keys(validaciones).forEach(fieldName => {
            const campo = document.getElementById(fieldName);
            if (campo && !validarCampo(campo)) {
                esValido = false;
            }
        });

        if (esValido) {
            errorAlert.classList.remove('show');
            form.submit();
        } else {
            errorAlert.classList.add('show');
            errorAlert.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        }
    });

    // Ocultar alerta si hay parámetro de error en URL
    window.addEventListener('load', () => {
        const params = new URLSearchParams(window.location.search);
        if (!params.has('error')) {
            errorAlert.classList.remove('show');
        }
    });
</script>
</body>
</html>