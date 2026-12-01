<%@ page pageEncoding="UTF-8" %>
<% Object usuarioIndex = session.getAttribute("usuarioLogado"); %>

<section class="hero">
    <span class="etiqueta">Programação I · Ensino Médio Integrado</span>
    <h1>Meus projetos e ideias, em um só lugar.</h1>
    <p class="lead">
        Este site reúne o meu portfólio de projetos de informática e uma área de notícias e artigos.
        Qualquer pessoa pode ler as publicações; quem cria uma conta também pode escrever e gerenciar as suas.
    </p>
    <div class="hero-botoes">
        <a class="btn btn-ouro btn-lg" href="${pageContext.request.contextPath}/postagens">Ler notícias e artigos</a>
        <a class="btn btn-contorno btn-lg" href="${pageContext.request.contextPath}/home">Conhecer o autor</a>
    </div>
</section>

<section class="secao">
    <h2>O que você encontra por aqui</h2>
    <div class="grade">
        <article class="cartao">
            <span class="destaque-icone">&lt;/&gt;</span>
            <h3>Projetos</h3>
            <p>
                Cada trabalho desenvolvido é cadastrado com descrição, tecnologias usadas, link e data.
                Quem está logado pode inserir, editar e remover projetos.
            </p>
        </article>
        <article class="cartao">
            <span class="destaque-icone">Aa</span>
            <h3>Notícias e artigos</h3>
            <p>
                Textos escritos pela comunidade, com imagem de capa opcional, nome do autor e data de publicação.
                A leitura é aberta a todos.
            </p>
        </article>
        <article class="cartao">
            <span class="destaque-icone">ID</span>
            <h3>Área do usuário</h3>
            <p>
                Com uma conta você acessa a sua área pessoal, publica novas postagens e controla
                tudo o que já escreveu.
            </p>
        </article>
    </div>
</section>

<section class="secao">
    <h2>Como funciona</h2>
    <ol class="passos">
        <li>
            <strong>Explore</strong>
            Leia as notícias e artigos publicados. Não é preciso ter conta para isso.
        </li>
        <li>
            <strong>Crie a sua conta</strong>
            Informe nome, e-mail e uma senha com pelo menos 6 caracteres. Leva menos de um minuto.
        </li>
        <li>
            <strong>Publique e gerencie</strong>
            Depois de entrar, cadastre projetos e escreva postagens. Você pode editar ou excluir tudo o que criou.
        </li>
    </ol>
</section>

<section class="secao">
    <div class="faixa-cta">
        <% if (usuarioIndex == null) { %>
            <div>
                <h2>Quer participar?</h2>
                <p>Crie a sua conta e comece a publicar hoje mesmo.</p>
            </div>
            <div class="hero-botoes">
                <a class="btn btn-ouro" href="${pageContext.request.contextPath}/cadastroUsuario">Criar conta</a>
                <a class="btn btn-contorno" href="${pageContext.request.contextPath}/login">Entrar</a>
            </div>
        <% } else { %>
            <div>
                <h2>Que bom ter você de volta!</h2>
                <p>Continue de onde parou: escreva uma nova postagem ou revise as suas publicações.</p>
            </div>
            <div class="hero-botoes">
                <a class="btn btn-ouro" href="${pageContext.request.contextPath}/novaPostagem">Nova postagem</a>
                <a class="btn btn-contorno" href="${pageContext.request.contextPath}/minhasPostagens">Minhas postagens</a>
            </div>
        <% } %>
    </div>
</section>
