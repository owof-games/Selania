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

        {charTag(FourthCharacter, "melanchonic")}:                              <i>Il pasto è finito quando i piatti sono lavati.</i>
        {charTag(FourthCharacter, "neutral")}:                                  È una cosa che dico sempre alle gallinelle della baita.
                                                                                Ma mi ero dimenticata il resto.
        {charTag(FourthCharacter, "melanchonic")}:                              <i>Ogni ingrediente che metto viene dal cuore.</i>
        {charTag(FourthCharacter, "melanchonic")}:                              <i>Ogni critica deve essere un atto d'amore.</i>
                                                                                Leggere sul tuo grimorio quel pezzo della congrega sulla Olivia.
        {charTag(FourthCharacter, "neutral")}:                                  Sono felice che si ricordino ancora di lei.
        {charTag(FourthCharacter, "loving")}:                                   Era una donna magnifica.
                                                                                Una madre magnifica.
        {charTag(FourthCharacter, "neutral")}:                                  Non serve sfornarli i figli per fare la mamma.
                                                                                Non basta metterci il latticello per fare il papà.
                                                                                Mi è servito una vita per capirlo.
        {charTag(FourthCharacter, "gossip")}:                                   Però sono scoppiata a ridere leggendo la mail di Katia.
        {charTag(FourthCharacter, "neutral")}:                                  Gliel'ho comprato il suo libro sui funghi, sai?
        {charTag(FourthCharacter, "gossip")}:                                   Detto tra noi, alcune cose sono delle stronzate.
        {charTag(FourthCharacter, "verbose")}:                                  Come la parte sulle piante che hai sul grimorio: l'ha scritta lei, sai?
                                                                                Ma la Katia non ha mai capito che riuscire a far funzionare una cosa non significa averla capita.
                                                                                E le piante di questo posto a me sono sempre sembrate più testone di Ursula.
        {charTag(FourthCharacter, "gossip")}:                                   Dovresti chiederglielo alla Katia, se la becchi, quante volte siamo state male in quei due anni per colpa dei suoi "giuro che è buono"!
                                                                                Diglielo proprio così: "Quante volte le tue amiche son state male perché tu hai giurato che era buono quello che gli avevi preparato?".
        {charTag(FourthCharacter, "melanchonic")}:                              Forse doveva essere meno severa con Selanìa, perché alla fine tutte e due ragionavano allo stesso modo: loro avevano ragione, noi altre eravamo delle cretine.
        {charTag(FourthCharacter, "gossip")}:                                   Si parla tanto di galli nel pollaio, ma anche due gallinelle possono darsela di santa ragione se pensano di essere nel giusto.
        {charTag(FourthCharacter, "neutral")}:                                  Però la cosa della magia che Selanìa ha lanciato per i sigilli: non me la ricordavo così prudente.
        {charTag(FourthCharacter, "gossip")}:                                   Una parte di me, quella maliziosa, si chiede se era prudenza o gelosia per i suoi segreti, sai?
        {charTag(FourthCharacter, "neutral")}:                                  La Katia è diventata famosa, lo sai?
                                                                                La RAI le ha fatto anche un documentario.
                                                                                E va sempre in TV.
                                                                                Crede di cambiare le cose dall'interno, immagino.
        {charTag(FourthCharacter, "frustrated")}:                               Vigliacca.
        {charTag(FourthCharacter, "neutral")}:                                  Di Ylenia invece so poco: avevo comprato il suo ultimo romanzo qualche anno fa, ma non sono mai stata una paziente e ci sono cose troppo incasinate.
                                                                                Però mi ricordo il giorno in cui si è riletta e ha cambiato nome: galleggiava nell'aria da quanto era felice.
        {charTag(FourthCharacter, "melanchonic")}:                              E Olivia.
        {charTag(FourthCharacter, "neutral")}:                                  Quando sono andata via di qui per un po' siamo tornate a vivere assieme, ma questo posto ci aveva cambiate troppo.
                                                                                Però mi mandava lunghe lettere, lunghissime lettere.
        {charTag(FourthCharacter, "gossip")}:                                   Quanto scriveva quella diva, oh dio.
                                                                                Anche i diari: li trovavi ovunque.
        {charTag(FourthCharacter, "neutral")}:                                  E io non rispondevo spesso, alle lettere.
        {charTag(FourthCharacter, "melanchonic")}:                              Alla fine non rispondevo mai.
        {charTag(FourthCharacter, "neutral")}:                                  Mi sono detta per anni che dopo che è nato Fabio e Gloria se ne è andata non avevo tempo per nulla.
                                                                                O forse non volevo sapere nulla di lei, perché non volevo sapere nulla di me.
                                                                                Poi c'è stata la bomba, quella del due agosto.
                                                                                Ci ho messo un po' a capire che c'era anche lei lì, tra i morti.
        {charTag(FourthCharacter, "frustrated")}:                               Perché quegli infami hanno usato il suo vecchio nome.
                                                                                Aveva lottato una vita per quel nome, {player_name}, e gliel'hanno cancellato, così.
                                                                                Olivia de Jour, dovete urlarlo quel cazzo di nome!
                                                                                URLARLO!
                                                                                OLIVIA DE JOUR!
                                                                                ...
        {charTag(FourthCharacter, "melanchonic")}:                              Quanto sono stanca di questo passato, di questi ricordi.
                                                                                Cosa ce ne facciamo del passato, {player_name}?
        {charTag(FourthCharacter, "frustrated")}:                               Cosa diavolo ce ne facciamo?


            + \ {charTag(PG, "neutral")}:                                       Lo scriviamo e studiamo così da imparare.
                    -> glyph_choice_manager(false, airC)->
                        {charTag(FourthCharacter, "frustrated")}:               Imparare cosa, {player_name}?
                                                                                Questo mondo sta andando verso il suicidio col sorriso spalmato in faccia.
                        {charTag(FourthCharacter, "melanchonic")}:              Mentre noi ci sentiamo solo che più vecchie, inutili.
                        {charTag(FourthCharacter, "neutral")}:                  Ma boh.
                                                                                Magari qualcuno di più sveglio può impararsi qualcosa dalla mia storia?
                    
            + \ {charTag(PG, "neutral")}:                                       Ce lo godiamo, e lasciamo che siano lə più giovani a lottare, senza restare d'intralcio.
                    -> glyph_choice_manager(false, earthC)->
                        {charTag(FourthCharacter, "neutral")}:                  La stessa roba che mi dice la Perla.
                        {charTag(FourthCharacter, "gossip")}:                   E non è un complimento.
                        {charTag(FourthCharacter, "neutral")}:                  Forse ha senso: probabilemnte è da un po' che ho smesso di capire il mondo.
                                                                                Dovrei lasciare andare tutto, far sì che ci pensino le ragazzine di oggi a continuare il nostro lavoro.
                        {charTag(FourthCharacter, "loving")}:                   E prendermi qualche gatto.

            + \ {charTag(PG, "neutral")}:                                       Lo usiamo come un coltello per capire quali sono le cose importanti, e quali no.
                    -> glyph_choice_manager(false, fireC)->
                        {charTag(FourthCharacter, "frustrated")}:               <i>Importanti</i> per chi?
                        {charTag(FourthCharacter, "neutral")}:                  Perché un po' anche quello è il punto.
                                                                                Ma soprattutto: ho quasi settant'anni, non dovrei averlo imparato, un po', cos'è importante e cosa no?
                        {charTag(FourthCharacter, "frustrated")}:               Sennò cosa minchia ho vissuto a fare tutto 'sto bordello?

            + \ {charTag(PG, "neutral")}:                                       Ne condividiamo il peso con chi ci è vicino, così da poter andare avanti.
                    -> glyph_choice_manager(false, waterC)->
                        {charTag(FourthCharacter, "frustrated")}:               Ma le persone che ho vicino hanno altri pensieri e problemi, {player_name}.
                        {charTag(FourthCharacter, "melanchonic")}:              Se sono ancora vive.
                        {charTag(FourthCharacter, "gossip")}:                   O se non sono rincretinite dal cazzo, come La Perla.
                        {charTag(FourthCharacter, "frustrated")}:               O forse sono solo un'orgogliosa di merda, e non voglio chiedere aiuto.
                
            + \ {charTag(PG, "neutral")}:                                       Lo lasciamo dov'è, e continuiamo a chiedere di più anche per chi un passato ancora non ce l'ha.
                    -> glyph_choice_manager(false, aetherC)->
                        {charTag(FourthCharacter, "neutral")}:                  Bella e nobile come cosa.
                        {charTag(FourthCharacter, "frustrated")}:               Ma il passato è un peso per me, {player_name}.
                        {charTag(FourthCharacter, "melanchonic")}:              Un peso quando penso alle cose che non ho ottenuto.
                                                                                Un peso quando penso alle bellezze che ho perso.
                                                                                Un peso quando penso al tempo che non ho vissuto come me stessa.
                                                                                Come me lo lascio andare via 'sto peso?
        - 
        {charTag(FourthCharacter, "neutral")}:                                  Notavo che tutti i riti che Selanìa ha creato sono in qualche modo legati a noi, alle cose che abbiamo imparato in quei due anni.
        {charTag(FourthCharacter, "frustrated")}:                               All'epoca Selanìa era convinta di essere l'unica ad averci capito qualcosa, qualcosa di importante.
        {charTag(FourthCharacter, "loving")}:                                   Voglio credere che alla fine si è ricreduta.
        {charTag(FourthCharacter, "neutral")}:                                  O forse ha iniziato a sentire la nostra mancanza.
        {charTag(FourthCharacter, "loving")}:                                   Forse ci teneva davvero, ma non sapeva come dircelo.
        {charTag(FourthCharacter, "neutral")}:                                  Comunque è il caso di restituirtelo, va.
                                                                                //Sblocco del grimorio
                                                                                        ~ grimoire_isEnabled = true
        {charTag(FourthCharacter, "neutral")}:                                  Ci ho pianto sopra un po', ma non sembra essersi rovinato.
                                                                                TODO: qualche modifica alla carta?
                                                                                E sono felice che la congrega sia andata avanti, che esista ancora dopo tutti questi decenni.
        {charTag(FourthCharacter, "loving")}:                                   Forse faranno errori che noi non abbiamo ancora provato.        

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
        
        //Qualcosa di breve e buffo che parte da “ma tu non eri quella che mangiava tutti i libri di Y.?”, e Carla che risponde che così ha imparato tantissime cose, ed è così che è diventata funzionaria del ministero “e non ho ancora capito se sia una buona cosa. Avevo così tante cose nella testa che vengono da quei libri, dubbi e domande, ma questo lavoro le ha spente tutte” (quindi un poco di malinconia).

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