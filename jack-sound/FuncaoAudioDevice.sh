# Nesse caso o SINK_NAME, já está setado manualmente quando chamamos a funcao AudioDeviceDefault com um argumento ($1), no script AudioDeviceDefault.sh, dentro do Menu.
# Ex: AudioDeviceDefault "USB Audio Device Estéreo analógico".

AudioDeviceDefault () {
local SINK_NAME="$1"

# Verifica se o dispositivo é bluetooth e se está conectado.
# Todos os dispositvos bluetooths, foram setados manualmente, quando chama a função AudioDeviceDefault. Ex.: AudioDeviceDefault "JBLClip5-Araujo" "bluetooth". O argumento 2 é chave pra definir se o dispositivo é bluetooth.

if [ -n "$2" -a "$2" = "bluetooth" ]; then # Valida se é bluetooth
  local mac=$(bluetoothctl devices | grep -i "$SINK_NAME" | awk '{print $2}') # Extrai o mac adress, através do SINK_NAME.
 
  # Se retornar o MAC e estiver conectado, filtra o ID e define como padrão. Caso não esteja conectado, efetua a conexão, filtra o ID e define como padrão. Obs.: Tem apenas uma particularidade com o echo dot, pois necessita aguardar 6 segundos para definir como audio padrão. Isso apenas se não tiver conectado.
  if [ -n "$mac" ]; then
    if bluetoothctl info "$mac" | grep -q "Connected: yes"; then
      :
    else
      bluetoothctl connect "$mac"
      [ "$SINK_NAME" = "Echo Dot-9QG" ] && sleep 6
    fi
  fi
fi

# Filtrando apenas o ID SINKS, do dispositivo definido acima.
local SINK_ID=$(wpctl status | awk -v name="$SINK_NAME" '
/^ ├─ Sinks:/,/^ ├─ Sources:/ {
  if ($0 ~ name) {
    for (i=1; i<=NF; i++) {
      if ($i ~ /^[0-9]+\./) {
        gsub(/\./,"",$i)
        print $i
        exit
      }
    }
  }
}')

# Caso não localize o ID, gera uma mensagem de erro informando. Pode ocorre se o dispositvo bluetooth estiver desligado ou fora do alcance.
[[ -z $SINK_ID ]] && zenity --error --text="Verifique se o dispositivo bluetooth ($SINK_NAME) está ligado." --title="ID não localizado!"

# Definindo o dispositivo como saída de áudio padrão. 
wpctl set-default "$SINK_ID"

}