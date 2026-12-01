<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<div class="auth">

    <section class="auth-lado">
        <span class="etiqueta" style="background:rgba(255,255,255,.16);color:#fff;">Novo por aqui?</span>
        <h2>Crie a sua conta</h2>
        <p>É rápido e gratuito.</p>
        <ul>
            <li>Escreva e publique postagens</li>
            <li>Adicione imagem de capa</li>
            <li>Tenha uma área só sua</li>
        </ul>
    </section>

    <section class="auth-form">
        <h1>Criar usuário</h1>
        <p class="sub">Preencha os dados abaixo para se cadastrar.</p>

        <c:if test="${not empty erro}">
            <div class="alert alert-danger">
                <c:out value="${erro}" />
            </div>
        </c:if>

        <form action="cadastroUsuario" method="post">
            <div class="mb-3">
                <label class="form-label" for="nome">Nome</label>
                <input class="form-control" type="text" id="nome" name="nome"
                       placeholder="Como você quer ser chamado" maxlength="100" autocomplete="name" required>
            </div>

            <div class="mb-3">
                <label class="form-label" for="email">E-mail</label>
                <input class="form-control" type="email" id="email" name="email"
                       placeholder="voce@exemplo.com" maxlength="150" autocomplete="email" required>
            </div>

            <div class="mb-4">
                <label class="form-label" for="senha">Senha</label>
                <input class="form-control" type="password" id="senha" name="senha"
                       placeholder="Mínimo de 6 caracteres" minlength="6" autocomplete="new-password" required>
                <div class="form-ajuda">Use pelo menos 6 caracteres.</div>
            </div>

            <button class="btn btn-primary" type="submit">Cadastrar</button>
        </form>

        <p class="auth-troca">Já tem conta? <a href="login">Voltar para o login</a></p>
    </section>

</div>

<jsp:include page="footer.jsp" />
