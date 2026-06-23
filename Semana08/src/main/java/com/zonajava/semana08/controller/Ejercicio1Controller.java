package com.zonajava.semana08.controller;
import com.zonajava.semana08.model.WordCounter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
@WebServlet(name = "Ejercicio1Controller", urlPatterns = {"/Ejercicio1"})
public class Ejercicio1Controller extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Cargar vista inicial vacía
        request.setAttribute("wordCounter", new WordCounter());
        request.getRequestDispatcher("/WEB-INF/views/Ejercicio1.jsp").forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Forzar codificación UTF-8
        request.setCharacterEncoding("UTF-8");
        
        String paragraphInput = request.getParameter("paragraphInput");
        
        // Ejecutar lógica en el Modelo
        WordCounter model = new WordCounter();
        if (paragraphInput != null) {
            model.analyze(paragraphInput);
        }
        
        // Guardar modelo en el alcance del Request y reeenviar a la Vista
        request.setAttribute("wordCounter", model);
        request.getRequestDispatcher("/WEB-INF/views/Ejercicio1.jsp").forward(request, response);
    }
}