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
        {charTag(FourthCharacter, "neutral")}:                          Comunque mi chiamano {charNameFour}.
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
    

        {charTag(FourthCharacter, "neutral")}:                          E io che credevo che niente mi avrebbe più sorpreso.
                                                                        Vieni qui {player_name}, e fai raccontare a questa vecchiaccia una storia.
                                                                        C'è stato un momento in cui non mi chiamavano {charNameFour}, ma Giovane Molotov.
                                                                        Perché son sempre stata una che si accende subito, ma non sono sempre stata vecchia.
                                                                        E all'epoca ero ancora convinta di essere un ragazzo.
                                                                        Ho sempre avuto il pallino per alcune cose: menare i fasci, far incazzare i più grandi, e la magia.
                                                                        E così sono finita a sedici anni in una congrega di streghe.
                                                                        Non erano tutte contente di avere un ragazzo tra loro ma Olivia.
                                                                        Anzi: Olivia De Jour.
                                                                        Ci teneva a quel <i>De Jour</i>, non perché fosse vanitosa, cosa che era, ma perché finalmente poteva essere donna anche di giorno, e non solo quando esercitava l'onesta professione.
                                                                        Ecco, Olivia si è battuta a lungo per avermi nel gruppo.
                                                                        C'aveva visto giusto la vecchia travestita, pace all'anima sua.
                                                                        Ed era il '71, no, il '72, perché c'ero per la ribellione di Bologna e le grandi occupazioni.
                                                                        Il '72 siamo tutte demoralizzate fino a quando <i>quella là</i> non prende me, Olivia, la Katia, che mi odiava, e quella sciroccata della Wilma e ci dice che forse c'è un posto.
                                                                        Un posto dove c'è tutto il potere che ci serve per sbarazzarci dei fasci.
                                                                        E tu che hai quindici anni e già le balle piene delle squadrette pagate da Confindustria, cosa avresti fatto tu {player_name} davanti a una proposta del genere?
        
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
                                                                        Detto tra noi non ero così convinto all'epoca di andare a caccia di Narnia, soprattutto guidate da <i>quella là</i>.
                                                                        No, qui sto mentendo: all'epoca avevo una cotta enorme per <i>quella là</i>.
                                                                        Che è la cosa che m'ha cacciato più nei casini, managgia al pipo.
                                                                        Però per lo più volevo restare con Olivia: dopo che mi è morta la nonna è stata una seconda madre per me, migliore di quella stronza da cui ero scappato.
                                                                        Ci siamo conosciute mentre lavoravo in una conceria verso San Miniato, e mi ha praticamente adottata.
                                                                        Per questo l'ho seguita prima a Bologna, dove ha cercato di rimandarmi a scuola, e poi in quella missione magica.
                                                                        E mi sto già perdendo, mannaggia alla mia testaccia.
                                                                        Invecchiare è una cosa complicata, {player_name}!
                                                                        E tu ti starai dicendo: perché 'sta vecchia rincoglionita mi sta a parlare di concerie e trans e magia?
                                                                        Perché a questa vecchia non piacciono le cose che non cambiano.
                                                                        C'è proprio qualcosa di sbagliato quando una cosa non cambia, è innaturale.
                                                                        Non cambia questo Paese di merda, perché sono passati cinquant'anni e stiamo ancora a lottare per le stesse cose, e sono stanca.
                                                                        E non è cambiato per niente questo posto.
                                                                        La stessa serra in cui passava le ore Katia.
                                                                        Gli stessi libri in cui si perdeva Wilma.
                                                                        La cucina di Olivia.
                                                                        Ci sono piccoli dettagli in giro che sono diversi, non sono se sono cose che hai messo tu.
                                                                        Ma per il resto è tutto uguale.
                                                                        E sono sicura che c'è lo zampino di <i>quella là</i>.
                                                                        E la devo trovare.
                                                                        Selanìa.

            -> fourth_char_closing_storylet ->
            -> options_fourth_character

    
