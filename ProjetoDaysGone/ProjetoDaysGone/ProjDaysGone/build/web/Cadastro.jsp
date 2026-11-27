<%@page import="model.Quiz"%>
<%@page import="DAO.CadastrarDAO"%>
<%@page import="model.DaysGone"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cadastrando os dados</title>
    </head>
    <body>
        <%
            request.setCharacterEncoding("UTF-8");

            String mensagem;
            String destino;

            try {
                DaysGone d = new DaysGone();
                d.setNome(request.getParameter("nome").trim());
                d.setEmail(request.getParameter("email").trim());
                d.setR1(Integer.parseInt(request.getParameter("r1")));
                d.setR2(Integer.parseInt(request.getParameter("r2")));
                d.setR3(Integer.parseInt(request.getParameter("r3")));
                d.setR4(Integer.parseInt(request.getParameter("r4")));
                d.setR5(Integer.parseInt(request.getParameter("r5")));
                d.setR6(Integer.parseInt(request.getParameter("r6")));
                d.setR7(Integer.parseInt(request.getParameter("r7")));
                d.setR8(Integer.parseInt(request.getParameter("r8")));

                CadastrarDAO cadast = new CadastrarDAO();

                if (cadast.Cadastrar(d)) {
                    int acertos = 0;
                    for (int i = 1; i <= 8; i++) {
                        if (d.getResposta(i) == Quiz.GABARITO[i - 1]) acertos++;
                    }
                    mensagem = "Dados cadastrados com sucesso! Você acertou " + acertos + " de 8.";
                    destino = "index.html";
                } else {
                    mensagem = "Não foi possível cadastrar o registro.";
                    destino = "Quiz.jsp";
                }
            } catch (Exception e) {
                mensagem = "Preencha o nome, o email e responda todas as perguntas.";
                destino = "Quiz.jsp";
            }
        %>
        <script>
            alert("<%= mensagem %>");
            window.location.href = "<%= destino %>";
        </script>
    </body>
</html>
