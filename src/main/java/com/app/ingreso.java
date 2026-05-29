package com.app;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/ingreso")
public class ingreso extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ingreso() {
        super();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	String tipo = request.getParameter("tipo");
    	
    	if(tipo == null) {
    	    request.setAttribute("error", "tipo invalido");
    	    request.getRequestDispatcher("/vistas/error.jsp")
    	           .forward(request, response);
    	    return;
    	}
    	
    	if(tipo.equals("alumno")) {

    	String gmail = request.getParameter("gmail");
        String contrasena =  request.getParameter("contrasena");

        if (gmail == null || gmail.isBlank() || contrasena == null || contrasena.isBlank()  ) {
            request.setAttribute("error", "completa todo el formulario");
            request.getRequestDispatcher("/vistas/error.jsp").forward(request, response);
            return;
            
        } try (Connection con = ConexionBD.getConexion()) {
        	String sql = "SELECT * FROM alumnos WHERE gmail = ? AND contrasena = ?";

           
			PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, gmail);
            ps.setString(2, contrasena);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // Gmail existe en la base de datos
            	HttpSession sesion = request.getSession();

            	boolean admin = rs.getBoolean("administrador");

            	sesion.setAttribute("permisoEncuesta", admin);

            	response.sendRedirect("vistas/index.jsp");
            } else {
                // Gmail no existe
                request.setAttribute("error", "no estas registrado");
                request.getRequestDispatcher("/vistas/error.jsp")
                       .forward(request, response);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error en la base de datos: " + e.getMessage());
            request.getRequestDispatcher("/vistas/error.jsp").forward(request, response);
        }
    	}
    	
    	else if(tipo.equals("profesor")) {
    		
    		String gmail = request.getParameter("gmailP");
            String contrasena =  request.getParameter("contrasenaP");

            if (gmail == null || gmail.isBlank() || contrasena == null || contrasena.isBlank()  ) {
                request.setAttribute("error", "completa todo el formulario");
                request.getRequestDispatcher("/vistas/error.jsp").forward(request, response);
                return;
                
            } try (Connection con = ConexionBD.getConexion()) {
            	String sql = "SELECT * FROM profesor WHERE gmail = ? AND contrasena = ?";

               
    			PreparedStatement ps = con.prepareStatement(sql);

                ps.setString(1, gmail);
                ps.setString(2, contrasena);

                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                	HttpSession sesion = request.getSession();

                	sesion.setAttribute("permisoEncuesta", true);

                	response.sendRedirect("vistas/index.jsp");
                } else {
                    // Gmail no existe
                    request.setAttribute("error", "no estas registrado");
                    request.getRequestDispatcher("/vistas/error.jsp")
                           .forward(request, response);
                }

            } catch (SQLException e) {
                e.printStackTrace();
                request.setAttribute("error", "Error en la base de datos: " + e.getMessage());
                request.getRequestDispatcher("/vistas/error.jsp").forward(request, response);
            }
    	}
    }
}
