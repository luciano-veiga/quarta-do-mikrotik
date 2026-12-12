# Quarta do MikroTik 001 - Backup automatico de configuracao
# Gera backup binario e exportacao em texto com identidade e data no nome.
# Teste em laboratorio antes de aplicar em producao.

:local identidade [/system identity get name]
:local data [/system clock get date]
:local hora [/system clock get time]

# Troca caracteres que nao podem ir no nome do arquivo
:local dataLimpa ""
:for i from=0 to=([:len $data] - 1) do={
    :local c [:pick $data $i]
    :if ($c = "/") do={ :set c "-" }
    :set dataLimpa ($dataLimpa . $c)
}

:local nome ($identidade . "-" . $dataLimpa)

:log info ("Backup automatico iniciado: " . $nome)

/system backup save name=$nome
/export file=$nome

:log info ("Backup automatico concluido: " . $nome . ".backup e " . $nome . ".rsc")
