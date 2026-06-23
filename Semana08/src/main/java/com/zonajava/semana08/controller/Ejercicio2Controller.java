package com.zonajava.semana08.controller;
import com.zonajava.semana08.model.FinancialRounder;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
@WebServlet(name = "Ejercicio2Controller", urlPatterns = {"/Ejercicio2"})
public class Ejercicio2Controller extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("rounder", new FinancialRounder());
        request.getRequestDispatcher("/WEB-INF/views/Ejercicio2.jsp").forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        String inputValue = request.getParameter("inputValue");
        
        // Ejecutar lógica en el Modelo
        FinancialRounder model = new FinancialRounder();
        if (inputValue != null) {
            model.process(inputValue);
        }
        
        // Guardar modelo en request y reenviar a la vista
        request.setAttribute("rounder", model);
        request.getRequestDispatcher("/WEB-INF/views/Ejercicio2.jsp").forward(request, response);
    }
}