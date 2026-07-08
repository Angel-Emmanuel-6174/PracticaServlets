package utez.edu.mx.practicaservlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "productoServlet", value = "/producto")
public class ProductoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        // Obtener parámetros del formulario
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        String precioStr = request.getParameter("precio");
        String cantidadStr = request.getParameter("cantidad");
        String categoria = request.getParameter("categoria");

        try {
            double precio = Double.parseDouble(precioStr);
            int cantidad = Integer.parseInt(cantidadStr);

            // Crear objeto Producto (el 6to atributo se genera automáticamente)
            Producto producto = new Producto(nombre, descripcion, precio, cantidad, categoria);

            // Guardar en sesión
            request.getSession().setAttribute("producto", producto);

            // Redirigir a la página de resultado
            response.sendRedirect("resultado.jsp");
        } catch (NumberFormatException e) {
            response.sendRedirect("index.jsp?error=1");
        }
    }
}

