<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>CS Academy | Dashboard</title>
  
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
        <a href="Home" class="text-xs font-bold uppercase tracking-wider text-[var(--primary)] border-b-2 border-[var(--primary)] pb-0.5">Dashboard</a>
        <a href="Ejercicio1" class="text-xs font-bold uppercase tracking-wider text-[var(--text-muted)] hover:text-[var(--text-main)] transition-colors pb-0.5">Ejercicio 1</a>
        <a href="Ejercicio2" class="text-xs font-bold uppercase tracking-wider text-[var(--text-muted)] hover:text-[var(--text-main)] transition-colors pb-0.5">Ejercicio 2</a>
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
<main class="max-w-5xl mx-auto px-6 py-16 flex-grow w-full">
  
  <!-- Banner de Bienvenida -->
  <div class="text-center mb-16 relative">
    <div class="absolute inset-0 -top-12 flex justify-center -z-10 opacity-30">
      <div class="w-72 h-72 rounded-full bg-[var(--glow-color)] filter blur-3xl"></div>
    </div>
    
    <span class="text-xs font-bold tracking-widest text-[var(--text-muted)] uppercase bg-[var(--border-color)] px-4 py-1.5 rounded-full">
      Bienvenido a CS Portal (MVC Activo)
    </span>
    
    <div class="flex items-center justify-center gap-6 mt-6 mb-6">
      <h1 class="text-5xl md:text-6xl font-black tracking-tight bg-gradient-to-r from-[var(--primary)] to-[var(--accent)] bg-clip-text text-transparent">
        Hola, Dessmond
      </h1>
    </div>
    <p class="text-base text-[var(--text-muted)] max-w-xl mx-auto leading-relaxed">
      Explora desafios de programacion web disenados con la arquitectura MVC (Model-View-Controller). Las vistas estan protegidas bajo WEB-INF y toda la ejecucion ocurre en Java.
    </p>
  </div>
  <!-- Rejilla de Ejercicios -->
  <div id="ejercicios" class="grid md:grid-cols-2 gap-8 max-w-4xl mx-auto">
    
    <!-- Tarjeta Ejercicio 1 -->
    <a href="Ejercicio1" class="premium-card group p-8 flex flex-col justify-between text-left block">
      <div>
        <div class="flex justify-between items-start mb-8">
          <span class="material-symbols-outlined text-4xl bg-indigo-50 dark:bg-indigo-950/40 text-indigo-600 dark:text-indigo-400 p-4 rounded-2xl shadow-inner">
            description
          </span>
          <span class="text-[10px] font-black tracking-widest bg-emerald-100 dark:bg-emerald-950/40 text-emerald-700 dark:text-emerald-400 px-3.5 py-1.5 rounded-full uppercase">
            Facil
          </span>
        </div>
        <h3 class="text-2xl font-bold mb-3 text-[var(--text-main)] group-hover:text-[var(--primary)] transition-colors">
          Ejercicio 1: Contador de Palabras
        </h3>
        <p class="text-[var(--text-muted)] mb-8 text-sm leading-relaxed">
          Analisis de complejidad y procesamiento de texto en Java. Divide parrafos y extrae metricas de frecuencia y longitud mediante peticiones POST clasicas al Servlet.
        </p>
      </div>
      <div class="flex items-center text-xs font-bold uppercase tracking-wider text-[var(--primary)] group-hover:gap-3 gap-2 transition-all">
        Iniciar Practica 
        <span class="material-symbols-outlined text-sm font-bold transition-transform group-hover:translate-x-1">arrow_forward</span>
      </div>
    </a>
    <!-- Tarjeta Ejercicio 2 -->
    <a href="Ejercicio2" class="premium-card group p-8 flex flex-col justify-between text-left block">
      <div>
        <div class="flex justify-between items-start mb-8">
          <span class="material-symbols-outlined text-4xl bg-violet-50 dark:bg-violet-950/40 text-violet-600 dark:text-violet-400 p-4 rounded-2xl shadow-inner">
            account_balance_wallet
          </span>
          <span class="text-[10px] font-black tracking-widest bg-amber-100 dark:bg-amber-950/40 text-amber-700 dark:text-amber-400 px-3.5 py-1.5 rounded-full uppercase">
            Intermedio
          </span>
        </div>
        <h3 class="text-2xl font-bold mb-3 text-[var(--text-main)] group-hover:text-[var(--primary)] transition-colors">
          Ejercicio 2: Redondeador Financiero
        </h3>
        <p class="text-[var(--text-muted)] mb-8 text-sm leading-relaxed">
          Precision logica en operaciones y ajustes monetarios. Aplica Math.round en Java en el backend y observa el resultado en tu pantalla.
        </p>
      </div>
      <div class="flex items-center text-xs font-bold uppercase tracking-wider text-[var(--primary)] group-hover:gap-3 gap-2 transition-all">
        Iniciar Practica 
        <span class="material-symbols-outlined text-sm font-bold transition-transform group-hover:translate-x-1">arrow_forward</span>
      </div>
    </a>
  </div>
  
  <!-- Seccion Inferior: Informacion del Curso -->
  <div class="mt-20 max-w-4xl mx-auto border-t border-[var(--border-color)] pt-8 flex flex-col md:flex-row items-center justify-between gap-6">
    <div class="flex items-center gap-4">
      <img src="dpw2.jpeg" class="h-10 w-10 object-contain filter grayscale dark:invert" alt="Logo DPW">
      <div class="text-left">
        <h4 class="text-sm font-bold">Diseno y Programacion Web</h4>
        <p class="text-xs text-[var(--text-muted)]">Tercer Ciclo - Turno Diurno</p>
      </div>
    </div>
    <div class="text-xs text-[var(--text-muted)] font-medium text-center md:text-right">
      Docente: Ing. Computer Science<br>
      IESTP "Andres Avelino Caceres Dorregaray"
    </div>
  </div>
  
</main>
<!-- Footer Unificado -->
<footer class="border-t border-[var(--border-color)] py-8 text-center text-xs text-[var(--text-muted)] bg-[var(--surface-app)]">
  <div class="max-w-7xl mx-auto px-6 flex flex-col sm:flex-row justify-between items-center gap-4">
    <p>&copy;Todos los derechos reservados.</p>
    <div class="flex gap-4">
      <a href="Home" class="hover:underline">Terminos</a>
      <a href="Home" class="hover:underline">Ayuda</a>
      <a href="Home" class="hover:underline">Soporte</a>
    </div>
  </div>
</footer>
</body>
</html