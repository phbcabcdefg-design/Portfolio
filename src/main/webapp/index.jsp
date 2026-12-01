<%@ page import="java.util.Collections" %>
<%@ page import="java.util.List" %>
<%@ page import="dao.PostagemDAO" %>
<%@ page import="model.Postagem" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="ui" tagdir="/WEB-INF/tags" %>
<%
    /*
     * A página inicial é servida direto pelo urlrewrite/welcome-file (não passa por servlet),
     * então as publicações são consultadas aqui. Qualquer falha de banco vira um estado de erro
     * na tela em vez de derrubar a página inteira.
     */
    List<Postagem> publicadas = Collections.emptyList();
    boolean falhaCarregamento = false;
    try {
        publicadas = new PostagemDAO().listarPublicadas();
    } catch (Exception e) {
        falhaCarregamento = true;
        application.log("Não foi possível carregar as publicações da página inicial.", e);
    }
    pageContext.setAttribute("publicadas", publicadas);
    pageContext.setAttribute("falhaCarregamento", falhaCarregamento);
%>
<c:set var="total" value="${fn:length(publicadas)}" />
<c:set var="heroTotal" value="${total > 3 ? 3 : total}" />

<%-- ======================= HERO ======================= --%>
<section class="hero" data-hero aria-roledescription="carousel" aria-label="Publicações em destaque">
    <h1 class="visually-hidden">Postagens e Notícias</h1>

    <c:choose>
        <c:when test="${heroTotal > 0}">
            <c:forEach items="${publicadas}" var="p" begin="0" end="2" varStatus="st">
                <article class="hero__slide art art-${(p.id mod 5) + 1}${not empty p.imagem ? ' has-image' : ''}${st.first ? ' is-active' : ''}"
                         id="destaque-${p.id}" role="group" aria-roledescription="slide" aria-label="${st.count} de ${heroTotal}">
                    <c:if test="${not empty p.imagem}">
                        <div class="hero__media" aria-hidden="true">
                            <img class="hero__backdrop" src="<c:out value='${ctx}/${p.imagem}'/>" alt="" decoding="async"${st.first ? ' fetchpriority="high"' : ' loading="lazy"'}>
                        </div>
                    </c:if>
                    <div class="hero__scrim"></div>

                    <div class="shell hero__layout">
                        <div class="hero__content">
                            <div class="hero__badges">
                                <span class="tag tag--accent">${st.first ? 'Mais recente' : 'Recente'}</span>
                            </div>
                            <h2 class="hero__title"><c:out value="${p.titulo}" /></h2>
                            <p class="hero__excerpt"><c:out value="${fn:substring(p.conteudo, 0, 220)}" /><c:if test="${fn:length(p.conteudo) > 220}">…</c:if></p>
                            <div class="hero__meta">
                                <span><span class="avatar avatar--sm" aria-hidden="true"><c:out value="${fn:toUpperCase(fn:substring(p.autorNome, 0, 1))}" /></span><c:out value="${p.autorNome}" /></span>
                                <span><svg class="icon" aria-hidden="true"><use href="#i-calendar"/></svg><fmt:formatDate value="${p.dataPublicacao}" pattern="dd/MM/yyyy" /></span>
                            </div>
                            <div class="hero__actions">
                                <a class="btn btn-primary btn-lg" href="${ctx}/postagens#post-${p.id}">Ler publicação</a>
                                <a class="btn btn-secondary btn-lg" href="${ctx}/postagens">Ver todas as publicações</a>
                            </div>
                        </div>

                        <c:choose>
                            <c:when test="${not empty p.imagem}">
                                <figure class="hero__poster">
                                    <img src="<c:out value='${ctx}/${p.imagem}'/>" alt="Imagem de capa: <c:out value='${p.titulo}'/>" decoding="async"${st.first ? '' : ' loading="lazy"'}>
                                </figure>
                            </c:when>
                            <c:otherwise>
                                <span class="hero__glyph" aria-hidden="true"><c:out value="${fn:toUpperCase(fn:substring(p.titulo, 0, 1))}" /></span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </article>
            </c:forEach>
        </c:when>

        <c:otherwise>
            <article class="hero__slide art art-1 is-active">
                <div class="shell hero__layout">
                    <div class="hero__content">
                        <div class="hero__badges"><span class="tag tag--accent">Comunidade</span></div>
                        <h2 class="hero__title">Notícias e artigos da comunidade</h2>
                        <p class="hero__excerpt">Leia o que está sendo publicado, compartilhe suas ideias e mantenha seus projetos organizados em um só lugar.</p>
                        <div class="hero__actions">
                            <a class="btn btn-primary btn-lg" href="${ctx}/postagens">Explorar publicações</a>
                            <c:choose>
                                <c:when test="${logado}"><a class="btn btn-secondary btn-lg" href="${ctx}/novaPostagem">Nova postagem</a></c:when>
                                <c:otherwise><a class="btn btn-secondary btn-lg" href="${ctx}/cadastroUsuario">Criar conta</a></c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                    <span class="hero__glyph" aria-hidden="true">P</span>
                </div>
            </article>
        </c:otherwise>
    </c:choose>

    <c:if test="${heroTotal > 1}">
        <div class="shell hero__controls">
            <div class="hero__pager" role="group" aria-label="Escolher publicação em destaque">
                <c:forEach items="${publicadas}" var="p" begin="0" end="2" varStatus="st">
                    <button type="button" class="hero__seg${st.first ? ' is-active' : ''}" data-hero-go="${st.index}"
                            aria-label="Ir para a publicação ${st.count}: <c:out value='${p.titulo}'/>" aria-current="${st.first}"><span class="hero__seg-bar"></span></button>
                </c:forEach>
            </div>
            <div class="hero__tools">
                <span class="hero__count" aria-hidden="true"><b data-hero-current>01</b> / 0${heroTotal}</span>
                <button type="button" class="icon-btn" data-hero-prev aria-label="Publicação anterior"><svg class="icon"><use href="#i-chevron-left"/></svg></button>
                <button type="button" class="icon-btn hero__toggle" data-hero-toggle aria-pressed="false" aria-label="Pausar rotação automática">
                    <svg class="icon icon--pause"><use href="#i-pause"/></svg><svg class="icon icon--play"><use href="#i-play"/></svg>
                </button>
                <button type="button" class="icon-btn" data-hero-next aria-label="Próxima publicação"><svg class="icon"><use href="#i-chevron-right"/></svg></button>
            </div>
            <p class="visually-hidden" aria-live="polite" data-hero-live></p>
        </div>
    </c:if>
</section>

<%-- ======================= FALHA AO CARREGAR ======================= --%>
<c:if test="${falhaCarregamento}">
    <section class="section section--tight">
        <div class="shell">
            <div class="state state--danger" role="alert">
                <span class="state__icon"><svg class="icon"><use href="#i-alert"/></svg></span>
                <h2 class="state__title">Não foi possível carregar as publicações</h2>
                <p class="state__text">Houve um problema ao consultar os dados. Tente novamente em alguns instantes.</p>
                <div class="state__actions"><a class="btn btn-secondary" href="${ctx}/index">Tentar novamente</a></div>
            </div>
        </div>
    </section>
</c:if>

<%-- ======================= MAIS RECENTES ======================= --%>
<c:if test="${total > 3}">
    <section class="section" aria-labelledby="titulo-recentes">
        <div class="shell">
            <div class="section-head" data-reveal>
                <div>
                    <h2 id="titulo-recentes">Mais recentes</h2>
                    <p>As últimas publicações da comunidade, das mais novas para as mais antigas.</p>
                </div>
                <a class="btn btn-secondary" href="${ctx}/postagens">Ver todas as publicações</a>
            </div>

            <div class="feed${total > 4 ? '' : ' feed--solo'}">
                <c:forEach items="${publicadas}" var="p" begin="3" end="3">
                    <ui:postCard postagem="${p}" modo="link" variante="destaque" indice="0" />
                </c:forEach>
                <c:if test="${total > 4}">
                    <div class="feed__side">
                        <c:forEach items="${publicadas}" var="p" begin="4" end="6" varStatus="st">
                            <ui:postCard postagem="${p}" modo="link" variante="compacto" indice="${st.count}" />
                        </c:forEach>
                    </div>
                </c:if>
            </div>

            <c:if test="${total > 7}">
                <div class="grid-cards">
                    <c:forEach items="${publicadas}" var="p" begin="7" end="9" varStatus="st">
                        <ui:postCard postagem="${p}" modo="link" indice="${st.index - 7}" />
                    </c:forEach>
                </div>
            </c:if>
        </div>
    </section>
</c:if>

<%-- ======================= EXPLORAR ======================= --%>
<section class="section" aria-labelledby="titulo-explorar">
    <div class="shell">
        <div class="section-head" data-reveal>
            <div>
                <h2 id="titulo-explorar">Tudo em um só lugar</h2>
                <p>Leia, publique e organize seu trabalho sem trocar de ferramenta.</p>
            </div>
        </div>

        <div class="tiles">
            <a class="tile tile--feature art art-2" href="${ctx}/postagens" data-reveal>
                <span class="tile__icon"><svg class="icon" aria-hidden="true"><use href="#i-newspaper"/></svg></span>
                <span class="tile__body">
                    <h3 class="tile__title">Notícias e artigos</h3>
                    <span class="tile__text">Acompanhe as publicações da comunidade, com imagem de capa e leitura completa sem sair da página.</span>
                    <span class="tile__go">Explorar publicações <svg class="icon" aria-hidden="true"><use href="#i-arrow-up-right"/></svg></span>
                </span>
            </a>

            <a class="tile" href="${ctx}${logado ? '/novaPostagem' : '/login'}" data-reveal style="--i:1">
                <span class="tile__icon"><svg class="icon" aria-hidden="true"><use href="#i-pencil"/></svg></span>
                <span class="tile__body">
                    <h3 class="tile__title">Publique suas ideias</h3>
                    <span class="tile__text">Escreva uma postagem, anexe uma imagem e publique. Edite ou exclua quando quiser.</span>
                    <span class="tile__go">${logado ? 'Nova postagem' : 'Entrar para publicar'} <svg class="icon" aria-hidden="true"><use href="#i-arrow-up-right"/></svg></span>
                </span>
            </a>

            <a class="tile" href="${ctx}${logado ? '/listaProjeto' : '/login'}" data-reveal style="--i:2">
                <span class="tile__icon"><svg class="icon" aria-hidden="true"><use href="#i-layers"/></svg></span>
                <span class="tile__body">
                    <h3 class="tile__title">Organize seus projetos</h3>
                    <span class="tile__text">Registre título, descrição, link e tecnologias de cada projeto.</span>
                    <span class="tile__go">${logado ? 'Ver projetos' : 'Entrar para gerenciar'} <svg class="icon" aria-hidden="true"><use href="#i-arrow-up-right"/></svg></span>
                </span>
            </a>
        </div>
    </div>
</section>

<%-- ======================= CHAMADA FINAL ======================= --%>
<section class="section section--tight" aria-labelledby="titulo-cta">
    <div class="shell">
        <div class="cta-band art art-3" data-reveal>
            <div>
                <c:choose>
                    <c:when test="${logado}">
                        <h2 id="titulo-cta">Tem algo para compartilhar?</h2>
                        <p>Escreva sua próxima publicação ou revise as que você já fez.</p>
                    </c:when>
                    <c:otherwise>
                        <h2 id="titulo-cta">Faça parte da comunidade</h2>
                        <p>Crie sua conta para publicar notícias e artigos e gerenciar seus projetos.</p>
                    </c:otherwise>
                </c:choose>
            </div>
            <div class="cta-band__actions">
                <c:choose>
                    <c:when test="${logado}">
                        <a class="btn btn-primary btn-lg" href="${ctx}/novaPostagem">Nova postagem</a>
                        <a class="btn btn-secondary btn-lg" href="${ctx}/minhasPostagens">Minhas postagens</a>
                    </c:when>
                    <c:otherwise>
                        <a class="btn btn-primary btn-lg" href="${ctx}/cadastroUsuario">Criar conta</a>
                        <a class="btn btn-secondary btn-lg" href="${ctx}/login">Entrar</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</section>
