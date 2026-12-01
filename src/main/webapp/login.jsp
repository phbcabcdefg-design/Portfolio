<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<jsp:include page="header.jsp"><jsp:param name="tituloPagina" value="Entrar" /></jsp:include>

<div class="auth">
    <aside class="auth__art art art-2">
        <h2>Leia, publique e organize seus projetos.</h2>
        <ul class="auth__points">
            <li><svg class="icon" aria-hidden="true"><use href="#i-newspaper"/></svg>Notícias e artigos da comunidade</li>
            <li><svg class="icon" aria-hidden="true"><use href="#i-pencil"/></svg>Publique com imagem de capa</li>
            <li><svg class="icon" aria-hidden="true"><use href="#i-layers"/></svg>Gerencie seus projetos em um só lugar</li>
        </ul>
    </aside>

    <div class="auth__panel">
        <div class="auth__card">
            <h1>Entrar</h1>
            <p>Acesse sua conta para publicar e gerenciar seus projetos.</p>

            <c:if test="${not empty sessionScope.successMessage}">
                <div class="alert alert-success" role="status">
                    <svg class="icon" aria-hidden="true"><use href="#i-check-circle"/></svg>
                    <div><c:out value="${sessionScope.successMessage}" /></div>
                </div>
                <c:remove var="successMessage" scope="session" />
            </c:if>

            <c:if test="${not empty erro}">
                <div class="alert alert-danger" role="alert">
                    <svg class="icon" aria-hidden="true"><use href="#i-alert"/></svg>
                    <div><c:out value="${erro}" /></div>
                </div>
            </c:if>

            <form action="${ctx}/login" method="post" data-loading>
                <div class="field">
                    <label class="form-label" for="email">E-mail</label>
                    <input class="form-control" type="email" id="email" name="email" autocomplete="email" required>
                </div>
                <div class="field field--password">
                    <label class="form-label" for="senha">Senha</label>
                    <input class="form-control" type="password" id="senha" name="senha" autocomplete="current-password" required>
                    <button type="button" class="field__toggle" data-toggle-password="senha" aria-label="Mostrar senha" aria-pressed="false">
                        <svg class="icon icon--on"><use href="#i-eye"/></svg><svg class="icon icon--off"><use href="#i-eye-off"/></svg>
                    </button>
                </div>
                <button class="btn btn-primary btn-lg btn-block" type="submit">Entrar</button>
            </form>

            <p class="auth__alt">Ainda não tem conta? <a href="${ctx}/cadastroUsuario">Criar conta</a></p>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
