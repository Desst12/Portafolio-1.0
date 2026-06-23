<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.zonajava.semana08.model.WordCounter"%>
<%
  WordCounter wc = (WordCounter) request.getAttribute("wordCounter");
  if (wc == null) {
      wc = new WordCounter();
  }
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Ejercicio 1: Contador de Palabras - CS Academy</title>
  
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
        <a href="Ejercicio1" class="text-xs font-bold uppercase tracking-wider text-[var(--primary)] border-b-2 border-[var(--primary)] pb-0.5">Ejercicio 1</a>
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
<main class="max-w-7xl mx-auto px-6 py-12 flex-grow w-full">
  
  <!-- Breadcrumb -->
  <nav class="flex items-center gap-2 text-xs font-bold text-[var(--text-muted)] mb-6 uppercase tracking-wider">
    <a href="Home" class="hover:text-[var(--text-main)]">Dashboard</a> 
    <span class="material-symbols-outlined text-sm">chevron_right</span>
    <span class="text-[var(--text-main)]">Ejercicio 1</span>
  </nav>
  <div class="mb-10 text-left">
    <h2 class="text-4xl md:text-5xl font-black tracking-tight text-[var(--text-main)]">
      Contador de Palabras (MVC / Java)
    </h2>
    <p class="text-sm text-[var(--text-muted)] mt-2">
      Manipulacion de strings, procesamiento de texto y analisis estadistico en Java mediante HttpServletRequest y MVC.
    </p>
  </div>
  <div class="grid lg:grid-cols-12 gap-8 items-start">
    
    <!-- Columna Izquierda: Instrucciones y Consola -->
    <div class="lg:col-span-5 flex flex-col gap-6">
      
      <!-- Seccion Instrucciones -->
      <section class="bg-[var(--surface-card)] border border-[var(--border-color)] p-8 rounded-2xl shadow-sm">
        <h3 class="font-bold text-xl mb-4 text-[var(--text-main)]">Instrucciones</h3>
        <p class="text-sm text-[var(--text-muted)] mb-6 leading-relaxed">
          El controlador en Java recibe los parametros enviados del formulario POST, instancia el modelo <code class="font-mono text-xs text-[var(--primary)] font-semibold">WordCounter.java</code> para el computo de palabras, y redirecciona de vuelta con el RequestDispatcher.
        </p>
        <div class="space-y-4 pl-3 border-l-2 border-[var(--primary)]">
          <div>
            <span class="text-xs font-bold text-[var(--primary)]">Paso 1</span>
            <p class="text-xs font-semibold text-[var(--text-muted)]">El formulario envia por POST el texto del textarea al controlador Ejercicio1.</p>
          </div>
          <div>
            <span class="text-xs font-bold text-[var(--primary)]">Paso 2</span>
            <p class="text-xs font-semibold text-[var(--text-muted)]">El Servlet lee los parametros del request en Java y limpia los espacios.</p>
          </div>
          <div>
            <span class="text-xs font-bold text-[var(--primary)]">Paso 3</span>
            <p class="text-xs font-semibold text-[var(--text-muted)]">El modelo calcula las estadisticas y se reenvia el objeto del modelo.</p>
          </div>
          <div>
            <span class="text-xs font-bold text-[var(--primary)]">Paso 4</span>
            <p class="text-xs font-semibold text-[var(--text-muted)]">La vista JSP renderiza los datos leidos del modelo con expresiones de Java.</p>
          </div>
        </div>
      </section>
      <!-- Terminal de Consola Simulada -->
      <div class="bg-slate-950 text-emerald-400 p-6 rounded-2xl font-mono text-xs shadow-lg border border-slate-800">
        <div class="flex items-center gap-2 mb-3 border-b border-slate-800 pb-3">
          <span class="w-3 h-3 rounded-full bg-red-500"></span>
          <span class="w-3 h-3 rounded-full bg-yellow-500"></span>
          <span class="w-3 h-3 rounded-full bg-green-500"></span>
          <span class="text-[10px] text-slate-500 ml-2">java-mvc-controller-log</span>
        </div>
        <div id="consoleLog" class="space-y-2 h-28 overflow-y-auto">
          <% if (wc.isProcessed()) { %>
            <div class="text-blue-400">> POST /Ejercicio1 HTTP/1.1</div>
            <div class="text-emerald-400">> Servidor Java (Tomcat): Procesado exitoso.</div>
            <div class="text-slate-400">> Modelo instantiated: com.zonajava.semana08.model.WordCounter</div>
            <div class="text-slate-400">> Palabras contadas en Java: <%= wc.getWordCount() %></div>
            <div class="text-slate-400">> Palabra mas larga: "<%= wc.getLongestWord() %>"</div>
          <% } else { %>
            <div class="text-slate-500">> Servidor Tomcat listo. Esperando formulario POST...</div>
          <% } %>
        </div>
      </div>
      
    </div>
    <!-- Columna Derecha: Entrada y Resultados -->
    <div class="lg:col-span-7 flex flex-col gap-6">
      
      <!-- Entrada del Workspace mediante Formulario tradicional -->
      <form action="Ejercicio1" method="POST" class="bg-[var(--surface-card)] border border-[var(--border-color)] rounded-2xl overflow-hidden shadow-sm flex flex-col">
        <div class="bg-[var(--border-color)] px-6 py-4 border-b flex justify-between items-center">
          <span class="text-xs font-bold uppercase tracking-wider text-[var(--text-muted)]">Paragraph Input Workspace</span>
          <span class="text-[10px] font-mono text-[var(--text-muted)]" id="charCounter">
            <%= wc.getCharCount() %> caracteres
          </span>
        </div>
        
        <textarea id="paragraphInput" name="paragraphInput" class="w-full h-56 p-6 font-mono text-sm border-none focus:ring-0 resize-none bg-transparent outline-none focus:outline-none" placeholder="Pega o escribe tu parrafo aqui..." required><%= wc.getRawText() %></textarea>
        
        <div class="p-4 bg-[var(--bg-app)] border-t border-[var(--border-color)] flex justify-between items-center">
          <button type="button" onclick="clearText()" class="text-xs font-bold text-[var(--text-muted)] hover:text-red-500 transition-colors">
            Limpiar Entrada
          </button>
          <button type="submit" class="btn-primary text-sm shadow-md">
            <span class="material-symbols-outlined text-sm">send_and_archive</span>
            Enviar a Java (POST)
          </button>
        </div>
      </form>
      <!-- Métricas y Resultados -->
      <div class="grid sm:grid-cols-2 gap-4">
        
        <!-- Tarjeta Palabra Clave -->
        <div class="bg-[var(--surface-card)] border border-[var(--border-color)] p-6 rounded-2xl shadow-sm flex items-center justify-between">
          <div>
            <span class="text-[10px] font-bold uppercase tracking-widest text-[var(--text-muted)]">Total de Palabras (Java)</span>
            <div id="wordCount" class="text-5xl font-black mt-2 text-[var(--text-main)]">
              <%= wc.getWordCount() %>
            </div>
          </div>
          <span class="material-symbols-outlined text-4xl text-[var(--primary)] opacity-40">text_fields</span>
        </div>
        <!-- Tarjeta Promedio Longitud -->
        <div class="bg-[var(--surface-card)] border border-[var(--border-color)] p-6 rounded-2xl shadow-sm flex items-center justify-between">
          <div>
            <span class="text-[10px] font-bold uppercase tracking-widest text-[var(--text-muted)]">Longitud Promedio</span>
            <div id="avgWordLength" class="text-5xl font-black mt-2 text-[var(--text-main)]">
              <%= wc.getAvgWordLength() %>
            </div>
          </div>
          <span class="material-symbols-outlined text-4xl text-[var(--accent)] opacity-40">bar_chart</span>
        </div>
        <!-- Tarjeta Primera/Ultima palabra -->
        <div class="bg-[var(--surface-card)] border border-[var(--border-color)] p-6 rounded-2xl shadow-sm col-span-2 space-y-4">
          <div class="flex justify-between items-center">
            <div>
              <span class="text-[10px] font-bold uppercase tracking-widest text-[var(--text-muted)]">Primera Palabra</span>
              <div id="firstWord" class="font-bold text-lg mt-1 text-[var(--text-main)]">
                <%= wc.getFirstWord() %>
              </div>
            </div>
            <span class="text-xs bg-[var(--border-color)] text-[var(--text-muted)] px-3 py-1 rounded-full font-mono" id="firstWordLen">
              <%= wc.getFirstWordLen() %> letras
            </span>
          </div>
          
          <div class="border-t border-[var(--border-color)] pt-4 flex justify-between items-center">
            <div>
              <span class="text-[10px] font-bold uppercase tracking-widest text-[var(--text-muted)]">Ultima Palabra</span>
              <div id="lastWord" class="font-bold text-lg mt-1 text-[var(--text-main)]">
                <%= wc.getLastWord() %>
              </div>
            </div>
            <span class="text-xs bg-[var(--border-color)] text-[var(--text-muted)] px-3 py-1 rounded-full font-mono" id="lastWordLen">
              <%= wc.getLastWordLen() %> letras
            </span>
          </div>
          <div class="border-t border-[var(--border-color)] pt-4 flex justify-between items-center">
            <div>
              <span class="text-[10px] font-bold uppercase tracking-widest text-[var(--text-muted)]">Palabra mas larga</span>
              <div id="longestWord" class="font-bold text-lg mt-1 text-[var(--primary)]">
                <%= wc.getLongestWord() %>
              </div>
            </div>
            <span class="text-xs bg-[var(--border-color)] text-[var(--text-muted)] px-3 py-1 rounded-full font-mono" id="longestWordLen">
              <%= wc.getLongestWordLen() %> letras
            </span>
          </div>
        </div>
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
<script>
  function clearText() {
    document.getElementById('paragraphInput').value = "";
    document.getElementById('charCounter').innerText = "0 caracteres";
    
    // Resetear UI localmente
    document.getElementById('wordCount').innerText = "0";
    document.getElementById('avgWordLength').innerText = "0.0";
    document.getElementById('firstWord').innerText = "-";
    document.getElementById('firstWordLen').innerText = "0 letras";
    document.getElementById('lastWord').innerText = "-";
    document.getElementById('lastWordLen').innerText = "0 letras";
    document.getElementById('longestWord').innerText = "-";
    document.getElementById('longestWordLen').innerText = "0 letras";
    
    const log = document.getElementById('consoleLog');
    if (log) {
      log.innerHTML = `<div class="text-slate-500">> Workspace limpiado. Esperando entrada...</div>`;
    }
  }
  // Contar caracteres locales dinamicamente al tipear
  const inputEl = document.getElementById('paragraphInput');
  if (inputEl) {
    inputEl.addEventListener('input', () => {
      document.getElementById('charCounter').innerText = `${inputEl.value.length} caracteres`;
    });
  }
</script>
</body>
</html>