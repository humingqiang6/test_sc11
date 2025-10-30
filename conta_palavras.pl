#!/usr/bin/perl
use strict;
use warnings;

# Texto de exemplo - você pode modificar este texto conforme necessário
my $texto = "Este é um exemplo de texto para contar palavras. Este texto contém várias palavras repetidas e outras diferentes. A contagem de palavras é feita usando um hash em Perl.";

# Cria um hash para armazenar a contagem de cada palavra
my %contagem_palavras;

# Converte o texto para minúsculas e divide em palavras
$texto = lc($texto);
my @palavras = split(/\s+/, $texto);

# Remove pontuação das palavras e conta
foreach my $palavra (@palavras) {
    # Remove pontuação no início e no final da palavra
    $palavra =~ s/^[^a-zA-Z0-9áéíóúàãõâêôç]+|[^a-zA-Z0-9áéíóúàãõâêôç]+$//g;
    
    # Se a palavra não estiver vazia, incrementa a contagem
    if ($palavra) {
        $contagem_palavras{$palavra}++;
    }
}

# Gera um nome de arquivo aleatório
my $nome_arquivo = "contagem_palavras_" . int(rand(10000)) . ".txt";

# Abre o arquivo para escrita
open(my $fh, '>', $nome_arquivo) or die "Não foi possível abrir o arquivo '$nome_arquivo': $!";

# Escreve a contagem de palavras no arquivo
print $fh "Contagem de palavras:\n";
print $fh "=" x 20 . "\n";
foreach my $palavra (sort keys %contagem_palavras) {
    print $fh "$palavra: $contagem_palavras{$palavra}\n";
}

close($fh);

print "Contagem de palavras salva em: $nome_arquivo\n";
print "Conteúdo do hash:\n";
foreach my $palavra (sort keys %contagem_palavras) {
    print "$palavra => $contagem_palavras{$palavra}\n";
}