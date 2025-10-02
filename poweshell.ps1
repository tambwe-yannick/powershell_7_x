function menu {
    clear
    Write-Host "======================================================================="
    Write-Host "============== ADMIN G3  AS ESIS SALAMA ============"
    Write-Host "======================================================================="
    Write-Host " 1.AFFICHER DES INFORMATION SYSTEMES "
    Write-Host " 2.DESINSTALLER UN GROGRAMMER"
    Write-Host " 3.EFFECTUER DES ACTION SUR LE PARE-FEU WINDOWS"
    Write-Host " 4.EFFECTEUR DES ACTIONS SUR LE JOURNAL DES EVENEMENTS"
    Write-Host " 5.QUITTER L'UTILISATEUR" 
    $var = Read-Host "veuillez selectionner une option "
while (($var -lt 1) -or ($var -gt 5 )){
  $var = Read-Host "veuillez selectionner une option " }

if ($var -eq 1){
  systeme     

} 

elseif ($var -eq 2){
   desinstaller    
}


elseif($var -eq 3){
       pare_feu
   }
elseif($var -eq 4 ){
      journal_env
}
elseif( $var -eq  5){
   quitte_prog
}
}
   

 function  pare_feu {
       clear
      
       Write-Host("==============================") -Foreg Red
       Write-Host("=====MENU SUR LE PARE-FEU=====") -Foreg Red
       Write-Host("==============================") -Foreg Red 
       Write-Host("1.VERIFIER L'ETAT DU PARE-FEU")
       Write-Host("2.ACTIVER OU DESACTIVER LE PARE-FEU SUR UN PROFIL")
       Write-Host("3.DESACTIVATION TOTALE DU PARE-FEU")
       Write-Host("4.ACTIVATION TOTALE DU PARE-FEU")
       Write-Host("5.AFFICHER LES GROUPES DES REGLES �PREDEFINES")
       Write-Host("6.ECRIRE UNE REGLE")
       Write-Host("7.ACTIVER OU DESACTIVER UNE REGLE EXISTANTE")
       Write-Host("8.SUPRIMER UNE REGLE")
       $action = Read-host("veuillez selectionner une option") 
       if($action -eq 1){
         etat_pareFeu
      }
       elseif($action -eq 2){
          profil_activer
       }
       elseif($action -eq 3){
         total_desinsta     
      }  
      elseif($action -eq 4){
         activer_total
      }
      elseif($action -eq 5){
        afficher_groupe
       
     }
     elseif($action -eq 6){
        ecrire_regle
        
     }
    elseif($action -eq 7){
         activer_desinstativer        

     } 
     elseif($action -eq 8){
       supprim_une_regle
     }

     $var = Read-Host "taper 1 pour retourner au menu principale et 2 pour quitter "
       while (($var -lt 1) -or ($var -gt 2 )){
       if ($var -eq 1){
         menu     
       } 
       elseif ($var -eq 2){
         quitte_prog   
       }

    }

    }


function desinstaller {
       clear
       Write-Host("Voici la liste des progrommes installes sur la machine $env:username" ) -Foreg Red
       Get-WmiObject -Class win32_product | select -expand name
       write-host("DESINSTALLER UN PROGRAMMER ??.") -Foreg Red
       $desinstaller = Read-Host "tapez le nom du programmer a desinstaller:"
       Get-Package | Where-Object {$_Name -match "$desinstaller"} | Uninstall-Package -Confirm
       Write-Host("le programmer" + $desinstaller + " a ete desinstaller !") -Foreg Red
       $var = Read-Host "taper 1 pour retourner au menu principale et 2 pour quitter "
        while (($var -lt 1) -or ($var -gt 2 )){
        $var = Read-Host "veuillez selectionner une option " }
       if ($var -eq 1){
         menu     
       } 
      elseif ($var -eq 2){
         quitte_prog   
      }

}

function systeme{
     clear
     $architecture = Get-CimInstance win32_OperatingSystem | select -expand Osarchitecture
     $systeme = Get-CimInstance win32_OperatingSystem | select -expand caption
     $nbreprocess = (Get-Process).Count
     Write-Host (" BONJOUR $env:username") 
     Write-Host (" AUJOURD'HUI c'est le " + $(get-date -Format F) + "") 
     write-host (" VOUS UTILISEZ " + $systeme )  
     write-host (" VOUS ETEZ SUR UNE ARCHITECTURE " + $architecture ) 
     Write-Host (" NOMBRE DES PROCESSUS  est de " + $nbreprocess ) 
     Write-Host (" LES INFORMATIONS SUR LE PARATAGER RESEAUX " + $() + '') 
     $var = Read-Host "taper 1 pour retourner au menu principale et 2 pour quitter "
     while (($var -lt 1) -or ($var -gt 2 )){
     $var = Read-Host "veuillez selectionner une option " }
     if ($var -eq 1){
        menu     
     } 
      elseif ($var -eq 2){
         quitte_prog   
     }


}
function etat_pareFeu{
   clear
   Write-Host("Voici l'Etas du pare-feu ") -Foreg Red
   Get-NetFirewallProfile | ft Name,Enabled
   $var = Read-Host "taper 1 pour retourner au menu principale et 2 pour quitter "
   while (($var -lt 1) -or ($var -gt 2 )){
     $var = Read-Host "veuillez selectionner une option " }
     if ($var -eq 1){
        menu     
      } 
      elseif ($var -eq 2){
         quitte_prog   
      }
    
}
function profil_activer{
    clear
    write-host("====================") -Foreg Red
    Write-Host("====SOUS MENU DE PROFILE====") -Foreg Red
    Write-Host("====================") -Foreg Red
    Write-Host("1.Tapez le nom du Profile DOMAINE!")
    Write-Host("2.Tapez le nom du Profile PRIVATE!")
    Write-Host("3.Tapez le nom du Profile PUPLIC!")
    Write-Host("4.Rentrer au menu précédent")
    $profilles = Read-Host "tapez le nom du prifile:"
    Set-NetFirewallProfile -profile  $profilles -Enabled False
    Write-Host("felicitation vous avez change le profile " + $profilles ) -Foreg Green
    $var = Read-Host "taper 1 pour retourner au menu principale et 2 pour quitter "
    while (($var -lt 1) -or ($var -gt 2 )){
     $var = Read-Host "veuillez selectionner une option " }
     if ($var -eq 1){
        menu     
     } 
      elseif ($var -eq 2){
         quitte_prog   
      }


}
function total_desinsta{
   clear
   write-host("vous avez desactiver totale du pare-feu") -Foreg Green
   Set-NetFirewallProfile -Profile Domain,Public,Private -Enabled 
   $var = Read-Host "taper 1 pour retourner au menu principale et 2 pour quitter "
   while (($var -lt 1) -or ($var -gt 2 )){
     $var = Read-Host "veuillez selectionner une option " }
     if ($var -eq 1){
         menu     
      } 
      elseif ($var -eq 2){
           quitte_prog   
      }

}
function activer_total{
    clear
    write-host("vous avez Désactivation totale du pare-feu") -Foreg Green
    Set-NetFirewallProfile -Profile Domain,Public,Private -Enabled 
    $var = Read-Host "taper 1 pour retourner au menu principale et 2 pour quitter "
    while (($var -lt 1) -or ($var -gt 2 )){
     $var = Read-Host "veuillez selectionner une option " }
     if ($var -eq 1){
         menu     
     } 
      elseif ($var -eq 2){
         quitte_prog   
      }
}
function afficher_groupe{
        clear
        Write-host("vous avez afficher les groupes des règles prédéfinies") -Foreg Green
        $rules = Get-NetFirewallRule
        $DisplayGroups =foreach ($rule in $rules) {$rule.displaygroup}
        $DisplayGroups | Select-Object -Unique
        $var = Read-Host "taper 1 pour retourner au menu principale et 2 pour quitter "
        while (($var -lt 1) -or ($var -gt 2 )){
        $var = Read-Host "veuillez selectionner une option " }
        if ($var -eq 1){
          menu     
        } 
       elseif ($var -eq 2){
          quitte_prog   
        }
}
function ecrire_regle{
        clear
        write-host("============================================") -Foreg Red
        Write-host("===CREE SA PROPRE REGLE DANS LE  PARE-FEU====") -Foreg Red
        write-host("=============================================") -Foreg Red
        $nomregle = Read-host "Tapez le nom de la regle (Name):"
        $displayname = Read-host "Tapez le display name (Autoriser):"
        $profilename = Read-host "Tapez le name du  profile (Domain) :"
        $etat = Read-host "Tapez le name de d'Etat(TRUE/FALSE):"
        $connexion = Read-host "Tapez la connexion (TCP/UDP):"
        $portlocal = Read-host "Tapez le port local (5900):"
        $action = Read-host "Tapez L'action (Allow):"
        $ipadresse = Read-host "Tapez L'adresse ip Exemple (192.168.1.10):"
        New-NetFirewallRule -Name $nomregle -DisplayName $displayname -Profile $profilename -Enabled $etat -Protocol $connexion -LocalPort $portlocal -Action $action  -LocalAddress $ipadresse
        Write-Host ("Felicitation vous avez cree une regle " + $nomregle) -Foreg Green
        $var = Read-Host "taper 1 pour retourner au menu principale et 2 pour quitter "
        while (($var -lt 1) -or ($var -gt 2 )){
        $var = Read-Host "veuillez selectionner une option " }
        if ($var -eq 1){
           menu     
        } 
        elseif ($var -eq 2){
           quitte_prog   
        }

}
function activer_desinstativer{
        clear
        Write-Host("=====================================================") -Foreg Red
        Write-Host ("=== VOULEZ-VOUS ACTIVER OU DESINSCTALLER LA REGLE===") -Foreg Red
        Write-Host("=====================================================") -Foreg Red
        $name_regle = Read-Host "Taprez le nom de la regle"
        $rules = Get-NetFirewallRule
        $displayname = foreach ($rule in $rules){ $rule.displayname }
        if($rule.DisplayName -eq "$name_regle"){
         Write-Host " $rule.enabled"
            if ($rule.Enabled -eq 'true'){
               Set-NetFirewallRule -DisplayName $name_regle -Enabled False
            
            }else {
               Set-NetFirewallRule -DisplayName $name_regle -Enabled True
            }
        
        }else {
          Write-Host "la regle n'existe pas"
        
        }



}
function supprim_une_regle{
      clear
      $name_reglesupprimer = Read-Host "Tapez le nom de la regle a supprimer"
        $rules = Get-NetFirewallRule
        $displayname = foreach ($rule in $rules){ $rule.displayname }
        if($rule.DisplayName -eq "$$name_reglesupprimer"){
         Write-Host " $rule.enabled"
              Remove-NetFirewallRule -DisplayName $name_reglesupprimer
        
        }else {
          Write-Host "la regle n'existe pas"
        
        }

}
function activer_regle{
    clear
    Set-NetFirewallRule -Name $regle_activer
    (Get-NetFirewallRull -Name $regle_active).Enabled 
     set-NetFirewallRule -Name $regle_activer -Enable True
      $var = Read-Host "taper 1 pour retourner au menu principale et 2 pour quitter "
      while (($var -lt 1) -or ($var -gt 2 )){
      $var = Read-Host "veuillez selectionner une option " }
            if ($var -eq 1){
                menu     
            } 
            elseif ($var -eq 2){
               quitte_prog   
            }

}

function desintaller_regle{
      clear
      Set-NetFirewallRule -Name $regle_active
      (Get-NetFirewallRull -Name $regle_active).Enabled
      set-NetFirewallRule -Name $regle_activer -Enable False
      $var = Read-Host "taper 1 pour retourner au menu principale et 2 pour quitter "
            while (($var -lt 1) -or ($var -gt 2 )){
            $var = Read-Host "veuillez selectionner une option " }
            if ($var -eq 1){
                menu     
            } 
            elseif ($var -eq 2){
               quitte_prog   
            }
}
function journal_env{
        clear
        Write-Host("=================================4====================") -foreg red
        Write-Host("====== UN SOUS MENU SUR LE JOURNAL D'EVENEMENTS======") -foreg Red
        Write-Host("=====================================================")  -foreg Red
        Write-Host("1.Lister les journaux d'evenement disponibles")
        Write-Host("2.Lister les 10 dernieres erreurs systemes")
        Write-Host("3.Exporter les 20 dernières erreurs vers un fichier CSV")
        $log_evenement = Read-Host "veuillez selectionner une option"
        if($log_evenement -eq 1){
           lister_journ
       }
       elseif($log_evenement -eq 2){
          erreur_systeme

       }
       elseif($log_evenement -eq 3){
         Get-EventLog -LogName 'System' -EntryType 'Error' -Newest 20 | Select EntryType,TimeGenerated,source,EventID,Message | Export-Csv -Path C:\test.csv -Encoding UTF8 -notype -UseCulture
         Write-Host "felicitation vous avez importe !"
         New-BurntToastNotification  -Text "felicitation vous avez importe "
       }
       $var = Read-Host "taper 1 pour retourner au menu principale et 2 pour quitter "
       while (($var -lt 1) -or ($var -gt 2 )){
       $var = Read-Host "veuillez selectionner une option " }
       if ($var -eq 1){
         menu     
       } 
      elseif ($var -eq 2){
        quitte_prog   
      }
      

}
function lister_journ{
   Write-Host ("Voici la liste des fichiers journaux") -foreg Yellow
   Get-EventLog -List | Format-List

}
function erreur_systeme{
   Write-Host ("Voici la liste de 20 dernieres erreurs systemes") -Foreg Yellow
   Get-EventLog -LogName System -EntryType Error -Newest 10 | select EntryType,TimeGenerated,source,Eventid,message

}

function quitte_prog{
  exit

}

menu

