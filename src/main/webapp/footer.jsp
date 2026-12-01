<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" trimDirectiveWhitespaces="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="logado" value="${not empty sessionScope.usuarioLogado}" />
</main>

<footer class="site-footer">
    <div class="shell">
        <div class="footer-grid">
            <div class="footer-brand">
                <a class="brand" href="${ctx}/index" aria-label="Postagens e Notícias, página inicial">
                    <img class="brand__mark" src="${ctx}/assets/img/marca.svg" width="34" height="34" alt="">
                    <span class="brand__name"><strong>Postagens</strong> <span>e Notícias</span></span>
                </a>
                <p>Notícias, artigos e projetos da comunidade, reunidos em um só lugar.</p>
            </div>

            <nav aria-labelledby="footer-plataforma">
                <h2 class="footer-title" id="footer-plataforma">Plataforma</h2>
                <ul class="footer-links">
                    <li><a href="${ctx}/index">Início</a></li>
                    <li><a href="${ctx}/home">Home</a></li>
                    <li><a href="${ctx}/postagens">Notícias e artigos</a></li>
                    <li><a href="${ctx}/contatos">Contatos</a></li>
                </ul>
            </nav>

            <nav aria-labelledby="footer-conta">
                <h2 class="footer-title" id="footer-conta">Sua conta</h2>
                <ul class="footer-links">
                    <c:choose>
                        <c:when test="${logado}">
                            <li><a href="${ctx}/minhasPostagens">Minhas postagens</a></li>
                            <li><a href="${ctx}/novaPostagem">Nova postagem</a></li>
                            <li><a href="${ctx}/listaProjeto">Projetos</a></li>
                            <li><a href="${ctx}/logout">Sair</a></li>
                        </c:when>
                        <c:otherwise>
                            <li><a href="${ctx}/login">Entrar</a></li>
                            <li><a href="${ctx}/cadastroUsuario">Criar conta</a></li>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </nav>
        </div>

        <div class="footer-bottom">
            <p>Site criado por Pedro Henrique Balena para a disciplina Programação I do Ensino Médio Integrado - Informática do Instituto Federal Catarinense - Campus Videira.</p>
            <p>Todos os direitos reservados &copy; <%= java.time.Year.now() %></p>
        </div>
    </div>
</footer>
</body>
</html>
