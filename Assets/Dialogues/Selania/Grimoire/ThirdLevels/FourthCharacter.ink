=== grimoire_fourth_character_conversation
    @grimoireText #style:character #icon:{translator(fourthChar_ActualName)} #title:{translator(fourthChar_ActualName)} #description:{grimoire_characterDescription(FourthCharacter)} #content:conversation

    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour= translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)

    {
    - grimoire_fourthChar != ():
        {
        - grimoire_fourthChar has grimFourthCharOne:
        <b>Lista delle persone importanti per {charNameFour}</b>
        <i>Perla</i>: condivide la baita con {charNameFour}.
        <i>Pino</i>: compagno di Perla.
        <i>Massimiliano</i>: nipote di {charNameFour}.
        }

        {
        - grimoire_fourthChar has grimFourthCharTwo:
        <i>Olivia De Jour</i>: defunta amica e compagna di congrega di {charNameFour}.
        <i>Katia</i>: ex compagna di congrega di {charNameFour}.
        <i>Wilma</i>: ex compagna di congrega di {charNameFour}.
        <i>Lucina</i>: nonna defunta di {charNameFour}.
        <i><s>Selanìa</i>: ex compagna di congrega di {charNameFour}.</s>
        }
    }
    TODO: modificare la descrizione di Selanìa quando chiudono la loro storia? 

    //Main story
    {
        - grimoire_fourthChar has grimFourthCharOne:
        <b>Appunti dalle conversazioni</b>
        {player_name} ha conosciuto {charNameFour}, che è alla ricerca di Ursula, un cane. {charNameFour} vuole tornare di fretta alla baita dove vive con Perla, un'amica che vuole a tutti i costi sposarsi. {charNameFour} ha parlato a {player_name} anche del nipote, Massimiliano, che studia alla Bocconi e che per {charNameFour} non è molto brillante. {charNameFour} è frustrata dalle opinioni politiche di Massimiliano, perché {charNameFour} ha passato la vita a lottare per un mondo molto diverso, e migliore, per tutte le persone. Non è mai cambiata.

    }

    {
        - grimoire_fourthChar has grimFourthCharTwo:
        {charNameFour} ha raccontato a {player_name} che da giovane la chiamavano Giovane Molotov, e che quando è scappata di casa prima è stata accolta dalla nonna e poi, quando la nonna è morta, da Olivia De Jour, una donna trans che {charNameFour} ha conosciuto mentre lavorava in una conceria. O.U.J. ha introdotto {charNameFour} nella congrega che poi ha portato qui {charNameFour} nel '72. Con {charNameFour} c'erano anche Katia e Wilma e un'altra persona. E quella persona ha promesso loro che le avrebbe portate in un luogo, un luogo dove ci sarebbe stato abbastanza potere per liberarsi dei fascisti. E {charNameFour} è arrabbiata perché quel luogo è <i>questo</i> luogo e questo luogo non è cambiato in cinquant'anni e {charNameFour} non capisce non capisce non capisce non capisce non capisce mai. {charNameFour} fa solo, {charNameFour} non pensa, e {charNameFour} non si chiede perché è tutto rimasto così.

    }

    {
        - grimoire_fourthChar has grimFourthCharThirteen:
        {charNameFour} ha parlato del passato. E il passato ci affatica. Il nostro passato è ora, sempre, domani.
        E le persone che lo popolano, non ci sono più.
        E noi viviamo in una bugia.
    }

    
    
    //Storylets speciali
    {
        - grimoire_fourthChar has grimFourthCharNovel:

    }

    {
        - grimoire_fourthChar has grimFourthCharFranco:

            Franco e {charNameFour} parlano di persone del passato, del presente, e del tempo che qui non passa mai. Franco vorrebbe che riprendesse a scorrere, così da poter vedere i suoi girini crescere. A Franco non importa di morire per questo.

    }

    {
        - grimoire_fourthChar has grimFourthCharKitchenAlone:

            La prima cena tra {charNameFour} e il nipote Massimiliano è stata difficile, perché {charNameFour} faceva domande a cui Massimiliano rispondeva a monosillabi, senza chiederle nulla in cambio. Poi {charNameFour} ha accennato alla sua moto e Massimiliano si è illuminato.  Hanno scoperto una passione condivisa le moto, che ha impegnato Massimiliano e {charNameFour} in una conversazione durata fino a quando non è arrivato il sonno. Il fine settimana successivo Massimiliano ha regalato a {charNameFour} un nuovo kit di bussole per la sua moto, e ora {charNameFour} e Massimiliano stanno sistemando una vecchia moto di Perla. {charNameFour} vorrebbe regalarla a Massimiliano, con l'idea di farsi dei viaggi assieme.

    }

    {
        - grimoire_fourthChar has grimFourthCharCarla:

    }
    
    {
        - grimoire_fourthChar has grimFourthASigil:
        

    }


    //Storylets condivisi
    //Con Selanìa
    {
        - grimoire_fourthChar has grimWitchMolotovOne:
            ~ grimWitchMolotovOne_text()
    }

    {
        - grimoire_fourthChar has grimWitchMolotovTwo:
            ~ grimWitchMolotovTwo_text()
    }

    {
        - grimoire_fourthChar has grimWitchMolotovThree:
            ~ grimWitchMolotovThree_text()
    }

    {
        - grimoire_fourthChar has grimWitchMolotovFour:
            ~ grimWitchMolotovFour_text()
    }


    //Con Mostro
    {
        - grimoire_fourthChar has grimMonsterMolotovOne:
            ~ grimMonsterMolotovOne_text()
    }

    {
        - grimoire_fourthChar has grimMonsterMolotovTwo:
            ~ grimMonsterMolotovTwo_text()
    }

    {
        - grimoire_fourthChar has grimMonsterMolotovThree:
            ~ grimMonsterMolotovThree_text()
    }

    {
        - grimoire_fourthChar has grimMonsterMolotovFour:
            ~ grimMonsterMolotovFour_text()
    }

    {
        - grimoire_fourthChar has grimMonsterMolotovFive:
            ~ grimMonsterMolotovFive_text()
    }

    {
        - grimoire_fourthChar has grimMonsterMolotovSix:
            ~ grimMonsterMolotovSix_text()
    }

    
    + [Index #bookmark:index]
        -> grimoire
    + [{translator(fourthChar_ActualName)} #bookmark:secondLevel]
        -> grimoire_fourthCharacter
    + [precedente #bookmark:previous]
        @grimoireTextPrevious
        -> grimoire_fourth_character_conversation
    + [prossima #bookmark:next]
        @grimoireTextNext
        -> grimoire_fourth_character_conversation

->->



=== grimoire_fourth_character_present
@grimoireText #style:character #icon:{translator(fourthChar_ActualName)} #title:{translator(fourthChar_ActualName)} #description:{grimoire_characterDescription(FourthCharacter)} #content:present

    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour= translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)



    // {
    //     - frog_fourth_char_gift != "":
    //         Franco ha consigliato a {player_name} di regalare a {charNameThree} <b>{ingredientTranslator(frog_fourth_char_gift)}</b>.

    // }


    {
        - fourthChar_favouritesGifts has fourthChar_giftedObject:
            {player_name} le ha donato <b><i>{ingredientTranslator(fourthChar_giftedObject)}</b></i> ed era entusiasta!
        
        - fourthChar_goodGifts has fourthChar_giftedObject:
            {player_name} le ha donato <b><i>{ingredientTranslator(fourthChar_giftedObject)}</b></i> ed ha abbastanza apprezzato.
        
        - else:
            {player_name} le ha donato <b><i>{ingredientTranslator(fourthChar_giftedObject)}</b></i> e non ha apprezzato per nulla.
    
    }
        

    + [Index #bookmark:index]
        -> grimoire
    + [{translator(fourthChar_ActualName)} #bookmark:secondLevel]
        -> grimoire_fourthCharacter
    + [precedente #bookmark:previous]
        @grimoireTextPrevious
        -> grimoire_fourth_character_present
    + [prossima #bookmark:next]
        @grimoireTextNext
        -> grimoire_fourth_character_present
->->


=== grimoire_fourth_character_kitchen
@grimoireText #style:character #icon:{translator(fourthChar_ActualName)} #title:{translator(fourthChar_ActualName)} #description:{grimoire_characterDescription(FourthCharacter)} #content:kitchen

    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour= translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)


    <b>{kitchen_fourthCharRecipe}.</b>
    <i>Ranacronaca a cura di Franco Lo Chef.</i>

    {kitchen_fourthCharRecipeNoun}: l'elemento centrale di questa ricetta. La preparazione richiede una buona dose di manualità, cosa non facile per {charNameOne}, che ha solo delle vibrisse. Il piatto tradizionalmente prevede anche l'aggiunta di olio invernale, ma {player_name} ha optato per della {kitchen_fourthCharRecipeAdjective}, rompendo gli schemi e il cuore di zio Gracco. Nel mentre {charNameOne} ha rovesciato una prima bottiglia di vino, cosa non prevista dalla ricetta, per poi riempirla con delle spighe raccolte dalla palude, cosa non prevista dai pesci della palude. Quando ormai il piatto ha iniziato ad addensarsi, il duo ha deciso di rafforzarne il sapore aggiungendo {kitchen_fourthCharRecipeComplement}, cosa che i più definirebbero coraggiosa, ma non {player_name}, che ha avuto la capacità di seguire la conversazione con {charNameOne}, e anche di preparare un piatto irripetibile (Tullio dice che è importante che sia irripetibile o a qualcuno viene il mal di pancia). <>
    {
        - kitchen_fourthCharExtraIngredient != ():
            Con classe e anche con palestra e presidenza, {player_name} ha infine aggiunto {ingredientTranslator(kitchen_fourthCharExtraIngredient)}, perché al girino piace rischiare. <>

        - else:
            Con austerità (che è una cosa che mi ha insegnato Euforbo e ha a che fare con l'Australia) {player_name} ha deciso di non aggiungere altro. <>
    }
    Entrambi i girini sono vivi, e consideriamo questa cosa un vero e proprio successo.


    //Recap cose dette
    {
        - grimoire_fourthChar has grimFourthCharKitchenOne:
 
    }
    {
        - grimoire_fourthChar has grimFourthCharKitchenTwo:
  
    }
    {
        - grimoire_fourthChar has grimFourthCharKitchenThree:

    }

    //Feedback ingrediente extra
    {
        - kitchen_fourthCharExtraIngredient == universalIngredient:
            AGGIUNGI RICORDO IMPORTANTE.

        - fourthChar_favouritesGifts has kitchen_fourthCharExtraIngredient:

   
        - fourthChar_goodGifts has kitchen_fourthCharExtraIngredient:


        - kitchen_fourthCharExtraIngredient != ():

        
        - else:
            Cucinando con {charNameFour}, {player_name} ha deciso di non aggiungere alcun ingrediente aggiuntivo.

    }

    //Recap commento a tavola
    {
        - grimoire_fourthChar has grimFourthCharKitchenPositiveReaction:
            Dopo aver cucinato assieme, {charNameFour} ha detto a {player_name} che.

        - grimoire_fourthChar has grimFourthCharKitchenNegativeReaction:
            Dopo aver cucinato assieme, {charNameFour} ha detto a {player_name} che.

        - grimoire_fourthChar has grimFourthCharKitchenNeutralReaction:
            Dopo aver cucinato assieme, {charNameFour} ha detto a {player_name} che.

    }
    

    + [Index #bookmark:index]
        -> grimoire
    + [{translator(fourthChar_ActualName)} #bookmark:secondLevel]
        -> grimoire_fourthCharacter
    + [precedente #bookmark:previous]
        @grimoireTextPrevious
        -> grimoire_fourth_character_kitchen
    + [prossima #bookmark:next]
        @grimoireTextNext
        -> grimoire_fourth_character_kitchen
->->




=== grimoire_fourth_character_rewrite
@grimoireText #style:character #icon:{translator(fourthChar_ActualName)} #title:{translator(fourthChar_ActualName)} #description:{grimoire_characterDescription(FourthCharacter)} #content:rewrite

    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour= translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)


    {
        - grimoire_fourthChar has grimFourthCharProposal:
            Prima della riscrittura, {charNameFour} ha detto a {player_name} di.
    } 

    // {
    //     - fourthAffinityFeedback:
    //         Il valore di inchiostro che {player_name} ha raggiunto con {charNameFour} prima della riscrittura è stato: <b>{fromInkToNumbers(FourthCharacter)}</b>.<>
    // }

    {
        - grimoire_fourthChar has grimFourthCharNewName:
            Dopo la riscrittura, ha scelto un nuovo nome: <b><i>{translator(fourthChar_ActualName)}.</b></i>
    }
    {
        - fourthChar_ActualName has Triangolo:
            
        
        - fourthChar_ActualName has Orchestra:
.
                
        - fourthChar_ActualName has FlautoDolce:

    
        - fourthChar_ActualName has Ocarina:
    

        - fourthChar_ActualName has Violino:

    }

    {
        - grimoire_fourthChar has grimFourthCharMentorFeedback:
            {charNameFive} ha detto a {player_name} che <>

            {
                - fourthChar_ActualName has Triangolo:
                    
                - fourthChar_ActualName has Orchestra:

                - fourthChar_ActualName has FlautoDolce: 
                                
                - fourthChar_ActualName has Ocarina:

                - fourthChar_ActualName has Violino:
            
            }
    }


    + [Index #bookmark:index]
        -> grimoire
    + [{translator(fourthChar_ActualName)} #bookmark:secondLevel]
        -> grimoire_fourthCharacter
    + [precedente #bookmark:previous]
        @grimoireTextPrevious
        -> grimoire_fourth_character_rewrite
    + [prossima #bookmark:next]
        @grimoireTextNext
        -> grimoire_fourth_character_rewrite
->->


=== grimoire_fourth_character_letters
@grimoireText #style:character #icon:{translator(fourthChar_ActualName)} #title:{translator(fourthChar_ActualName)} #description:{grimoire_characterDescription(FourthCharacter)} #content:letters

    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour= translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)



    {
        - grimoire_fourthChar has grimFourthCharLetterOne:
            <b>Prima lettera</b>
            Saluto. <>
                ~ letters_fourthCharLetters_one()
    }
    
    {
        - grimoire_fourthChar has grimFourthCharLetterTwo:
            <b>Seconda lettera</b>
            Saluto. <>
                ~ letters_fourthCharLetters_two()
    }

    {
        - grimoire_fourthChar has grimFourthCharLetterThree:
            <b>Terza lettera</b>
            Saluto. <>
                ~ letters_fourthCharLetters_three()
    }

    {
        - grimoire_fourthChar has grimFourthCharLetterFour:
            <b>Quarta lettera</b>
            Saluto. <>
                ~ letters_fourthCharLetters_four()
    }
    
    

    + [Index #bookmark:index]
        -> grimoire
    + [{translator(fourthChar_ActualName)} #bookmark:secondLevel]
        -> grimoire_fourthCharacter
    + [precedente #bookmark:previous]
        @grimoireTextPrevious
        -> grimoire_fourth_character_letters
    + [prossima #bookmark:next]
        @grimoireTextNext
        -> grimoire_fourth_character_letters
->->