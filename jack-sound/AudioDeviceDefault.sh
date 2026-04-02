#!/bin/bash
#
#============================================================
# Scripts: jack-sound/
#          ├── AudioDeviceDefault.sh
#          ├── FuncaoAudioDevice.sh
#          ├── README.md
#          └── assets/
#              └── screenshot.png
#              └── demo.gif
#
# Descriçao: Intitulado, Jack Sound. Exibe dispositivos de áudio previamente configurados para definir como dispositivo de saída de áudio padrão, através de menu gráfico e interativo usando o Zenity. Obs.: necessita do Zenity, já instalado.
#
# Autor: Jackson Araújo
# Contato: jks_84@hotmail.com
# Data: 01-04-2026
# Versão: 1.0
# ============================================================
#
# Uso:
#   ./AudioDeviceDefault.sh
#
# Requisitos:
#   - bash 5.2.21(1)
#
# ============================================================

# Descobre o caminho absoluto (diretório pai) onde o script está salvo, independentemente de onde você o chamou no terminal.
DIR="$(cd "$(dirname "$0")" && pwd)" 

# Importar e carregar a função que está dentro de outro arquivo (FuncaoAudioDevice.sh). No mesmo diretório do script principal.
source "$DIR/FuncaoAudioDevice.sh"

# Descobrindo a nomeclatura do dispositivo de áudio.
# Através do comando: wpctl status, irá visualizar o dispositivo desejado. Localizado em : AUDIO > SINKS. Copie e cole no SINK_NAME, abaixo. Obs.: o dispositivo padrão é sinalizado com asterisco (*). 

# Menu gráfico e interativo, usando o Zenity. Ele exibe o device padrão de áudio e exibe opçoes para selecionar qual o dispositvo deseja selecionar como dispositivo de áudio padrão. 
Menu () {
    local devices_sinknames=(
                             "Built-in Audio Estéreo analógico" 
                             "USB Audio Device Estéreo analógico" 
                             "JBL TUNE110BT" 
                             "JBL E45BT" 
                             "JBLClip5-Araujo" 
                             "M10" 
                             "Echo Dot-9QG"
                             )

    local device_texto_sinkname=(
                                 "Edifier 1280DB - P2"
                                 "Alto Falantes - USB"
                                 "JBL Tune 110 - BT"
                                 "JBL E45 - BT"
                                 "JBL Clip 5 - BT"
                                 "M10"
                                 "Echo Dot-9QG"
                                )

    local tipo_device="bluetooth"

    local segundos=2

    while true
    do
        local audio_default=$(wpctl inspect @DEFAULT_AUDIO_SINK@ | awk -F '"' '/node.description/ {print $2}')
        local opcao=$(zenity --list \
            --hide-header \
            --title "Jack Sound" \
            --text "<span font='10' weight='bold'>Audio padrão:</span>\n$audio_default\n\nDefina o dispositivo de áudio padrão:" \
            --column "ID" --column "Device" --hide-column=1\
            1 "Edifier :   1280DB   :  P2" \
            2 "Clone  :  Falantes   :  USB" \
            3 " JBL    :   Tune110   :  Bluetooth" \
            4 " JBL    :      E45      :  Bluetooth" \
            5 " JBL    :     Clip5     :  Bluetooth" \
            6 " M10    :     TWS     :  Bluetooth" \
            7 "Alexa   :  EchoDot  :  Bluetooth" \
            0 "Sair" \
            --width=250 --height=510)

        

        # Opções do Menu, onde estão pré-configurados os dispositivo de aúdio com seu respectivos SINK_NAME. Ex.: funcao "SINK_NAME". Caso seja bluetooth: funcao "SINK_NAME" "bluetooth"
        
        case "$opcao" in
            1) AudioDeviceDefault "${devices_sinknames[0]}" \
            && zenity --info --text="${device_texto_sinkname[0]}" --timeout=$segundos ;;
            2) AudioDeviceDefault "${devices_sinknames[1]}" \
            && zenity --info --text="${device_texto_sinkname[1]}" --timeout=$segundos ;;
            3) AudioDeviceDefault "${devices_sinknames[2]}" "$tipo_device" \
            && zenity --info --text="${device_texto_sinkname[2]}" --timeout=$segundos ;;
            4) AudioDeviceDefault "${devices_sinknames[3]}" "$tipo_device" \
            && zenity --info --text="${device_texto_sinkname[3]}" --timeout=$segundos ;;
            5) AudioDeviceDefault "${devices_sinknames[4]}" "$tipo_device" \
            && zenity --info --text="${device_texto_sinkname[4]}" --timeout=$segundos ;;
            6) AudioDeviceDefault "${devices_sinknames[5]}" "$tipo_device" \
            && zenity --info --text="${device_texto_sinkname[5]}" --timeout=$segundos ;;
            7) AudioDeviceDefault "${devices_sinknames[6]}" "$tipo_device" \
            && zenity --info --text="${device_texto_sinkname[6]}" --timeout=$segundos ;;
            0) exit                                                                   ;;
            *) [[ -z "$opcao" ]] && break                                             ;;
        esac
    done
}

Menu


