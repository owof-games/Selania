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
        {charTag(FourthCharacter, "melanchonic")}:                      Ma come diavolo l'ha tirata su il Fabio quella lì, pace all'anima sua.
            
            + \ {charTag(PG, "neutral")}:                               Quindi abita qui vicino?
                    -> glyph_choice_manager(false, airC)->
                        {charTag(FourthCharacter, "frustrated")}:       <i>Vicino</i> per modo di dire.
                        {charTag(FourthCharacter, "neutral")}:          Sto in una cascina su una delle colline che circondano questo buco.
                                                                        Vediamo la stazione da lì.
                        {charTag(FourthCharacter, "gossip")}:           Mi ha sorpresa rivederla operativa dopo tutti questi anni.
                        {charTag(FourthCharacter, "frustrated")}:       Se passava dalla cascina mi sarei evitata la faticaccia.                                                
                
            + (posta) \ {charTag(PG, "neutral")}:                       Abbiamo una cagnolina che porta la posta da queste parti, forse è lei?
                    -> glyph_choice_manager(false, earthC)->
                        {charTag(FourthCharacter, "frustrated")}:       Potevi dirmelo subito, no?
                        {charTag(FourthCharacter, "neutral")}:          No, scusa, tu non c'entri nulla.
                                                                        Ma detto tra me e te, io non la volevo prendere.
                        {charTag(FourthCharacter, "frustrated")}:       Ma che facevo, la lasciavo al canile, quella zuccona?

                    
            + \ {charTag(PG, "neutral")}:                               Mi piace chi disobbidisce.
                    -> glyph_choice_manager(false, fireC)->
                        {charTag(FourthCharacter, "frustrated")}:       Anche a me, se fatto col cervello.
                                                                        Il problema è che questa un cervello non ce l'ha.
                        {charTag(FourthCharacter, "neutral")}:          Mese scorso è sparita nel bosco per mezza giornata, e quando è tornata la stava inseguendo un cinghiale.
                                                                        Abbiamo fatto appena in tempo a chiuderci in casa, con la Perla che urlava come se l'avessero sgozzata.
                        {charTag(FourthCharacter, "gossip")}:           Sono rimasti si segni delle zanne nella porta.                                              

                
            + \ {charTag(PG, "neutral")}:                               Vista la grande camminata, vuole riposarsi?
                    -> glyph_choice_manager(false, waterC)->
                        {charTag(FourthCharacter, "gossip")}:           La Perla dice sempre che il giorno in cui mi fermo, muoio.
                                                                        Come gli squali.
                        {charTag(FourthCharacter, "loving")}:           Ma sei molto gentile.                                                                             

                    
            + \ {charTag(PG, "neutral")}:                               Forse la cagnolina sente la mancanza di questo Fabio?
                    -> glyph_choice_manager(false, aetherC)->
                        {charTag(FourthCharacter, "frustrated")}:       Se non la trovo presto la aiuto a raggiungerlo, maledetta.
                        {charTag(FourthCharacter, "neutral")}:          Però sì, sente la sua mancanza, e molto.
                                                                        Dorme solo se ha la sua maglietta vicino.
                        {charTag(FourthCharacter, "loving")}:           A quanto pare non ama solo la pizza la bestiaccia.                                               
                
        -
        {charTag(FourthCharacter, "frustrated")}:                       Vabbè, prima o poi tornerà quella cagnaccia.
        {charTag(FourthCharacter, "neutral")}:                          Comunque mi chiamano {charNameFour}.
                                                                        Da così tanto che non mi ricordo più manco il mio nome.
        {charTag(FourthCharacter, "melanchonic")}:                      Anche se, detto tra noi, dovrebbero chiamarmi Vecchia Carretta.
        {charTag(FourthCharacter, "gossip")}:                           Ma non Vecchia Baldracca, che quella è la Perla.
        {charTag(FourthCharacter, "neutral")}:                          E tu chi sei?
                -> name_choice.top2 ->
                -> gender ->
        {charTag(FourthCharacter, "neutral")}:                          Vedrò di ricordarmelo, ma se ti chiamo "ehi tu", non prenderla sul personale, è che ho una memoria del cavolo.        
        {charTag(FourthCharacter, "frustrated")}:                       URSULA!!!!!
        {charTag(FourthCharacter, "neutral")}:                          Dove si sarà cacciata quella cretina pelosa?
        {charTag(FourthCharacter, "frustrated")}:                       Se non torno presto alla baita solo la Dea sa che macelli mi ritrovo.
        {charTag(FourthCharacter, "verbose")}:                          Una lascia la Perla da sola a casa per mezz'ora e o brucia qualcosa o ci porta un maschio.
                                                                        Così finisce per litigare con le altre gallinelle.
                                                                        E tocca a me sistemare i casini.
        {charTag(FourthCharacter, "gossip")}:                           Anche se ultimamente ci porta in casa di quei cessi che non hai idea.
                                                                        Il Pino manco i denti c'aveva tra un po'.
        {charTag(FourthCharacter, "neutral")}:                          E ho capito che quella vuole sposarsi prima di schiattare, ma un po' di amor proprio, no?
        {charTag(FourthCharacter, "gossip")}:                           Però il Pino non ci vede una ceppa, e almeno non vede quant'è brutta la Perla.
        {charTag(FourthCharacter, "neutral")}:                          Però questo posto mi ricorda qualcosa.
        {charTag(FourthCharacter, "frustrated")}:                       È come quando hai una parola sulla punta della lingua, che fastidio!
        {charTag(FourthCharacter, "neutral")}:                          Vabbè.
                                                                        Se lo vede il Massimiliano, dieci minuti dieci e ti fa una presentazione su come renderlo un "resort per nomadi digitali" e ti rincoglionisce a suon di "investimenti", "futuro, "produttività".
        {charTag(FourthCharacter, "frustrated")}:                       Ah no, ora è nel periodo AI.
        {charTag(FourthCharacter, "verbose")}:                          Raserebbe tutto al suolo per farci un capannone per i suoi macchinini stupidi.
        {charTag(FourthCharacter, "neutral")}:                          Massimiliano è mio nipote.
        {charTag(FourthCharacter, "gossip")}:                           Ha fatto la Bocconi, fatti i conti da sol{player_pronoun has him:o|{player_pronoun has her:a|ə}}.
                                                                        D'altronde ogni famiglia ha il suo scemo, no?
        {charTag(FourthCharacter, "frustrated")}:                       O sei anche tu unə di quelli lì che glielo leccherebbe subito a Musk?

            + \ {charTag(PG, "neutral")}:                               Ma in quante siete alla baita?
                    -> glyph_choice_manager(false, airC)->
                        {charTag(FourthCharacter, "neutral")}:          Ora in sei, ma dipende molto da quante gallinelle ci mandan su dall'associazione.
                                                                        Ma queste sono giovani, non hanno tutta 'sta voglia di restare sui monti con due vecchie trans per più di qualche settimana.
                        {charTag(FourthCharacter, "gossip")}:           Manco io ci vorrei stare con me.
                        {charTag(FourthCharacter, "neutral")}:          Giusto una, la Giusy, si ostina a tornare.
                                                                        E a spiegare alla Perla come truccarsi decentemente.
                        {charTag(FourthCharacter, "loving")}:           Ma una vecchia cagna non può imparare nuovi trucchi, no?

            + \ {charTag(PG, "neutral")}:                               Leccarglielo no, ma ha indubbiamente un buon fiuto per gli investimenti.
                    -> glyph_choice_manager(false, earthC)->
                {charTag(FourthCharacter, "frustrated")}:               Nonna stai calma, stai calma.
                                                                        Calma sto cazzo.
                                                                        TODO: aggiungere cose

    
            + \ {charTag(PG, "neutral")}:                               Una sola parola: Eat The Rich!
                    -> glyph_choice_manager(false, fireC)->
                        {charTag(FourthCharacter, "neutral")}:          Sono tre parole.
                        {charTag(FourthCharacter, "frustrated")}:       E non digerisco più manco le uova, figurarsi i ricchi.
                        {charTag(FourthCharacter, "loving")}:           Ma apprezzo lo spirito.
                        {charTag(FourthCharacter, "neutral")}:          Anche se sono più all'antica.
                        {charTag(FourthCharacter, "loving")}:           Da ghigliottina.
                    
            + \ {charTag(PG, "neutral")}:                               La Perla è la tua migliore amica?
                    -> glyph_choice_manager(false, waterC)->
                        {charTag(FourthCharacter, "gossip")}:           La Perla è la mia sciagura!
                        {charTag(FourthCharacter, "neutral")}:          Ci siamo conosciute che batteva ancora, e invece di attaccarmi le piattole mi ha tirato dei pipponi per ore sui tipi con cui usciva.
                                                                        E dopo vent'anni non è cambiato nulla.
                        {charTag(FourthCharacter, "frustrated")}:       Se una nasce oca rimane oca.
                        {charTag(FourthCharacter, "loving")}:           Ma le voglio bene.
                        {charTag(FourthCharacter, "gossip")}:           Solo, non dirglielo o si fa tutta smielosa.
                    
            + \ {charTag(PG, "neutral")}:                               Sospetto che questo posto saprebbe difendersi da Massimiliano.
                    -> glyph_choice_manager(false, aetherC)->
                        {charTag(FourthCharacter, "frustrated")}:       Come?
                                                                        Con gli scoiattoli che gli lanciano le ghiande?
                                                                        Gli alberi che gli fanno lo sgambetto?
                        {charTag(FourthCharacter, "neutral")}:          O dio, quello è così fisso sul suo computer che effettivamente potrebbe cascare e sbattare la testa anche stando fermo.
                                                                        Magari si ripiglia.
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
    

        {charTag(FourthCharacter, "gossip")}:                           E io che pensavo che non mi stupivo più di niente.
        {charTag(FourthCharacter, "verbose")}:                          Vieni qui {player_name}, e fai raccontare a questa vecchiaccia una storiella.
        {charTag(FourthCharacter, "neutral")}:                          Una volta non mi chiamavano {charNameFour}, ma Giovane Molotov.
                                                                        Perché sono sempre stata una che si accende subito, ma non sono sempre stata una vecchiaccia come ora.
        {charTag(FourthCharacter, "gossip")}:                           E all'epoca andavo ancora in giro come un ragazzo.
        {charTag(FourthCharacter, "neutral")}:                          Tre cose non sono mai cambiate però: menare i fasci, fumarmi i miei due pacchetti al giorno, e la passione per la magia.
                                                                        E così sono finita a sedici anni in una congrega di streghe.
        {charTag(FourthCharacter, "frustrated")}:                       Posso assicurarti {player_name} che in poche erano contente di avere un ragazzo tra loro.
        {charTag(FourthCharacter, "neutral")}:                          Ma la Olivia.
                                                                        Anzi: Olivia De Jour.
        {charTag(FourthCharacter, "gossip")}:                           Ci teneva a quel <i>De Jour</i> la smorfiosa, perché finalmente poteva essere donna anche di giorno, e non solo quando esercitava l'onesta professione.
        {charTag(FourthCharacter, "neutral")}:                          Ecco, la Olivia si è battuta a lungo per avermi nel gruppo.
        {charTag(FourthCharacter, "gossip")}:                           C'aveva visto lungo la vecchia travestita, pace all'anima sua.
        {charTag(FourthCharacter, "neutral")}:                          Ed era il '71, no, il '72, perché c'ero per la ribellione di Bologna e le grandi occupazioni.
        {charTag(FourthCharacter, "gossip")}:                           Che giorni quelli!
        {charTag(FourthCharacter, "frustrated")}:                       Ma il '72 siamo tutte demoralizzate fino a quando <i>quella là</i> non prende me, la Olivia, la Katia, che mi odiava, e quella sciroccata della Wilma e ci dice che forse c'è un posto.
                                                                        Un posto dove c'è tutto il potere che ci serve per sbarazzarci dei fasci.
        {charTag(FourthCharacter, "verbose")}:                          E tu che hai quindici anni e già le balle piene delle squadrette amiche di Confindustria, cosa fai tu davanti a una proposta del genere?
        
            + \ {charTag(PG, "neutral")}:                               Studio tutto quello che trovo sul tema.
                    -> glyph_choice_manager(false, airC)->
                    {charTag(FourthCharacter, "verbose")}:              Avresti fatto felice <i>quella là</i>.
                    {charTag(FourthCharacter, "neutral")}:              A lei piaceva studiare qualsiasi cosa.
                                                                        Piante, sassi, temi natale, onde del mare, i peli del culo del Che.
                    {charTag(FourthCharacter, "frustrated")}:           Studiava anche le persone.

            + \ {charTag(PG, "neutral")}:                               Mi prendo del tempo per non fare una scelta di pancia.
                    -> glyph_choice_manager(false, earthC)->
                    {charTag(FourthCharacter, "verbose")}:              A quindici anni?
                    {charTag(FourthCharacter, "gossip")}:               A quell'età io avevo solo voglia di far casino e scoprire il sesso.
                    {charTag(FourthCharacter, "neutral")}:              Ero <i>soltanto</i> pancia.
                                                                        Forse sei più responsabile di me.          
                    
            + \ {charTag(PG, "neutral")}:                               Preparo subito lo zaino per partire.
                    -> glyph_choice_manager(false, fireC)->
                    {charTag(FourthCharacter, "neutral")}:              ESATTO.
                                                                        Tra l'altro iniziava tutto a starmi troppo stretto.
                                                                        E avevo voglia di qualcosa di nuovo.
                                                                        Probabilmente avrei detto di "sì" anche se mi avessero proposto di vestirmi da vecchina e portare mele avvelenate a quelli di Avanguardia Nazionale o di Ordine Nuovo.

            + \ {charTag(PG, "neutral")}:                               Mi affido all'opinione di Olivia.
                    -> glyph_choice_manager(false, waterC)->
                    {charTag(FourthCharacter, "verbose")}:              Olivia all'epoca voleva solo andarsene dalla città.
                    {charTag(FourthCharacter, "melanchonic")}:          Ma non lo sapeva nemmeno lei, mi sa.
                                                                        Era stanca di lottare per ogni cosa.
                    {charTag(FourthCharacter, "neutral")}:              Forse voleva solo una bella casetta, un marito o delle amiche a cui cucinare.
                                                                        Leggersi i suoi Liala.
                                                                        Fare qualche piccolo incantesimo per le vicine, robe per i dolori o contro i mariti violenti.
                                                                        Quando le è stata fatta la proposta di andarcene per un po' dalla città, ha detto subito di <i>sì</i> senza nemmeno pensarci.

            + \ {charTag(PG, "neutral")}:                               Mi chiedo quale sarà il prezzo di quel potere.
                -> glyph_choice_manager(false, aetherC)->
                    {charTag(FourthCharacter, "melanchonic")}:          Ecco, questa sarebbe stata una buona domanda.
                    {charTag(FourthCharacter, "neutral")}:              Domanda che a lungo non si è fatta il quindicenne, ma a onor del vero manco le più vecchie del gruppo.
                    {charTag(FourthCharacter, "verbose")}:              Ma sai una cosa?
                                                                        A volte è bene non farsi troppe domande.
                                                                        O non si combina più nulla.

            -
        {charTag(FourthCharacter, "neutral")}:                          Devi capire comunque che non ne potevamo più.
                                                                        Soprattutto noi giovanissimi avevamo visto la possibilità di un futuro diverso con le lotte del decennio precedente, e già stavano cercando di portarci via tutto.
        {charTag(FourthCharacter, "frustrated")}:                       E non potevamo permetterlo.
        {charTag(FourthCharacter, "melanchonic")}:                      Ma detto tra noi non ero così convinto di andare a caccia di Narnia.
        {charTag(FourthCharacter, "frustrated")}:                       Soprattutto guidate da <i>quella là</i>.
        {charTag(FourthCharacter, "neutral")}:                          No, qui sto dicendo una minchiata: all'epoca avevo una cotta enorme per <i>quella là</i>.
        {charTag(FourthCharacter, "frustrated")}:                       Che è la cosa che m'ha cacciato più nei casini, maledetto sia il cazzo.
        {charTag(FourthCharacter, "melanchonic")}:                      Però per lo più volevo restare con la Olivia De Jour: dopo che mi è morta nonna Lucina, Olivia è stata una seconda madre per me, migliore di quella stronza da cui ero scappato.
        {charTag(FourthCharacter, "neutral")}:                          Ci siamo conosciute mentre lavoravo in una conceria vicino a San Miniato, e mi ha praticamente adottata.
                                                                        Per questo l'ho seguita prima a Bologna, dove ha cercato di rimandarmi a scuola, e poi in quella missione magica.
        {charTag(FourthCharacter, "frustrated")}:                       E mi sto già perdendo, mannaggia alla mia testaccia.
        {charTag(FourthCharacter, "melanchonic")}:                      Invecchiare è una cosa complicata, {player_name}!
        {charTag(FourthCharacter, "neutral")}:                          E tu ti starai dicendo: perché 'sta vecchia rincoglionita mi sta a parlare di concerie e trans e magia?
        {charTag(FourthCharacter, "frustrated")}:                       Perché a questa vecchia non piacciono le cose che non cambiano.
        {charTag(FourthCharacter, "neutral")}:                          C'è proprio qualcosa di sbagliato quando una cosa non cambia, è innaturale.
                                                                        La De Jour diceva che solo le cose morte non cambiano. 
        {charTag(FourthCharacter, "frustrated")}:                       Non cambia questo Paese di merda, perché sono passati cinquant'anni e stiamo ancora a lottare per le stesse cose.
                                                                        Ed è faticoso.
        {charTag(FourthCharacter, "neutral")}:                          E non è cambiato per niente questo posto.
        {charTag(FourthCharacter, "gossip")}:                           La stessa serra in cui passava le ore la Katia.
        {charTag(FourthCharacter, "verbose")}:                          Gli stessi libri in cui si perdeva la Wilma.
        {charTag(FourthCharacter, "melanchonic")}:                      La cucina della Olivia.
        {charTag(FourthCharacter, "neutral")}:                          Ci sono piccoli dettagli in giro che sono diversi, non sono se sono cose che hai fatto te.
                                                                        Ma per il resto è tutto uguale.
                                                                        Tutto fermo.
                                                                        Tutto immutato.
                                                                        Da cinquant'anni.
                                                                        Persino Franco non è invecchiato.
        {charTag(FourthCharacter, "frustrated")}:                       E sono sicura che c'è lo zampino di <i>quella là</i>.
                                                                        E la devo trovare.
        {charTag(FourthCharacter, "melanchonic")}:                      Selanìa.

            -> fourth_char_closing_storylet ->
            -> options_fourth_character

    
