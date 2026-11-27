<%@page import="java.util.Locale"%>
<%@page import="model.Quiz"%>
<%@page import="DAO.RelatorioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String tituloPagina = "Relatório";
    String subtitulo = "Relatório: Resumo da Pesquisa";
%>
<%@include file="inicio.jspf" %>

            <section class="cartao largo">
                <h2>Resumo dos Registros &ndash; Sobreviventes de Days Gone</h2>

                <%
                    RelatorioDAO rel = new RelatorioDAO();
                    int totalEntrevistados = rel.contarEntrevistados();
                %>

                <div class="resumo-box">
                    Total de Entrevistados: <span class="contador" data-alvo="<%= totalEntrevistados %>"><%= totalEntrevistados %></span>
                </div>

                <% if (totalEntrevistados == 0) { %>

                <p>Nenhum entrevistado cadastrado até o momento!</p>

                <% } else {
                    for (int i = 0; i < Quiz.PERGUNTAS.length; i++) {
                %>

                <h3><%= (i + 1) %>. <%= Quiz.PERGUNTAS[i] %></h3>

                <div class="rolagem">
                <table>
                    <thead>
                        <tr>
                            <th>Alternativa</th>
                            <th>Resposta</th>
                            <th>Quantidade de Votos</th>
                            <th>Percentual (%)</th>
                            <th>Gráfico</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        for (int opcao = 1; opcao <= 4; opcao++) {
                            int respostas = rel.contarRespostasPorOpcao(Quiz.COLUNAS[i], opcao);
                            double percentual = ((double) respostas / totalEntrevistados) * 100.0;
                    %>
                        <tr>
                            <td>Opção <%= opcao %></td>
                            <td class="esq"><%= Quiz.alternativa(i + 1, opcao) %></td>
                            <td><%= respostas %></td>
                            <td><%= String.format("%.1f", percentual) %></td>
                            <td class="grafico"><div class="barra"><span style="width:<%= String.format(Locale.US, "%.1f", percentual) %>%"></span></div></td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
                </div>

                <%  }
                   }
                %>
            </section>

<%@include file="fim.jspf" %>
