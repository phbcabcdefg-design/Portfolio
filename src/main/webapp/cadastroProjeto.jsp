<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<jsp:include page="header.jsp"><jsp:param name="tituloPagina" value="Novo projeto" /></jsp:include>

<section class="page-head">
    <div class="shell page-head__inner">
        <div>
            <h1>Novo projeto</h1>
            <p class="page-head__lead">Registre um projeto com descrição, link e tecnologias.</p>
        </div>
    </div>
</section>

<section class="page-body">
    <div class="shell">
        <c:if test="${not empty sessionScope.successMessage}">
            <div class="alert alert-success form-narrow" role="status">
                <svg class="icon" aria-hidden="true"><use href="#i-check-circle"/></svg>
                <div><c:out value="${sessionScope.successMessage}" /></div>
            </div>
            <c:remove var="successMessage" scope="session" />
        </c:if>
        <c:if test="${not empty sessionScope.errorMessage}">
            <div class="alert alert-danger form-narrow" role="alert">
                <svg class="icon" aria-hidden="true"><use href="#i-alert"/></svg>
                <div><c:out value="${sessionScope.errorMessage}" /></div>
            </div>
            <c:remove var="errorMessage" scope="session" />
        </c:if>

        <form class="panel form-narrow" action="${ctx}/cadastroProjeto" method="post" data-loading>
            <div class="field">
                <label class="form-label" for="titulo">Título</label>
                <input class="form-control" type="text" id="titulo" name="titulo" required>
            </div>
            <div class="field">
                <label class="form-label" for="descricao">Descrição</label>
                <textarea class="form-control" id="descricao" name="descricao" rows="4" required></textarea>
            </div>
            <div class="field">
                <label class="form-label" for="link">Link</label>
                <input class="form-control" type="text" id="link" name="link" inputmode="url" placeholder="https://">
            </div>
            <div class="field">
                <label class="form-label" for="tecnologias">Tecnologias</label>
                <input class="form-control" type="text" id="tecnologias" name="tecnologias" aria-describedby="tec-ajuda">
                <p class="field-hint" id="tec-ajuda">Separe por vírgulas. Ex.: Java, JSP, MySQL</p>
            </div>
            <div class="field">
                <label class="form-label" for="data">Data</label>
                <input class="form-control" type="text" id="data" name="data" maxlength="10" placeholder="dd/mm/aaaa">
            </div>
            <div class="editor__actions">
                <button class="btn btn-primary btn-lg" type="submit">Cadastrar projeto</button>
                <a class="btn btn-ghost btn-lg" href="${ctx}/listaProjeto">Ver projetos</a>
            </div>
        </form>
    </div>
</section>

<jsp:include page="footer.jsp" />
