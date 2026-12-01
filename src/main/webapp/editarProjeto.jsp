<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<jsp:include page="header.jsp"><jsp:param name="tituloPagina" value="Editar projeto" /></jsp:include>

<section class="page-head">
    <div class="shell page-head__inner">
        <div>
            <h1>Editar projeto</h1>
            <p class="page-head__lead">Atualize os dados e salve as alterações.</p>
        </div>
    </div>
</section>

<section class="page-body">
    <div class="shell">
        <form class="panel form-narrow" action="${ctx}/editarProjeto" method="post" data-loading>
            <input type="hidden" id="id" name="id" value="<c:out value='${id}'/>">
            <div class="field">
                <label class="form-label" for="titulo">Título</label>
                <input class="form-control" type="text" id="titulo" name="titulo" value="<c:out value='${titulo}'/>" required>
            </div>
            <div class="field">
                <label class="form-label" for="descricao">Descrição</label>
                <textarea class="form-control" id="descricao" name="descricao" rows="4" required><c:out value="${descricao}" /></textarea>
            </div>
            <div class="field">
                <label class="form-label" for="link">Link</label>
                <input class="form-control" type="text" id="link" name="link" inputmode="url" value="<c:out value='${link}'/>">
            </div>
            <div class="field">
                <label class="form-label" for="tecnologias">Tecnologias</label>
                <input class="form-control" type="text" id="tecnologias" name="tecnologias" value="<c:out value='${tecnologias}'/>" aria-describedby="tec-ajuda">
                <p class="field-hint" id="tec-ajuda">Separe por vírgulas. Ex.: Java, JSP, MySQL</p>
            </div>
            <div class="field">
                <label class="form-label" for="data">Data</label>
                <input class="form-control" type="text" id="data" name="data" maxlength="10" placeholder="dd/mm/aaaa" value="<c:out value='${data_criacao}'/>">
            </div>
            <div class="editor__actions">
                <button class="btn btn-primary btn-lg" type="submit">Salvar alterações</button>
                <a class="btn btn-ghost btn-lg" href="${ctx}/listaProjeto">Cancelar</a>
            </div>
        </form>
    </div>
</section>

<jsp:include page="footer.jsp" />
