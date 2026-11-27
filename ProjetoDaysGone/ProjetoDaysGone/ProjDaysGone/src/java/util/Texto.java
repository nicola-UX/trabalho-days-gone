package util;

public class Texto {

    /** Protege o texto digitado pelo usuário antes de exibi-lo na página (evita quebrar o HTML). */
    public static String escapar(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
}
