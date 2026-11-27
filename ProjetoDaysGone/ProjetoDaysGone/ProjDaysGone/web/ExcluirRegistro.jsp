<%@page import="DAO.ExcluirDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Excluir Registro</title>
    </head>
    <body>
        <%
            String mensagem;

            try {
                int id = Integer.parseInt(request.getParameter("id"));
                ExcluirDAO ex = new ExcluirDAO();
                mensagem = ex.Excluir(id) ? "Registro excluído com sucesso!" : "Não foi possível excluir esse registro.";
            } catch (Exception e) {
                mensagem = "Não foi possível excluir esse registro.";
            }
        %>
        <script>
            alert("<%= mensagem %>");
            window.location.href = "Listar.jsp";
        </script>
    </body>
</html>
