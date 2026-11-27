<%@page import="util.Texto"%>
<%@page import="model.Quiz"%>
<%@page import="model.DaysGone"%>
<%@page import="java.util.List"%>
<%@page import="DAO.ConsultarDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");
    String tituloPagina = "Registros";
    String subtitulo = "Registros dos Sobreviventes";
%>
<%@include file="inicio.jspf" %>

            <section class="cartao largo">
                <h2>Cada usuário e suas respostas</h2>
                <p class="dica">Passe o mouse sobre um número para ver a alternativa escolhida.</p>

                <div class="rolagem">
                <table>
                    <thead>
                        <tr>
                            <th>Nome</th>
                            <th>Email</th>
                            <th>R1</th><th>R2</th><th>R3</th><th>R4</th>
                            <th>R5</th><th>R6</th><th>R7</th><th>R8</th>
                            <th>Ações</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        try {
                            List<DaysGone> registros = new ConsultarDAO().listar();

                            if (registros.isEmpty()) {
                    %>
                        <tr><td colspan="11">Nenhum registro cadastrado até o momento.</td></tr>
                    <%
                            }

                            for (DaysGone d : registros) {
                    %>
                        <tr>
                            <td><%= Texto.escapar(d.getNome()) %></td>
                            <td><%= Texto.escapar(d.getEmail()) %></td>
                            <% for (int i = 1; i <= 8; i++) { %>
                            <td class="num" title="<%= Texto.escapar(Quiz.alternativa(i, d.getResposta(i))) %>"><%= d.getResposta(i) %></td>
                            <% } %>
                            <td class="acoes">
                                <a href="EditarRegistro.jsp?id=<%= d.getId() %>" class="btn btn-editar">Editar</a>
                                <a href="ExcluirRegistro.jsp?id=<%= d.getId() %>" class="btn btn-excluir"
                                   onclick="return confirm('Excluir o registro de <%= Texto.escapar(d.getNome()).replace("&#39;", "") %>?');">Excluir</a>
                            </td>
                        </tr>
                    <%
                            }
                        } catch (Exception e) {
                            out.println("<tr><td colspan='11'>Erro: " + Texto.escapar(e.getMessage()) + "</td></tr>");
                        }
                    %>
                    </tbody>
                </table>
                </div>
            </section>

<%@include file="fim.jspf" %>
