<%@ tag body-content="empty" pageEncoding="UTF-8" trimDirectiveWhitespaces="true" description="Card de publicação (variantes: padrao, destaque, compacto)" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ attribute name="postagem" required="true" type="model.Postagem" description="Publicação a exibir" %>
<%@ attribute name="modo" required="false" description="reader = abre o leitor na própria página; link = leva para /postagens#post-ID" %>
<%@ attribute name="variante" required="false" description="padrao | destaque | compacto" %>
<%@ attribute name="indice" required="false" type="java.lang.Integer" description="Posição na lista (escalona a animação de entrada)" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="p" value="${postagem}" />
<c:set var="v" value="${empty variante ? 'padrao' : variante}" />
<c:set var="arte" value="${(p.id mod 5) + 1}" />
<c:set var="limite" value="${v eq 'destaque' ? 220 : 160}" />
<article class="post-card post-card--${v}" id="post-${p.id}" data-reveal style="--i:${empty indice ? 0 : indice}">
    <div class="post-card__media media art art-${arte}">
        <c:if test="${not empty p.imagem}">
            <img src="<c:out value='${ctx}/${p.imagem}'/>" alt="" loading="lazy" decoding="async">
        </c:if>
        <span class="art__glyph" aria-hidden="true"><c:out value="${fn:toUpperCase(fn:substring(p.titulo, 0, 1))}" /></span>
        <span class="post-card__hint" aria-hidden="true">Ler publicação</span>
    </div>

    <div class="post-card__body">
        <p class="post-card__date">
            <svg class="icon" aria-hidden="true"><use href="#i-calendar"/></svg>
            <time datetime="<fmt:formatDate value='${p.dataPublicacao}' pattern='yyyy-MM-dd'/>"><fmt:formatDate value="${p.dataPublicacao}" pattern="dd/MM/yyyy" /></time>
        </p>

        <h3 class="post-card__title">
            <c:choose>
                <c:when test="${modo eq 'reader'}">
                    <button type="button" class="post-card__link" data-open-reader="reader-${p.id}"><c:out value="${p.titulo}" /></button>
                </c:when>
                <c:otherwise>
                    <a class="post-card__link" href="${ctx}/postagens#post-${p.id}"><c:out value="${p.titulo}" /></a>
                </c:otherwise>
            </c:choose>
        </h3>

        <p class="post-card__excerpt"><c:out value="${fn:substring(p.conteudo, 0, limite)}" /><c:if test="${fn:length(p.conteudo) > limite}">…</c:if></p>

        <div class="post-card__meta">
            <span class="avatar avatar--sm" aria-hidden="true"><c:out value="${fn:toUpperCase(fn:substring(p.autorNome, 0, 1))}" /></span>
            <span class="post-card__author"><c:out value="${p.autorNome}" /></span>
        </div>
    </div>

    <c:if test="${modo eq 'reader'}">
        <dialog class="reader" id="reader-${p.id}" aria-labelledby="reader-titulo-${p.id}">
            <button type="button" class="icon-btn reader__close" data-close-reader aria-label="Fechar publicação">
                <svg class="icon"><use href="#i-x"/></svg>
            </button>
            <div class="reader__scroll">
                <c:if test="${not empty p.imagem}">
                    <div class="reader__media media art art-${arte}">
                        <img src="<c:out value='${ctx}/${p.imagem}'/>" alt="Imagem de capa: <c:out value='${p.titulo}'/>" loading="lazy" decoding="async">
                        <span class="art__glyph" aria-hidden="true"><c:out value="${fn:toUpperCase(fn:substring(p.titulo, 0, 1))}" /></span>
                    </div>
                </c:if>
                <header class="reader__head${empty p.imagem ? ' reader__head--no-media' : ''}">
                    <h2 class="reader__title" id="reader-titulo-${p.id}"><c:out value="${p.titulo}" /></h2>
                    <div class="reader__meta">
                        <span><span class="avatar avatar--sm" aria-hidden="true"><c:out value="${fn:toUpperCase(fn:substring(p.autorNome, 0, 1))}" /></span>Publicado por <strong><c:out value="${p.autorNome}" /></strong></span>
                        <span><svg class="icon" aria-hidden="true"><use href="#i-calendar"/></svg><fmt:formatDate value="${p.dataPublicacao}" pattern="dd/MM/yyyy HH:mm" /></span>
                    </div>
                </header>
                <div class="reader__text"><c:out value="${p.conteudo}" /></div>
            </div>
        </dialog>
    </c:if>
</article>
