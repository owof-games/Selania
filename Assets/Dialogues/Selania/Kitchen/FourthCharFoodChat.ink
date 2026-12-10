/* ---------------------------------

   Cucina  Chitarra

 ----------------------------------*/
=== pre_start_cooking_with_fourth_char
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour= translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)

    
{charTag(FourthCharacter, "neutral")}:       Cuciniamo?
        
        + \ {charTag(PG, "neutral")}:         Sono pront{player_pronoun has him:o|{player_pronoun has her:a|ə}}!
            -> cooking_with_fourth_char
        
        + \ {charTag(PG, "neutral")}:         Vorrei pensarci un attimo {charNameOne}.
            -> main
 

=== cooking_with_fourth_char
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour = translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)

    
    
    {charTag(PG, "neutral")}:      Sai {charNameOne}, mentre cuciniamo potremmo parlare un po'.
    
    - (top)
    {charTag(PG, "neutral")}:      In particolare, ripensando alle nostre conversazioni, mi farebbe piacere parlare di più...
        {
            - grimoire_fourthChar hasnt grimMonsterMolotovThree && grimoire_fourthChar hasnt grimWitchMolotovThree:
                {charTag(TheWitch, witch_state())}:   <i>{charNameFour} ha ancora spunti di conversazione da offrire a {player_name}, se {player_name} deciderà di parlarle ancora un po'.
        }
        
        + \ {charTag(PG, "neutral")}:         Dei rapporti che hai  le persone che ti sono care.
                ~ cooking_animations_on()
                ~ storage_glyphs(FourthCharacter)
                -> kitchen_moon_feedback -> 
                -> first_theme
                
        + {grimoire_fourthChar has grimWitchMolotovThree}\ {charTag(PG, "neutral")}:        Del bisogno di fare qualcosa che salvi il mondo.
                ~ cooking_animations_on()
                ~ storage_glyphs(FourthCharacter)
                -> kitchen_moon_feedback -> 
                -> second_theme
  
        + {grimoire_fourthChar has grimMonsterMolotovThree}\ {charTag(PG, "neutral")}:         Della tua creatività.
                ~ cooking_animations_on()
                ~ storage_glyphs(FourthCharacter)
                -> kitchen_moon_feedback -> 
                -> third_theme
       
            
        + \ {charTag(PG, "neutral")}:         Sai, forse preferirei cucinare più tardi.
            {charTag(FourthCharacter, "neutral")}:       Nessun problema, prenditi i tuoi tempi {player_name}.
                ~ kitchen_fourthCharCookingTogetherInvite = false
                ~ kitchen_fourthCharCookingTogetherWaiting = 0
                ~ move_entity(FourthCharacter, Pond)
                ~ move_entity(FourthCharacterCucina, Safekeeping)
            -> main


    
    = first_theme
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour = translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)


       
        {charTag(FourthCharacter, "neutral")}:       Frase
        
            + \ {charTag(PG, "neutral")}:         Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->

            + \ {charTag(PG, "neutral")}:         Cosa ti renderà più stabile? Da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->
                    
            + \ {charTag(PG, "neutral")}:         Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)->
                
            + \ {charTag(PG, "neutral")}:         Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                    
            + \ {charTag(PG, "neutral")}:         Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
            -    
        {charTag(FourthCharacter, "neutral")}:       Frase
            

        

            + (earth1)\ {charTag(PG, "neutral")}:         <i>Ingrediente terra</i>
                ~ kitchen_recipeNoun = "Zuppa di grano"
                -> glyph_choice_manager(true, earthC)->
                ~ player_updateKitchenPersonalChoices(earthC)  


            + (water1)\ {charTag(PG, "neutral")}:         <i>Ingrediente acqua</i>
                ~ kitchen_recipeNoun = "Grigliata di seitan"
                -> glyph_choice_manager(true, waterC)->
                ~ player_updateKitchenPersonalChoices(waterC)  
                
            + (fire1)\ {charTag(PG, "neutral")}:         <i>Ingrediente fire</i>
               ~ kitchen_recipeNoun = "Fagiolata"
               -> glyph_choice_manager(true, fireC)->
               ~ player_updateKitchenPersonalChoices(fireC)  

        
            + (aether1)\ {charTag(PG, "neutral")}:         <i>Ingrediente spirito</i>
                ~ kitchen_recipeNoun = "Cimetta di broccolo"
                -> glyph_choice_manager(true, aetherC)->
                ~ player_updateKitchenPersonalChoices(aetherC)  

    
            + (air1)\ {charTag(PG, "neutral")}:         <i>Ingrediente aria</i>
                ~ kitchen_recipeNoun = "Crema d'aglio"
                -> glyph_choice_manager(true, airC)->
                ~ player_updateKitchenPersonalChoices(airC)  
            -  
        
        {charTag(FourthCharacter, "neutral")}:       Frase
    
            + \ {charTag(PG, "neutral")}:         Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->

            + \ {charTag(PG, "neutral")}:         Cosa ti renderà più stabile? Da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->
                    
            + \ {charTag(PG, "neutral")}:         Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)->
                
            + \ {charTag(PG, "neutral")}:         Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                    
            + \ {charTag(PG, "neutral")}:         Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
            -
        
        {charTag(FourthCharacter, "neutral")}:       Frase
        
            + (earth2)\ {charTag(PG, "neutral")}:         <i>Ingrediente terra</i>
                ~ kitchen_recipeAdjective = "onesta"
                -> glyph_choice_manager(true, earthC)->
                ~ player_updateKitchenPersonalChoices(earthC)  
    
               
            + (air2)\ {charTag(PG, "neutral")}:         <i>Ingrediente aria</i>
                ~ kitchen_recipeAdjective = "allegra"
                -> glyph_choice_manager(true, airC)->
                ~ player_updateKitchenPersonalChoices(airC)  
  
             
            + (water2)\ {charTag(PG, "neutral")}:         <i>Ingrediente acqua</i>
               ~ kitchen_recipeAdjective = "empatica"
               -> glyph_choice_manager(true, waterC)->
               ~ player_updateKitchenPersonalChoices(waterC)  

        
            + (aether2)\ {charTag(PG, "neutral")}:         <i>Ingrediente spirito</i>
                ~ kitchen_recipeAdjective = "incondizionata"
                -> glyph_choice_manager(true, aetherC)->
                ~ player_updateKitchenPersonalChoices(aetherC)  

    
            + (fire2)\ {charTag(PG, "neutral")}:         <i>Ingrediente fire</i>
                ~ kitchen_recipeAdjective = "leale"
                -> glyph_choice_manager(true, fireC)->
                ~ player_updateKitchenPersonalChoices(fireC)  
            -      
        
        {charTag(FourthCharacter, "neutral")}:       Frase

            + \ {charTag(PG, "neutral")}:         Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->

            + \ {charTag(PG, "neutral")}:         Cosa ti renderà più stabile? Da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->
                    
            + \ {charTag(PG, "neutral")}:         Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)->
                
            + \ {charTag(PG, "neutral")}:         Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                    
            + \ {charTag(PG, "neutral")}:         Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
            -


        {charTag(FourthCharacter, "neutral")}:       Frase
        
            + (water3)\ {charTag(PG, "neutral")}:         <i>Ingrediente acqua</i>
                ~ kitchen_recipeComplement = " brodo del terrore"
                -> glyph_choice_manager(true, waterC)->
                ~ player_updateKitchenPersonalChoices(waterC)  
               
            + (earth3)\ {charTag(PG, "neutral")}:         <i>Ingrediente terra</i>
                ~ kitchen_recipeComplement = " noce euforica"
                -> glyph_choice_manager(true, earthC)->
                ~ player_updateKitchenPersonalChoices(earthC)  
             
            + (air3)\ {charTag(PG, "neutral")}:         <i>Ingrediente aria</i>
               ~ kitchen_recipeComplement = " semi dell'<i>io? no, no è possibile!</i>"
               -> glyph_choice_manager(true, airC)->
               ~ player_updateKitchenPersonalChoices(airC)  
        
            + (aether3)\ {charTag(PG, "neutral")}:         <i>Ingrediente spirito</i>
                ~ kitchen_recipeComplement = " olio delle lusinghe"
                -> glyph_choice_manager(true, aetherC)->
                ~ player_updateKitchenPersonalChoices(aetherC)  
    
            + (fire3)\ {charTag(PG, "neutral")}:         <i>Ingrediente fire</i>
                ~ kitchen_recipeComplement = " peperoncini arrapati"
                -> glyph_choice_manager(true, fireC)->
                ~ player_updateKitchenPersonalChoices(fireC)  
            -
            -> fourth_ingredient_dispatcher
            
    
    = second_theme
        ~ temp charNameOne = translator(firstChar_ActualName)
        ~ temp charNameTwo = translator(secondChar_ActualName)
        ~ temp charNameThree = translator(thirdChar_ActualName)
        ~ temp charNameFour = translator(fourthChar_ActualName)
        ~ temp charNameFive = translator(fifthChar_ActualName)
    
        {charTag(FourthCharacter, "neutral")}:       Frase
        
            + \ {charTag(PG, "neutral")}:         Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->

            + \ {charTag(PG, "neutral")}:         Cosa ti renderà più stabile? Da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->
                    
            + \ {charTag(PG, "neutral")}:         Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)->
                
            + \ {charTag(PG, "neutral")}:         Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                    
            + \ {charTag(PG, "neutral")}:         Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
            -    
        {charTag(FourthCharacter, "neutral")}:       Frase
            

        

            + (earth1)\ {charTag(PG, "neutral")}:         <i>Ingrediente terra</i>
                ~ kitchen_recipeNoun = "Zuppa di grano"
                -> glyph_choice_manager(true, earthC)->
                ~ player_updateKitchenPersonalChoices(earthC)  


            + (water1)\ {charTag(PG, "neutral")}:         <i>Ingrediente acqua</i>
                ~ kitchen_recipeNoun = "Grigliata di seitan"
                -> glyph_choice_manager(true, waterC)->
                ~ player_updateKitchenPersonalChoices(waterC)  
                
            + (fire1)\ {charTag(PG, "neutral")}:         <i>Ingrediente fire</i>
               ~ kitchen_recipeNoun = "Fagiolata"
               -> glyph_choice_manager(true, fireC)->
               ~ player_updateKitchenPersonalChoices(fireC)  

        
            + (aether1)\ {charTag(PG, "neutral")}:         <i>Ingrediente spirito</i>
                ~ kitchen_recipeNoun = "Cimetta di broccolo"
                -> glyph_choice_manager(true, aetherC)->
                ~ player_updateKitchenPersonalChoices(aetherC)  

    
            + (air1)\ {charTag(PG, "neutral")}:         <i>Ingrediente aria</i>
                ~ kitchen_recipeNoun = "Crema d'aglio"
                -> glyph_choice_manager(true, airC)->
                ~ player_updateKitchenPersonalChoices(airC)  
            -  
        
        {charTag(FourthCharacter, "neutral")}:       Frase
    
            + \ {charTag(PG, "neutral")}:         Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->

            + \ {charTag(PG, "neutral")}:         Cosa ti renderà più stabile? Da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->
                    
            + \ {charTag(PG, "neutral")}:         Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)->
                
            + \ {charTag(PG, "neutral")}:         Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                    
            + \ {charTag(PG, "neutral")}:         Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
            -
        
        {charTag(FourthCharacter, "neutral")}:       Frase
        
            + (earth2)\ {charTag(PG, "neutral")}:         <i>Ingrediente terra</i>
                ~ kitchen_recipeAdjective = "onesta"
                -> glyph_choice_manager(true, earthC)->
                ~ player_updateKitchenPersonalChoices(earthC)  
    
               
            + (air2)\ {charTag(PG, "neutral")}:         <i>Ingrediente aria</i>
                ~ kitchen_recipeAdjective = "allegra"
                -> glyph_choice_manager(true, airC)->
                ~ player_updateKitchenPersonalChoices(airC)  
  
             
            + (water2)\ {charTag(PG, "neutral")}:         <i>Ingrediente acqua</i>
               ~ kitchen_recipeAdjective = "empatica"
               -> glyph_choice_manager(true, waterC)->
               ~ player_updateKitchenPersonalChoices(waterC)  

        
            + (aether2)\ {charTag(PG, "neutral")}:         <i>Ingrediente spirito</i>
                ~ kitchen_recipeAdjective = "incondizionata"
                -> glyph_choice_manager(true, aetherC)->
                ~ player_updateKitchenPersonalChoices(aetherC)  

    
            + (fire2)\ {charTag(PG, "neutral")}:         <i>Ingrediente fire</i>
                ~ kitchen_recipeAdjective = "leale"
                -> glyph_choice_manager(true, fireC)->
                ~ player_updateKitchenPersonalChoices(fireC)  
            -      
        
        {charTag(FourthCharacter, "neutral")}:       Frase

            + \ {charTag(PG, "neutral")}:         Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->

            + \ {charTag(PG, "neutral")}:         Cosa ti renderà più stabile? Da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->
                    
            + \ {charTag(PG, "neutral")}:         Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)->
                
            + \ {charTag(PG, "neutral")}:         Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                    
            + \ {charTag(PG, "neutral")}:         Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
            -

        {charTag(FourthCharacter, "neutral")}:       Frase
        
            + (water3)\ {charTag(PG, "neutral")}:         <i>Ingrediente acqua</i>
                ~ kitchen_recipeComplement = " brodo del terrore"
                -> glyph_choice_manager(true, waterC)->
                ~ player_updateKitchenPersonalChoices(waterC)  
               
            + (earth3)\ {charTag(PG, "neutral")}:         <i>Ingrediente terra</i>
                ~ kitchen_recipeComplement = " noce euforica"
                -> glyph_choice_manager(true, earthC)->
                ~ player_updateKitchenPersonalChoices(earthC)  
             
            + (air3)\ {charTag(PG, "neutral")}:         <i>Ingrediente aria</i>
               ~ kitchen_recipeComplement = " semi dell'<i>io? no, no è possibile!</i>"
               -> glyph_choice_manager(true, airC)->
               ~ player_updateKitchenPersonalChoices(airC)  
        
            + (aether3)\ {charTag(PG, "neutral")}:         <i>Ingrediente spirito</i>
                ~ kitchen_recipeComplement = " olio delle lusinghe"
                -> glyph_choice_manager(true, aetherC)->
                ~ player_updateKitchenPersonalChoices(aetherC)  
    
            + (fire3)\ {charTag(PG, "neutral")}:         <i>Ingrediente fire</i>
                ~ kitchen_recipeComplement = " peperoncini arrapati"
                -> glyph_choice_manager(true, fireC)->
                ~ player_updateKitchenPersonalChoices(fireC)  
            -
            -> fourth_ingredient_dispatcher
            
                
    
    = third_theme
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour = translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)


                {charTag(FourthCharacter, "neutral")}:       Frase
        
            + \ {charTag(PG, "neutral")}:         Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->

            + \ {charTag(PG, "neutral")}:         Cosa ti renderà più stabile? Da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->
                    
            + \ {charTag(PG, "neutral")}:         Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)->
                
            + \ {charTag(PG, "neutral")}:         Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                    
            + \ {charTag(PG, "neutral")}:         Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
            -    
        {charTag(FourthCharacter, "neutral")}:       Frase
            

        

            + (earth1)\ {charTag(PG, "neutral")}:         <i>Ingrediente terra</i>
                ~ kitchen_recipeNoun = "Zuppa di grano"
                -> glyph_choice_manager(true, earthC)->
                ~ player_updateKitchenPersonalChoices(earthC)  


            + (water1)\ {charTag(PG, "neutral")}:         <i>Ingrediente acqua</i>
                ~ kitchen_recipeNoun = "Grigliata di seitan"
                -> glyph_choice_manager(true, waterC)->
                ~ player_updateKitchenPersonalChoices(waterC)  
                
            + (fire1)\ {charTag(PG, "neutral")}:         <i>Ingrediente fire</i>
               ~ kitchen_recipeNoun = "Fagiolata"
               -> glyph_choice_manager(true, fireC)->
               ~ player_updateKitchenPersonalChoices(fireC)  

        
            + (aether1)\ {charTag(PG, "neutral")}:         <i>Ingrediente spirito</i>
                ~ kitchen_recipeNoun = "Cimetta di broccolo"
                -> glyph_choice_manager(true, aetherC)->
                ~ player_updateKitchenPersonalChoices(aetherC)  

    
            + (air1)\ {charTag(PG, "neutral")}:         <i>Ingrediente aria</i>
                ~ kitchen_recipeNoun = "Crema d'aglio"
                -> glyph_choice_manager(true, airC)->
                ~ player_updateKitchenPersonalChoices(airC)  
            -  
        
        {charTag(FourthCharacter, "neutral")}:       Frase
    
            + \ {charTag(PG, "neutral")}:         Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->

            + \ {charTag(PG, "neutral")}:         Cosa ti renderà più stabile? Da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->
                    
            + \ {charTag(PG, "neutral")}:         Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)->
                
            + \ {charTag(PG, "neutral")}:         Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                    
            + \ {charTag(PG, "neutral")}:         Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
            -
        
        {charTag(FourthCharacter, "neutral")}:       Frase
        
            + (earth2)\ {charTag(PG, "neutral")}:         <i>Ingrediente terra</i>
                ~ kitchen_recipeAdjective = "onesta"
                -> glyph_choice_manager(true, earthC)->
                ~ player_updateKitchenPersonalChoices(earthC)  
    
               
            + (air2)\ {charTag(PG, "neutral")}:         <i>Ingrediente aria</i>
                ~ kitchen_recipeAdjective = "allegra"
                -> glyph_choice_manager(true, airC)->
                ~ player_updateKitchenPersonalChoices(airC)  
  
             
            + (water2)\ {charTag(PG, "neutral")}:         <i>Ingrediente acqua</i>
               ~ kitchen_recipeAdjective = "empatica"
               -> glyph_choice_manager(true, waterC)->
               ~ player_updateKitchenPersonalChoices(waterC)  

        
            + (aether2)\ {charTag(PG, "neutral")}:         <i>Ingrediente spirito</i>
                ~ kitchen_recipeAdjective = "incondizionata"
                -> glyph_choice_manager(true, aetherC)->
                ~ player_updateKitchenPersonalChoices(aetherC)  

    
            + (fire2)\ {charTag(PG, "neutral")}:         <i>Ingrediente fire</i>
                ~ kitchen_recipeAdjective = "leale"
                -> glyph_choice_manager(true, fireC)->
                ~ player_updateKitchenPersonalChoices(fireC)  
            -      
        
        {charTag(FourthCharacter, "neutral")}:       Frase

            + \ {charTag(PG, "neutral")}:         Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->

            + \ {charTag(PG, "neutral")}:         Cosa ti renderà più stabile? Da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->
                    
            + \ {charTag(PG, "neutral")}:         Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)->
                
            + \ {charTag(PG, "neutral")}:         Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                    
            + \ {charTag(PG, "neutral")}:         Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
            -

        {charTag(FourthCharacter, "neutral")}:       Frase
        
            + (water3)\ {charTag(PG, "neutral")}:         <i>Ingrediente acqua</i>
                ~ kitchen_recipeComplement = " brodo del terrore"
                -> glyph_choice_manager(true, waterC)->
                ~ player_updateKitchenPersonalChoices(waterC)  
               
            + (earth3)\ {charTag(PG, "neutral")}:         <i>Ingrediente terra</i>
                ~ kitchen_recipeComplement = " noce euforica"
                -> glyph_choice_manager(true, earthC)->
                ~ player_updateKitchenPersonalChoices(earthC)  
             
            + (air3)\ {charTag(PG, "neutral")}:         <i>Ingrediente aria</i>
               ~ kitchen_recipeComplement = " semi dell'<i>io? no, no è possibile!</i>"
               -> glyph_choice_manager(true, airC)->
               ~ player_updateKitchenPersonalChoices(airC)  
        
            + (aether3)\ {charTag(PG, "neutral")}:         <i>Ingrediente spirito</i>
                ~ kitchen_recipeComplement = " olio delle lusinghe"
                -> glyph_choice_manager(true, aetherC)->
                ~ player_updateKitchenPersonalChoices(aetherC)  
    
            + (fire3)\ {charTag(PG, "neutral")}:         <i>Ingrediente fire</i>
                ~ kitchen_recipeComplement = " peperoncini arrapati"
                -> glyph_choice_manager(true, fireC)->
                ~ player_updateKitchenPersonalChoices(fireC)  
            -
            -> fourth_ingredient_dispatcher
            
    
    
    //La chiusura è comune, sempre per ridurre il rischio di errori
    = fourth_ingredient_dispatcher
    {charTag(FourthCharacter, "neutral")}:       Ma {player_name}, qui a me sembra tutto pronto, non trovi?
    
        {
            - backpack_findedGifts == (): 
                {charTag(TheWitch, witch_state())}:   <i>{player_name} non possiede alcun ingrediente speciale.</i>
                    -> at_table_with_fourth_char
                
            - else:
                -> add_ingredient
        
        }
    
        = add_ingredient
        ~ temp charNameOne = translator(firstChar_ActualName)
        ~ temp charNameTwo = translator(secondChar_ActualName)
        ~ temp charNameThree = translator(thirdChar_ActualName)
        ~ temp charNameFour= translator(fourthChar_ActualName)
        ~ temp charNameFive = translator(fifthChar_ActualName)
    
        
            {charTag(TheWitch, witch_state())}:     <i>Il giusto ingrediente renderà la ricetta di {player_name} e {charNameOne} musicale.
                                                    <i>E {player_name} potrebbe capire un po' meglio {charNameOne}.
       
                + \ {charTag(PG, "neutral")}:         <i>Aggiunto un ingrediente speciale.
                        -> grimoire_greenhouse_gifts_and_ingredient ->

                        //Dopo di che associo la scelta fatta alla PNG
                        ~ kitchen_fourthCharExtraIngredient = grimoire_chosenPlant
                        //E alle piante recuperabili da Franco
                        ~ frog_recoverableCultivables += grimoire_chosenPlant
                        //E svuoto la variabile del grimorio
                        ~ grimoire_chosenPlant = ()
                        //E poi chiamo la funzione per aggiornare i valori
                        ~ object_value_for_PNG(kitchen_fourthCharExtraIngredient, Kitchen, FourthCharacter)
                        //E il nome dell'ingrediente
                        ~ extra_ingredient_name(kitchen_fourthCharExtraIngredient)
                    
                + \ {charTag(PG, "neutral")}:         <i>Non aggiungo altro.
                -
                
            {charTag(FourthCharacter, "neutral")}:       Andiamo a mangiare, ama!

                -> at_table_with_fourth_char



=== at_table_with_fourth_char
    -> grimoire_storylets_updater -> 

    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour = translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)

    ~ recipe_name_creator()
    ~ recipe_name_storage(FourthCharacter)

    ~ move_entity(CookingWithFourthCharOBJ, Kitchen)
    ~ move_entity(EatingWithFourthCharOBJ, Kitchen)
    ~ temp piatto = kitchen_tempRecipeName
    

    {charTag(FourthCharacter, "neutral")}:       È stato divertente cucinare assieme, {player_name}.

        {
            -cooking_with_fourth_char.first_theme:
                {charTag(FourthCharacter, "neutral")}:       E non mi facevo certe domande da molto.

            -cooking_with_fourth_char.second_theme:
                {charTag(FourthCharacter, "neutral")}:       E non avevo mai pensato fino in fondo al discorso del salvare il mondo etc etc.
            
            -cooking_with_fourth_char.third_theme:
                {charTag(FourthCharacter, "neutral")}:       E discutere di creatività.

        }
    {charTag(FourthCharacter, "neutral")}:       E poi questo {piatto}!
    {charTag(FourthCharacter, "neutral")}:       Spacca, non trovi?
    
        {
            - kitchen_fourthCharExtraIngredientReaction != notReaction:
                -> extra_ing_feedback
            
            - else:
                E ho la pancia strapiena ora.
                -> relationship_feedback
                
        }
        
        
    
        
        
        = extra_ing_feedback
        
        // Qui verranno fatti commenti diversi a seconda che l'ingrediente sarà apprezzato o meno.
            {
                - kitchen_fourthCharExtraIngredientReaction == goodReaction:
                    -> good_reaction
                
                - kitchen_fourthCharExtraIngredientReaction == badReaction:
                    -> bad_reaction
                
                - kitchen_fourthCharExtraIngredientReaction == mehReaction:
                    -> meh_reaction
                
                - else:
                    ERROR: non abbiamo un valore valido di kitchen_fourthCharExtraIngredientReaction, che è uguale a {kitchen_fourthCharExtraIngredientReaction}.
            }

        
                = good_reaction
                ~ temp charNameOne = translator(firstChar_ActualName)
                ~ temp charNameTwo = translator(secondChar_ActualName)
                ~ temp charNameThree = translator(thirdChar_ActualName)
                ~ temp charNameFour= translator(fourthChar_ActualName)
                ~ temp charNameFive = translator(fifthChar_ActualName)
            
                        
            

                    {charTag(FourthCharacter, "neutral")}:       Aggiungere {ingredientTranslator(kitchen_fourthCharExtraIngredient)} è stato un tocco geniale.
                    {
                        - kitchen_firstCharExtraIngredient == universalIngredient:
                            {charTag(FourthCharacter, "neutral")}:       AGGIUNGI RICORDO IMPORTANTE DI BOCCALE.
                    }
                        //@animation:RewriterBook

                        -> relationship_feedback
                
                = bad_reaction
                ~ temp charNameOne = translator(firstChar_ActualName)
                ~ temp charNameTwo = translator(secondChar_ActualName)
                ~ temp charNameThree = translator(thirdChar_ActualName)
                ~ temp charNameFour= translator(fourthChar_ActualName)
                ~ temp charNameFive = translator(fifthChar_ActualName)
              

            

                    {charTag(FourthCharacter, "neutral")}:       Aggiungere {ingredientTranslator(kitchen_fourthCharExtraIngredient)} è stata una scelta.
        
                        -> relationship_feedback
            
                
                = meh_reaction
                ~ temp charNameOne = translator(firstChar_ActualName)
                ~ temp charNameTwo = translator(secondChar_ActualName)
                ~ temp charNameThree = translator(thirdChar_ActualName)
                ~ temp charNameFour= translator(fourthChar_ActualName)
                ~ temp charNameFive = translator(fifthChar_ActualName)
            
                        
            

                    {charTag(FourthCharacter, "neutral")}:       L'aggiunta di {ingredientTranslator(kitchen_fourthCharExtraIngredient)} mi ha confusa.
          
                        -> relationship_feedback
            
    
        
    = relationship_feedback
        -> achievements_onGame_statusUpdate_GM ->
        {charTag(FourthCharacter, "neutral")}:       Comunque {player_name}, stavo pensando alla nostra conversazione qui, assieme.
        
        //Prima di tutto chiamo la funzione per il calcolo dello stato della relazione
        ~ affinity_calc(FourthCharacter)
        //Così poi posso dare il feedback

        {
            - fourthChar_relationshipStatus == negative:
                {charTag(FourthCharacter, "neutral")}:       Credo che la risposta sia no.

                    ~ grimoire_fourthChar += grimFourthCharKitchenNegativeReaction

            - fourthChar_relationshipStatus == neutral:
                {charTag(FourthCharacter, "neutral")}:       Credo che la risposta sia "{player_pronoun has him:rimandato|{player_pronoun has her:rimandata|rimandatə}} a settembre".

                    ~ grimoire_fourthChar += grimFourthCharKitchenNeutralReaction

            - fourthChar_relationshipStatus == positive:
                {charTag(FourthCharacter, "neutral")}:       La risposta è sicuramente "sì".

                    ~ grimoire_fourthChar += grimFourthCharKitchenPositiveReaction

        }    
        
            
            
            -> ending_cooking_with_fourth_char
            
        
=== ending_cooking_with_fourth_char
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour= translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)

    
    {charTag(FourthCharacter, "neutral")}:       Frase
    

                ~ move_entity(FourthCharacter, Pond)
                ~ move_entity(FourthCharacterCucina, Safekeeping)
                ~ cooking_animations_off()
                ~ kitchen_fourthCharCookingTogetherInvite = false
                ~ kitchen_allChefs += FourthCharacter
                ~ kitchen_kitchenOccupied = false
            ~ update_glyphs(FourthCharacter)
            -> achievements_onGame_statusUpdate_GM ->
            -> fourth_char_closing_storylet ->
            -> main




/* ---------------------------------

   Altri storylets legati alla cucina 

 ----------------------------------*/


=== fourth_char_cooking_tracker
//Lo lascio come knot e non come variabile perché potrebbe essermi utile (es: per attivare un suono che faccia sapere che c'è qualcunə in cucina)
    {debug: passo per fourth_char_cooking_tracker.}
    
    ->->


=== fourth_char_cooking_alone
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour= translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)

    {debug: passo per fourth_char_cooking_alone.}
    
        ~ cooking_animations_on()
        
    {kitchen_fourthCharCookingTime:

        - 0:
            {charTag(FourthCharacter, "neutral")}:       {Voglio preparare il piatto preferito di mio padre.|Scusami {player_name}, ma sto cucinando.}

        - 1:
            {charTag(FourthCharacter, "neutral")}:       {Voglio preparare il piatto preferito di mio padre.|Scusami {player_name}, ma sto cucinando.}
            
        - 2:
            {charTag(FourthCharacter, "neutral")}:       {Potrei sostituire l'aneto , uh, no, non una buona idea.|Perdonami {player_name}, ma sto cercando qualcosa che non mi avveleni.}
        
        - 3:
            {charTag(FourthCharacter, "neutral")}:       {Ricordati ragazza che cucinare non è una scusa per bere. Ma che gioia aver trovato del vinello. |Torna dopo {player_name}, devo, ehm, riflettere.}
            
        - 4:
            {charTag(FourthCharacter, "neutral")}:       {Quante possibilità ci sono che se caccio la mano nell'alveare della serra riesco a recuperare del miele?|{player_name}, ho un'idea stupida, torna dopo.}
        
        - 5:
            {charTag(FourthCharacter, "neutral")}:       {Uh, questo sughino spacca. Mamma ne sarebbe orgogliosa.|{player_name}, ho bisogno di concentrazione, a dopo.}
    
        - 6:
            {charTag(FourthCharacter, "neutral")}:       {Sarà una buona idea avere tutti questi coltelli accessibili  il bimbo in giro in giro? Merda, stavo per tagliarmi. Forse sono io il problema, non lui.|{player_name}, faccio danni già da sola, torna tra un po'.}
        
        - 7:
            {charTag(FourthCharacter, "neutral")}:       {Tocco finale, la crema di funghi. E ora lasciamo cuocere un po'. E ci beviamo un altro goccino.|{player_name}, resisti che ho quasi finito!}
        
        - else:
            {charTag(FourthCharacter, "neutral")}:       {Direi che ci siamo. Giusto la fiammata per restringere il brodo, ed è perfetta!|{player_name}, un attimo e ti lascio i fornelli, promesso.}
    }
    
    -> fourth_char_closing_storylet ->
    -> main




=== food_gift_fourth_char
{debug: passo per food_gift_third_char.}
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour = translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)

    // La prima cena con Massimiliano dopo la morte di Fabio è stata difficile, perché non sapevano di cosa parlare, e Nonna faceva domande a cui lui rispondeva a monosillabi, senza chiederle nulla in cambio. Poi lei ha detto “ti riaccompagno a casa in moto”, e lui si è illuminato, ed hanno scoperto di avere una passione immensa per le moto in comune, e a una certa si è fatta così tardi che Massimiliano è rimasto a dormire da lei. Il giorno dopo se ne è andato all’Uni in fretta e furia, ma il fine settimana le ha portato un nuovo kit di bussole per la sua moto “perché non riusciva a vedere il casino e lo sporco in cui stavano le sue” e un paio di panini, e si sono messi a sistemare una vecchia moto che Nonna aveva recuperato per Perla, ma che lei non ha mai usato


    {charTag(FourthCharacter, "neutral")}:       Frase
   
            + \ {charTag(PG, "neutral")}:         Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->

            + \ {charTag(PG, "neutral")}:         Cosa ti renderà più stabile? Da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->
                    
            + \ {charTag(PG, "neutral")}:         Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)->
                
            + \ {charTag(PG, "neutral")}:         Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                    
            + \ {charTag(PG, "neutral")}:         Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
            -
    
    -> fourth_char_closing_storylet ->
    ->->