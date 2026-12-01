package util;

/**
 * Converte a URI de uma requisição na "rota lógica" da aplicação.
 *
 * É a única fonte de verdade para decidir qual item da navegação está ativo,
 * de modo que o resultado dependa SEMPRE da URL real e nunca de um valor fixo.
 *
 * Exemplos (contextPath = "/Portfolio1"):
 *   /Portfolio1/                      -> index
 *   /Portfolio1/index                 -> index
 *   /Portfolio1/index.jsp             -> index
 *   /Portfolio1/home                  -> home
 *   /Portfolio1/home.jsp              -> home   (o PortfolioController faz redirect para .jsp)
 *   /Portfolio1/postagens;jsessionid=A1 -> postagens
 *   /Portfolio1/WEB-INF/erros/erro404.jsp -> WEB-INF/erros/erro404 (nenhum item ativo)
 */
public final class Rotas {

    public static final String INICIO = "index";

    private Rotas() {
    }

    public static String normalizar(String uri, String contextPath) {
        if (uri == null) {
            return INICIO;
        }

        String rota = uri;

        // Remove parâmetros de caminho, como ";jsessionid=..."
        int parametros = rota.indexOf(';');
        if (parametros >= 0) {
            rota = rota.substring(0, parametros);
        }

        // Remove o context path (somente se for um segmento completo)
        if (contextPath != null && !contextPath.isEmpty()
                && (rota.equals(contextPath) || rota.startsWith(contextPath + "/"))) {
            rota = rota.substring(contextPath.length());
        }

        while (rota.startsWith("/")) {
            rota = rota.substring(1);
        }
        while (rota.endsWith("/")) {
            rota = rota.substring(0, rota.length() - 1);
        }

        if (rota.endsWith(".jsp")) {
            rota = rota.substring(0, rota.length() - ".jsp".length());
        }

        return rota.isEmpty() ? INICIO : rota;
    }
}
