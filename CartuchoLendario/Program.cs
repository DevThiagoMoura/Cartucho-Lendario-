using System.Globalization;
using Microsoft.EntityFrameworkCore;
using CartuchoLendario.Components;
using CartuchoLendario.Data;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddRazorComponents()
    .AddInteractiveServerComponents();

// A string de conexão vem do appsettings.json (ConnectionStrings:CartuchoLendario),
// nunca escrita aqui no C#.
var connectionString = builder.Configuration.GetConnectionString("CartuchoLendario")
    ?? throw new InvalidOperationException("String de conexão 'CartuchoLendario' não encontrada no appsettings.json.");

// Fábrica de contextos: em Blazor Server cada operação cria um DbContext
// curto (await using), em vez de um único contexto vivo durante todo o circuito.
builder.Services.AddDbContextFactory<CartuchoContext>(options =>
    options.UseMySQL(connectionString));

var app = builder.Build();

// Datas em dd/MM/yyyy e dinheiro em R$ em todas as telas.
var ptBr = new CultureInfo("pt-BR");
CultureInfo.DefaultThreadCurrentCulture = ptBr;
CultureInfo.DefaultThreadCurrentUICulture = ptBr;
app.UseRequestLocalization(new RequestLocalizationOptions()
    .SetDefaultCulture("pt-BR")
    .AddSupportedCultures("pt-BR")
    .AddSupportedUICultures("pt-BR"));

if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Error", createScopeForErrors: true);
    app.UseHsts();
}
app.UseStatusCodePagesWithReExecute("/not-found", createScopeForStatusCodePages: true);
app.UseHttpsRedirection();

app.UseAntiforgery();

app.MapStaticAssets();
app.MapRazorComponents<App>()
    .AddInteractiveServerRenderMode();

app.Run();
