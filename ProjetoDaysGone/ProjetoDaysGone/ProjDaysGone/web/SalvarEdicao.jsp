<%@page import="DAO.EditarDAO"%>
<%@page import="model.DaysGone"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Salvando alterações</title>
    </head>
    <body>
        <%
            request.setCharacterEncoding("UTF-8");

            String mensagem;

            try {
                DaysGone d = new DaysGone();
                d.setId(Integer.parseInt(request.getParameter("id")));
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

                EditarDAO ex = new EditarDAO();
                mensagem = ex.Editar(d) ? "Dados alterados com sucesso!" : "Não foi possível realizar a alteração!";
            } catch (Exception e) {
                mensagem = "Não foi possível realizar a alteração!";
            }
        %>
        <script>
            alert("<%= mensagem %>");
            window.location.href = "Listar.jsp";
        </script>
    </body>
</html>
