#!/bin/bash
if [ -z "$1" ] ; then


    echo "saisissez un mot de passe robuste: au moins 10 caractères, un chiffre et un caractère special"
    read mdp
else  
    mdp="$1"
    
fi

    dix_caractere="false"
    chiffre="false"
    special="false"


    if [ ${#mdp} -ge 10 ]; then
        dix_caractere="true"
    fi


    if  [[ "$mdp" =~ [0-9] ]]; then
        chiffre="true"
    fi


    if  [[ "$mdp" =~ [^a-zA-Z0-9] ]]; then
        special="true"
    fi



if [[ $special == "true" && $chiffre == "true" && $dix_caractere == "true" ]]; then 
   echo "Votre mot de passe est robuste"
else 
    if [[ $special = "false" ]]; then 
        echo "votre mot de passe a besoin d'un caractere special"
    fi
    if [[ $dix_caractere = "false" ]]; then
        echo "votre mot de passe a besoin de plus de caractères"
    fi
    if [[ $chiffre = "false" ]]; then 
        echo "votre mot de passe a besoin d'un chiffre"
    fi
    
       
    echo "Voulez vous generer un mot de passe robuste ? o/n"
        read reponse
        if [[ $reponse = "o" ]]; then
        
        
            PART1=$(tr -dc 'A-Za-z0-9' </dev/urandom | head -c 9)
        



            SPECIALS='!@#$%^&*()_+=\-:;,.?'
            PART2=$(tr -dc "$SPECIALS" </dev/urandom | head -c 1)


  
            echo $PART1$PART2
        fi
        



    


    
fi
echo tap enter to exit
read toto
