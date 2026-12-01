<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<jsp:include page="header.jsp"><jsp:param name="tituloPagina" value="Nova postagem" /></jsp:include>

<section class="page-head">
    <div class="shell page-head__inner">
        <div>
            <h1>Nova postagem</h1>
            <p class="page-head__lead">Escreva sua publicação e, se quiser, adicione uma imagem de capa.</p>
        </div>
    </div>
</section>

<section class="page-body">
    <div class="shell">
        <form action="${ctx}/novaPostagem" method="post" enctype="multipart/form-data" data-loading>
            <div class="editor">
                <div class="editor__main panel">
                    <div class="field">
                        <label class="form-label" for="titulo">Título</label>
                        <input class="form-control" type="text" id="titulo" name="titulo" maxlength="180" required>
                    </div>
                    <div class="field">
                        <label class="form-label" for="conteudo">Conteúdo</label>
                        <textarea class="form-control" id="conteudo" name="conteudo" rows="10" required></textarea>
                    </div>
                    <div class="editor__actions">
                        <button class="btn btn-primary btn-lg" type="submit">Publicar</button>
                        <a class="btn btn-ghost btn-lg" href="${ctx}/minhasPostagens">Cancelar</a>
                    </div>
                </div>

                <aside class="editor__aside">
                    <div class="panel">
                        <label class="form-label" for="imagem">Imagem de capa</label>
                        <div class="dropzone" data-dropzone>
                            <input type="file" id="imagem" name="imagem" accept=".jpg,.jpeg,.png,.gif" aria-describedby="imagem-ajuda">
                            <img class="dropzone__preview" alt="Pré-visualização da imagem escolhida" hidden>
                            <div class="dropzone__hint">
                                <svg class="icon" aria-hidden="true"><use href="#i-upload"/></svg>
                                <strong data-dropzone-label>Escolher imagem</strong>
                                <small>JPG, PNG ou GIF, até 5 MB</small>
                            </div>
                        </div>
                        <p class="field-hint" id="imagem-ajuda">Opcional. Imagens horizontais ficam melhores no destaque.</p>
                        <p class="field-hint text-danger" data-dropzone-error role="alert" hidden></p>
                    </div>
                </aside>
            </div>
        </form>
    </div>
</section>

<jsp:include page="footer.jsp" />
