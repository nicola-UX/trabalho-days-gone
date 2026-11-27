package DAO;

import conexao.ConexaoBD;
import java.sql.*;
import model.DaysGone;

public class CadastrarDAO {

    public boolean Cadastrar(DaysGone d) throws ClassNotFoundException, SQLException {

        try (Connection conexao = ConexaoBD.conectar();
             PreparedStatement sql = conexao.prepareStatement(
                "Insert into Sobrevivente (nome,email,R1,R2,R3,R4,R5,R6,R7,R8) values (?,?,?,?,?,?,?,?,?,?)")) {

            sql.setString(1, d.getNome());
            sql.setString(2, d.getEmail());
            sql.setInt(3, d.getR1());
            sql.setInt(4, d.getR2());
            sql.setInt(5, d.getR3());
            sql.setInt(6, d.getR4());
            sql.setInt(7, d.getR5());
            sql.setInt(8, d.getR6());
            sql.setInt(9, d.getR7());
            sql.setInt(10, d.getR8());
            return sql.executeUpdate() > 0;

        } catch (SQLException e) {
            System.out.println("Erro: " + e);
            return false;
        }
    }
}
