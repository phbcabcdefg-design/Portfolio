<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<jsp:include page="header.jsp"><jsp:param name="tituloPagina" value="Projetos" /></jsp:include>

<section class="page-head">
    <div class="shell page-head__inner">
        <div>
            <h1>Projetos</h1>
            <p class="page-head__lead">Os projetos cadastrados.</p>
        </div>
        <div class="page-head__actions">
            <a class="btn btn-primary" href="${ctx}/cadastroProjeto"><svg class="icon" aria-hidden="true"><use href="#i-plus"/></svg>Novo projeto</a>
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
        <c:if test="${not empty sessionScope.errorMessage}">
            <div class="alert alert-danger" role="alert">
                <svg class="icon" aria-hidden="true"><use href="#i-alert"/></svg>
                <div><c:out value="${sessionScope.errorMessage}" /></div>
            </div>
            <c:remove var="errorMessage" scope="session" />
        </c:if>

        <c:choose>
            <c:when test="${empty listarProjeto}">
                <div class="state">
                    <span class="state__icon"><svg class="icon" aria-hidden="true"><use href="#i-layers"/></svg></span>
                    <h2 class="state__title">Nenhum projeto cadastrado</h2>
                    <p class="state__text">Cadastre o primeiro projeto com título, descrição, link e tecnologias.</p>
                    <div class="state__actions"><a class="btn btn-primary" href="${ctx}/cadastroProjeto">Cadastrar projeto</a></div>
                </div>
            </c:when>

            <c:otherwise>
                <ul class="item-list">
                    <c:forEach items="${listarProjeto}" var="proj">
                        <li class="item">
                            <span class="item__thumb--index" aria-label="Projeto número ${proj.id}">${proj.id}</span>

                            <div class="item__main">
                                <h2 class="item__title"><c:out value="${proj.titulo}" /></h2>
                                <p class="item__desc"><c:out value="${proj.descricao}" /></p>
                                <div class="item__meta">
                                    <c:if test="${not empty proj.data_criacao}">
                                        <span><svg class="icon" aria-hidden="true"><use href="#i-calendar"/></svg> <c:out value="${proj.data_criacao}" /></span>
                                    </c:if>
                                    <%-- Só vira link se for http(s): evita esquemas perigosos como javascript: --%>
                                    <c:if test="${fn:startsWith(proj.link, 'http://') or fn:startsWith(proj.link, 'https://')}">
                                        <a class="item__meta-link" href="<c:out value='${proj.link}'/>" target="_blank" rel="noopener noreferrer">
                                            <svg class="icon" aria-hidden="true"><use href="#i-external"/></svg>Abrir projeto<span class="visually-hidden"> (abre em nova aba)</span>
                                        </a>
                                    </c:if>
                                </div>
                                <c:if test="${not empty proj.tecnologias}">
                                    <div class="item__chips">
                                        <c:forTokens items="${proj.tecnologias}" delims="," var="tec">
                                            <c:if test="${not empty fn:trim(tec)}"><span class="chip"><c:out value="${fn:trim(tec)}" /></span></c:if>
                                        </c:forTokens>
                                    </div>
                                </c:if>
                            </div>

                            <div class="item__actions">
                                <a class="btn btn-secondary btn-sm" href="${ctx}/selecaoProjeto?id=${proj.id}"><svg class="icon" aria-hidden="true"><use href="#i-pencil"/></svg>Editar</a>
                                <button type="button" class="btn btn-outline-danger btn-sm" onclick="confirmDelete(${proj.id})"><svg class="icon" aria-hidden="true"><use href="#i-trash"/></svg>Excluir</button>
                            </div>
                        </li>
                    </c:forEach>
                </ul>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<%-- Modal de confirmação de exclusão (ids usados por confirmacao.js) --%>
<div class="modal fade" id="confirmDeleteModal" tabindex="-1" aria-labelledby="confirmDeleteModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h2 class="modal-title" id="confirmDeleteModalLabel">Excluir projeto?</h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Fechar"></button>
            </div>
            <div class="modal-body">Tem certeza de que deseja excluir este projeto? Esta ação não pode ser desfeita.</div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                <button type="button" class="btn btn-danger" id="confirmDeleteButton">Excluir</button>
            </div>
        </div>
    </div>
</div>

<script src="${ctx}/assets/js/confirmacao.js"></script>
<jsp:include page="footer.jsp" />
