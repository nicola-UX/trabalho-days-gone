# Projeto JavaWeb – Days Gone (baseado no projeto Chaves)

Mesmo formato do projeto da aula: projeto NetBeans (Ant) com JSP + classes DAO, MySQL em `localhost:3306`,
usuário `root` sem senha e o driver `mysql-connector-java-8.0.13`.

## Como executar
1. No MySQL (XAMPP), execute o arquivo `Banco de Dados Days Gone.sql` (cria o banco `daysgonebd` e a tabela `Sobrevivente`).
2. NetBeans: *Arquivo > Abrir Projeto* e escolha a pasta `ProjDaysGone`. Se pedir um servidor, selecione o Apache Tomcat.
3. Coloque as fotos na pasta `web/Imagens` (nomes no `LEIA-ME.txt` dessa pasta).
4. Clique com o botão direito no projeto > *Executar*. Endereço: `http://localhost:8080/ProjDaysGone/`

## Equivalência com o projeto Chaves
| Chaves | Days Gone |
|---|---|
| `model/VilaChaves` | `model/DaysGone` (e `model/Quiz` com perguntas e alternativas) |
| tabela `Barril` | tabela `Sobrevivente` (com `id`) |
| `Cadastro.html` + `Cadastro.jsp` | `Quiz.jsp` + `Cadastro.jsp` |
| `Listar.jsp` | `Listar.jsp` (relatório 1: cada usuário e suas respostas) |
| `EditarRegistro.jsp` / `SalvarEdicao.jsp` | iguais (a edição agora usa botões de opção) |
| `ExcluirRegistro.jsp` | `ExcluirRegistro.jsp` |
| `RelatorioResumo.jsp` | `RelatorioResumo.jsp` (relatório 2: total e percentuais) |

## Roteiro do vídeo narrado (5 a 7 min)
1. Apresentação: nome, curso, tema Days Gone e o projeto Chaves usado como base.
2. Banco de dados: o script SQL e a tabela `Sobrevivente` (nome, email e R1 a R8).
3. Código: `ConexaoBD`, `model/DaysGone`, `model/Quiz` e os DAOs (Cadastrar, Editar, Excluir, Consultar, Relatório).
4. Site: rolar a página inicial mostrando textos, fotos e efeitos (banner com neblina, título piscando, aparecer ao rolar, contadores, hover).
5. Quiz: responder as 8 perguntas, enviar e mostrar a mensagem de acertos.
6. Listar: mostrar o relatório 1, editar um registro e excluir outro.
7. Relatório: mostrar o total de entrevistados e os percentuais por alternativa.
8. Conclusão: dificuldades e aprendizados.
