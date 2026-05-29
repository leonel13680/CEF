package com.app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/contrasena")
public class contrasena extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// 1️⃣ CAPTURAR DATOS DEL FORM
		String tipo = request.getParameter("tipo");
		String gmail = request.getParameter("gmail");
		String contrasena = request.getParameter("contrasena");
		String confirmar = request.getParameter("confirmar");

		// 2️⃣ VALIDAR CAMPOS VACÍOS
		if (tipo == null || tipo.isBlank() || gmail == null || gmail.isBlank() || contrasena == null
				|| contrasena.isBlank() || confirmar == null || confirmar.isBlank()) {

			request.setAttribute("error", "Completa todos los campos");

			request.getRequestDispatcher("/vistas/error.jsp").forward(request, response);

			return;
		}

		// 3️⃣ VALIDAR CONTRASEÑAS IGUALES
		if (!contrasena.equals(confirmar)) {

			request.setAttribute("error", "Las contraseñas no coinciden");

			request.getRequestDispatcher("/vistas/error.jsp").forward(request, response);

			return;
		}

		try (Connection con = ConexionBD.getConexion()) {

			String sql = "";

			// 4️⃣ ELEGIR TABLA SEGÚN TIPO
			if (tipo.equals("alumno")) {

				sql = "UPDATE alumnos " + "SET contrasena = ? " + "WHERE gmail = ?";

			} else if (tipo.equals("profesor")) {

				sql = "UPDATE profesor " + "SET contrasena = ? " + "WHERE gmail = ?";
			}

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, contrasena);
			ps.setString(2, gmail);

			int filas = ps.executeUpdate();

			// 5️⃣ VERIFICAR SI EXISTE EL CORREO
			if (filas > 0) {

				response.sendRedirect(request.getContextPath() + "/vistas/ingreso.jsp");

			} else {

				request.setAttribute("error", "Ese correo no existe");

				request.getRequestDispatcher("/vistas/error.jsp").forward(request, response);
			}

		} catch (SQLException e) {

			e.printStackTrace();

			request.setAttribute("error", "Error en base de datos: " + e.getMessage());

			request.getRequestDispatcher("/vistas/error.jsp").forward(request, response);
		}
	}
}