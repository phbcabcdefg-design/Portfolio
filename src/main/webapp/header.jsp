<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" trimDirectiveWhitespaces="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%
    /*
     * Rota lógica da requisição, derivada SEMPRE da URL real:
     *  - páginas servidas por forward (servlets / urlrewrite) expõem a URL original neste atributo;
     *  - páginas acessadas direto (ou via redirect para .jsp) usam a própria URI.
     * O item ativo da navegação é decidido por esta variável, nunca por valor fixo.
     */
    String uriOriginal = (String) request.getAttribute("jakarta.servlet.forward.request_uri");
    pageContext.setAttribute("rota",
            util.Rotas.normalizar(uriOriginal != null ? uriOriginal : request.getRequestURI(), request.getContextPath()));
%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="logado" value="${not empty sessionScope.usuarioLogado}" />
<c:set var="erroStatus" value="${requestScope['jakarta.servlet.error.status_code']}" />
<!doctype html>
<html lang="pt-BR" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="color-scheme" content="dark">
    <meta name="theme-color" content="#0a0c11">
    <meta name="description" content="Notícias, artigos e projetos da comunidade, reunidos em um só lugar.">
    <title><c:choose>
        <c:when test="${not empty param.tituloPagina}"><c:out value="${param.tituloPagina}" /> · Postagens e Notícias</c:when>
        <c:when test="${not empty erroStatus}">Erro <c:out value="${erroStatus}" /> · Postagens e Notícias</c:when>
        <c:otherwise>Postagens e Notícias</c:otherwise>
    </c:choose></title>

    <link rel="icon" href="${ctx}/assets/img/marca.svg" type="image/svg+xml">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,500..800&amp;family=Hanken+Grotesk:wght@400..700&amp;display=swap">

    <link rel="stylesheet" href="${ctx}/assets/css/bootstrap.min.css">
    <link rel="stylesheet" href="${ctx}/assets/css/tokens.css?v=2">
    <link rel="stylesheet" href="${ctx}/assets/css/estilos.css?v=2">
    <link rel="stylesheet" href="${ctx}/assets/css/componentes.css?v=2">
    <link rel="stylesheet" href="${ctx}/assets/css/paginas.css?v=2">

    <script>document.documentElement.classList.add('js');</script>
    <script src="${ctx}/assets/js/bootstrap.bundle.min.js" defer></script>
    <script src="${ctx}/assets/js/app.js?v=2" defer></script>
</head>
<body data-route="${rota}">

<%-- Conjunto único de ícones (traço 1.75, pontas arredondadas). Uso: <svg class="icon"><use href="#i-nome"/></svg> --%>
<svg width="0" height="0" style="position:absolute" aria-hidden="true" focusable="false">
    <symbol id="i-home" viewBox="0 0 24 24"><path d="m3 9 9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><path d="M9 22V12h6v10"/></symbol>
    <symbol id="i-compass" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><path d="m16.24 7.76-1.8 5.41a2 2 0 0 1-1.27 1.27L7.76 16.24l1.8-5.41a2 2 0 0 1 1.27-1.27z"/></symbol>
    <symbol id="i-newspaper" viewBox="0 0 24 24"><path d="M4 22h16a2 2 0 0 0 2-2V4a2 2 0 0 0-2-2H8a2 2 0 0 0-2 2v16a2 2 0 0 1-2 2Zm0 0a2 2 0 0 1-2-2v-9c0-1.1.9-2 2-2h2"/><path d="M18 14h-8M15 18h-5"/><path d="M10 6h8v4h-8V6Z"/></symbol>
    <symbol id="i-mail" viewBox="0 0 24 24"><rect width="20" height="16" x="2" y="4" rx="2"/><path d="m22 7-8.97 5.7a1.94 1.94 0 0 1-2.06 0L2 7"/></symbol>
    <symbol id="i-pencil" viewBox="0 0 24 24"><path d="M17 3a2.85 2.83 0 1 1 4 4L7.5 20.5 2 22l1.5-5.5Z"/><path d="m15 5 4 4"/></symbol>
    <symbol id="i-layers" viewBox="0 0 24 24"><path d="M12.83 2.18a2 2 0 0 0-1.66 0L2.6 6.08a1 1 0 0 0 0 1.83l8.58 3.91a2 2 0 0 0 1.66 0l8.58-3.9a1 1 0 0 0 0-1.83Z"/><path d="m22 17.65-9.17 4.16a2 2 0 0 1-1.66 0L2 17.65M22 12.65l-9.17 4.16a2 2 0 0 1-1.66 0L2 12.65"/></symbol>
    <symbol id="i-user" viewBox="0 0 24 24"><path d="M19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></symbol>
    <symbol id="i-log-in" viewBox="0 0 24 24"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><path d="m10 17 5-5-5-5M15 12H3"/></symbol>
    <symbol id="i-log-out" viewBox="0 0 24 24"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><path d="m16 17 5-5-5-5M21 12H9"/></symbol>
    <symbol id="i-plus" viewBox="0 0 24 24"><path d="M5 12h14M12 5v14"/></symbol>
    <symbol id="i-menu" viewBox="0 0 24 24"><path d="M4 6h16M4 12h16M4 18h16"/></symbol>
    <symbol id="i-x" viewBox="0 0 24 24"><path d="M18 6 6 18M6 6l12 12"/></symbol>
    <symbol id="i-chevron-left" viewBox="0 0 24 24"><path d="m15 18-6-6 6-6"/></symbol>
    <symbol id="i-chevron-right" viewBox="0 0 24 24"><path d="m9 18 6-6-6-6"/></symbol>
    <symbol id="i-pause" viewBox="0 0 24 24"><rect x="14" y="4" width="4" height="16" rx="1"/><rect x="6" y="4" width="4" height="16" rx="1"/></symbol>
    <symbol id="i-play" viewBox="0 0 24 24"><path d="M6 3 20 12 6 21Z"/></symbol>
    <symbol id="i-search" viewBox="0 0 24 24"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.3-4.3"/></symbol>
    <symbol id="i-calendar" viewBox="0 0 24 24"><rect width="18" height="18" x="3" y="4" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></symbol>
    <symbol id="i-image" viewBox="0 0 24 24"><rect width="18" height="18" x="3" y="3" rx="2"/><circle cx="9" cy="9" r="2"/><path d="m21 15-3.1-3.1a2 2 0 0 0-2.8 0L6 21"/></symbol>
    <symbol id="i-upload" viewBox="0 0 24 24"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><path d="m17 8-5-5-5 5M12 3v12"/></symbol>
    <symbol id="i-trash" viewBox="0 0 24 24"><path d="M3 6h18"/><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6"/><path d="M8 6V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/></symbol>
    <symbol id="i-external" viewBox="0 0 24 24"><path d="M15 3h6v6M10 14 21 3"/><path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"/></symbol>
    <symbol id="i-arrow-left" viewBox="0 0 24 24"><path d="m12 19-7-7 7-7M19 12H5"/></symbol>
    <symbol id="i-arrow-up-right" viewBox="0 0 24 24"><path d="M7 7h10v10M7 17 17 7"/></symbol>
    <symbol id="i-eye" viewBox="0 0 24 24"><path d="M2 12s3-7 10-7 10 7 10 7-3 7-10 7-10-7-10-7Z"/><circle cx="12" cy="12" r="3"/></symbol>
    <symbol id="i-eye-off" viewBox="0 0 24 24"><path d="M9.9 4.24A9.1 9.1 0 0 1 12 4c7 0 10 8 10 8a13.2 13.2 0 0 1-1.67 2.68"/><path d="M6.61 6.61A13.5 13.5 0 0 0 2 12s3 8 10 8a9.7 9.7 0 0 0 5.39-1.61"/><path d="m2 2 20 20"/><path d="M14.12 14.12a3 3 0 1 1-4.24-4.24"/></symbol>
    <symbol id="i-check-circle" viewBox="0 0 24 24"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><path d="m9 11 3 3L22 4"/></symbol>
    <symbol id="i-alert" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><path d="M12 8v4M12 16h.01"/></symbol>
    <symbol id="i-info" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><path d="M12 16v-4M12 8h.01"/></symbol>
</svg>

<a class="skip-link" href="#conteudo-principal">Pular para o conteúdo</a>

<header class="site-header${rota eq 'index' ? '' : ' is-solid'}" data-header>
    <div class="shell site-header__bar">
        <a class="brand" href="${ctx}/index" aria-label="Postagens e Notícias, página inicial">
            <img class="brand__mark" src="${ctx}/assets/img/marca.svg" width="34" height="34" alt="">
            <span class="brand__name"><strong>Postagens</strong> <span>e Notícias</span></span>
        </a>

        <button class="icon-btn d-xl-none" type="button" data-bs-toggle="offcanvas" data-bs-target="#menuPrincipal"
                aria-controls="menuPrincipal" aria-label="Abrir menu">
            <svg class="icon"><use href="#i-menu"/></svg>
        </button>

        <div class="offcanvas-xl offcanvas-end site-nav" tabindex="-1" id="menuPrincipal" aria-labelledby="menuPrincipalTitulo">
            <div class="offcanvas-header">
                <span class="offcanvas-title" id="menuPrincipalTitulo">Menu</span>
                <button type="button" class="icon-btn" data-bs-dismiss="offcanvas" data-bs-target="#menuPrincipal" aria-label="Fechar menu">
                    <svg class="icon"><use href="#i-x"/></svg>
                </button>
            </div>

            <div class="offcanvas-body">
                <nav aria-label="Principal">
                    <ul class="site-nav__list">
                        <li><a class="site-nav__link${rota eq 'index' ? ' is-active' : ''}" href="${ctx}/index"${rota eq 'index' ? ' aria-current="page"' : ''}>
                            <svg class="icon"><use href="#i-home"/></svg>Início</a></li>
                        <li><a class="site-nav__link${rota eq 'home' ? ' is-active' : ''}" href="${ctx}/home"${rota eq 'home' ? ' aria-current="page"' : ''}>
                            <svg class="icon"><use href="#i-compass"/></svg>Home</a></li>
                        <li><a class="site-nav__link${rota eq 'postagens' ? ' is-active' : ''}" href="${ctx}/postagens"${rota eq 'postagens' ? ' aria-current="page"' : ''}>
                            <svg class="icon"><use href="#i-newspaper"/></svg>Notícias e artigos</a></li>
                        <li><a class="site-nav__link${rota eq 'contatos' ? ' is-active' : ''}" href="${ctx}/contatos"${rota eq 'contatos' ? ' aria-current="page"' : ''}>
                            <svg class="icon"><use href="#i-mail"/></svg>Contatos</a></li>
                        <c:if test="${logado}">
                            <c:set var="emMinhas" value="${rota eq 'minhasPostagens' or rota eq 'novaPostagem' or rota eq 'editarPostagem'}" />
                            <c:set var="emProjetos" value="${rota eq 'listaProjeto' or rota eq 'cadastroProjeto' or rota eq 'editarProjeto' or rota eq 'selecaoProjeto'}" />
                            <li><a class="site-nav__link${emMinhas ? ' is-active' : ''}" href="${ctx}/minhasPostagens"${emMinhas ? ' aria-current="page"' : ''}>
                                <svg class="icon"><use href="#i-pencil"/></svg>Minhas postagens</a></li>
                            <li><a class="site-nav__link${emProjetos ? ' is-active' : ''}" href="${ctx}/listaProjeto"${emProjetos ? ' aria-current="page"' : ''}>
                                <svg class="icon"><use href="#i-layers"/></svg>Projetos</a></li>
                        </c:if>
                    </ul>
                </nav>

                <div class="site-nav__actions">
                    <c:choose>
                        <c:when test="${logado}">
                            <a class="btn btn-primary btn-sm" href="${ctx}/novaPostagem">
                                <svg class="icon"><use href="#i-plus"/></svg>Nova postagem</a>
                            <div class="user-chip" role="group" aria-label="Sessão iniciada como ${fn:escapeXml(sessionScope.usuarioLogado.nome)}">
                                <span class="avatar" aria-hidden="true"><c:out value="${fn:toUpperCase(fn:substring(sessionScope.usuarioLogado.nome, 0, 1))}" /></span>
                                <span class="user-chip__name"><c:out value="${sessionScope.usuarioLogado.nome}" /></span>
                            </div>
                            <a class="btn btn-secondary btn-sm btn-logout" href="${ctx}/logout">
                                <svg class="icon"><use href="#i-log-out"/></svg><span>Sair</span></a>
                        </c:when>
                        <c:otherwise>
                            <a class="btn btn-ghost btn-sm${rota eq 'login' ? ' is-current' : ''}" href="${ctx}/login"${rota eq 'login' ? ' aria-current="page"' : ''}>Entrar</a>
                            <a class="btn btn-primary btn-sm" href="${ctx}/cadastroUsuario"${rota eq 'cadastroUsuario' ? ' aria-current="page"' : ''}>Criar conta</a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</header>

<main id="conteudo-principal" tabindex="-1">
