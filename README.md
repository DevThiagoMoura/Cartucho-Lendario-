# Cartucho Lendário – Gestão de Loja de Games

Trabalho final da disciplina: sistema web em **Blazor Server (.NET 10)** com **Bootstrap** e
**MySQL via Entity Framework Core**.

**Integrantes:** Thiago, Daniélly e Alencar

## Problema e usuário

Uma loja que vende jogos e videogames (novos, usados e raros) precisa controlar o catálogo, o estoque,
quem fornece cada jogo e quais itens são raros. O Cartucho Lendário é usado pelo funcionário da loja:
ele cadastra videogames, jogos e fornecedores, marca os itens raros, e tudo aparece na
**Vitrine**, a tela que mostra os produtos como no site da loja.

## Entidades e relações

```
Videogame (1) ──── (N) Jogo (N) ──── (1) Fornecedor
```

| Entidade | Campos principais | Relação |
|---|---|---|
| **Videogame** | Nome, Fabricante, Ano, Preço, Estoque, Condição, Raro, Imagem | Um videogame é a plataforma de vários jogos |
| **Jogo** | Título, Gênero, Ano, Preço, Estoque, Condição, Raro, Imagem, Descrição, `VideogameId`, `FornecedorId` | Pertence a um videogame e a um fornecedor |
| **Fornecedor** | Nome, CNPJ, E-mail, Telefone, Cidade | Um fornecedor entrega vários jogos |

As duas chaves estrangeiras usam `DeleteBehavior.Restrict`: não dá para excluir um videogame ou um fornecedor
que ainda tem jogos.

## Telas

| Rota | Tela |
|---|---|
| `/` | Início: apresentação, totais (jogos, videogames, raros, fornecedores) e raridades em destaque |
| `/vitrine` | Vitrine estilo site: cards com capa, preço, selo de raro; busca, filtros e ordenação |
| `/jogos` | Listagem de jogos com busca, filtro por videogame e "só raros" |
| `/jogos/novo` · `/jogos/editar/{id}` | Cadastro / edição de jogo, com prévia do card |
| `/jogos/{id}` | Página do produto (detalhes do jogo) |
| `/videogames` | Listagem de videogames |
| `/videogames/novo` · `/videogames/editar/{id}` | Cadastro / edição de videogame |
| `/videogames/{id}` | Detalhes do videogame e seus jogos |
| `/fornecedores` | Listagem de fornecedores |
| `/fornecedores/novo` · `/fornecedores/editar/{id}` | Cadastro / edição de fornecedor |

CRUD completo nas três entidades.

## Componentes próprios (`CartuchoLendario/Components`)

| Componente | Técnicas | Onde é usado |
|---|---|---|
| `Cartao` | `[Parameter]` + `ChildContent` | Todas as telas |
| `CabecalhoPagina` | `[Parameter]` + `ChildContent` | Todas as telas (exceto Início) |
| `CartaoResumo` | `[Parameter]` | Início (4 vezes) |
| `AvisoVazio` | `ChildContent` | Listas e detalhes |
| `ConfirmarExclusao` | `[Parameter]` + `ChildContent` + `EventCallback` | Jogos, Videogames, Fornecedores |
| `TabelaJogos` | `[Parameter]` + `EventCallback<Jogo>` | `/jogos` e `/videogames/{id}` |
| `CardProduto` | `[Parameter]` | Vitrine, Início, detalhes e prévia dos cadastros |
| `SelosProduto` | `[Parameter]` | Tabelas e detalhes |
| `CampoFormulario<TValor>` | `[Parameter]` + `ChildContent` (genérico) | Todos os formulários |
| `InputMascara` | herda `InputBase<string>` | CNPJ, e-mail e telefone |
| `InputMoeda` | herda `InputBase<decimal>` | Preço de jogos e videogames |

Nenhum componente acessa o banco: quem usa o `CartuchoContext` são as páginas.
As máscaras são aplicadas por `wwwroot/js/mascaras.js` enquanto o usuário digita.

## Como executar em qualquer computador

Pré-requisitos: [.NET 10 SDK](https://dotnet.microsoft.com/download/dotnet/10.0), MySQL Server 8 (com o MySQL Workbench)
e Git. No Visual Studio, a carga de trabalho "ASP.NET e desenvolvimento Web".

1. Baixe o projeto:
   ```powershell
   git clone https://github.com/SEU-USUARIO/SEU-REPO.git
   cd SEU-REPO
   ```
2. Se a senha do seu MySQL não for `root`, troque em `CartuchoLendario/appsettings.json`
   (`ConnectionStrings:CartuchoLendario`). **Não suba essa alteração para o GitHub.**
3. Crie o banco e as tabelas pela migration (sem SQL manual):
   ```powershell
   dotnet tool restore
   dotnet ef database update --project CartuchoLendario
   ```
4. Carregue os dados do grupo (10 jogos, 7 videogames, 2 fornecedores):
   ```powershell
   powershell -ExecutionPolicy Bypass -File banco\importar-dados.ps1
   ```
   Senha diferente de `root`: acrescente `-Senha "suasenha"` no fim.
5. Rode a aplicação e acesse http://localhost:5272:
   ```powershell
   dotnet run --project CartuchoLendario
   ```
   No Visual Studio: abra `CartuchoLendario.slnx` e rode com o perfil **http**.

## Banco de dados compartilhado entre o grupo

Cada computador tem o **seu próprio** MySQL. Os dados ficam salvos nele e continuam lá quando o app é
reiniciado. Para todos terem os **mesmos** dados, o grupo troca o arquivo `banco/dados.sql`:

| Situação | Comando (na pasta do projeto) |
|---|---|
| Cadastrei coisas novas e quero mandar para o grupo | `powershell -ExecutionPolicy Bypass -File banco\exportar-dados.ps1` e depois commit + push do `banco/dados.sql` |
| Quero receber os dados que o grupo mandou | `git pull` e depois `powershell -ExecutionPolicy Bypass -File banco\importar-dados.ps1` |
| Quero o banco vazio (ex.: demonstração ao vivo) | `powershell -ExecutionPolicy Bypass -File banco\importar-dados.ps1 -SoLimpar` |

O `importar-dados.ps1` **substitui** os dados da máquina pelos do arquivo. Combine quem exporta por último
para ninguém perder cadastros. O arquivo só tem os dados (INSERTs); as tabelas continuam sendo criadas pela migration.

Sem os scripts, dá para fazer pelo MySQL Workbench: *Server → Data Export* (só os dados das tabelas
`fornecedores`, `videogames` e `jogos`) e *Server → Data Import* do arquivo `banco/dados.sql`.

As imagens dos produtos ficam em `CartuchoLendario/wwwroot/imagens` e o banco guarda só o caminho (ex.: `/imagens/gta-san-andreas.jpg`).
Também é possível colar um link da internet (https://...) no campo **Imagem**.
