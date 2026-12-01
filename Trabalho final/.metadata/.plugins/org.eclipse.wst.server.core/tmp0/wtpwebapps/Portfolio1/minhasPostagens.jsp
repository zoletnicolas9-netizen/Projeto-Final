<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.Postagem" %>

<jsp:include page="header.jsp" />

<div class="pagina-topo topo-acoes">
    <div>
        <span class="etiqueta">Minha área</span>
        <h1>Minhas postagens</h1>
        <p>Edite ou exclua o que você já publicou.</p>
    </div>
    <a class="btn btn-primary" href="novaPostagem">+ Nova postagem</a>
</div>

<% if (session.getAttribute("successMessage") != null) { %>
    <div class="alert alert-success"><%= session.getAttribute("successMessage") %></div>
    <% session.removeAttribute("successMessage"); %>
<% } %>

<% List<Postagem> postagens = (List<Postagem>) request.getAttribute("postagens"); %>

<% if (postagens == null || postagens.isEmpty()) { %>

    <div class="vazio">
        <strong>Você ainda não possui postagens</strong>
        Que tal escrever a primeira agora?
    </div>

<% } else { %>

    <div class="tabela-caixa">
        <table class="tabela">
            <thead>
                <tr>
                    <th>Título</th>
                    <th>Data</th>
                    <th>Status</th>
                    <th style="text-align:right;">Ações</th>
                </tr>
            </thead>
            <tbody>
            <% for (Postagem postagem : postagens) { %>
                <tr>
                    <td data-label="Título"><strong><c:out value="<%= postagem.getTitulo() %>"/></strong></td>
                    <td data-label="Data"><%= new SimpleDateFormat("dd/MM/yyyy HH:mm").format(postagem.getDataPublicacao()) %></td>
                    <td data-label="Status"><span class="selo"><c:out value="<%= postagem.getStatus() %>"/></span></td>
                    <td class="acoes">
                        <a class="btn btn-sm btn-primary" href="editarPostagem?id=<%= postagem.getId() %>">Editar</a>
                        <form id="formExcluirPostagem<%= postagem.getId() %>" action="excluirPostagem" method="post">
                            <input type="hidden" name="id" value="<%= postagem.getId() %>">
                            <button class="btn btn-sm btn-danger" type="button"
                                    onclick="confirmDeletePostagem(<%= postagem.getId() %>)">Excluir</button>
                        </form>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>

<% } %>

<!-- Janela de confirmação de exclusão -->
<div class="modal fade" id="confirmDeletePostagemModal" tabindex="-1" aria-labelledby="confirmDeletePostagemModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="confirmDeletePostagemModalLabel">Confirmar exclusão</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Fechar"></button>
            </div>
            <div class="modal-body">
                Tem certeza de que deseja excluir esta postagem? Essa ação não pode ser desfeita.
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                <button type="button" class="btn btn-danger" id="confirmDeletePostagemButton">Excluir</button>
            </div>
        </div>
    </div>
</div>

<script src="assets/js/confirmacao.js"></script>
<jsp:include page="footer.jsp" />
