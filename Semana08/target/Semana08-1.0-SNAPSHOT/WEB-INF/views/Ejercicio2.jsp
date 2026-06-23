<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.zonajava.semana08.model.FinancialRounder"%>
<%
  FinancialRounder fr = (FinancialRounder) request.getAttribute("rounder");
  if (fr == null) {
      fr = new FinancialRounder();
  }
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Ejercicio 2: Redondeador Financiero - CS Academy</title>
  
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0" rel="stylesheet">
  <link rel="stylesheet" href="custom.css">
  
  <script>
    tailwind.config = {
      darkMode: 'class',
      theme: {
        extend: {
          colors: {
            primary: "var(--primary)",
            accent: "var(--accent)"
          }
        }
      }
    }
  </script>
  <script>
    const savedTheme = localStorage.getItem('theme') || 'light';
    document.documentElement.setAttribute('data-theme', savedTheme);
    if (savedTheme === 'dark') {
      document.documentElement.classList.add('dark');
    }
    function toggleTheme() {
      const htmlEl = document.documentElement;
      const currentTheme = htmlEl.getAttribute('data-theme');
      const newTheme = currentTheme === 'dark' ? 'light' : 'dark';
      
      htmlEl.setAttribute('data-theme', newTheme);
      localStorage.setItem('theme', newTheme);
      
      const themeBtn = document.getElementById('theme-btn-icon');
      if (newTheme === 'dark') {
        htmlEl.classList.add('dark');
        if (themeBtn) themeBtn.innerText = 'light_mode';
      } else {
        htmlEl.classList.remove('dark');
        if (themeBtn) themeBtn.innerText = 'dark_mode';
      }
    }
    window.addEventListener('DOMContentLoaded', () => {
      const currentTheme = document.documentElement.getAttribute('data-theme');
      const themeBtn = document.getElementById('theme-btn-icon');
      if (themeBtn) {
        themeBtn.innerText = currentTheme === 'dark' ? 'light_mode' : 'dark_mode';
      }
    });
  </script>
</head>
<body class="bg-[var(--bg-app)] text-[var(--text-main)] transition-colors duration-300">
<!-- Header Unificado con Glassmorphism -->
<header class="sticky top-0 z-50 glass-header h-20 flex items-center shadow-sm">
  <div class="max-w-7xl mx-auto px-6 w-full flex justify-between items-center">
    
    <!-- Logo Izquierdo (Institucion) -->
    <a href="Home" class="flex-shrink-0 flex items-center gap-3 group">
      <img src="dpw1.jpeg" class="h-12 w-12 rounded-full border border-[var(--border-color)] group-hover:scale-105 transition-transform" alt="Logo IESTP">
      <div class="hidden sm:block text-left">
        <span class="text-xs font-bold uppercase tracking-wider text-[var(--text-muted)]">Portal Academico</span>
        <h2 class="text-sm font-black tracking-tight leading-none text-[var(--text-main)]">IESTP A.A.C.</h2>
      </div>
    </a>
    <!-- Navegacion Central -->
    <div class="flex flex-col items-center">
      <h1 class="text-lg font-black tracking-widest text-[var(--text-main)] uppercase sm:block hidden">CS ACADEMY</h1>
      <nav class="flex gap-6 mt-1">
        <a href="Home" class="text-xs font-bold uppercase tracking-wider text-[var(--text-muted)] hover:text-[var(--text-main)] transition-colors pb-0.5">Dashboard</a>
        <a href="Ejercicio1" class="text-xs font-bold uppercase tracking-wider text-[var(--text-muted)] hover:text-[var(--text-main)] transition-colors pb-0.5">Ejercicio 1</a>
        <a href="Ejercicio2" class="text-xs font-bold uppercase tracking-wider text-[var(--primary)] border-b-2 border-[var(--primary)] pb-0.5">Ejercicio 2</a>
      </nav>
    </div>
    <!-- Seccion Derecha: Usuario y Configuracion -->
    <div class="flex items-center gap-4">
      <div class="hidden md:flex items-center gap-2 text-right">
        <div class="text-xs font-semibold leading-none">Dessmond</div>
        <span class="text-[10px] text-[var(--text-muted)] uppercase tracking-widest font-bold">Estudiante</span>
      </div>
      
      <a href="Home" class="h-10 w-10 rounded-full border border-[var(--border-color)] flex items-center justify-center bg-[var(--accent-light)] text-[var(--accent)] font-bold text-sm shadow-sm hover:scale-105 transition-transform" title="Perfil de Dessmond">
        D
      </a>
      
      <div class="h-6 w-px bg-[var(--border-color)]"></div>
      
      <!-- Selector de Modo Oscuro -->
      <button onclick="toggleTheme()" class="p-2 rounded-full hover:bg-[var(--border-color)] transition-colors flex items-center justify-center text-[var(--text-main)]" title="Cambiar Tema">
        <span id="theme-btn-icon" class="material-symbols-outlined text-xl">dark_mode</span>
      </button>
    </div>
    
  </div>
</header>
<!-- Contenido Principal -->
<main class="max-w-7xl mx-auto px-6 py-12 flex-grow w-full">
  
  <!-- Breadcrumb -->
  <nav class="flex items-center gap-2 text-xs font-bold text-[var(--text-muted)] mb-6 uppercase tracking-wider">
    <a href="Home" class="hover:text-[var(--text-main)]">Dashboard</a> 
    <span class="material-symbols-outlined text-sm">chevron_right</span>
    <span class="text-[var(--text-main)]">Ejercicio 2</span>
  </nav>
  <div class="mb-10 text-left">
    <h2 class="text-4xl md:text-5xl font-black tracking-tight text-[var(--text-main)]">
      Redondeador Financiero (MVC / Java)
    </h2>
    <p class="text-sm text-[var(--text-muted)] mt-2">
      Precision matematica en Java ejecutando el redondeo a 2 decimales en el backend mediante un Servlet Controlador.
    </p>
  </div>
  <div class="grid lg:grid-cols-12 gap-8 items-start">
    
    <!-- Columna Izquierda: Calculadora Financiera -->
    <form action="Ejercicio2" method="POST" class="lg:col-span-5 flex flex-col gap-6">
      
      <div class="bg-[var(--surface-card)] border border-[var(--border-color)] p-8 rounded-2xl shadow-sm flex flex-col gap-6">
        <div class="flex items-center gap-3">
          <span class="material-symbols-outlined text-2xl text-[var(--primary)] bg-[var(--accent-light)] p-2 rounded-xl">
            calculate
          </span>
          <h3 class="font-bold text-xl text-[var(--text-main)]">Calculadora En Vivo</h3>
        </div>
        
        <p class="text-xs text-[var(--text-muted)] leading-relaxed">
          Ingresa un numero con multiples decimales. El valor se enviara al backend Tomcat donde se procesara en Java en la clase <code class="font-mono text-xs">FinancialRounder.java</code>.
        </p>
        <div>
          <label for="inputValue" class="text-[10px] font-bold uppercase tracking-wider text-[var(--text-muted)] block mb-2">
            Valor Decimal de Entrada
          </label>
          <input type="number" step="any" name="inputValue" id="inputValue" value="<%= fr.getRawValue() %>" placeholder="Ej: 12.34567" class="w-full p-4 border border-[var(--border-color)] bg-[var(--bg-app)] text-[var(--text-main)] rounded-xl font-mono focus:outline-none focus:border-[var(--primary)] focus:ring-1 focus:ring-[var(--primary)] transition-all" required>
        </div>
        <button type="submit" class="btn-primary w-full py-4 text-sm shadow-md">
          <span class="material-symbols-outlined text-sm">send_and_archive</span>
          Enviar a Java (POST)
        </button>
        
        <div class="mt-4 pt-6 border-t border-[var(--border-color)] text-center">
          <p class="text-[10px] uppercase font-bold text-[var(--text-muted)] tracking-widest mb-2">Resultado Redondeado (Java)</p>
          <div id="resultValue" class="text-6xl font-black text-[var(--text-main)] tracking-tight transition-transform duration-200">
            <%= fr.getRoundedValue() %>
          </div>
        </div>
      </div>
    </form>
    <!-- Columna Derecha: Explicación de Código Java -->
    <div class="lg:col-span-7 flex flex-col gap-6">
      
      <!-- Bloque de Código Java Formateado Premium -->
      <div class="bg-slate-950 rounded-2xl border border-slate-800 shadow-xl overflow-hidden">
        <div class="bg-slate-900 px-6 py-4 border-b border-slate-800 flex justify-between items-center">
          <div class="flex items-center gap-2">
            <span class="w-3 h-3 rounded-full bg-red-500"></span>
            <span class="w-3 h-3 rounded-full bg-yellow-500"></span>
            <span class="w-3 h-3 rounded-full bg-green-500"></span>
            <span class="text-xs font-mono text-slate-400 ml-2">FinancialRounder.java</span>
          </div>
          <span class="text-[10px] font-bold text-slate-500 uppercase tracking-wider">Java Model Class</span>
        </div>
        
        <div class="code-container p-6 text-sm overflow-x-auto leading-relaxed">
          <pre class="font-mono text-slate-300">
<span class="text-indigo-400 font-semibold">package</span> com.zonajava.semana08.model;
<span class="text-indigo-400 font-semibold">public class</span> <span class="text-teal-300">FinancialRounder</span> {
    
    <span class="text-indigo-400 font-semibold">public void</span> <span class="text-yellow-300 font-semibold">process</span>(<span class="text-teal-300">String</span> valueStr) {
        <span class="text-indigo-400 font-semibold">double</span> val = <span class="text-blue-300">Double</span>.parseDouble(valueStr);
        <span class="text-indigo-400 font-semibold">double</span> escala = <span class="text-blue-300">Math</span>.<span class="text-yellow-300 font-semibold">pow</span>(<span class="text-purple-400">10</span>, <span class="text-purple-400">2</span>);
        <span class="text-indigo-400 font-semibold">double</span> result = <span class="text-blue-300">Math</span>.<span class="text-yellow-300 font-semibold">round</span>(val * escala) / escala;
        <span class="text-indigo-400 font-semibold">this</span>.roundedValue = <span class="text-blue-300">String</span>.format(<span class="text-emerald-400">"%.2f"</span>, result);
    }
}</pre>
        </div>
      </div>
      <!-- Explicación Técnica -->
      <div class="bg-[var(--surface-card)] border border-[var(--border-color)] p-8 rounded-2xl shadow-sm">
        <h3 class="font-bold text-lg mb-4 text-[var(--text-main)]">Funcionamiento del Modelo MVC</h3>
        <p class="text-sm text-[var(--text-muted)] leading-relaxed mb-4">
          La peticion es procesada de manera limpia y modular siguiendo el patron de diseno empresarial:
        </p>
        <ul class="list-disc pl-6 text-sm text-[var(--text-muted)] space-y-2">
          <li>El Controlador (`Ejercicio2Controller`) intercepta el POST del navegador.</li>
          <li>El Controlador delega la tarea al Modelo (`FinancialRounder`), el cual encapsula la logica de conversion y redondeo con `Math.round()`.</li>
          <li>El Servlet inyecta la instancia del Modelo en el request y hace forward a este JSP.</li>
          <li>La Vista (JSP) extrae el JavaBean y renderiza sus propiedades utilizando metodos getter directamente.</li>
        </ul>
      </div>
    </div>
  </div>
</main>
<!-- Footer Unificado -->
<footer class="border-t border-[var(--border-color)] py-8 text-center text-xs text-[var(--text-muted)] bg-[var(--surface-app)]">
  <div class="max-w-7xl mx-auto px-6 flex flex-col sm:flex-row justify-between items-center gap-4">
    <p>&copy; 2026 Computer Science Department. Todos los derechos reservados.</p>
    <div class="flex gap-4">
      <a href="Home" class="hover:underline">Terminos</a>
      <a href="Home" class="hover:underline">Ayuda</a>
      <a href="Home" class="hover:underline">Soporte</a>
    </div>
  </div>
</footer>
</body>
</html>