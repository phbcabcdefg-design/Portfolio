<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<jsp:include page="header.jsp"><jsp:param name="tituloPagina" value="Minhas postagens" /></jsp:include>

<section class="page-head">
    <div class="shell page-head__inner">
        <div>
            <h1>Minhas postagens</h1>
            <p class="page-head__lead">Edite ou exclua o que você publicou.</p>
        </div>
        <div class="page-head__actions">
            <a class="btn btn-primary" href="${ctx}/novaPostagem"><svg class="icon" aria-hidden="true"><use href="#i-plus"/></svg>Nova postagem</a>
        </div>
    </div>
</section>

<section class="page-body">
    <div class="shell">
        <c:if test="${not empty sessionScope.successMessage}">
            <div class="alert alert-success" role="status">
                <svg class="icon" aria-hidden="true"><use href="#i-check-circle"/></svg>
                <div><c:out value="${sessionScope.successMessage}" /></div>
            </div>
            <c:remove var="successMessage" scope="session" />
        </c:if>

        <c:choose>
            <c:when test="${empty postagens}">
                <div class="state">
                    <span class="state__icon"><svg class="icon" aria-hidden="true"><use href="#i-pencil"/></svg></span>
                    <h2 class="state__title">Você ainda não possui postagens</h2>
                    <p class="state__text">Escreva sua primeira publicação e ela aparecerá em Notícias e artigos.</p>
                    <div class="state__actions"><a class="btn btn-primary" href="${ctx}/novaPostagem">Criar primeira postagem</a></div>
                </div>
            </c:when>

            <c:otherwise>
                <ul class="item-list">
                    <c:forEach items="${postagens}" var="p">
                        <li class="item">
                            <div class="item__thumb media art art-${(p.id mod 5) + 1}">
                                <c:if test="${not empty p.imagem}"><img src="<c:out value='${ctx}/${p.imagem}'/>" alt="" loading="lazy" decoding="async"></c:if>
                                <span class="art__glyph" aria-hidden="true"><c:out value="${fn:toUpperCase(fn:substring(p.titulo, 0, 1))}" /></span>
                            </div>

                            <div class="item__main">
                                <h2 class="item__title"><c:out value="${p.titulo}" /></h2>
                                <div class="item__meta">
                                    <span class="tag ${p.status eq 'PUBLICADA' ? 'tag--success tag--live' : ''}"><c:out value="${p.status eq 'PUBLICADA' ? 'Publicada' : p.status}" /></span>
                                    <span><fmt:formatDate value="${p.dataPublicacao}" pattern="dd/MM/yyyy HH:mm" /></span>
                                </div>
                            </div>

                            <div class="item__actions">
                                <a class="btn btn-secondary btn-sm" href="${ctx}/editarPostagem?id=${p.id}"><svg class="icon" aria-hidden="true"><use href="#i-pencil"/></svg>Editar</a>
                                <form id="formExcluirPostagem${p.id}" action="${ctx}/excluirPostagem" method="post">
                                    <input type="hidden" name="id" value="${p.id}">
                                    <button class="btn btn-outline-danger btn-sm" type="button" onclick="confirmDeletePostagem(${p.id})"><svg class="icon" aria-hidden="true"><use href="#i-trash"/></svg>Excluir</button>
                                </form>
                            </div>
                        </li>
                    </c:forEach>
                </ul>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<div class="modal fade" id="confirmDeletePostagemModal" tabindex="-1" aria-labelledby="confirmDeletePostagemModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h2 class="modal-title" id="confirmDeletePostagemModalLabel">Excluir postagem?</h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Fechar"></button>
            </div>
            <div class="modal-body">Tem certeza de que deseja excluir esta postagem? Esta ação não pode ser desfeita.</div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                <button type="button" class="btn btn-danger" id="confirmDeletePostagemButton">Excluir</button>
            </div>
        </div>
    </div>
</div>

<script src="${ctx}/assets/js/confirmacao.js"></script>
<jsp:include page="footer.jsp" />
