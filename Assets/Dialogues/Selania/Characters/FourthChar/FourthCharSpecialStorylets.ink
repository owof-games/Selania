=== fourth_read_story_library
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour = translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)

        //Aggiungiamo a lista list_currentActors
            ~ list_currentActors += FourthCharacter

        //Check per bloccare il sigillo Altare
        ~ fourthChar_blocking_Altar_sigil()    
    

    {charTag(FourthCharacter, "neutral")}:       Racconto letto in biblioteca.
    A racconto scelto, cambia anche logica in Special Storylets
    Prenderei il racconto di Ceci.
    - 
            + \ {charTag(PG, "neutral")}:               Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                
                
            + \ {charTag(PG, "neutral")}:               Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
                
            
            + \ {charTag(PG, "neutral")}:               Cosa ti renderà più stabile? da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->
                
            
            + \ {charTag(PG, "neutral")}:               Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->
                
            
            + \ {charTag(PG, "neutral")}:               Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)-> 
                
            -
        -> fourth_char_closing_storylet ->
        ->->


=== dog_fourth_char
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour = translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)
        //Aggiungiamo a lista list_currentActors
            ~ list_currentActors += FourthCharacter
   
   {charTag(FourthCharacter, "neutral")}:       {charNameFour} ci parla di Ursula.

    -> fourth_char_closing_storylet ->
    ->->



=== fourth_about_the_Coven
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour = translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)
    
        //Aggiungiamo a lista list_currentActors
            ~ list_currentActors += FourthCharacter

        //Check per bloccare il sigillo Altare
        ~ fourthChar_blocking_Altar_sigil()
        //Un commento per ogni documento in appendice + un commento sui suoi giorni dopo Selanìa + un commento sui fatti pubblici (es: Katia è diventata famosa, lo sapevi? Hanno fatto anche una serie su di lei su Netflix)

        {charTag(FourthCharacter, "melanchonic")}:                      <i>Il pasto è finito quando i piatti sono lavati.</i>
                                                                        È una cosa che dico sempre alle gallinelle della baita.
                                                                        Ma mi ero dimenticata il resto.
                                                                        <i>Ogni ingrediente che metto viene dal cuore.</i>
                                                                        <i>Ogni critica deve essere un atto d'amore.</i>
                                                                        Leggere sul tuo grimorio quel pezzo della congrega sulla Olivia.
                                                                        Sono felice che si ricordino ancora di lei.
                                                                        Era una donna magnifica.
                                                                        Una madre magnifica.
                                                                        Non serve sfornarli i figli per fare la mamma.
                                                                        Mi è servito una vita per capirlo.
                                                                        Però sono scoppiata a ridere leggendo la mail di Katia.
                                                                        Gliel'ho comprato il suo libro sui funghi, sai?
                                                                        Detto tra noi, alcune cose sono delle stronzate.
                                                                        Come le cose che ha scritto sul tuo grimorio.
                                                                        La Katia non ha mai capito che il fatto che si riesca a far funzionare una cosa, non significa che la si è capita.
                                                                        E le piante di questo posto a me son sempre sembrate più testone di Ursula.
                                                                        Dovresti chiederglielo alla Katia se la becchi quante volte siamo state male in quei due anni per colpa dei suoi "giuro che è buono"!
                                                                        Forse doveva essere meno severa con Selanìa, perché alla fine tutte e due ragionavano allo stesso modo: il loro.
                                                                        E si parla di galli nel pollaio, ma anche due gallinelle possono darsela di santa ragione se pensano di essere nel giusto.
                                                                        Però la cosa della magia che Selanìa ha lanciato sul tuo grimorio: non me la ricordavo così prudente.
                                                                        Una parte di me, quella maliziosa, si chiede se era prudenza o gelosia per i suoi segreti, sai?
                                                                        E Y.
                                                                        Ci ho messo così tanto a ricordarmi che la, no, non lo dico più, che avevamo Yuri nel gruppo.
                                                                        Katia, Olivia, Selanìa, Yuri, io.
                                                                        La Katia è diventata famosa, lo sai?
                                                                        Ci sono anche dei documentiari su di lei su internet.
                                                                        E va sempre in TV.
                                                                        Crede di poter cambiare le cose dall'interno, immagino.
                                                                        Di Yuri so poco: avevo comprato il suo ultimo romanzo qualche anno fa, ma non sono mai stata una paziente e ci sono cose troppo incasinate.
                                                                        E Olivia.
                                                                        Quando sono andata via di qui per un po' siamo tornate a vivere assieme, ma questo posto ci aveva cambiate troppo.
                                                                        Però mi mandava lunghe lettere, lunghissime lettere.
                                                                        Le piaceva parlare a quella diva.
                                                                        E io non rispondevo spesso.
                                                                        Non rispondevo mai.
                                                                        Quando poi è nato Fabio e Gloria se ne è andata non avevo tempo per nulla.
                                                                        E forse non volevo sapere nulla di lei, perché non volevo sapere nulla di me.
                                                                        Poi c'è stata la bomba, quella del due agosto.
                                                                        Ci ho messo un po' a capire che c'era anche lei lì, tra i morti.
                                                                        Perché quegli infami hanno usato il suo vecchio nome.
                                                                        Aveva lottato una vita per quel nome, {player_name}, e gliel'hanno cancellato, così.
                                                                        Quanto sono stanca di questo passato, di questi ricordi.
                                                                        Cosa ce ne facciamo del passato, {player_name}?
                                                                        Cosa diavolo ce ne facciamo?


            + \ {charTag(PG, "neutral")}:                               Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->
                    
            + \ {charTag(PG, "neutral")}:                               Cosa ti renderà più stabile? Da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->

            + \ {charTag(PG, "neutral")}:                               Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)->

            + \ {charTag(PG, "neutral")}:                               Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                
            + \ {charTag(PG, "neutral")}:                               Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
        - 
        {charTag(FourthCharacter, "neutral")}:                          Notavo che tutti i riti qui sono in qualche modo legate a noi, alle cose che abbiamo imparato in quei due anni.
                                                                        All'epoca Selanìa era convinta di essere l'unica ad averci capito qualcosa, qualcosa di importante.
                                                                        Forse alla fine ha cambiato idea.
                                                                        O forse ha iniziato a sentire la nostra mancanza.
                                                                        Forse ci teneva davvero, ma non sapeva come dircelo.
             //Sblocco del grimorio
                ~ grimoire_isEnabled = true

            -> fourth_char_closing_storylet ->
            -> options_fourth_character   

=== fourth_Carla
        ~ temp charNameOne = translator(firstChar_ActualName)
        ~ temp charNameTwo = translator(secondChar_ActualName)
        ~ temp charNameThree = translator(thirdChar_ActualName)
        ~ temp charNameFour = translator(fourthChar_ActualName)
        ~ temp charNameFive = translator(fifthChar_ActualName)

        //Aggiungiamo a lista list_currentActors
            ~ list_currentActors += FourthCharacter

        //Check per bloccare il sigillo Altare
        ~ fourthChar_blocking_Altar_sigil()    
    

    {charTag(FourthCharacter, "neutral")}:              Quindi alla fine non hai mangiato tutti i libri.
    - 
            + \ {charTag(PG, "neutral")}:               Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                
                
            + \ {charTag(PG, "neutral")}:               Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
                
            
            + \ {charTag(PG, "neutral")}:               Cosa ti renderà più stabile? da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->
                
            
            + \ {charTag(PG, "neutral")}:               Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->
                
            
            + \ {charTag(PG, "neutral")}:               Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)-> 
                
            -
        -> fourth_char_closing_storylet ->
        ->->


=== fourth_a_sigil
        ~ temp charNameOne = translator(firstChar_ActualName)
        ~ temp charNameTwo = translator(secondChar_ActualName)
        ~ temp charNameThree = translator(thirdChar_ActualName)
        ~ temp charNameFour = translator(fourthChar_ActualName)
        ~ temp charNameFive = translator(fifthChar_ActualName)

        //Aggiungiamo a lista list_currentActors
            ~ list_currentActors += FourthCharacter
    

    {charTag(FourthCharacter, "neutral")}:              Quel maledetto sigillo!
    - 
            + \ {charTag(PG, "neutral")}:               Cosa senti/hai sentito davvero ("davvero" è importante, è un andare in fondo alle emozioni)?
                    -> glyph_choice_manager(false, waterC)->
                
                
            + \ {charTag(PG, "neutral")}:               Qual è la verità? Come sta/starà la comunità per via di questo evento/scelta?
                    -> glyph_choice_manager(false, aetherC)->
                
            
            + \ {charTag(PG, "neutral")}:               Cosa ti renderà più stabile? da quali fondamenta parti?
                    -> glyph_choice_manager(false, earthC)->
                
            
            + \ {charTag(PG, "neutral")}:               Cosa pensi? Qual è la verità intellettuale dietro questa cosa? Cosa significa veramente?
                    -> glyph_choice_manager(false, airC)->
                
            
            + \ {charTag(PG, "neutral")}:               Cosa vuoi? Come puoi cambiare questa situazione?
                    -> glyph_choice_manager(false, fireC)-> 
                
            -
        -> fourth_char_closing_storylet ->
        ->->