package com.app;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import java.util.ArrayList;
import java.util.List;

@WebServlet("/LeerServlet")
public class LeerServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)

			throws ServletException, IOException {

		Connection conexion = null;
		Statement declaracion = null;
		ResultSet resultados = null;

		try {

			// 1️⃣ Conectar a la BD
			conexion = ConexionBD.getConexion();

			// 2️⃣ Crear statement
			declaracion = conexion.createStatement();

			// 3️⃣ SQL
			String sql = "SELECT * FROM encuesta";

			// 4️⃣ Ejecutar consulta
			resultados = declaracion.executeQuery(sql);

			// 5️⃣ Crear listas
			List<String> nombres = new ArrayList<>();

			List<String> temas = new ArrayList<>();

			List<String> descripciones = new ArrayList<>();

			List<String> tiposVoto = new ArrayList<>();

			List<String> opciones = new ArrayList<>();

			// 6️⃣ Llenar listas
			while (resultados.next()) {

				nombres.add(resultados.getString("nombre"));

				temas.add(resultados.getString("tema"));

				descripciones.add(resultados.getString("descripcion"));

				tiposVoto.add(resultados.getString("tipodevotacion"));

				opciones.add(resultados.getString("opciones"));
			}

			// 7️⃣ Enviar al JSP
			request.setAttribute("nombres", nombres);

			request.setAttribute("temas", temas);

			request.setAttribute("descripciones", descripciones);

			request.setAttribute("tiposVoto", tiposVoto);

			request.setAttribute("opciones", opciones);

			// 8️⃣ Ir al JSP
			RequestDispatcher rd = request.getRequestDispatcher("/vistas/verencuesta.jsp");

			rd.forward(request, response);

		} catch (SQLException e) {

			request.setAttribute("error", e.getMessage());

			request.getRequestDispatcher("/vistas/error.jsp").forward(request, response);

		} finally {

			try {

				if (resultados != null)
					resultados.close();

				if (declaracion != null)
					declaracion.close();

				if (conexion != null)
					conexion.close();

			} catch (SQLException e) {

				e.printStackTrace();
			}
		}
	}
}