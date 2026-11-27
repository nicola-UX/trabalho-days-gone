package DAO;

import conexao.ConexaoBD;
import java.sql.*;

public class RelatorioDAO {

    public int contarEntrevistados() {

        int total = 0;

        try (Connection conexao = ConexaoBD.conectar();
             PreparedStatement sql = conexao.prepareStatement("Select count(*) as total from Sobrevivente");
             ResultSet lista = sql.executeQuery()) {

            if (lista.next()) {
                total = lista.getInt("total");
            }

        } catch (Exception e) {
            System.out.println("Erro ao contar os entrevistados: " + e);
        }

        return total;
    }

    public int contarRespostasPorOpcao(String colunaPergunta, int opcao) {

        int quant = 0;

        // só aceita R1 a R8 (o nome da coluna não pode ser passado por "?")
        if (!colunaPergunta.matches("R[1-8]")) {
            return 0;
        }

        try (Connection conexao = ConexaoBD.conectar();
             PreparedStatement sql = conexao.prepareStatement(
                "Select count(*) as qtd from Sobrevivente WHERE " + colunaPergunta + " = ?")) {

            sql.setInt(1, opcao);
            try (ResultSet lista = sql.executeQuery()) {
                if (lista.next()) {
                    quant = lista.getInt("qtd");
                }
            }

        } catch (Exception e) {
            System.out.println("Erro ao contar a opção: " + e);
        }

        return quant;
    }
}
