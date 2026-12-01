<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<jsp:include page="header.jsp"><jsp:param name="tituloPagina" value="Editar postagem" /></jsp:include>

<section class="page-head">
    <div class="shell page-head__inner">
        <div>
            <h1>Editar postagem</h1>
            <p class="page-head__lead">Atualize o texto ou troque a imagem de capa.</p>
        </div>
    </div>
</section>

<section class="page-body">
    <div class="shell">
        <form action="${ctx}/editarPostagem" method="post" enctype="multipart/form-data" data-loading>
            <input type="hidden" name="id" value="${postagem.id}">
            <div class="editor">
                <div class="editor__main panel">
                    <div class="field">
                        <label class="form-label" for="titulo">Título</label>
                        <input class="form-control" type="text" id="titulo" name="titulo" maxlength="180" value="<c:out value='${postagem.titulo}'/>" required>
                    </div>
                    <div class="field">
                        <label class="form-label" for="conteudo">Conteúdo</label>
                        <textarea class="form-control" id="conteudo" name="conteudo" rows="10" required><c:out value="${postagem.conteudo}" /></textarea>
                    </div>
                    <div class="editor__actions">
                        <button class="btn btn-primary btn-lg" type="submit">Salvar alterações</button>
                        <a class="btn btn-ghost btn-lg" href="${ctx}/minhasPostagens">Cancelar</a>
                    </div>
                </div>

                <aside class="editor__aside">
                    <div class="panel">
                        <label class="form-label" for="imagem">Imagem de capa</label>
                        <div class="dropzone${not empty postagem.imagem ? ' has-preview' : ''}" data-dropzone>
                            <input type="file" id="imagem" name="imagem" accept=".jpg,.jpeg,.png,.gif" aria-describedby="imagem-ajuda">
                            <c:choose>
                                <c:when test="${not empty postagem.imagem}">
                                    <img class="dropzone__preview" src="<c:out value='${ctx}/${postagem.imagem}'/>" alt="Imagem atual da postagem">
                                </c:when>
                                <c:otherwise>
                                    <img class="dropzone__preview" alt="Pré-visualização da imagem escolhida" hidden>
                                </c:otherwise>
                            </c:choose>
                            <div class="dropzone__hint">
                                <svg class="icon" aria-hidden="true"><use href="#i-upload"/></svg>
                                <strong data-dropzone-label>${not empty postagem.imagem ? 'Trocar imagem' : 'Escolher imagem'}</strong>
                                <small>JPG, PNG ou GIF, até 5 MB</small>
                            </div>
                        </div>
                        <p class="field-hint" id="imagem-ajuda">Se você não escolher uma nova imagem, a atual é mantida.</p>
                        <p class="field-hint text-danger" data-dropzone-error role="alert" hidden></p>
                    </div>
                </aside>
            </div>
        </form>
    </div>
</section>

<jsp:include page="footer.jsp" />
