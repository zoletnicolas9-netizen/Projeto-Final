<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp"/>

<div class="pagina-topo">
    <span class="etiqueta">Contatos</span>
    <h1>Vamos conversar?</h1>
    <p>Escolha o canal que for mais confortável para você.</p>
</div>

<div class="grade">
    <article class="cartao contato-cartao">
        <span class="destaque-icone">@</span>
        <div>
            <h3>E-mail</h3>
            <p><a href="mailto:seu.email@exemplo.com">seu.email@exemplo.com</a></p>
        </div>
    </article>

    <article class="cartao contato-cartao">
        <span class="destaque-icone">GH</span>
        <div>
            <h3>GitHub</h3>
            <p><a href="https://github.com/seu-usuario" target="_blank" rel="noopener">github.com/seu-usuario</a></p>
        </div>
    </article>

    <article class="cartao contato-cartao">
        <span class="destaque-icone">in</span>
        <div>
            <h3>LinkedIn</h3>
            <p><a href="https://www.linkedin.com/in/seu-perfil" target="_blank" rel="noopener">linkedin.com/in/seu-perfil</a></p>
        </div>
    </article>

    <article class="cartao contato-cartao">
        <span class="destaque-icone">IF</span>
        <div>
            <h3>Instituição</h3>
            <p>Instituto Federal Catarinense<br>Campus Videira – Videira, SC</p>
        </div>
    </article>
</div>

<section class="secao">
    <div class="faixa-cta">
        <div>
            <h2>Encontrou um erro ou tem uma sugestão?</h2>
            <p>Escreva com o assunto “Portfólio” e eu respondo assim que possível.</p>
        </div>
        <a class="btn btn-ouro" href="mailto:seu.email@exemplo.com?subject=Portf%C3%B3lio">Enviar e-mail</a>
    </div>
</section>

<jsp:include page="footer.jsp"/>
