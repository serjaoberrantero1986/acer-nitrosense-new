# Memória técnica e decisões

## Por que existe

O Intel Core 5 210H com RTX 5060 atingiu aproximadamente 4,79 GHz. Nos ensaios anteriores houve limitação térmica durante picos, seguida de cerca de 79 °C a 44 W aos 90 s de carga de CPU. São observações desse equipamento, sem garantia para jogos ou outros modelos. O objetivo passou a ser personalizar ventilação e cenários. Não modificar potência, BIOS, firmware ou proteções térmicas.

## Evidência relatada pelo proprietário

Windows 11 Pro, ANV16-I31, BIOS 1.08, NitroSense 5.2.84.0 na época dos testes. AppSync desligado, um cenário, tecla em Ligar/deslig Turbo. A seleção de Silencioso restaura Automático, mas voltar ao Turbo pode manter Automático. O usuário quer alternar pelo botão, sem abrir menus.

| Origem | Silencioso | Turbo | Uso |
|---|---|---|---|
| `C:\ProgramData\OEM\NitroSense\ProfilePool\config.json` em `Scenario.profiles[0].opMode` | 0 | 5 | Comutação observada 0 → 5 → 0 |
| `C:\ProgramData\Acer\QA\settings.json` em `FanStatus` | 2 | 4 | Correlação observada, não mede RPM |

| Fonte da ventilação | Automático | Máximo |
|---|---|---|
| Mesmo JSON em `Scenario.profiles[0].fanControl.mode` | 0 | 1 |
| DWORD `HKLM\SOFTWARE\OEM\AcerAgentService\FanControl\CurrentFanMode` | 0 | 1 |
| WMI `root\wmi`, classe `AcerGamingFunction`, GetGamingFanBehavior com entrada 0x09 | 0x4100 | 0x8200 |
| SetGamingFanBehavior, entrada UInt64 | 0x410009 | 0x820009 |

Separar modo de desempenho, preferência salva, modo WMI e RPM. Comandos testados manualmente em PowerShell com resposta True e gmOutput 0. O proprietário ouviu a mudança física. Os dois ventiladores são comandados em conjunto. Não inferir códigos para controle percentual ou modos adicionais.

## Tentativas e decisões

- Plano e modo de energia do Windows permaneceram iguais. GetGamingMiscSetting com 0x0B devolveu 1 em ambas as posições. Não usar esses dados como gatilho.
- Porta local 46933 aceitou conexão, sem resposta interpretável ao teste. Causa desconhecida. Não depender do protocolo privado. UI Automation encontrou apenas Chrome_WidgetWin_1, sem controles expostos nos testes. Evitar cliques por coordenadas.
- Process Monitor mostrou substituição do JSON por arquivos temporários. Ler com tolerância a arquivos transitórios. Se usar FileSystemWatcher, cobrir renomeação, eventos duplicados e perdidos, mantendo reconciliação periódica.
- WMI isolado manteve Máximo por 10 s em um teste. Em outro, estava em Máximo aos 5 s e Automático aos 20 s. Não se identificou o processo responsável.
- Registro isolado em 1 manteve WMI em Auto. Registro + WMI mostrou Máximo aos 5, 30 e 60 s. Interface permaneceu em Auto. Um ensaio curto não prova causalidade nem persistência após reinício.
- Escrever 1 no JSON não acionou o hardware. O campo voltou a 0. Decisão de ler apenas. Não sincronizar a interface oficial à força.
- AutoFan em PowerShell foi o protótipo anterior. Versão 1.0 reagia à troca de modo e falhou após login. 1.1 acrescentou consultas de 5 s. 1.2 propôs 60 s em regime estável. 2.0 combinou Registro e WMI. Não presumir versão instalada, tarefa removida ou teste completo. O app C# é a linha de desenvolvimento atual.

## Experiência pretendida

Interface própria em português, escura, com laranja e vermelho, instrumentos circulares, iluminação e transições fluidas. Duas hélices aceleram e desaceleram suavemente. Mostrar a última leitura e a hora. Exibir indisponível quando faltar sensor. Sem telemetria externa, anúncios ou internet obrigatória. Priorizar consumo baixo em jogos e opção de movimento reduzido.

O botão de desempenho deve continuar útil. A tecla N poderá abrir o painel ou alternar cenários se houver evento confiável. Atalhos configuráveis são alternativa. Futuramente, Silencioso, Equilibrado e Desempenho usam Auto e Turbo usa Máximo na tomada por padrão. Os dois modos intermediários ainda exigem identificação. AppSync próprio deve restaurar escolhas anteriores e respeitar prioridade manual.
