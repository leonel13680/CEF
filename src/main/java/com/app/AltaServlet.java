package com.app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/AltaServlet")
public class AltaServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)

			throws ServletException, IOException {

		String nombre = request.getParameter("nombre");

		String[] anio = request.getParameterValues("anio");

		String[] orientacion = request.getParameterValues("orientacion");

		String tipoVotacion = request.getParameter("tipoVoto");

		String tipoEncuesta = request.getParameter("tipoencuesta");

		String tema = request.getParameter("tema");

		String descripcion = request.getParameter("descripcion");

		String[] opciones = request.getParameterValues("opciones");


		if (nombre == null || nombre.isBlank()
				|| anio == null || anio.length == 0
				|| orientacion == null || orientacion.length == 0
				|| tipoVotacion == null || tipoVotacion.isBlank()
				|| tipoEncuesta == null || tipoEncuesta.isBlank()
				|| tema == null || tema.isBlank()
				|| descripcion == null || descripcion.isBlank()
				|| opciones == null || opciones.length < 2) {

			request.setAttribute("error", "Completa todos los campos y agrega mínimo 2 opciones.");

			request.getRequestDispatcher("/vistas/error.jsp").forward(request, response);

			return;
		}


		String aniosTexto = String.join(",", anio);

		String orientacionTexto = String.join(",", orientacion);

		// Elimina opciones vacías
		StringBuilder opcionesTexto = new StringBuilder();

		for (String op : opciones) {

			if (op != null && !op.isBlank()) {

				if (opcionesTexto.length() > 0) {

					opcionesTexto.append("|");
				}

				opcionesTexto.append(op.trim());
			}
		}

		try (Connection con = ConexionBD.getConexion()) {

			String sql =
					"INSERT INTO encuesta " +
							"(nombre, " + "anio, " + "orientacion, " + "tipodevotacion, " + "tipoencuesta, " + "tema, "
							+ "descripcion, " + "opciones) " + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, nombre);

			ps.setString(2, aniosTexto);

			ps.setString(3, orientacionTexto);

			ps.setString(4, tipoVotacion);

			ps.setString(5, tipoEncuesta);

			ps.setString(6, tema);

			ps.setString(7, descripcion);

			ps.setString(8, opcionesTexto.toString());

			ps.executeUpdate();

			response.sendRedirect(request.getContextPath() + "/LeerServlet");

		} catch (SQLException e) {

			e.printStackTrace();

			request.setAttribute("error", "Error en la base de datos: " + e.getMessage());

			request.getRequestDispatcher("/vistas/error.jsp").forward(request, response);
		}
	}
}