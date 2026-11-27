<%@page import="util.Texto"%>
<%@page import="model.Quiz"%>
<%@page import="model.DaysGone"%>
<%@page import="DAO.ConsultarDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");
    String tituloPagina = "Editar registro";
    String subtitulo = "Editar Registro";

    DaysGone d = null;
    try {
        d = new ConsultarDAO().buscar(Integer.parseInt(request.getParameter("id")));
    } catch (Exception e) {
        d = null;
    }
%>
<%@include file="inicio.jspf" %>

            <section class="cartao">
            <% if (d == null) { %>
                <h2>Registro não encontrado</h2>
                <p><a class="btn btn-editar" href="Listar.jsp">Voltar para a lista</a></p>
            <% } else { %>
                <h2>Editar Registro</h2>
                <form method="post" action="SalvarEdicao.jsp">
                    <input type="hidden" name="id" value="<%= d.getId() %>">

                    <label class="rotulo" for="nome">Nome:</label>
                    <input type="text" id="nome" name="nome" maxlength="50" value="<%= Texto.escapar(d.getNome()) %>" required>

                    <label class="rotulo" for="email">Email:</label>
                    <input type="text" id="email" name="email" maxlength="55" value="<%= Texto.escapar(d.getEmail()) %>" required>

                    <% for (int i = 1; i <= 8; i++) { %>
                    <fieldset class="pergunta">
                        <legend><%= i %>. <%= Quiz.PERGUNTAS[i - 1] %></legend>
                        <% for (int op = 1; op <= 4; op++) { %>
                        <label class="opcao">
                            <input type="radio" name="r<%= i %>" value="<%= op %>" <%= d.getResposta(i) == op ? "checked" : "" %> required>
                            <span><b><%= op %></b> - <%= Quiz.alternativa(i, op) %></span>
                        </label>
                        <% } %>
                    </fieldset>
                    <% } %>

                    <input class="botao" type="submit" value="SALVAR ALTERAÇÕES">
                </form>
                <p class="centro"><a class="btn btn-editar" href="Listar.jsp">Cancelar</a></p>
            <% } %>
            </section>

<%@include file="fim.jspf" %>
