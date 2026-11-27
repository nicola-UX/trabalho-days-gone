<%@page import="model.Quiz"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String tituloPagina = "Quiz";
    String subtitulo = "Quiz: Sobreviva a Days Gone";
%>
<%@include file="inicio.jspf" %>

            <section class="cartao">
                <h2>Hora de provar que você sobreviveu ao Oregon!</h2>
                <form method="POST" action="Cadastro.jsp">

                    <label class="rotulo" for="nome">Nome:</label>
                    <input type="text" id="nome" name="nome" maxlength="50" required>

                    <label class="rotulo" for="email">Email:</label>
                    <input type="text" id="email" name="email" maxlength="55" required>

                    <% for (int i = 0; i < Quiz.PERGUNTAS.length; i++) { %>
                    <fieldset class="pergunta">
                        <legend><%= (i + 1) %>. <%= Quiz.PERGUNTAS[i] %></legend>
                        <% for (int op = 1; op <= 4; op++) { %>
                        <label class="opcao">
                            <input type="radio" name="r<%= (i + 1) %>" value="<%= op %>" required>
                            <span><b><%= op %></b> - <%= Quiz.alternativa(i + 1, op) %></span>
                        </label>
                        <% } %>
                    </fieldset>
                    <% } %>

                    <input class="botao" type="submit" value="ENVIAR">
                </form>
            </section>

<%@include file="fim.jspf" %>
