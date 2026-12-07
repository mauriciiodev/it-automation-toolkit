# IT Automation Toolkit

[![Windows checks](https://github.com/mauriciiodev/it-automation-toolkit/actions/workflows/windows-checks.yml/badge.svg)](https://github.com/mauriciiodev/it-automation-toolkit/actions/workflows/windows-checks.yml)

Kit de ferramentas PowerShell para diagnóstico e inventário local de estações Windows. Projeto de portfólio voltado a suporte técnico e infraestrutura.

## Funcionalidades

| Script | Finalidade |
| --- | --- |
| `Get-SystemHealth.ps1` | Sistema operacional, CPU, memória e tempo de atividade |
| `Get-DiskHealth.ps1` | Capacidade, espaço livre e alertas informativos |
| `Get-ServiceHealth.ps1` | Estado dos serviços Windows selecionados |
| `Get-NetworkHealth.ps1` | IP, gateway e DNS locais |
| `Get-SoftwareInventory.ps1` | Inventário de software baseado no registro |
| `New-HealthReport.ps1` | Relatório HTML local de sistema, discos e serviços |

## Como executar

Requisitos: Windows 10/11 e Windows PowerShell 5.1 ou posterior.

Na raiz do repositório:

```powershell
.\Start-Toolkit.ps1
.\scripts\Get-SystemHealth.ps1
.\scripts\Get-DiskHealth.ps1 -WarningPercent 20
.\scripts\Get-ServiceHealth.ps1 -Name EventLog,Winmgmt
```

## Demonstração segura

```powershell
.\scripts\New-HealthReport.ps1 -Demo
```

Abra o HTML gerado na pasta `reports/`. O modo Demo utiliza apenas dados fictícios, sem consultar hardware ou serviços. A barra de capacidade demonstra a porcentagem de espaço livre.

Também é possível baixar o artefato **Relatorio-Demo** em uma execução bem-sucedida do [workflow Windows checks](https://github.com/mauriciiodev/it-automation-toolkit/actions/workflows/windows-checks.yml), após a atualização do CI. O artefato contém somente o relatório fictício.

## Arquitetura

```mermaid
flowchart LR
    A[Menu PowerShell] --> B[Scripts de diagnóstico]
    B --> C[Sistema e discos]
    B --> D[Serviços e rede]
    B --> E[Inventário de software]
    C --> F[Relatório HTML local]
    D --> F
```

O relatório atual agrega sistema, discos e serviços; os diagnósticos de rede e software podem ser executados separadamente.

## Qualidade e limites

- Os scripts de diagnóstico apenas consultam informações locais. O gerador cria um arquivo HTML.
- O GitHub Actions executa análise sintática, smoke tests e geração de relatório demonstrativo em Windows hospedado.
- Versão 0.3 preview. Não há alegação de implantação em produção; validação em estações Windows 10/11 continua pendente.
- Diagnóstico de rede não confirma acesso à internet. O inventário baseado no registro não cobre todos os aplicativos.

## Segurança e direitos

Não envie relatórios reais, credenciais ou informações de infraestrutura ao GitHub. Revise os dados antes de compartilhar. Não há licença de redistribuição concedida neste repositório.
