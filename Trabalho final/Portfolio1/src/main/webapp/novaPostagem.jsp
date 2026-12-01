<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp" />

<div class="pagina-topo">
    <span class="etiqueta">Minha área</span>
    <h1>Nova postagem</h1>
    <p>Escreva um título, o texto e, se quiser, adicione uma imagem de capa.</p>
</div>

<form class="form-cartao" action="novaPostagem" method="post" enctype="multipart/form-data">

    <div class="mb-3">
        <label class="form-label" for="titulo">Título</label>
        <input class="form-control" type="text" id="titulo" name="titulo"
               placeholder="Um título que chame a atenção" maxlength="180" required>
        <div class="form-ajuda">Até 180 caracteres.</div>
    </div>

    <div class="mb-3">
        <label class="form-label" for="conteudo">Conteúdo</label>
        <textarea class="form-control" id="conteudo" name="conteudo" rows="10"
                  placeholder="Escreva aqui o seu texto..." required></textarea>
    </div>

    <div class="mb-3">
        <label class="form-label" for="imagem">Imagem de capa (opcional)</label>
        <input class="form-control" type="file" id="imagem" name="imagem" accept=".jpg,.jpeg,.png,.gif">
        <div class="form-ajuda">Formatos aceitos: JPG, PNG ou GIF, com até 5 MB.</div>
    </div>

    <div class="form-acoes">
        <button class="btn btn-primary" type="submit">Publicar</button>
        <a class="btn btn-secondary" href="minhasPostagens">Cancelar</a>
    </div>
</form>

<jsp:include page="footer.jsp" />
