# Quarta do MikroTik - Episodio 002
# Monitoramento de link com Netwatch
# Validado em laboratorio virtual (EVE-NG/CHR, RouterOS 6.49.8) em 19/12/2026
#
# Edite o IP abaixo para o host que voce quer vigiar
# (gateway do provedor, outro lado do enlace, etc.)

:local hostAlvo "8.8.8.8"
:local comentario "quarta-mikrotik-002"

:if ([:len [/tool netwatch find comment=$comentario]] > 0) do={
    :log warning "QUARTA-MIKROTIK: entrada Netwatch ja existe, nada foi alterado"
} else={
    /tool netwatch add host=$hostAlvo interval=30s timeout=3s \
        up-script=":log info \"QUARTA-MIKROTIK: link UP\"" \
        down-script=":log warning \"QUARTA-MIKROTIK: link DOWN\"" \
        comment=$comentario
    :log info "QUARTA-MIKROTIK: monitoramento de link criado"
}
