<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp" />

<div class="pagina-topo">
    <span class="etiqueta">Projetos</span>
    <h1>Cadastro de projetos</h1>
    <p>Registre um novo trabalho no seu portfólio.</p>
</div>

<% if (session.getAttribute("successMessage") != null) { %>
    <div class="alert alert-success">
        <%= session.getAttribute("successMessage") %>
        <% session.removeAttribute("successMessage"); %>
    </div>
<% } %>

<% if (session.getAttribute("errorMessage") != null) { %>
    <div class="alert alert-danger">
        <%= session.getAttribute("errorMessage") %>
        <% session.removeAttribute("errorMessage"); %>
    </div>
<% } %>

<form class="form-cartao" action="cadastroProjeto" method="post">

    <div class="mb-3">
        <label class="form-label" for="titulo">Título</label>
        <input type="text" class="form-control" id="titulo" name="titulo"
               placeholder="Nome do projeto" maxlength="100" required>
    </div>

    <div class="mb-3">
        <label class="form-label" for="descricao">Descrição</label>
        <textarea class="form-control" id="descricao" name="descricao" rows="4"
                  placeholder="O que o projeto faz e qual problema resolve?" required></textarea>
    </div>

    <div class="row g-3 mb-3">
        <div class="col-md-6">
            <label class="form-label" for="link">Link</label>
            <input type="text" class="form-control" id="link" name="link"
                   placeholder="https://github.com/usuario/projeto" maxlength="250">
        </div>
        <div class="col-md-6">
            <label class="form-label" for="tecnologias">Tecnologias</label>
            <input type="text" class="form-control" id="tecnologias" name="tecnologias"
                   placeholder="Java, JSP, MySQL" maxlength="250">
        </div>
    </div>

    <div class="mb-3" style="max-width: 260px;">
        <label class="form-label" for="data">Data</label>
        <input type="text" class="form-control" id="data" name="data"
               placeholder="dd/mm/aaaa" maxlength="10">
    </div>

    <div class="form-acoes">
        <button type="submit" class="btn btn-primary">Cadastrar projeto</button>
        <a class="btn btn-secondary" href="listaProjeto">Ver lista</a>
    </div>
</form>

<jsp:include page="footer.jsp" />
