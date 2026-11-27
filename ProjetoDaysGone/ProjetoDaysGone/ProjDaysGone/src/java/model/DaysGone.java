package model;

public class DaysGone {
    private int id;
    private String nome;
    private String email;
    private int r1, r2, r3, r4, r5, r6, r7, r8;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getNome() { return nome; }
    public void setNome(String nome) { this.nome = nome; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public int getR1() { return r1; }
    public void setR1(int r1) { this.r1 = r1; }
    public int getR2() { return r2; }
    public void setR2(int r2) { this.r2 = r2; }
    public int getR3() { return r3; }
    public void setR3(int r3) { this.r3 = r3; }
    public int getR4() { return r4; }
    public void setR4(int r4) { this.r4 = r4; }
    public int getR5() { return r5; }
    public void setR5(int r5) { this.r5 = r5; }
    public int getR6() { return r6; }
    public void setR6(int r6) { this.r6 = r6; }
    public int getR7() { return r7; }
    public void setR7(int r7) { this.r7 = r7; }
    public int getR8() { return r8; }
    public void setR8(int r8) { this.r8 = r8; }

    /** Resposta da pergunta n (1 a 8). */
    public int getResposta(int n) {
        switch (n) {
            case 1: return r1;
            case 2: return r2;
            case 3: return r3;
            case 4: return r4;
            case 5: return r5;
            case 6: return r6;
            case 7: return r7;
            default: return r8;
        }
    }
}
