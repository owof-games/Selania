=== cooking_with_the_witch_pre ===
    + {are_two_entities_together(KitchenWitch, PG) && entity_location(PG) == Kitchen} [Witch] 
    
    {charTag(TheWitch, witch_state())}:                     Girino!
                                                            Eccoti cra!
                                                            Sei {player_pronoun has him:pronto|{player_pronoun has her:pronta|prontə}} per cucinare assieme?
        
        + + \ {charTag(PG, "neutral")}:                      Ci sto!
            -> cooking_with_the_witch

        + + \ {charTag(PG, "neutral")}:                      Ci penso un attimo.
            -> main

=== cooking_with_the_witch
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour = translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)

    ~ temp piatto = kitchen_tempRecipeName

    ~ cooking_animations_on()
    
        {charTag(TheWitch, witch_state())}:                    Si lo so che è una sorpresa questa cosa del cucinare assieme.
        

            + \ {charTag(PG, "neutral")}:                       <i>Setaccio della polenta analitica.</i>
                    ~ kitchen_recipeNoun = "Polenta"
                -> glyph_choice_manager(true, airC)->
                ~ player_updateKitchenPersonalChoices(airC)

                {charTag(TheWitch, witch_state())}:                    Craande!

               
            + \ {charTag(PG, "neutral")}:                       <i>Riscaldo l'acqua per della zuppetta empatica.</i>
                    ~ kitchen_recipeNoun = "Zuppetta"
                -> glyph_choice_manager(true, waterC)-> 
                ~ player_updateKitchenPersonalChoices(waterC)   
                {charTag(TheWitch, witch_state())}:                         Ah, come la tosse di zia Graaak!


            + \ {charTag(PG, "neutral")}:                       <i>Impasto una focaccia decisa.</i>
                    ~ kitchen_recipeNoun = "Focaccia"
                -> glyph_choice_manager(true, earthC)-> 
                ~ player_updateKitchenPersonalChoices(earthC)   
                {charTag(TheWitch, witch_state())}:                         Un approccio con una direzione precisa.
   

        
            + \ {charTag(PG, "neutral")}:                       <i>Preparo una panzanella caotica.</i>
                    ~ kitchen_recipeNoun = "Panzanella"
                -> glyph_choice_manager(true, fireC)->
                ~ player_updateKitchenPersonalChoices(fireC)  
                {charTag(TheWitch, witch_state())}:                  Te l'ho mai raccontata la storia di Girino Ir Rosponsabile?

    
            + \ {charTag(PG, "neutral")}:                       <i>Friggo della spirituale cicerchiata.</i>
                    ~ kitchen_recipeNoun = "Cicerchiata"
                -> glyph_choice_manager(true, aetherC)->
                ~ player_updateKitchenPersonalChoices(aetherC)  
                {charTag(TheWitch, witch_state())}:                  Cice.

            -    
        
        {charTag(TheWitch, witch_state())}:                         Guarda ora cra, il tocco dello chef.

            
            + \ {charTag(PG, "neutral")}:                       <i>Aggiungo con risolutezza della assafetida.</i>
                    ~ kitchen_recipeAdjective = "risoluta"
                -> glyph_choice_manager(true, earthC)->
                ~ player_updateKitchenPersonalChoices(earthC)  
                {charTag(TheWitch, witch_state())}:                    Qui il nostro girino sa dove sta andando!
    

            + \ {charTag(PG, "neutral")}:                       <i>Spargo con insicurezza del sommacco.</i>
                    ~ kitchen_recipeAdjective = "insicura"
                -> glyph_choice_manager(true, waterC)->
                ~ player_updateKitchenPersonalChoices(waterC)   
                {charTag(TheWitch, witch_state())}:                         Ora, so che potrebbe stupirti, ma a volte anche io non so cosa faccio.
    

            + \ {charTag(PG, "neutral")}:                       <i>Spolvero con disperazione della curcuma.</i>
                    ~ kitchen_recipeAdjective = "disperata"
                -> glyph_choice_manager(true, fireC)->
                ~ player_updateKitchenPersonalChoices(fireC)    
                {charTag(TheWitch, witch_state())}:                         Conosco quella sensazione, girino.


            + \ {charTag(PG, "neutral")}:                       <i>Incorporo con arroganza del cajun.</i>
                    ~ kitchen_recipeAdjective = "arrogante"
                    -> glyph_choice_manager(true, airC)-> 
                    ~ player_updateKitchenPersonalChoices(airC)  
                {charTag(TheWitch, witch_state())}:                         Questo è il momento per raccontarti la storia di Bavarana.
       
    
            + \ {charTag(PG, "neutral")}:                       <i>Macino con mediocrità del pepe rosa.</i>
                    ~ kitchen_recipeAdjective = "mediocre"
                -> glyph_choice_manager(true, aetherC)->    
                ~ player_updateKitchenPersonalChoices(aetherC)  
                {charTag(TheWitch, witch_state())}:                         Non è male essere mediocri.
       
            -

        {charTag(TheWitch, witch_state())}:                         Mi sembra che stia sobbollendo benissimo.


            + \ {charTag(PG, "neutral")}:                       <i>Decoro con della granella di affetto.</i>
                    ~ kitchen_recipeComplement = "granella di affetto"
                -> glyph_choice_manager(true, waterC)->
                ~ player_updateKitchenPersonalChoices(waterC)      
                {charTag(TheWitch, witch_state())}:                    Eh, ma si vede che tu hai il cuore grande.
            
              
            + \ {charTag(PG, "neutral")}:                       <i>Abbellisco con delle gocce di cioccolato e sospetto.</i>
                    ~ kitchen_recipeComplement = "gocce di cioccolato sospettoso"
                -> glyph_choice_manager(true, earthC)->
                ~ player_updateKitchenPersonalChoices(earthC)   
                {charTag(TheWitch, witch_state())}:                  Come nei thriller?
  
   
            + \ {charTag(PG, "neutral")}:                       <i>Guarnisco con un battuto di caramello e indifferenza.</i>
                    ~ kitchen_recipeComplement = "battuto di caramello indifferente"
                    -> glyph_choice_manager(true, airC)->
                    ~ player_updateKitchenPersonalChoices(airC)   
                {charTag(TheWitch, witch_state())}:                         Ah, come quando dividi la spazzatura.
         

            + \ {charTag(PG, "neutral")}:                       <i>Addobbo con strisce di pastella e gratitudine.</i>
                    ~ kitchen_recipeComplement = "strisce di pastella grate"
                -> glyph_choice_manager(true, aetherC)->    
                ~ player_updateKitchenPersonalChoices(aetherC)  
                {charTag(TheWitch, witch_state())}:                    Mi piace la gratitudine!


            + \ {charTag(PG, "neutral")}:                       <i>Rifinisco con semi di zucca e fastidio.</i>
                    ~ kitchen_recipeComplement = "semi di zucca infastiditi"
                -> glyph_choice_manager(true, fireC)->   
                ~ player_updateKitchenPersonalChoices(fireC)  
                {charTag(TheWitch, witch_state())}:                         Ah, come quel modo di dire.
   
            -
        
        {charTag(TheWitch, witch_state())}:                          Ma che dici se ci facciamo anche qualcosa da bere, girino?
   
        
            + \ {charTag(PG, "neutral")}:                       <i>Mi verso un bicchiere di succo gioioso.</i>
                    ~ kitchen_recipePP = "e contorno di gioia"
                -> glyph_choice_manager(true, earthC)->
                ~ player_updateKitchenPersonalChoices(earthC)   
                {charTag(TheWitch, witch_state())}:                    Il mio sentimento preferito!

               
            + \ {charTag(PG, "neutral")}:                       <i>Mi preparo una tazza di tisana rilassata.</i>
                    ~ kitchen_recipePP = "e contorno di rilassatezza"
                -> glyph_choice_manager(true, aetherC)->   
                ~ player_updateKitchenPersonalChoices(aetherC)   
                {charTag(TheWitch, witch_state())}:                         Lo dico sempre a Tullio e Giulio: amori, la vita va presa con rilassatezza.
          
   
            + \ {charTag(PG, "neutral")}:                       <i>Mi riempio una tazzina di caffè frenetico.</i>
                    ~ kitchen_recipePP = "e contorno di frenesia"
                -> glyph_choice_manager(true, fireC)->    
                ~ player_updateKitchenPersonalChoices(fireC)  
                {charTag(TheWitch, witch_state())}:                         C'è una leggenda tra le rane.


            + \ {charTag(PG, "neutral")}:                       <i>Mi offro un goccio di distillato di curiosità.</i>
                    ~ kitchen_recipePP = "e contorno di curiosità"
                    -> glyph_choice_manager(true, airC)->
                    ~ player_updateKitchenPersonalChoices(airC)
                {charTag(TheWitch, witch_state())}:                         Euforbo è supercurioso.

    
            + \ {charTag(PG, "neutral")}:                       <i>Prendo un bicchiere di acqua annoiata.</i>
                    ~ kitchen_recipePP = "e contorno di noia"
                -> glyph_choice_manager(true, waterC)->
                ~ player_updateKitchenPersonalChoices(waterC)      
                {charTag(TheWitch, witch_state())}:                         Noo, la noia nooo.

            -

        ~ recipe_name_creator()
        ~ recipe_name_storage(PG)
        ~ move_entity(CookingWithFranco, Pond)

        {charTag(TheWitch, witch_state())}:                         Pesciolini?


        //Rimetto a posto i vari assets
        ~ move_entity(KitchenWitch, Safekeeping)
        ~ move_entity(TheWitch, Dump)
        ~ move_entity(TheClosedWitch, Safekeeping)
        ~ kitchen_kitchenOccupied = false
        ~ cooking_animations_off()

        -> witch_closing_storylet ->
        -> achievements_onGame_statusUpdate_RM ->
        -> main