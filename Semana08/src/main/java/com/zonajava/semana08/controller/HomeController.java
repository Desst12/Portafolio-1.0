package com.zonajava.semana08.controller;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
@WebServlet(name = "HomeController", urlPatterns = {"/Home", "/Dashboard"})
public class HomeController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirigir hacia la vista del index protegida en WEB-INF
        request.getRequestDispatcher("/WEB-INF/views/index.jsp").forward(request, response);
    }
}