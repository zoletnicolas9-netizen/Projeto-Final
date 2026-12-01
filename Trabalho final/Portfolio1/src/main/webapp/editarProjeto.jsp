<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<div class="pagina-topo">
    <span class="etiqueta">Projetos</span>
    <h1>Edição de projetos</h1>
    <p>Atualize as informações e salve as alterações.</p>
</div>

<form class="form-cartao" action="editarProjeto" method="post">

    <input type="hidden" id="id" name="id" value="<c:out value='${id}'/>">

    <div class="mb-3">
        <label class="form-label" for="titulo">Título</label>
        <input type="text" class="form-control" id="titulo" name="titulo"
               maxlength="100" value="<c:out value='${titulo}'/>" required>
    </div>

    <div class="mb-3">
        <label class="form-label" for="descricao">Descrição</label>
        <textarea class="form-control" id="descricao" name="descricao" rows="4" required><c:out value="${descricao}"/></textarea>
    </div>

    <div class="row g-3 mb-3">
        <div class="col-md-6">
            <label class="form-label" for="link">Link</label>
            <input type="text" class="form-control" id="link" name="link"
                   maxlength="250" value="<c:out value='${link}'/>">
        </div>
        <div class="col-md-6">
            <label class="form-label" for="tecnologias">Tecnologias</label>
            <input type="text" class="form-control" id="tecnologias" name="tecnologias"
                   maxlength="250" value="<c:out value='${tecnologias}'/>">
        </div>
    </div>

    <div class="mb-3" style="max-width: 260px;">
        <label class="form-label" for="data">Data</label>
        <input type="text" class="form-control" id="data" name="data"
               placeholder="dd/mm/aaaa" maxlength="10" value="<c:out value='${data_criacao}'/>">
    </div>

    <div class="form-acoes">
        <button type="submit" class="btn btn-primary">Salvar alterações</button>
        <a class="btn btn-secondary" href="listaProjeto">Cancelar</a>
    </div>
</form>

<jsp:include page="footer.jsp" />
