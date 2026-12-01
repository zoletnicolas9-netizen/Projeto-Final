<%@ page pageEncoding="UTF-8" %>
<%@ page import="model.Usuario" %>
<%!
    /* Ícones do menu (SVG de traço, herdam a cor do texto). */
    private String ico(String nome) {
        String p;
        switch (nome) {
            case "inicio":   p = "<path d='M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z'/><polyline points='9 22 9 12 15 12 15 22'/>"; break;
            case "sobre":    p = "<path d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/><circle cx='12' cy='7' r='4'/>"; break;
            case "contato":  p = "<path d='M4 4h16a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2z'/><polyline points='22,6 12,13 2,6'/>"; break;
            case "noticias": p = "<path d='M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z'/><polyline points='14 2 14 8 20 8'/><line x1='16' y1='13' x2='8' y2='13'/><line x1='16' y1='17' x2='8' y2='17'/>"; break;
            case "novo":     p = "<circle cx='12' cy='12' r='10'/><line x1='12' y1='8' x2='12' y2='16'/><line x1='8' y1='12' x2='16' y2='12'/>"; break;
            case "lista":    p = "<line x1='8' y1='6' x2='21' y2='6'/><line x1='8' y1='12' x2='21' y2='12'/><line x1='8' y1='18' x2='21' y2='18'/><line x1='3' y1='6' x2='3.01' y2='6'/><line x1='3' y1='12' x2='3.01' y2='12'/><line x1='3' y1='18' x2='3.01' y2='18'/>"; break;
            case "editar":   p = "<path d='M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7'/><path d='M18.5 2.5a2.12 2.12 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z'/>"; break;
            case "entrar":   p = "<path d='M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4'/><polyline points='10 17 15 12 10 7'/><line x1='15' y1='12' x2='3' y2='12'/>"; break;
            case "sair":     p = "<path d='M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4'/><polyline points='16 17 21 12 16 7'/><line x1='21' y1='12' x2='9' y2='12'/>"; break;
            case "menu":     p = "<line x1='3' y1='12' x2='21' y2='12'/><line x1='3' y1='6' x2='21' y2='6'/><line x1='3' y1='18' x2='21' y2='18'/>"; break;
            default:         p = "<circle cx='12' cy='12' r='3'/>";
        }
        return "<svg class='ico' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' "
             + "stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'>" + p + "</svg>";
    }

    /* Evita que texto digitado pelo usuário quebre o HTML. */
    private String escapar(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
%>
<%
    String ctx = request.getContextPath();
    String pg = request.getServletPath();
    if (pg == null) pg = "";

    Usuario logado = (Usuario) session.getAttribute("usuarioLogado");
    boolean entrou = (logado != null);

    boolean aInicio    = pg.equals("/index.jsp");
    boolean aSobre     = pg.equals("/home.jsp");
    boolean aContatos  = pg.equals("/contatos.jsp");
    boolean aNoticias  = pg.equals("/postagens.jsp");
    boolean aProjetos  = pg.equals("/listaProjeto.jsp") || pg.equals("/cadastroProjeto.jsp") || pg.equals("/editarProjeto.jsp");
    boolean aMinhas    = pg.equals("/minhasPostagens.jsp") || pg.equals("/novaPostagem.jsp") || pg.equals("/editarPostagem.jsp");
    boolean aLogin     = pg.equals("/login.jsp") || pg.equals("/cadastroUsuario.jsp");
%>
<!doctype html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <meta name="theme-color" content="#17141a">
        <title>Portfólio · Projetos, notícias e artigos</title>
        <link rel="shortcut icon" href="<%= ctx %>/assets/img/cursos.png" type="image/png">
        <link href="<%= ctx %>/assets/css/bootstrap.min.css" rel="stylesheet" type="text/css">
        <link href="<%= ctx %>/assets/css/estilos.css" rel="stylesheet" type="text/css">
        <script src="<%= ctx %>/assets/js/jquery-3.7.1.min.js" type="text/javascript"></script>
        <script src="<%= ctx %>/assets/js/bootstrap.bundle.min.js" type="text/javascript"></script>
    </head>
    <body>
        <div class="app">

            <!-- ============ MENU LATERAL (vira menu deslizante no celular) ============ -->
            <aside class="sidebar offcanvas-lg offcanvas-start" tabindex="-1" id="menuLateral" aria-label="Menu principal">

                <div class="sidebar-topo">
                    <a class="marca" href="<%= ctx %>/index">
                        <img class="marca-logo" src="<%= ctx %>/assets/img/cursos.png" alt="Logotipo do portfólio">
                        <span class="marca-texto">
                            <strong>Portfólio</strong>
                            <small>IFC · Videira</small>
                        </span>
                    </a>
                    <button type="button" class="btn-close btn-close-white d-lg-none"
                            data-bs-dismiss="offcanvas" data-bs-target="#menuLateral" aria-label="Fechar menu"></button>
                </div>

                <nav>
                    <p class="menu-titulo">Navegação</p>
                    <ul class="menu-lista">
                        <% if (!entrou) { %>
                            <li><a class="menu-link<%= aInicio ? " ativo" : "" %>" href="<%= ctx %>/index"><%= ico("inicio") %>Início</a></li>
                            <li><a class="menu-link<%= aSobre ? " ativo" : "" %>" href="<%= ctx %>/home"><%= ico("sobre") %>Sobre mim</a></li>
                            <li><a class="menu-link<%= aContatos ? " ativo" : "" %>" href="<%= ctx %>/contatos"><%= ico("contato") %>Contatos</a></li>
                        <% } %>
                        <li><a class="menu-link<%= aNoticias ? " ativo" : "" %>" href="<%= ctx %>/postagens"><%= ico("noticias") %>Notícias e artigos</a></li>
                    </ul>

                    <% if (entrou) { %>
                        <p class="menu-titulo">Projetos</p>
                        <ul class="menu-lista">
                            <li><a class="menu-link<%= pg.equals("/cadastroProjeto.jsp") ? " ativo" : "" %>" href="<%= ctx %>/cadastroProjeto"><%= ico("novo") %>Inserir projetos</a></li>
                            <li><a class="menu-link<%= (pg.equals("/listaProjeto.jsp") || pg.equals("/editarProjeto.jsp")) ? " ativo" : "" %>" href="<%= ctx %>/listaProjeto"><%= ico("lista") %>Listar projetos</a></li>
                        </ul>

                        <p class="menu-titulo">Minha área</p>
                        <ul class="menu-lista">
                            <li><a class="menu-link<%= aMinhas ? " ativo" : "" %>" href="<%= ctx %>/minhasPostagens"><%= ico("editar") %>Minhas postagens</a></li>
                            <li><a class="menu-link sair" href="<%= ctx %>/logout"><%= ico("sair") %>Sair</a></li>
                        </ul>
                    <% } else { %>
                        <p class="menu-titulo">Conta</p>
                        <ul class="menu-lista">
                            <li><a class="menu-link<%= aLogin ? " ativo" : "" %>" href="<%= ctx %>/login"><%= ico("entrar") %>Iniciar sessão</a></li>
                        </ul>
                    <% } %>
                </nav>

                <div class="sidebar-rodape">
                    <% if (entrou) { %>
                        <div class="usuario-chip">
                            <span class="avatar"><%= escapar(logado.getNome() != null && !logado.getNome().isEmpty() ? logado.getNome().substring(0, 1) : "?") %></span>
                            <div>
                                <strong><%= escapar(logado.getNome()) %></strong>
                                <small>Sessão iniciada</small>
                            </div>
                        </div>
                    <% } else { %>
                        <div class="usuario-chip">
                            <span class="avatar">?</span>
                            <div>
                                <strong>Visitante</strong>
                                <small>Entre para publicar</small>
                            </div>
                        </div>
                    <% } %>
                </div>
            </aside>

            <div class="coluna">

                <!-- ============ BARRA SUPERIOR (só aparece no celular) ============ -->
                <header class="topbar d-lg-none">
                    <button type="button" class="btn-menu" data-bs-toggle="offcanvas" data-bs-target="#menuLateral"
                            aria-controls="menuLateral" aria-label="Abrir menu"><%= ico("menu") %></button>
                    <a class="marca" href="<%= ctx %>/index">
                        <img class="marca-logo" src="<%= ctx %>/assets/img/cursos.png" alt="">
                        <span class="marca-texto"><strong>Portfólio</strong></span>
                    </a>
                </header>

                <main class="conteudo">
