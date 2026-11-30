# Cartucho Lendário – Gestão de Loja de Games

Trabalho final da disciplina: sistema web em **Blazor Server (.NET 10)** com **Bootstrap** e
**MySQL via Entity Framework Core**.

**Integrantes:** Thiago e Daniélly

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

## Como executar

Pré-requisitos: .NET 10 SDK e MySQL 8 rodando.

1. Ajuste usuário e senha do MySQL em `CartuchoLendario/appsettings.json` (`ConnectionStrings:CartuchoLendario`).
2. Crie o banco e as tabelas pela migration (sem SQL manual):
   ```bash
   dotnet tool restore
   dotnet ef database update --project CartuchoLendario
   ```
3. Rode a aplicação:
   ```bash
   dotnet run --project CartuchoLendario
   ```
4. Acesse http://localhost:5272

No Visual Studio: abra `CartuchoLendario.slnx` e rode com o perfil **http**. As migrations também podem ser
aplicadas pelo *Package Manager Console* com `Update-Database`.

As imagens dos produtos são links (campo **Imagem**), por exemplo capas da Wikipédia: o app não guarda arquivos.
