<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp"/>

<div class="pagina-topo">
    <span class="etiqueta">Sobre mim</span>
    <h1>Prazer em conhecer você</h1>
    <p>Quem está por trás dos projetos e das publicações deste site.</p>
</div>

<div class="perfil">

    <aside class="cartao perfil-cartao">
        <div class="perfil-foto" aria-hidden="true">SN</div>
        <h2>SEU NOME COMPLETO</h2>
        <span class="cargo">Estudante de Informática</span>
        <ul class="dados">
            <li><span>Curso</span><strong>Informática Integrado</strong></li>
            <li><span>Instituição</span><strong>IFC – Videira</strong></li>
            <li><span>Cidade</span><strong>Videira, SC</strong></li>
            <li><span>Disciplina</span><strong>Programação I</strong></li>
        </ul>
    </aside>

    <div>
        <section class="cartao texto-leitura">
            <h2>Minha história</h2>
            <p>
                Olá! Sou estudante do Ensino Médio Integrado em Informática no Instituto Federal Catarinense,
                Campus Videira. Este site é o meu trabalho final da disciplina de Programação I e reúne o que
                aprendi sobre desenvolvimento web com Java.
            </p>
            <p>
                Gosto de transformar problemas do dia a dia em pequenos sistemas: cadastros, listas e páginas
                que conversam com um banco de dados. Cada projeto registrado aqui conta um pouco dessa jornada.
            </p>
            <p>
                Troque este texto por uma apresentação sua: seus gostos, o que pretende fazer depois do curso
                e o que mais te motiva na área de tecnologia.
            </p>
        </section>

        <section class="cartao secao">
            <h2>O que eu estudo e uso</h2>
            <ul class="chips">
                <li class="chip">Java</li>
                <li class="chip">JSP e Servlets</li>
                <li class="chip">Padrão MVC</li>
                <li class="chip">MySQL / MariaDB</li>
                <li class="chip">HTML5</li>
                <li class="chip">CSS3</li>
                <li class="chip">Bootstrap 5</li>
                <li class="chip">Git e GitHub</li>
            </ul>
        </section>

        <section class="cartao secao">
            <h2>Minha trajetória</h2>
            <ul class="linha-tempo">
                <li>
                    <span class="quando">Primeiros passos</span>
                    <strong>Lógica e algoritmos</strong>
                    <p>Aprendi a pensar em passos, decisões e repetições antes de escrever a primeira linha de código.</p>
                </li>
                <li>
                    <span class="quando">Dados</span>
                    <strong>Banco de dados e SQL</strong>
                    <p>Descobri como guardar, consultar e relacionar informações de forma organizada.</p>
                </li>
                <li>
                    <span class="quando">Programação I</span>
                    <strong>Java para a web</strong>
                    <p>Servlets, JSP e o padrão MVC para criar aplicações completas, do cadastro à tela final.</p>
                </li>
                <li>
                    <span class="quando">Hoje</span>
                    <strong>Este portfólio</strong>
                    <p>Um lugar para mostrar projetos, publicar ideias e continuar aprendendo.</p>
                </li>
            </ul>
        </section>
    </div>
</div>

<jsp:include page="footer.jsp"/>
