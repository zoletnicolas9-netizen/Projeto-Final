<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp" />

<div class="auth">

    <section class="auth-lado">
        <span class="etiqueta" style="background:rgba(255,255,255,.16);color:#fff;">Área restrita</span>
        <h2>Bem-vindo de volta</h2>
        <p>Entre para gerenciar o que é seu.</p>
        <ul>
            <li>Publique notícias e artigos</li>
            <li>Cadastre e edite seus projetos</li>
            <li>Exclua o que não quiser mais</li>
        </ul>
    </section>

    <section class="auth-form">
        <h1>Entrar</h1>
        <p class="sub">Use o e-mail e a senha cadastrados.</p>

        <% if (session.getAttribute("successMessage") != null) { %>
            <div class="alert alert-success"><%= session.getAttribute("successMessage") %></div>
            <% session.removeAttribute("successMessage"); %>
        <% } %>

        <% if (request.getAttribute("erro") != null) { %>
            <div class="alert alert-danger"><%= request.getAttribute("erro") %></div>
        <% } %>

        <form action="login" method="post">
            <div class="mb-3">
                <label class="form-label" for="email">E-mail</label>
                <input class="form-control" type="email" id="email" name="email"
                       placeholder="voce@exemplo.com" autocomplete="email" required>
            </div>
            <div class="mb-4">
                <label class="form-label" for="senha">Senha</label>
                <input class="form-control" type="password" id="senha" name="senha"
                       placeholder="Sua senha" autocomplete="current-password" required>
            </div>
            <button class="btn btn-primary" type="submit">Entrar</button>
        </form>

        <p class="auth-troca">Ainda não tem conta? <a href="cadastroUsuario">Criar usuário</a></p>
    </section>

</div>

<jsp:include page="footer.jsp" />
