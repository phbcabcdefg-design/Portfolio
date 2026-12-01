<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- Header e footer são aplicados automaticamente (web.xml, jsp-property-group). --%>
<section class="error-page">
    <div class="shell error-page__inner">
        <span class="error-code" aria-hidden="true">500</span>
        <h1>Ops! Ocorreu um problema.</h1>
        <p>Não foi possível processar sua solicitação. Tente novamente mais tarde.</p>
        <div class="state__actions">
            <a class="btn btn-primary btn-lg" href="${pageContext.request.contextPath}/index">Voltar ao início</a>
            <a class="btn btn-secondary btn-lg" href="${pageContext.request.contextPath}/postagens">Ver publicações</a>
        </div>
    </div>
</section>
