                                                        /* ---------------------------------
                                                        
                                                                LISTE E VARIABILI
                                                        
                                                        ----------------------------------*/


//Gestione del ritmo della storia
    //Stato della storia 
        //Non avviata, avviata, conclusa
        VAR fourthChar_storyStatus = story_storyNotStarted
        //Ordine di conclusione della riscrittura (prima storia conclusa, seconda storia conclusa)
        VAR fourthChar_storyEndingPosition = ()
        //Quantità di storylets letti dalla giocatrice prima di accedere alla riscrittura
        VAR fourthChar_minStoryletsForRewriting = grimWitchMolotovFour
        //Abbiamo l'info speciale su Mentore? Se le condizioni sono corrette, viene messa su true dalla funzione inkLevel(Character)
        VAR fourthChar_specialEvent = false
        //Conteggio totale delle scelte prese con la PNG
        VAR fourthChar_totalChoices = 0

    //Ritmo della storia    
        //Variabili per mettere in pausa la conversazione
        VAR fourthChar_pauseTalking = 0
        VAR fourthChar_pauseDuration = 1
        //Questa variabile verifica se abbiamo appena parlato con unx PNG, in modo tale da presentarci in modo diverso le possibili proposte che possiamo farle.
        VAR fourthChar_justTalked = false
        //Variabile per il tempo di attesa tra una lettera e l'altra
        VAR fourthChar_mailPause = 0
        VAR fourthChar_mailPauseDuration = 5
        //Gestione lettura Grimorio
        VAR fourthIsReadingGrimoire = 0
        VAR fourthIsReadingGrimoireMAX = 10

    //Lista degli elementi che apprezza
        VAR fourthChar_coolElements = (airC, waterC, earthC, aetherC, fireC)
    //E gestione del moltiplicatore
        VAR fourthChar_elementMultiplier = 1
        //La costante del moltiplicatore se ho un solo elemento da scegliere
        VAR fourthChar_singleElementMultiplier = 2


//Stato della PNG
    //Gestione nomi
    LIST fourthChar_possibleStates = NonnaMolotov, (FourthB), (FourthC), (FourthD), (FourthE), (FourthF)
    VAR fourthChar_ActualName = NonnaMolotov

    //Registro delle scelte prese
    VAR fourthChar_aether = 0.00
    VAR fourthChar_earth = 0.00
    VAR fourthChar_air = 0.00
    VAR fourthChar_water = 0.00
    VAR fourthChar_fire= 0.00
    
        //Storage del valore precedente
        VAR fourthChar_last_aether = 0.00
        VAR fourthChar_last_earth = 0.00
        VAR fourthChar_last_air = 0.00
        VAR fourthChar_last_water = 0.00
        VAR fourthChar_last_fire= 0.00

    //Utilizzo dei sigilli
    VAR fourthChar_usedSigil = 0
    VAR fourthChar_usedSigilsTracking = ()
    //Blocco di Altare
    VAR fourthCharBlockedSigil = false

    //Moltiplicatore per la riscrittura
    VAR fourthChar_glyphVariation = 2

//Tracciamento della relazione
    //Indicatore della relazione
    VAR fourthChar_relationshipIndicator = 0
    VAR fourthChar_lastRelationshipIndicator = 0
    //Status = chiamato da cucina e prima della riscrittura per valutare il rapporto creato e il relativo inchiostro. Ora è un insieme di valori "scritti"
    VAR fourthChar_relationshipStatus = neutral
    //Reaction: qui registriamo la reazione che verrà attivata coi sigilli
    VAR fourthChar_relationshipReaction = neutral

//Gestione dei doni
    //Tracciamento apprezzamento doni/ingredienti. Tutto ciò che è fuori da questa lista = reazione neutrale/disgustata.
    VAR fourthChar_favouritesGifts = (ErbaLiccia, LanaNotturna)
    VAR fourthChar_goodGifts = (BarbaDellInciampo, FalsaPalude)
    //Dono consigliato dalla rana
    VAR frog_fourth_char_text_gift = ""
    VAR frog_fourth_temp_growing_gift = false
    VAR frog_fourth_char_object_gift = ()
    //Dono effettuato
    VAR fourthChar_giftedObject = ()
    


//Tracciamento cucina
    //Autonoma
        VAR kitchen_fourthCharIsCooking = false
        VAR kitchen_fourthCharCookingTime = 0
        VAR kitchen_fourthCharHasCooked = false
        //Tempo che ci impiega a fare la sua ricetta
        VAR kitchen_fourthCharCookingMaxTime = 8
    //Nostro invito
        //l'abbiamo invitata
        VAR kitchen_fourthCharCookingTogetherInvite = false
        //Quante volte l'abbiamo invitata
        VAR kitchen_fourthCharCookingTogetherNumberInvite = 0
        //Da quanto ci sta aspettando
        VAR kitchen_fourthCharCookingTogetherWaiting = 0
        //Quanta pazienza ha ad aspettarci
        VAR kitchen_fourthCharCookingMAXTogetherWaiting = 8
        //Ricetta creata
        VAR kitchen_fourthCharRecipe = ""
        //Suggerimento rana
        VAR frog_fourth_char_text_ingredient = ""
        VAR frog_fourth_temp_growing_ingredient = false
        VAR frog_fourth_char_object_ingredient = ()
            
    //Valore ingredienti
        VAR kitchen_fourthCharRecipeNoun = ""
        VAR kitchen_fourthCharRecipeAdjective = ""
        VAR kitchen_fourthCharRecipeComplement = ""
        VAR kitchen_fourthCharExtraIngredient = ()
        VAR kitchen_fourthCharExtraIngredientReaction = notReaction

//Tracciamento del racconto
    VAR frog_fourth_novel = ""
                     
                                                        /* ---------------------------------
                                                        
                                                            FUNZIONI PER AFFINITA' E NOME
                                                        
                                                        ----------------------------------*/
=== function fourthAffinityFeedback()
{debug: passo per fourthAffinityFeedback. Lo stato di inchiostro è {fourthChar_InkLevel}.}
//Utilizziamo questa funzione per far fare alla PNG un commento esplicito sullo stato della relazione.
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour= translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)

    Prima però ci terrei a dirti come sono andate le cose tra noi, qui.
            

        {
            -   are_two_entities_together(FifthCharacter, PG):
                {charTag(FifthCharacter, "neutral")}:               Mi levo dalle scatole.
                    ~ change_entity_place(FifthCharacter)
        }
 
        {
            - are_two_entities_together(Franco, PG):
                {charTag(Franco, "neutral")}:                       Non fate caso a me, sto provando a raccogliere tutte le bolle in un unico posto, ma continuano a scappare.     
        }

        
        {
            - fourthChar_InkLevel == ink_empty:
                {charTag(FourthCharacter, "annoyed")}:               Come direbbe la mia vecchia insegnate di piano: apprezzo lo sforzo, manca il risultato.
                                                                    Ci sono stati momenti carini, ma ammetto che per lo più non mi sono sentita molto capita da te.
                                                                    Scusa.

            - fourthChar_InkLevel == ink_low:
                {charTag(FourthCharacter, "annoyed")}:               E, insomma.
                                                                    Non è che ci capiamo molto noi due, sai?
                                                                    È come se io suonassi Chopin e tu la lambada.
                                                                    E la lambada è carina, ma non è roba mia.
                                                                    Ha senso? 
                                                                
            - fourthChar_InkLevel == ink_normal:
                {charTag(FourthCharacter, "neutral")}:               Ci sono stati beni momenti tra noi, sai?
                                                                    Ma anche momenti no, in cui non mi sono sentita capita.
                                                                    Non è un reato.
                                                                    Ma, insomma, non riesco a fidarmi fino in fondo.
                                                                    Scusa.
            
            
            - fourthChar_InkLevel == ink_medium:
                {charTag(FourthCharacter, "affectionate")}:          E {player_name}: non pensavo avrei trovato una persona amica, qui.
                                                                    Mi hai reso l'assenza di Talco, di Ennio, di Valeria moooolto più sopportabile.
                                                                    Grazie.
            
            
            - fourthChar_InkLevel == ink_high:
                {charTag(FourthCharacter, "affectionate")}:          E mi chiedevo: ma che ci hanno separatə alla nascita?
                                                                    Perché mi sento tipo come se avessimo un unico neurone.
                                                                    Unitə in tutto.
                                                                    Ed è figa come cosa.
                                                                    Talco continua a mancarmi, ma con te mi sento come se fossimo parte da sempre della stessa band.
        }



=== function fourthChar_blocking_Altar_sigil()
    {
        - glyph_actualActiveSigil == AetherEarthAir && are_two_entities_together(FourthCharacter, PG):
            Nonna ci disattiva il sigillo
            ~ glyph_actualActiveSigil = ()
            ~ glyph_usedSigils += AetherEarthAir
            ~ fourthCharBlockedSigil = true

    }


//Funzione per aggiornare gli elementi che apprezza o non apprezza Nonna, e il moltiplicatore
=== function fourthChar_coolElementsUpdate()
    {
    - player_firstStepStatus has airStatus or player_secondStepStatus has airStatus:
        ~ fourthChar_coolElements -= airC
    }

    {
    - player_firstStepStatus has fireStatus or player_secondStepStatus has fireStatus:
        ~ fourthChar_coolElements -= fireC
    }

    {
    - player_firstStepStatus has waterStatus or player_secondStepStatus has waterStatus:
        ~ fourthChar_coolElements -= waterC
    }

    {
    - player_firstStepStatus has aetherStatus or player_secondStepStatus has aetherStatus:
        ~ fourthChar_coolElements -= aetherC
    }

    {
    - player_firstStepStatus has earthStatus or player_secondStepStatus has earthStatus:
        ~ fourthChar_coolElements -= earthC
    }


    //Aggiorno il moltiplicatore: la logica è che se ho un solo colore da evitare, allora prendo un +2 quando lo ingaggio.
    {
            - player_firstStepStatus == player_secondStepStatus:
                ~ fourthChar_elementMultiplier = fourthChar_singleElementMultiplier
            
            - else:
                ~ fourthChar_elementMultiplier = 1   

    }


=== fourth_char_closing_storylet ===
    //Questo evita che venga proposto un altro storylet fino a quando la pausa non è finita
    ~ fourthChar_pauseTalking = fourthChar_pauseDuration
    //Questo è per la gestione delle domande
    ~ fourthChar_justTalked = true

    //Aggiornamento storylets
    -> grimoire_storylets_updater ->

->->

=== fourth_char_closing_letters
    ~ fourthChar_mailPause = fourthChar_mailPauseDuration
    ~ letters_doggoPause = false

    ~ move_entity(DoggoFourthLetters, Safekeeping)
    ~ move_entity(DoggoNoLetters, TrainStop)
    
    //Aggiornamento storylets
    -> grimoire_storylets_updater ->

->->
