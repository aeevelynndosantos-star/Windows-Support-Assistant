# Windows Support Assistant

## Apresentação

O Windows Support Assistant é um menu em PowerShell que reúne tarefas
comuns de suporte técnico. Em vez de decorar comandos, o técnico escolhe
o número da opção desejada.

## Requisitos

- Windows 10 ou 11 com Windows PowerShell 5.1.
- Internet para abrir pelo link.
- PowerShell como administrador para as opções de reparo e de serviços.

## Como executar

### Pelo link

Abra o PowerShell, cole o comando abaixo e pressione Enter:

    irm https://raw.githubusercontent.com/aeevelynndosantos-star/Windows-Support-Assistant/main/Windows-Support-Assistant/online.ps1 | iex

O projeto é baixado em uma pasta temporária, que é removida ao sair pela
opção 0 do menu principal. Os relatórios são copiados para a pasta
Relatorios-Suporte, na Área de Trabalho.

### Pelos arquivos

Extraia o zip e dê dois cliques em Iniciar.bat. Os relatórios ficam na
pasta reports.

## Navegação

Digite o número da opção e pressione Enter. A opção 0 volta ao menu
anterior ou, no menu principal, encerra o programa.

## Funcionalidades

### Diagnóstico do Sistema

Informações do computador, hardware, Windows, memória, armazenamento,
placa-mãe e BIOS, tempo de atividade, verificação de integridade (requer
administrador) e diagnóstico completo.

### Gerenciamento de Rede

Configuração de rede, teste de internet, teste de DNS, adaptadores,
portas em escuta e limpeza do cache DNS.

### Manutenção do Windows

- Limpar temporários: apaga arquivos do usuário com mais de dois dias,
  após confirmação.
- Reparar imagem com DISM: requer administrador e pode demorar.
- Verificar disco: requer administrador.
- Abrir o Windows Update e a Limpeza de Disco.

### Segurança do Sistema

Status do Microsoft Defender e do Firewall, verificação rápida de vírus,
administradores locais e últimas atualizações.

### Gerenciamento de Dispositivos

Dispositivos com problema, dispositivos USB, impressoras, drivers e
Gerenciador de Dispositivos.

### Processos e Serviços

Processos que mais usam memória, lista de serviços, encerramento de
processo, reinício de serviço e do spooler de impressão. Os dois
reinícios requerem administrador.

### Relatórios e Exportações

Relatórios completo, de hardware, rede, programas, serviços, segurança e
armazenamento, além dos históricos. Cada relatório é salvo em arquivo de
texto, e o programa pergunta se deve abri-lo. Na execução pelo link, os
históricos valem apenas para a sessão atual.

### Ferramentas e Configurações

Atalhos para ferramentas do Windows, abertura das pastas de relatórios e
logs e limpeza do histórico de operações.

## Estrutura do projeto

| Item        | Função                              |
|-------------|-------------------------------------|
| main.ps1    | Carrega os scripts e abre o menu    |
| online.ps1  | Baixa e executa o projeto pelo link |
| Iniciar.bat | Atalho para execução local          |
| menus       | Um arquivo para cada menu           |
| scripts     | Funções separadas por categoria     |
| logs        | Histórico de operações              |
| reports     | Relatórios gerados                  |

## Como adicionar uma funcionalidade

Crie a função em um arquivo dentro de scripts e acrescente uma linha ao
menu correspondente:

    (Item 'Nome da opção' { Minha-Funcao })

## Solução de problemas

| Problema                        | O que fazer                                      |
|---------------------------------|--------------------------------------------------|
| Erro 404 pelo link              | Conferir o endereço e se o repositório é público |
| Arquivo main.ps1 não encontrado | Extrair o zip completo e conferir a pasta atual  |
| Opção exige administrador       | Abrir o PowerShell como administrador            |


## Autora

Evelyn dos Santos - [GitHub](https://github.com/aeevelynndosantos-star)
