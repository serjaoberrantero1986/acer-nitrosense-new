# Ponto de retomada • 22/12/2026

**W00 concluída. Próxima etapa W01, compilação reproduzível da prévia 0.1.** W01–W11 pendentes. Consulte o [plano](CRONOGRAMA.md) e a [memória técnica](EVIDENCIAS.md). Não há versão estável publicada.

## Próxima sessão

1. Conferir a revisão atual e inspecionar NitroControl_0.1/Compilar_e_abrir.cmd, NitroControl.cs e LEIA-ME.txt. A prévia reúne Native, State, Controller, Dial, MainWindow e Entry em um arquivo.
2. Separar build de execução. Conferir referências WPF, System.Xaml, System.Management e System.Web.Extensions. Registrar compilador, versão do framework e saída de um build limpo. Se não houver Windows, preparar build e testes seguros e marcar a execução Windows pendente.
3. Testar em modo demonstração sem administrador. Conferir navegação, animação, consumo de CPU/RAM e encerramento. Não clicar em Ativar controle real. Registrar T01 e avançar para W02 conforme o cronograma.

## Riscos encontrados na leitura da prévia

- O controlador inicia com a janela. Revisar concorrência de solicitações manuais e atualização, erros no encerramento e bloqueio do mutex compartilhado com AutoFan.
- O código consulta o JSON a cada segundo e faz reconciliação WMI a cada 60 s. Não implementa ainda observação por evento, remapeamento direto da tecla, AppSync ou controle de potência independente.
- Antes dos ensaios físicos, revisar consentimento, restauração após falha parcial, estado obsoleto e retorno à bateria. Confirmar localmente se a antiga tarefa Nitro AutoFan existe e está parada. Não presumir que o usuário executou a desinstalação.
- O histórico de testes em PowerShell não valida o executável C#. Último teste relatado de edição externa do JSON terminou com JSON 0, Registro 0 e WMI 0x4100. O estado atual do PC é desconhecido.

## Diário

| Data | Etapa | Evidência | Resultado | Próxima ação |
|---|---|---|---|---|
| 22/12/2026 | W00 | Inspeção do pacote 0.1 e relatos do proprietário | Prévia recuperada, decisões e testes documentados. Sem compilação Windows ou acesso físico nesta etapa | W01, item 1 |
