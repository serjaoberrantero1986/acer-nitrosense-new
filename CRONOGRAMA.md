# Cronograma de execução do NitroControl

Plano de 22/12/2026. S1 começa quando o desenvolvimento for retomado. Estimativa de 12 semanas de trabalho, uma pessoa com apoio do agente, 8–12 horas semanais, total de 96–144 h. Datas relativas permitem pausas sem perder a sequência. Espera por equipamento e incompatibilidades podem estender o calendário. Nenhum agendamento automático foi criado.

O agente implementa, testa em ambiente disponível e documenta. O proprietário avalia o visual e executa os ensaios físicos no ANV16-I31 quando necessário. Em outro PC, avançar com demonstração, simulação, testes e documentação. Registrar a validação física pendente.

| Etapa | Janela | Depende de | Trabalho em ordem de execução | Critério de saída |
|---|---|---|---|---|
| W00 • Fundação | Concluída | — | Recuperar prévia, registrar decisões, riscos, cronograma e retomada | Código e documentos acessíveis na main |
| W01 • Compilação | S1 | W00 | Inventariar dependências, reproduzir build x64, separar compilação de inicialização, estruturar solução e testes. Preservar o pacote original como referência no histórico | Clone limpo compila em Windows, abre demonstração sem admin, troca abas e fecha. Registrar ambiente e erros |
| W02 • Simulador | S2 | W01 | Separar interface, regras, energia, armazenamento e adaptador Acer. Injetar relógio e adaptador falso. Criar exemplos JSON mínimos para 0, 5, inválido e múltiplos perfis | Testes automatizados cobrem troca rápida, erro WMI, bateria, arquivo em substituição e retomada. Zero escrita real na demonstração |
| W03 • Painel animado | S3 | W02 | Criar identidade e abertura animada, instrumentos CPU/RAM, hélices com aceleração, luz por perfil, foco por teclado e transições. Pausar renderização oculta | Prévia visual em Auto e Máximo, escalas 100% e 150%, movimento reduzido, sem corte. Medir CPU/RAM visível e minimizado |
| W04 • Leitura Acer | S4 | W02 | Verificar modelo, alimentação, instância WMI, DWORD e perfil único. Detectar substituição do arquivo e estabilizar leitura. Exibir fonte e idade dos dados | Capturar 0 → 5 → 0 pelo botão em três ciclos sem escrever. Ausência de Acer ou dados ambíguos desabilita controle |
| W05 • Controle real | S5 | W03–04 | Separar permissões da UI, limitar operações a Auto/Máximo, verificar antes e depois, restaurar em falhas. Impedir conflito com AutoFan. Disponibilizar desligamento explícito | Testar primeiro com falhas simuladas. Depois validar Auto → Máximo → Auto supervisionado, comparar Registro, WMI e resposta física. Confirmar recuperação |
| W06 • Automação 1.0 | S6 | W05 | Ligar acompanhamento opcional ao botão, permitir pausa manual, revalidar após login e suspensão, consultar WMI a cada 60 s em regime estável. Adicionar bandeja e início opcional reversível | Passar matriz abaixo em três logins, com e sem tomada, sem instância dupla. Liberar 1.0 assistida somente após validação real |
| W07 • Cenários | S7 | W06 | Criar perfis locais editáveis, atalhos globais configuráveis, detecção de colisões e aviso animado. Verificar códigos de Equilibrado e Desempenho antes de habilitar | Salvar, editar e restaurar perfis após reinício. Modos desconhecidos ficam indisponíveis. Atalho funciona sem roubar foco |
| W08 • Independência 1.5 | S8 | W04, W06 | Investigar eventos de desempenho e tecla N, leitura independente do JSON, temperaturas e RPM. Comparar com referências locais. Verificar se existe caminho suportado para mudar potência | Registrar matriz por recurso e evidência. Se faltar evento ou API confiável, manter integração assistida e atalhos. Não adivinhar parâmetros |
| W09 • AppSync 2.0 | S9–S10 | W07, capacidades de W08 | S9 implementar regras por executável, prioridade e restauração. S10 criar editor, tratar processos simultâneos, encerramento abrupto, minimização e mudança de fonte | Passar cenários abaixo em simulador e integração disponível. Sem controle independente de potência, limitar ação à ventilação e informar essa limitação |
| W10 • Estabilidade | S11 | W09 | Ensaiar jogos, suspensão, reconexão, ausência de sensores, erro do serviço, travamento, atualização e reversão. Medir consumo e latência com animações ligadas e desligadas | Publicar relatório por versão, corrigir perdas de controle, gravações em loop e travamentos antes de distribuir |
| W11 • Distribuição 3.0 | S12 | W10 | Preparar build reproduzível, pacote, guia, versão, integridade, desinstalação e recuperação. Avaliar substituição da interface Acer separadamente | Instalar e remover em ambiente de teste, verificar retorno a Auto e ausência de tarefas órfãs. Se W08 não comprovar independência, distribuir como complemento e adiar substituição integral |

## Matriz de aceitação

| ID | Procedimento | Resultado esperado |
|---|---|---|
| T01 | Iniciar em PC genérico sem admin, usar controles simulados e fechar | Nenhuma alteração no Registro, WMI, serviços ou tarefas do fabricante |
| T02 | Configuração ausente, inválida, dois perfis ou código desconhecido | Suspender novas ações automáticas, indicar motivo, recuperar em estado conhecido |
| T03 | Com fonte e um perfil, alternar Silencioso → Turbo → Silencioso | Confirmar Registro 0 → 1 → 0 e WMI 4100 → 8200 → 4100 em hexadecimal. Registrar latência e divergência da interface |
| T04 | Manter Turbo, observar 5, 20, 60 e 300 s. Repetir após login e suspensão | Registrar reversões, contar correções. Meta de operação estável sem regravação repetida |
| T05 | Desconectar e reconectar fonte, simular alimentação desconhecida | Auto fora da tomada, bloquear Máximo incerto, reler modo ao reconectar |
| T06 | Simular falha entre Registro e WMI, segunda instância e retorno inválido | Reverter alterações próprias quando possível, avisar sobre falha, impedir controladores concorrentes. Limite inicial de três correções em cinco minutos por modo |
| T07 | Abrir launcher, jogo A, jogo B, minimizar, escolher manualmente, fechar em ordem inversa e repetir em outra ordem | Launcher ignorado por padrão. Restrição de energia prevalece, depois escolha manual, regra prioritária e perfil anterior. Minimização configurável. Não restaurar cenário de processo encerrado |
| T08 | Sair normalmente, simular falha, remover início automático e desinstalar | Verificar Auto, indicar recuperação manual se necessário, preservar componentes Acer e preferências alheias |

## Registro por entrega

Usar em STATUS.md uma linha por ensaio com data, versão ou commit, ID, ambiente, tipo de evidência, resultado observado e pendência. Diferenciar código revisado, teste simulado, execução Windows e teste físico. Não divulgar logs brutos. Encerrar cada etapa com commit identificável, atualização do próximo passo e verificação remota. Um prazo vencido não substitui um teste.
