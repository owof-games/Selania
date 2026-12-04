=== fourth_char_main_storylets

= one
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour = translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)

        //Aggiungiamo a lista list_currentActors
        ~ list_currentActors += FourthCharacter

        //Check per bloccare il sigillo Altare
        ~ fourthChar_blocking_Altar_sigil()

    
        {charTag(FourthCharacter, "frustrated")}:                       Ma vedi tu se per quella scema di una cagna mi tocca farmi i chilometri a piedi, con le gambe che mi ritrovo.
        {charTag(FourthCharacter, "neutral")}:                          Non è che l'hai vista tu?
                                                                        Una bestiaccia alta uno sputo che si crede un alano, una smorfiosetta disobbidiente.
        {charTag(FourthCharacter, "melanchonic")}:                      Come diavolo l'ha tirata su Fabio, quella lì.
            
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
        {charTag(FourthCharacter, "frustrated")}:                       Vabbè, prima o poi tornerà quella cagnaccia.
        {charTag(FourthCharacter, "neutral")}:                          Comunque mi chiamano Nonna Molotov.
                                                                        Da così tanto che non mi ricordo più manco il mio nome.
        {charTag(FourthCharacter, "melanchonic")}:                      Anche se, detto tra noi, dovrebbero chiamarmi Vecchia Carretta.
        {charTag(FourthCharacter, "gossip")}:                           Ma non Vecchia Baldracca, che quella è la Perla.
        {charTag(FourthCharacter, "neutral")}:                          E tu chi sei?
                -> name_choice.top2 ->
                -> gender ->
        {charTag(FourthCharacter, "frustrated")}:                       URSULA!!!!!
        {charTag(FourthCharacter, "neutral")}:                          Dove si sarà cacciata quella cretina pelosa?
        {charTag(FourthCharacter, "frustrated")}:                       Se non torno presto alla baita sola la Dea sa che macelli mi ritrovo.
        {charTag(FourthCharacter, "verbose")}:                          Una lascia la Perla da sola a casa per mezz'ora e o brucia qualcosa o ci porta un maschio.
                                                                        Così finisce per litigare con le altre gallinelle.
                                                                        E tocca a me sistemare i casini.
        {charTag(FourthCharacter, "gossip")}:                           Anche se ultimamente ci porta in casa di quei cessi che non hai idea, {player_name}.
                                                                        Il Pino manco i denti c'aveva tra un po'.
        {charTag(FourthCharacter, "neutral")}:                          E ho capito che quella vuole sposarsi prima di schiattare, ma un po' di amor proprio, no?
        {charTag(FourthCharacter, "gossip")}:                           Però il Pino non ci vede una ceppa, e almeno non vede quant'è brutta la Perla.
        {charTag(FourthCharacter, "neutral")}:                          Però questo posto mi ricorda qualcosa.
        {charTag(FourthCharacter, "frustrated")}:                       È come quando hai una parola sulla punta della lingua, che fastidio!
        {charTag(FourthCharacter, "neutral")}:                          Vabbè.
                                                                        Se lo vede Massimiliano, dieci minuti dieci e ti fa una presentazione su come renderlo un "resort per nomadi digitali" e ti rincoglionisce a suon di "investimenti", "futuro, "produttività".
        {charTag(FourthCharacter, "frustrated")}:                       Ah no, ora è nel periodo AI.
        {charTag(FourthCharacter, "verbose")}:                          Raserebbe tutto al suolo per farci un capannone per i suoi macchinini stupidi.
        {charTag(FourthCharacter, "neutral")}:                          Massimiliano è mio nipote.
        {charTag(FourthCharacter, "gossip")}:                           Ha fatto la Bocconi, fatti i conti da sol{player_pronoun has him:o|{player_pronoun has her:a|ə}}.
                                                                        D'altronde ogni famiglia ha il suo scemo, no?
        {charTag(FourthCharacter, "frustrated")}:                       O sei anche tu unə di quelli lì che glielo leccherebbe subito a Musk?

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
        {charTag(FourthCharacter, "verbose")}:                          Ai miei tempi...
        {charTag(FourthCharacter, "frustrated")}:                       Merda, sono diventata una di <i>quelle</i> vecchie.
        {charTag(FourthCharacter, "verbose")}:                          Però ho passato metà della mia vita a lottare con gli operai prima e con le altre trans dopo.
                                                                        C'ero quando i fasci mettevano le bombe e non stavano al Senato.
                                                                        E ora a me questa cosa che dei poveracci sbavano dietro a quattro ricchi di merda mi fa uscire pazza.
                                                                        Mi esce la maionese dalle tette, mannaggia.
        {charTag(FourthCharacter, "frustrated")}:                       Come per quella cocciuta di una cagnaccia.
        {charTag(FourthCharacter, "neutral")}:                          Me ne vado a cercarla.
        {charTag(FourthCharacter, "gossip")}:                           Buon qualsiasi cosa tu stia facendo qua.
        {charTag(FourthCharacter, "neutral")}:                          Ciao.

                -> fourth_char_closing_storylet ->
                -> options_fourth_character
   
    = two
    ~ temp charNameOne = translator(firstChar_ActualName)
    ~ temp charNameTwo = translator(secondChar_ActualName)
    ~ temp charNameThree = translator(thirdChar_ActualName)
    ~ temp charNameFour = translator(fourthChar_ActualName)
    ~ temp charNameFive = translator(fifthChar_ActualName)

        //Aggiungiamo a lista list_currentActors
            ~ list_currentActors += FourthCharacter
            
        //Check per bloccare il sigillo Altare
        ~ fourthChar_blocking_Altar_sigil()    
    

        {charTag(FourthCharacter, "neutral")}:      Frase

        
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
            -> options_fourth_character

    
