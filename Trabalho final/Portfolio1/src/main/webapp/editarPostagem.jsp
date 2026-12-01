<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="model.Postagem" %>

<% Postagem postagem = (Postagem) request.getAttribute("postagem"); %>

<jsp:include page="header.jsp" />

<div class="pagina-topo">
    <span class="etiqueta">Minha área</span>
    <h1>Editar postagem</h1>
    <p>Altere o que precisar e salve. Se não escolher uma nova imagem, a atual é mantida.</p>
</div>

<form class="form-cartao" action="editarPostagem" method="post" enctype="multipart/form-data">

    <input type="hidden" name="id" value="<%= postagem.getId() %>">

    <div class="mb-3">
        <label class="form-label" for="titulo">Título</label>
        <input class="form-control" type="text" id="titulo" name="titulo" maxlength="180"
               value="<c:out value='<%= postagem.getTitulo() %>'/>" required>
    </div>

    <div class="mb-3">
        <label class="form-label" for="conteudo">Conteúdo</label>
        <textarea class="form-control" id="conteudo" name="conteudo" rows="10" required><c:out value="<%= postagem.getConteudo() %>"/></textarea>
    </div>

    <div class="mb-3">
        <label class="form-label" for="imagem">Trocar imagem</label>
        <% if (postagem.getImagem() != null) { %>
            <div class="mb-2">
                <img class="img-previa" src="<c:out value='<%= postagem.getImagem() %>'/>" alt="Imagem atual da postagem">
                <div class="form-ajuda">Imagem atual</div>
            </div>
        <% } %>
        <input class="form-control" type="file" id="imagem" name="imagem" accept=".jpg,.jpeg,.png,.gif">
        <div class="form-ajuda">Formatos aceitos: JPG, PNG ou GIF, com até 5 MB.</div>
    </div>

    <div class="form-acoes">
        <button class="btn btn-primary" type="submit">Salvar alterações</button>
        <a class="btn btn-secondary" href="minhasPostagens">Cancelar</a>
    </div>
</form>

<jsp:include page="footer.jsp" />
