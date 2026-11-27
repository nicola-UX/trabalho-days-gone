package DAO;

import conexao.ConexaoBD;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.DaysGone;

/** Consultas usadas pela listagem (relatório 1) e pela tela de edição. */
public class ConsultarDAO {

    private DaysGone montar(ResultSet lista) throws SQLException {
        DaysGone d = new DaysGone();
        d.setId(lista.getInt("id"));
        d.setNome(lista.getString("nome"));
        d.setEmail(lista.getString("email"));
        d.setR1(lista.getInt("R1"));
        d.setR2(lista.getInt("R2"));
        d.setR3(lista.getInt("R3"));
        d.setR4(lista.getInt("R4"));
        d.setR5(lista.getInt("R5"));
        d.setR6(lista.getInt("R6"));
        d.setR7(lista.getInt("R7"));
        d.setR8(lista.getInt("R8"));
        return d;
    }

    public List<DaysGone> listar() throws ClassNotFoundException, SQLException {
        List<DaysGone> resultado = new ArrayList<DaysGone>();
        try (Connection conexao = ConexaoBD.conectar();
             PreparedStatement sql = conexao.prepareStatement("select * from Sobrevivente order by id");
             ResultSet lista = sql.executeQuery()) {
            while (lista.next()) resultado.add(montar(lista));
        }
        return resultado;
    }

    /** Retorna o registro ou null se não existir. */
    public DaysGone buscar(int id) throws ClassNotFoundException, SQLException {
        try (Connection conexao = ConexaoBD.conectar();
             PreparedStatement sql = conexao.prepareStatement("select * from Sobrevivente where id = ?")) {
            sql.setInt(1, id);
            try (ResultSet lista = sql.executeQuery()) {
                return lista.next() ? montar(lista) : null;
            }
        }
    }
}
