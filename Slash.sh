#!/bin/bash
# Variáveis importantes
sair_da_sala=0
fugir=0
chave_da_porta=0
pistola_sinalizadora=0
puzzle_relogio=0
puzzle_caixa=0
perseguicao=0
carta1=0
carta2=0
carta3=0
carta4=0
ncarta1=$((RANDOM % 9 + 1))
ncarta2=$((RANDOM % 9 + 1))
ncarta3=$((RANDOM % 9 + 1))
ncarta4=$((RANDOM % 9 + 1))
tcarta1="Abstinencia"
tcarta2="Bestialidade"
tcarta3="Carniçal"
tcarta4="Decadencia"
senha=$(( ncarta1 * 1000 +  ncarta2 * 100 +  ncarta3 * 10 +  ncarta4))

# Declarar as cores como variáveis
vermelho="\e[31m"
amarelo="\e[33m"
verde="\e[32m"
reset="\e[0m"

# Cria uma função de inventário 
inventario() {
    echo "---------------------------"
    echo "Você tem:"
    echo "Cartas:"
    [ "$carta3" -eq 1 ] && printf "$tcarta3 $ncarta3\n"
    [ "$carta4" -eq 1 ] && printf "$tcarta4 $ncarta4\n"
    [ "$carta2" -eq 1 ] && printf "$tcarta2 $ncarta2\n"
    [ "$carta1" -eq 1 ] && printf "$tcarta1 $ncarta1\n"
    echo "Itens:"
    [ "$chave_da_porta" -eq 1 ] && echo "Chave enferrujada"
    [ "$pistola_sinalizadora" -eq 1 ] && echo "Pistola sinalizadora"
    echo "---------------------------"
}

clear
printf "Bem vindo ao \n"
printf "\e[31;7m


   ▄████████  ▄█          ▄████████    ▄████████    ▄█    █▄    
  ███    ███ ███         ███    ███   ███    ███   ███    ███   
  ███    █▀  ███         ███    ███   ███    █▀    ███    ███   
  ███        ███         ███    ███   ███         ▄███▄▄▄▄███▄▄ 
▀███████████ ███       ▀███████████ ▀███████████ ▀▀███▀▀▀▀███▀  
         ███ ███         ███    ███          ███   ███    ███   
   ▄█    ███ ███▌    ▄   ███    ███    ▄█    ███   ███    ███   
 ▄████████▀  █████▄▄██   ███    █▀   ▄████████▀    ███    █▀    
             ▀                                                  
\e[0m\n\n\n"
printf "Este jogo foi criado por Nicolas da info 24 e foi feito completamente em shell script\n "
printf "Seu objetivo neste jogo é escapar e sobreviver\n"
printf "Aperte enter para passar os textos\n"
printf "Informações importantes aparecerão na cor ${amarelo}amarela${reset}\n"
read
clear
printf "Você acorda em uma sala estranha\n"
read
printf "Ao olhar para baixo e vê uma mensagem cravada no chão\n"
read
printf "Nela está escrito: ${amarelo}as cartas revelam a saída${reset}\n"
read
while [ "$sair_da_sala" -eq 0 ]; do
    printf "\nHá uma porta atrás de você\n"
    printf "Na sua esquerda tem um quadro\n"
    printf "À frente uma pequena cômoda\n"
    printf "E à direita uma caixa\n\n"
    printf "O que você faz agora?\n"
    
select investigar in "investigar a porta" "investigar o quadro" "investigar a cômoda" "investigar a caixa" "ver inventário"; do
    case $REPLY in
        1)  # Investigar a porta
            if [ "$chave_da_porta" -eq 1 ]; then
                printf "\n${vermelho}A ${amarelo}chave ${vermelho}encaixa na fechadura e gira lentamente...${reset}\n"
                read
                printf "${verde}A porta se abre na sua frente!${reset}\n"
                read
                sair_da_sala=1
                break
            else
                printf "\nA porta parece trancada, deve haver uma ${amarelo}chave${reset} em algum lugar\n"
                read
            fi
            ;;

        2)  # Investigar o quadro
            if [ "$carta3" -eq 0 ]; then
                investigar_quadro=1
                printf "\nO quadro retrata uma bela visão de um farol\n"
                read
                printf "Em sua moldura está escrito: ${amarelo}Guia${reset}\n"
                read
                printf "Ao lado do quadro parece haver um cadeado\n"

                while [ "$investigar_quadro" -eq 1 ]; do
                    printf "\nO cadeado parece abrir com uma senha de três letras, qual combinação você testa? ${vermelho}Aperte 0 para sair${reset}\n\n"
                    read senha_quadro

                    if [ "$senha_quadro" = "luz" ]; then
                        printf "Testando senha...\n\n"
                        sleep 1
                        printf "O cadeado cai e o quadro se abre\nVocê encontra uma ${amarelo}carta${reset}\n"
                        carta3=1
                        printf "Nela está escrito ${amarelo}$tcarta3${reset} e no canto inferior direito está o número ${amarelo}$ncarta3${reset}\n\n"
                        read
                        break  
                    elif [ "$senha_quadro" = "0" ]; then
                        investigar_quadro=0  
                    else
                        printf "Testando senha...\n\n"
                        sleep 1
                        printf "A senha não parece funcionar\n"
			read
                    fi
                done
            else
                printf "O quadro retrata uma bela visão de um farol\n"
                read
                printf "${verde}Não há mais nada para encontrar aqui${reset}\n"
                read
            fi
            ;;

        3)  # Investigar a cômoda
            inspecionar_gaveta=1
            while [ "$inspecionar_gaveta" -eq 1 ]; do
                printf "\nA pequena cômoda tem algumas gavetas e um relógio em cima dela, o que você faz agora?\n"
                select gavetas in "Inspecionar cômoda" "Inspecionar relógio" "Sair"; do
                    case $REPLY in
                        1)  # Inspecionar cômoda
                            printf "Ao abrir esta gaveta você encontra mais uma carta\n"
                            read
                            printf "A carta contém a palavra ${amarelo}$tcarta4${reset} e o número ${amarelo}$ncarta4${reset}\n"
                            carta4=1
			    read
                    	    printf "Além disso, você também encontra o seguinte bilhete:\n\n"
                    	    printf "Três meninas acabaram de nascer: Helena, Mirian e Serena.
Helena, serelepe como de costume, nunca partilharia seus dois
pirulitos com suas também doces irmãs. Mirian, confusa e
deslumbrada, foi reprimida pelo papai após se alimentar de todas
as mexericas. Sobraram apenas quatro, como farão suco para as
visitas agora? Serena, coraçãozinho corrompido, estática se afogou
no próprio egoísmo e não demorou à perecer.\n
"
                            ;;
                        2)  # Inspecionar relógio
                            if [ "$puzzle_relogio" -eq 0 ]; then
				printf "você se aproxima do relogio e o vê de perto\n"
				printf "Você consegue mover os ponteiros de Horas e Minutos mas o dos segundos permanece estático\nonde você os coloca\n"
                                printf "Horas: "
                                read horas
                                printf "Minutos: "
                                read minutos
                                if [ "$minutos" -eq 4 ] && [ "$horas" -eq 2 ]; then
                                    printf "Você encontra uma ${amarelo}pistola sinalizadora${reset} e ${amarelo}outra carta${reset}, isso pode ser útil no futuro\n"
                                    printf "A carta contém a palavra ${amarelo}$tcarta2${reset} e o número ${amarelo}$ncarta2${reset}\n"
                                    read
                                    carta2=1
                                    pistola_sinalizadora=1
                                    puzzle_relogio=1
                                else
                                    printf "${vermelho}Nada parece acontecer ${reset}\n"
                                fi
                            else
                                printf "${verde}Você já pegou tudo o que tinha aqui${reset}\n"
                                read
                            fi
                            ;;
                        3)  # Sair
                            inspecionar_gaveta=0
                            break
                            ;;
                        *)
                            printf "${vermelho}Opção inválida${reset}\n"
                            ;;
                    esac
                done
            done
            ;;

        4)  # Investigar a caixa
            if [ "$puzzle_caixa" -eq 0 ]; then
		printf "em cima da caixa tem um bilhete escrito

Ratos são reconhecidos pelas suas habilidades de multiplicação rápida, 
a peste bulbônica tem um motivo para se chamar peste, 
o tipo de rato que costumo criar ${amarelo}tem filhotes uma vez por mês, 
trazendo 12 filhotes cada vez, 
Os ratos bebês crescem e podem ter filhotes 2 meses depois de nascer.${reset}

Antes de te infectar ${amarelo}um rato contaminado apareceu na sua casa um dia depois que nasceu${reset}, 
em ${amarelo}10 meses na sua casa, quantos ratos você terá?${reset}\n
"
                printf "A caixa tem um cadeado numérico, que número você testa. ${vermelho}Digite 0 para sair${reset}\n"
                cadeado=1
                
                while [ "$cadeado" -eq 1 ]; do
                    read senha_caixa
                    if [ "$senha_caixa" -eq 0 ]; then
                        cadeado=0
                    elif [ "$senha_caixa" -eq 1 ]; then
                        printf "Testando senha...\n\n"
                        sleep 1
                        printf "A caixa se abre e você encontra uma ${amarelo}chave enferrujada${reset} e uma ${amarelo}carta${reset}\n"
                        chave_da_porta=1
                        printf "A carta contém a palavra ${amarelo}$tcarta1${reset} e o número ${amarelo}$ncarta1${reset}\n"
                        carta1=1
                        cadeado=0
                        break
                    else
                        printf "Testando senha...\n\n"
                        sleep 1
                        printf "A senha não parece funcionar\n"
                    fi
                done
                else
			printf "Você já pegou tudo o que tinha aqui\n"
			read
		fi
		;;
            5)  # Ver inventário
                inventario
                ;;
                
            *)
                printf "${vermelho}Opção inválida${reset}\n"
                ;;
        esac
    done
done
echo "Você finalmente sai da sala e sobe um lance de escadas"
read
echo "Ao terminar de subir a escada, percebe que está em um prédio abandonado"
read
echo "Explorando mais o local em busca de uma saída, você ouve algo"
read
printf "Quando se vira, consegue ver algo ${vermelho}uma criatura quase sem forma e feita de lodo está se aproximando de você${reset}\n"
read
printf "Após correr pelos corredores, você finalmente chega ao que parece ser a saída, mas a porta está trancada e precisa de uma senha de ${amarelo}quatro dígitos${reset}\n\n"

while [ $fugir -eq 0 ]; do
    if [ $perseguicao -eq 3 ]; then
        fugir=2
        break  
    fi
    
    if [ $pistola_sinalizadora -eq 1 ]; then
        printf "1-Tentar senha 2-Usar pistola sinalizadora 3-Ver inventário\n"
        read oque_fazer
        if [ $oque_fazer -eq 1 ]; then
            echo "Você está de frente a um cadeado com quatro números. Que combinação você tenta?"
            read tentar_senha
            if [ $tentar_senha -eq $senha ]; then
                printf "${verde}Você conseguiu${reset}\n"
                read
		fugir=1
                break 
            else
                printf "${vermelho}A tranca não abre${reset}\n"
                read
                printf "${vermelho}A criatura se aproxima ainda mais de você${reset}\n"  
                perseguicao=$((perseguicao + 1))
            fi
        elif [ $oque_fazer -eq 2 ]; then
            echo "Você vira para trás e atira na criatura."
            printf "Ela parece recuar, temendo a luz e calor do sinalizador.\n"
            printf "${verde}Você recebeu mais uma tentativa antes de a criatura te alcançar${reset}\n"
            pistola_sinalizadora=0
            perseguicao=$((perseguicao - 1))
        elif [ $oque_fazer -eq 3 ]; then
            inventario
        else
            printf "${vermelho}Opção inválida${reset}\n"
        fi
    else
        printf "1-Tentar senha 2-Ver inventário\n"
        read oque_fazer
        if [ $oque_fazer -eq 1 ]; then
            echo "Você está de frente a um cadeado com quatro números. Que combinação você tenta?"
            read tentar_senha
            if [ $tentar_senha -eq $senha ]; then
                printf "${verde}Você conseguiu${reset}\n"
		read
                fugir=1
                break 
            else
                printf "${vermelho}A tranca não abre${reset}\n"
                read
                printf "${vermelho}A criatura se aproxima ainda mais de você${reset}\n"  
                perseguicao=$((perseguicao + 1))
            fi
        elif [ $oque_fazer -eq 2 ]; then
            inventario
        else
            printf "${vermelho}Opção inválida${reset}\n"
        fi
    fi
done

if [ $fugir -eq 1 ]; then
    printf "Ao abrir a porta, você se depara com uma floresta densa à noite\n"
    read
    printf "Você corre pela sua vida entre as árvores e arbustos e acredita ter despistado a criatura\n"
    read
    printf "${verde}Você sobreviveu"
    for i in {1..3}; do
        sleep 1
        printf "${verde}."
    done
    printf "\n\n${vermelho}Por enquanto"
    for i in {1..3}; do
        sleep 1
        printf "${vermelho}."
    done
    printf "${reset}\n"
else
    echo "..."
    read
    echo "Eu sinto muito, sei que você deu o seu melhor."
    read
    printf "${vermelho}É TARDE DEMAIS\n"
    read
    printf "A criatura te alcança e você é consumido por nada além de escuridão\n" 
    read
    printf "01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01001110 11000011 01001111 00100000 11001001 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01001110 11000011 01001111 00100000 11001001 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01001110 11000011 01001111 00100000 11001001 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01001110 11000011 01001111 00100000 11001001 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01001110 11000011 01001111 00100000 11001001 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01001110 11000011 01001111 00100000 11001001 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01001110 11000011 01001111 00100000 11001001 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01001110 11000011 01001111 00100000 11001001 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 00100000 01001110 11000011 01001111 00100000 11001001 00100000 01010011 01010101 01000001 00100000 01001101 11000011 01001111 "
fi


