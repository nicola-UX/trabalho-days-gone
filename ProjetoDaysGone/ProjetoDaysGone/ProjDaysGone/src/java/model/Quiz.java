package model;

/** Perguntas, alternativas (1 a 4) e gabarito do quiz. Usadas pelo formulário, pela edição e pelos relatórios. */
public class Quiz {

    public static final String[] COLUNAS = {"R1", "R2", "R3", "R4", "R5", "R6", "R7", "R8"};

    public static final String[] PERGUNTAS = {
        "Qual é o nome do protagonista de Days Gone?",
        "Qual estúdio desenvolveu Days Gone?",
        "Em que estado dos EUA se passa a história do jogo?",
        "Como se chamam as criaturas infectadas do jogo?",
        "Quem é o melhor amigo de Deacon e também motociclista?",
        "Qual é o nome do clube de motociclistas de Deacon?",
        "Qual é o nome da esposa de Deacon?",
        "Em que ano Days Gone foi lançado para o PlayStation 4?"
    };

    public static final String[][] ALTERNATIVAS = {
        {"Joel Miller", "Deacon St. John", "Nathan Drake", "Ethan Winters"},
        {"Naughty Dog", "Insomniac Games", "Bend Studio", "Guerrilla Games"},
        {"Oregon", "Texas", "Flórida", "Nevada"},
        {"Walkers", "Clickers", "Necromorfos", "Freakers"},
        {"Iron Mike", "Copeland", "Boozer", "Rikki"},
        {"Marauders", "Rippers", "Sentinelas", "Mongrels MC"},
        {"Aloy", "Sarah", "Ellie", "Rikki"},
        {"2017", "2018", "2019", "2021"}
    };

    /** Alternativa correta de cada pergunta (1 a 4). */
    public static final int[] GABARITO = {2, 3, 1, 4, 3, 4, 2, 3};

    /** Texto da alternativa: pergunta de 1 a 8, opção de 1 a 4. */
    public static String alternativa(int pergunta, int opcao) {
        if (pergunta < 1 || pergunta > 8 || opcao < 1 || opcao > 4) return "";
        return ALTERNATIVAS[pergunta - 1][opcao - 1];
    }
}
