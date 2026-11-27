package conexao;

import java.sql.*;

public class ConexaoBD {

    public static Connection conectar() throws ClassNotFoundException {

        Connection conexao = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conexao = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/daysgonebd?useUnicode=true&characterEncoding=UTF-8&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                    "root", "");
            return conexao;
        } catch (SQLException e) {
            System.out.println("error: " + e);
        }

        return conexao;
    }
}
