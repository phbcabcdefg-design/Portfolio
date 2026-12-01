<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="ui" tagdir="/WEB-INF/tags" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="total" value="${fn:length(postagens)}" />
<jsp:include page="header.jsp"><jsp:param name="tituloPagina" value="Notícias e artigos" /></jsp:include>

<section class="page-head">
    <div class="shell page-head__inner">
        <div>
            <h1>Notícias e artigos</h1>
            <p class="page-head__lead">Publicações da comunidade.</p>
        </div>

        <c:if test="${total > 1}">
            <div class="search" role="search">
                <label class="visually-hidden" for="filtro">Buscar publicações</label>
                <svg class="icon" aria-hidden="true"><use href="#i-search"/></svg>
                <input class="form-control" type="search" id="filtro" placeholder="Buscar publicações" autocomplete="off" data-filter="#lista-publicacoes">
            </div>
        </c:if>
    </div>
</section>

<section class="page-body">
    <div class="shell">
        <c:choose>
            <c:when test="${total == 0}">
                <div class="state">
                    <span class="state__icon"><svg class="icon" aria-hidden="true"><use href="#i-newspaper"/></svg></span>
                    <h2 class="state__title">Ainda não existem publicações</h2>
                    <p class="state__text">Quando alguém publicar, o conteúdo aparecerá aqui.</p>
                    <div class="state__actions">
                        <c:choose>
                            <c:when test="${not empty sessionScope.usuarioLogado}"><a class="btn btn-primary" href="${ctx}/novaPostagem">Escrever a primeira postagem</a></c:when>
                            <c:otherwise><a class="btn btn-primary" href="${ctx}/login">Entrar para publicar</a></c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </c:when>

            <c:otherwise>
                <p class="results-count" data-filter-count aria-live="polite">${total} ${total == 1 ? 'publicação' : 'publicações'}</p>

                <div class="grid-cards" id="lista-publicacoes">
                    <c:forEach items="${postagens}" var="p" varStatus="st">
                        <ui:postCard postagem="${p}" modo="reader" variante="${st.first ? 'destaque' : 'padrao'}" indice="${st.index mod 6}" />
                    </c:forEach>
                </div>

                <div class="state" data-filter-empty hidden>
                    <span class="state__icon"><svg class="icon" aria-hidden="true"><use href="#i-search"/></svg></span>
                    <h2 class="state__title">Nenhuma publicação encontrada</h2>
                    <p class="state__text">Tente outro termo de busca.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<jsp:include page="footer.jsp" />
