<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="java.util.List"%>
<%@ page import="model.Projeto"%>

<jsp:include page="header.jsp" />

<div class="pagina-topo topo-acoes">
    <div>
        <span class="etiqueta">Projetos</span>
        <h1>Projetos cadastrados</h1>
        <p>Gerencie os trabalhos que aparecem no seu portfólio.</p>
    </div>
    <a class="btn btn-primary" href="cadastroProjeto">+ Novo projeto</a>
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

<% List<?> listaprojt = (List<?>) request.getAttribute("listarProjeto"); %>

<% if (listaprojt == null || listaprojt.isEmpty()) { %>

    <div class="vazio">
        <strong>Nenhum projeto cadastrado</strong>
        Cadastre o primeiro para ele aparecer aqui.
    </div>

<% } else { %>

    <div class="tabela-caixa">
        <table class="tabela">
            <thead>
                <tr>
                    <th scope="col">Id</th>
                    <th scope="col">Projeto</th>
                    <th scope="col">Tecnologias</th>
                    <th scope="col">Data</th>
                    <th scope="col" style="text-align:right;">Ações</th>
                </tr>
            </thead>
            <tbody>
            <% for (int i = 0; i < listaprojt.size(); i++) {
                   Projeto projeto = (Projeto) listaprojt.get(i);
                   String link = projeto.getLink();
                   boolean linkValido = link != null && (link.startsWith("http://") || link.startsWith("https://"));
            %>
                <tr>
                    <td data-label="Id"><%= projeto.getId() %></td>
                    <td data-label="Projeto">
                        <div>
                            <strong><c:out value="<%= projeto.getTitulo() %>"/></strong>
                            <% if (linkValido) { %>
                                · <a href="<c:out value='<%= link %>'/>" target="_blank" rel="noopener">abrir</a>
                            <% } %>
                            <div class="texto-suave"><c:out value="<%= projeto.getDescricao() %>"/></div>
                        </div>
                    </td>
                    <td data-label="Tecnologias"><c:out value="<%= projeto.getTecnologias() %>"/></td>
                    <td data-label="Data"><c:out value="<%= projeto.getData_criacao() %>"/></td>
                    <td class="acoes">
                        <a class="btn btn-sm btn-primary" href="selecaoProjeto?id=<%= projeto.getId() %>">Editar</a>
                        <button type="button" class="btn btn-sm btn-danger"
                                onclick="confirmDelete(<%= projeto.getId() %>)">Excluir</button>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>

<% } %>

<!-- Janela de confirmação de exclusão -->
<div class="modal fade" id="confirmDeleteModal" tabindex="-1" aria-labelledby="confirmDeleteModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="confirmDeleteModalLabel">Confirmar exclusão</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Fechar"></button>
            </div>
            <div class="modal-body">
                Tem certeza de que deseja excluir este projeto? Essa ação não pode ser desfeita.
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                <button type="button" class="btn btn-danger" id="confirmDeleteButton">Excluir</button>
            </div>
        </div>
    </div>
</div>

<script src="assets/js/confirmacao.js"></script>
<jsp:include page="footer.jsp" />
