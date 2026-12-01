<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.Postagem" %>

<jsp:include page="header.jsp" />

<div class="pagina-topo">
    <span class="etiqueta">Comunidade</span>
    <h1>Notícias e artigos</h1>
    <p>Publicações escritas por quem faz parte do site.</p>
</div>

<% List<Postagem> postagens = (List<Postagem>) request.getAttribute("postagens"); %>

<% if (postagens == null || postagens.isEmpty()) { %>

    <div class="vazio">
        <strong>Ainda não existem publicações</strong>
        Assim que alguém publicar, o texto aparecerá aqui.
    </div>

<% } else { %>

    <div class="feed">
    <% for (Postagem postagem : postagens) {
           String autor = postagem.getAutorNome() == null ? "?" : postagem.getAutorNome();
           String inicial = autor.isEmpty() ? "?" : autor.substring(0, 1);
    %>
        <article class="artigo">
            <% if (postagem.getImagem() != null) { %>
                <img class="artigo-img" src="<c:out value='<%= postagem.getImagem() %>'/>" alt="Imagem da postagem">
            <% } %>

            <div class="artigo-corpo">
                <h2><c:out value="<%= postagem.getTitulo() %>"/></h2>
                <p class="artigo-texto"><c:out value="<%= postagem.getConteudo() %>"/></p>

                <div class="autor">
                    <span class="avatar"><c:out value="<%= inicial %>"/></span>
                    <div>
                        <strong><c:out value="<%= autor %>"/></strong>
                        <small>Publicado em <%= new SimpleDateFormat("dd/MM/yyyy 'às' HH:mm").format(postagem.getDataPublicacao()) %></small>
                    </div>
                </div>
            </div>
        </article>
    <% } %>
    </div>

<% } %>

<jsp:include page="footer.jsp" />
