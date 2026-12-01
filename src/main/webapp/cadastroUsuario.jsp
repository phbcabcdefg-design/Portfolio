<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<jsp:include page="header.jsp"><jsp:param name="tituloPagina" value="Criar conta" /></jsp:include>

<div class="auth">
    <aside class="auth__art art art-4">
        <h2>Sua voz na comunidade.</h2>
        <ul class="auth__points">
            <li><svg class="icon" aria-hidden="true"><use href="#i-pencil"/></svg>Publique notícias e artigos</li>
            <li><svg class="icon" aria-hidden="true"><use href="#i-image"/></svg>Adicione imagens de capa</li>
            <li><svg class="icon" aria-hidden="true"><use href="#i-layers"/></svg>Cadastre e edite seus projetos</li>
        </ul>
    </aside>

    <div class="auth__panel">
        <div class="auth__card">
            <h1>Criar conta</h1>
            <p>Leva menos de um minuto.</p>

            <c:if test="${not empty erro}">
                <div class="alert alert-danger" role="alert">
                    <svg class="icon" aria-hidden="true"><use href="#i-alert"/></svg>
                    <div><c:out value="${erro}" /></div>
                </div>
            </c:if>

            <form action="${ctx}/cadastroUsuario" method="post" data-loading>
                <div class="field">
                    <label class="form-label" for="nome">Nome</label>
                    <input class="form-control" type="text" id="nome" name="nome" autocomplete="name" required>
                </div>
                <div class="field">
                    <label class="form-label" for="email">E-mail</label>
                    <input class="form-control" type="email" id="email" name="email" autocomplete="email" required>
                </div>
                <div class="field field--password">
                    <label class="form-label" for="senha">Senha</label>
                    <input class="form-control" type="password" id="senha" name="senha" minlength="6" autocomplete="new-password" aria-describedby="senha-ajuda" required>
                    <button type="button" class="field__toggle" data-toggle-password="senha" aria-label="Mostrar senha" aria-pressed="false">
                        <svg class="icon icon--on"><use href="#i-eye"/></svg><svg class="icon icon--off"><use href="#i-eye-off"/></svg>
                    </button>
                    <p class="field-hint" id="senha-ajuda">Mínimo de 6 caracteres.</p>
                </div>
                <button class="btn btn-primary btn-lg btn-block" type="submit">Cadastrar</button>
            </form>

            <p class="auth__alt">Já tem conta? <a href="${ctx}/login">Voltar para entrar</a></p>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />
