package DAO;

import conexao.ConexaoBD;
import java.sql.*;

public class ExcluirDAO {

    public boolean Excluir(int id) throws ClassNotFoundException {

        try (Connection conexao = ConexaoBD.conectar();
             PreparedStatement sql = conexao.prepareStatement("delete from Sobrevivente where id = ?")) {

            sql.setInt(1, id);
            return sql.executeUpdate() > 0;

        } catch (SQLException e) {
            System.out.println("Erro: " + e);
            return false;
        }
    }
}
