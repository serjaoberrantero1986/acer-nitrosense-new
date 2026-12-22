# NitroControl

Aplicativo independente em C# e WPF para Windows 11 x64. O primeiro alvo é o Acer Nitro V16 ANV16-I31. Queremos que o botão físico alterne entre Silencioso com ventilação automática e Turbo com ventilação máxima na tomada. O nome é provisório. Projeto experimental sem vínculo com a Acer.

**Comece por [STATUS.md](STATUS.md)** para saber onde retomar. Consulte o [cronograma](CRONOGRAMA.md), o [registro técnico](EVIDENCIAS.md) e as [instruções para agentes](AGENTS.md).

## Retomar em outro computador

Cole no agente com acesso ao GitHub

> Acesse https://github.com/serjaoberrantero1986/acer-nitrosense-new, leia AGENTS.md e STATUS.md e continue a próxima etapa do cronograma. Informe os testes executados e atualize o ponto de retomada.

Para trabalhar localmente

```sh
git clone https://github.com/serjaoberrantero1986/acer-nitrosense-new.git
cd acer-nitrosense-new
git status
```

Em uma cópia existente, confira as mudanças locais antes de usar `git pull --ff-only`. Para publicar alterações é necessário acesso de escrita.

## Prévia histórica 0.1

[Fontes originais](NitroControl_0.1/) recuperadas do pacote NitroControl_0.1.zip. A compilação ainda precisa ser validada. No Windows x64, com .NET Framework 4.x, compilador e bibliotecas WPF disponíveis, execute em um terminal comum

```bat
cd NitroControl_0.1
Compilar_e_abrir.cmd
```

O comando tenta compilar e abrir a demonstração. Fique na demonstração, sem elevar privilégios. CPU e memória usam APIs do Windows. As hélices são ilustrativas. Não há medição de RPM nesta versão.

**Não use a prévia como controlador diário.** O botão de controle real habilita gravações WMI e no Registro. O aplicativo ainda depende do NitroSense para ler o modo. Mantenha o software e os serviços da Acer instalados. Não execute o AutoFan e o NitroControl simultaneamente. As orientações atuais de teste em STATUS.md prevalecem sobre o guia histórico do pacote.
