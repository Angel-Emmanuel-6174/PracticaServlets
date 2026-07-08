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