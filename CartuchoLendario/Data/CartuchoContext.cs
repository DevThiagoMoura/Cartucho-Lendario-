using CartuchoLendario.Models;
using Microsoft.EntityFrameworkCore;

namespace CartuchoLendario.Data;

// O DbContext é a "sessão" com o banco: abre a conexão, acompanha as
// mudanças feitas nos objetos e as transforma em SQL no SaveChanges.
public class CartuchoContext(DbContextOptions<CartuchoContext> options) : DbContext(options)
{
    // Cada DbSet vira uma tabela.
    public DbSet<Fornecedor> Fornecedores => Set<Fornecedor>();
    public DbSet<Videogame> Videogames => Set<Videogame>();
    public DbSet<Jogo> Jogos => Set<Jogo>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Fornecedor>(f =>
        {
            f.Property(x => x.Nome).HasMaxLength(100);
            f.Property(x => x.Cnpj).HasMaxLength(18);
            f.Property(x => x.Email).HasMaxLength(120);
            f.Property(x => x.Telefone).HasMaxLength(20);
            f.Property(x => x.Cidade).HasMaxLength(60);
            f.HasIndex(x => x.Cnpj).IsUnique(); // dois fornecedores não podem ter o mesmo CNPJ
        });

        modelBuilder.Entity<Videogame>(v =>
        {
            v.Property(x => x.Nome).HasMaxLength(80);
            v.Property(x => x.Fabricante).HasMaxLength(30);
            v.Property(x => x.Condicao).HasMaxLength(20);
            v.Property(x => x.ImagemUrl).HasMaxLength(500);
            v.Property(x => x.Preco).HasPrecision(10, 2);
        });

        modelBuilder.Entity<Jogo>(j =>
        {
            j.Property(x => x.Titulo).HasMaxLength(100);
            j.Property(x => x.Genero).HasMaxLength(30);
            j.Property(x => x.Condicao).HasMaxLength(20);
            j.Property(x => x.Descricao).HasMaxLength(500);
            j.Property(x => x.ImagemUrl).HasMaxLength(500);
            j.Property(x => x.Preco).HasPrecision(10, 2);

            // RELAÇÃO 1: Videogame (1) ---- (N) Jogo
            // Restrict: não deixa apagar um videogame que ainda tem jogos.
            j.HasOne(x => x.Videogame)
             .WithMany(v => v.Jogos)
             .HasForeignKey(x => x.VideogameId)
             .OnDelete(DeleteBehavior.Restrict);

            // RELAÇÃO 2: Fornecedor (1) ---- (N) Jogo
            j.HasOne(x => x.Fornecedor)
             .WithMany(f => f.Jogos)
             .HasForeignKey(x => x.FornecedorId)
             .OnDelete(DeleteBehavior.Restrict);
        });
    }
}
