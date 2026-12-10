=== automatic_storylets ===
{debug: passo per automatic_storylets.}

{   
    //Prima faccio un check lato pausa dialogo, perché se c'è la pausa, non c'è nessuno storylet
    - png_commonPauseTalking == true:
        ->->
}


/*******************************************

            STORYLETS COLLETTIVI

*******************************************/

{   
    
    //Tra PNG e la strega
        - are_two_entities_together(Mentor, PG) && are_two_entities_together(TheWitch, PG) && (little_storylets.talkingWitch or little_storylets.voices) && grimoire_fifthChar hasnt grimMentorWitchOne:
            -> the_witch_and_the_mentor

        - are_two_entities_together (ThirdCharacter, PG) && are_two_entities_together(TheWitch, PG) && (grimoire_thirdChar hasnt grimWitchThirdChar or grimoire_witch has grimWitchThirdCharNo):
            -> the_witch_and_the_men

        //Parte con Nonna
            - are_two_entities_together(FourthCharacter, PG) && are_two_entities_together(TheWitch, PG) && grimoire_fourthChar has grimFourthCharOne && grimoire_fourthChar hasnt grimWitchMolotovOne:
                -> witch_and_fourth_one

            - are_two_entities_together(FourthCharacter, PG) && are_two_entities_together(TheWitch, PG) && grimoire_fourthChar has grimWitchMolotovOne && grimoire_fourthChar hasnt grimWitchMolotovTwo:
                -> witch_and_fourth_two

            - are_two_entities_together(FourthCharacter, PG) && are_two_entities_together(TheWitch, PG) && grimoire_fourthChar has grimWitchMolotovTwo && grimoire_fourthChar hasnt grimWitchMolotovThree:
                -> witch_and_fourth_three

            //Questo parte solo dopo la cucinata con Strega
            - are_two_entities_together(FourthCharacter, PG) && are_two_entities_together(TheWitch, PG) && grimoire_fourthChar has grimWitchMolotovThree && grimoire_witch has grimWitchCookingWithTheWitch && grimoire_fourthChar hasnt grimWitchMolotovFour:
                -> witch_and_fourth_four     

    
    //Tra PNG
        //Chiacchiere tra Riccio e Chitarra
        - are_two_entities_together(FirstCharacter, PG) && are_two_entities_together(SecondCharacter, PG) && grimoire_firstChar hasnt grimFirstSecondChar && secondChar_frogPresentationPause == false:
            -> first_second_chit_chat

        //Chiacchiere tra Riccio e PNG3
        - are_two_entities_together(ThirdCharacter, PG) && are_two_entities_together(SecondCharacter, PG) && grimoire_secondChar hasnt grimSecondThirdChar && grimoire_thirdChar has grimThirdCharOne&& secondChar_frogPresentationPause == false:
            -> third_second_chit_chat        

        //Chiacchiere tra Chitarra e PNG3
        - are_two_entities_together(ThirdCharacter, PG) && are_two_entities_together(FirstCharacter, PG) && grimoire_firstChar hasnt grimFirstThirdChar && grimoire_thirdChar has grimThirdCharTwo:
            -> third_first_chit_chat

        //Tra Nonna e Mostro    
            - are_two_entities_together(FourthCharacter, PG) && are_two_entities_together(FifthCharacter, PG) && grimoire_fourthChar hasnt grimMonsterMolotovOne:
            -> monster_and_molotov_one

            - are_two_entities_together(FourthCharacter, PG) && are_two_entities_together(FifthCharacter, PG) && grimoire_fourthChar has grimMonsterMolotovOne && grimoire_fourthChar hasnt grimMonsterMolotovTwo:
            -> monster_and_molotov_two

            - are_two_entities_together(FourthCharacter, PG) && are_two_entities_together(FifthCharacter, PG) && grimoire_fourthChar has grimMonsterMolotovTwo && grimoire_fourthChar hasnt grimMonsterMolotovThree:
            -> monster_and_molotov_three

            - are_two_entities_together(FourthCharacter, PG) && are_two_entities_together(FifthCharacter, PG) && grimoire_fourthChar has grimMonsterMolotovThree && grimoire_fourthChar hasnt grimMonsterMolotovFour:
            -> monster_and_molotov_four

            - are_two_entities_together(FourthCharacter, PG) && are_two_entities_together(FifthCharacter, PG) && grimoire_fourthChar has grimMonsterMolotovFour && grimoire_fourthChar hasnt grimMonsterMolotovFive:
            -> monster_and_molotov_five

            - are_two_entities_together(FourthCharacter, PG) && are_two_entities_together(FifthCharacter, PG) && grimoire_fourthChar has grimMonsterMolotovFive && grimoire_fourthChar hasnt grimMonsterMolotovSix:
            -> monster_and_molotov_six

    
    //Con PNG e Mentore
        //Mentore e Riccio parlano dopo il litigio. Parte fintanto che riccio non ha cucinato da solo.
        - are_two_entities_together(Mentor, PG) && are_two_entities_together(SecondCharacter, PG) && grimoire_fifthChar has grimMentorViolence && grimoire_fifthChar hasnt grimSecondCharMentorPeace: 
            -> about_violence_and_peace
        
        //Riccio ha cucinato, e vediamo la scena del dono
        - are_two_entities_together(SecondCharacter, PG) && are_two_entities_together(Mentor, PG) && kitchen_secondCharHasCooked == true && grimoire_fifthChar has grimSecondCharMentorPeace && grimoire_secondChar hasnt grimSecondCharKitchenAlone:
            -> food_gift_second_char        
        
        //Chiacchiere tra Chitarra e Mentore
        //Su di loro
        - are_two_entities_together(FirstCharacter, PG) && are_two_entities_together(Mentor, PG) && grimoire_firstChar has grimFirstCharThree && grimoire_firstChar hasnt grimFirstCharMentor:
            -> first_mentor_chit_chat
        
        //In merito a Boccale
        - are_two_entities_together(FirstCharacter, PG) && are_two_entities_together(Mentor, PG) && not are_two_entities_together(ThirdCharacter, PG) && grimoire_thirdChar has grimThirdCharThree && grimoire_firstChar hasnt grimFirstCharMentorAboutThirdChar:
            -> first_mentor_about_third_char
        
        //Chiacchiere tra Franco e Mentore
        - are_two_entities_together(Mentor, PG) && grimoire_fifthChar has grimMentorIntro && are_two_entities_together (Franco, PG) && grimoire_fifthChar hasnt grimMentorFranco && frog_commonStoryletsPause == 0:
            -> frog_and_mentor_chit_chat
        
        //Chiacchiera tra PNG3 e Mentore
        - are_two_entities_together(ThirdCharacter, PG) && are_two_entities_together(Mentor, PG) && grimoire_thirdChar has grimThirdCharTwo && grimoire_thirdChar hasnt grimThirdCharMentor:
            -> third_mentor_chit_chat

    //Con PNG e Franco
        //Chiacchiera tra Chitarra e Franco                
        - are_two_entities_together(FirstCharacter, PG) && are_two_entities_together(Franco, PG) && grimoire_firstChar hasnt grimFirstCharFranco && frog_commonStoryletsPause == 0:
            -> frog_and_first_char_chit_chat

        //Chiacchiera tra Riccio e Franco
        - are_two_entities_together(SecondCharacter, PG) && are_two_entities_together(Franco, PG) && grimoire_secondChar hasnt grimSecondCharFranco && frog_commonStoryletsPause == 0:
            -> frog_and_second_char_chit_chat

        //Chiacchiera tra Boccale e Franco
        - are_two_entities_together(ThirdCharacter, PG) && are_two_entities_together(Franco, PG) && grimoire_thirdChar hasnt grimThirdCharFranco && frog_commonStoryletsPause == 0:
            -> frog_and_third_char_chit_chat

        //Chiacchiera tra Nonna e Franco
        - are_two_entities_together(FourthCharacter, PG) && are_two_entities_together(Franco, PG) && grimoire_fourthChar hasnt grimThirdCharFranco && grimoire_fourthChar has grimFourthCharTwo && frog_commonStoryletsPause == 0:
            -> frog_and_fourth_char_chit_chat

        //Chiacchiera tra Mostro e Franco
        - are_two_entities_together(FifthCharacter, PG) && are_two_entities_together(Franco, PG) && grimoire_fifthChar hasnt grimFifthCharFranco && frog_commonStoryletsPause == 0:
            -> frog_and_fifth_char_chit_chat
    
    //Altre
        //Scambio tra Riccio e Carla
        - are_two_entities_together(SecondCharacter, PG) && are_two_entities_together(Carla, PG) && grimoire_secondChar hasnt grimSecondCharCarla && secondChar_frogPresentationPause == false:
            -> carla_and_second_char_chit_chat
        
        //Primo commento di Franco quando entriamo nel nest con lui
        - are_two_entities_together(Franco, PG) && entity_location(PG) == Nest && nest_francoChosenSigil == () && not franco_assign_special_mission_one_contents:
            -> franco_assign_special_mission_one_contents
        
        //Missione speciale Franco chiusa
        - are_two_entities_together(Franco, PG) && entity_location(PG) == Nest && nest_francoChosenSigil != () && franco_assign_special_mission_one_contents:
            -> special_mission_one_closed

        //Scambio tra Nonna e Carla
        - are_two_entities_together(FourthCharacter, PG) && are_two_entities_together(Carla, PG) && grimoire_fourthChar hasnt grimFourthCharCarla && grimoire_fourthChar has grimFourthCharTwo:
            -> fourth_Carla  

        //Fine demo
        - not ending_demo && LIST_COUNT(story_endedStories) == 2 && grimoire_thirdChar has grimThirdCharLetterEight:
                -> ending_demo    
}  

                /*******************************************

                            STORYLETS SOLITARI
                            AUTOMATICI

                *******************************************/
 //First Character
    {   
        //Cucina
            //Chitarra ha cucinato, e vediamo la scena del dono (a sé stessa)
            - are_two_entities_together(FirstCharacter, PG) && kitchen_firstCharHasCooked == true && kitchen_firstCharIsCooking == false && grimoire_firstChar hasnt grimFirstCharKitchenAlone:
                -> food_gift_first_char

        //Racconto di Aza letto
            - are_two_entities_together(FirstCharacter, PG) && library_readStories has Aza && grimoire_firstChar hasnt grimFirstCharNovel:
                -> a_story_of_revenge
        
        //Commento sul cane    
            - are_two_entities_together(FirstCharacter, PG) && (grimoire_secondChar has grimSecondCharLetterOne or grimoire_thirdChar has grimThirdCharLetterOne) && grimoire_firstChar hasnt grimFirstCharDog:
                -> dog_first_char 

        //Commento su fuga Boccale
            -  are_two_entities_together(FirstCharacter, PG) && thirdChar_storyStatus == story_storyRemote && grimoire_firstChar hasnt grimFirstCharThirdCharDepartureComment:    
                -> first_char_third_char_departure_comment

        //Commento su partenza Riccio
            -  are_two_entities_together(FirstCharacter, PG) && secondChar_storyStatus == story_storyPostal && grimoire_firstChar hasnt grimFirstCharSecondCharDepartureComment:    
                -> first_char_second_char_departure_comment        
    }

//Second Character
    {
        //Lettura Riccio
            - are_two_entities_together(SecondCharacter, PG) && library_readStories has Lamia && grimoire_secondChar hasnt grimSecondCharNovel:
                -> a_story_of_rebellion
                    
        //Commento sul cane    
            - are_two_entities_together(SecondCharacter, PG) && (grimoire_firstChar has grimFirstCharLetterOne or grimoire_thirdChar has grimThirdCharLetterOne) && grimoire_secondChar hasnt grimSecondCharDog:
                -> dog_second_char

        //Commento su fuga Boccale
            -  are_two_entities_together(SecondCharacter, PG) && thirdChar_storyStatus == story_storyRemote && grimoire_secondChar hasnt grimSecondCharThirdCharDepartureComment:    
                -> second_char_third_char_departure_comment

        //Commento su partenza Chitarra
            -  are_two_entities_together(SecondCharacter, PG) && firstChar_storyStatus == story_storyPostal && grimoire_secondChar hasnt grimSecondCharFirstCharDepartureComment:    
                -> second_char_first_char_departure_comment              

    }

//Third Character
    {
        //Commento post incontro con la strega
        - grimoire_thirdChar has grimWitchThirdChar && grimoire_thirdChar hasnt grimWitchThirdCharFollowUp:
                -> third_witch_follow_up
        
        //Boccale ha cucinato, e vediamo la scena del dono
            - are_two_entities_together(ThirdCharacter, PG)  && kitchen_thirdCharHasCooked == true  && kitchen_thirdCharIsCooking == false && grimoire_thirdChar hasnt grimThirdCharKitchenAlone:
                -> food_gift_third_char        

        //Lettura Boccale
            - are_two_entities_together(ThirdCharacter, PG) && library_readStories has Maura && grimoire_thirdChar hasnt grimThirdCharNovel:
                -> third_read_story_library
                    
        //Commento sul cane    
            - are_two_entities_together(ThirdCharacter, PG) && (grimoire_firstChar has grimFirstCharLetterOne or grimoire_secondChar has grimSecondCharLetterOne) && grimoire_thirdChar hasnt grimThirdCharDog:
                -> dog_third_char        

        //Commento su partenza Riccio
            -  are_two_entities_together(ThirdCharacter, PG) && secondChar_storyStatus == story_storyPostal && grimoire_thirdChar hasnt grimThirdCharSecondCharDepartureComment:    
                -> third_char_second_char_departure_comment              

        //Commento su partenza Chitarra
            -  are_two_entities_together(ThirdCharacter, PG) && firstChar_storyStatus == story_storyPostal && grimoire_thirdChar hasnt grimThirdCharFirstCharDepartureComment:    
                -> third_char_first_char_departure_comment             
    } 


//Fourth Character
    {
        //Lettura Nonna
            - are_two_entities_together(FourthCharacter, PG) && library_readStories has CeciliaFormicola && grimoire_fourthChar hasnt grimFourthCharNovel:
                -> fourth_read_story_library

        //Nonna ha cucinato, e vediamo la scena del dono
            - are_two_entities_together(FourthCharacter, PG)  && kitchen_fourthCharHasCooked == true && kitchen_fourthCharIsCooking == false && grimoire_fourthChar hasnt grimFourthCharKitchenAlone:
                -> food_gift_fourth_char           

        //(Primo?) sul cane    
            - are_two_entities_together(FourthCharacter, PG) && grimoire_thirdChar has grimThirdCharLetterOne && grimoire_fourthChar hasnt grimFourthCharDog:
                -> dog_fourth_char
        
        //Restituzione grimorio
            - are_two_entities_together(FourthCharacter, PG) && witch_and_fourth_one.yes && grimoire_isEnabled == false && fourthIsReadingGrimoire == 0:
                -> fourth_about_the_Coven

        //Commento su sigillo che ha bloccato
            - are_two_entities_together(FourthCharacter, PG) && fourthCharBlockedSigil == true && grimoire hasnt grimFourthASigil:
                -> fourth_a_sigil

    }


//Fifth Character
//Come Mentore
    {
        //Meltdown
        - are_two_entities_together(Mentor, PG) && fifth_char_meltdown_countdown <= 0 and grimoire_fifthChar hasnt grimMentorMeltdown:
            -> mentor_meltdown

    }

//Come Mostro
//Gestione uovo dopo il meltdown
    {
    - are_two_entities_together(FifthCharacterEggZero, PG) or are_two_entities_together(FifthCharacterEggOne, PG) or are_two_entities_together(FifthCharacterEggTwo, PG) or are_two_entities_together(FifthCharacterEggThree, PG) && grimoire_fifthChar has grimMentorMeltdown:
            -> fifth_char_egg_management
    }

    //Mostro è in recovery ed entriamo in serra
    {    - are_two_entities_together(FifthCharacter, PG) && entity_location(PG) == Greenhouse && fifthChar_recovery > 0:
            -> fifth_char_first_steps
    }

    {
        //Mostro ha cucinato, e vediamo la scena del dono
            - are_two_entities_together(FifthCharacter, PG) && kitchen_fifthCharHasCooked == true  && kitchen_fifthCharIsCooking == false && grimoire_fifthChar hasnt grimFifthCharKitchenAlone:
                -> food_gift_fifth_char   
    }


//Witch
    {
        //Apertura di tutti i sigilli
        - LIST_COUNT(story_endedStories) > 2 && grimoire_witch hasnt grimWitchAllSigilsOpened && grimoire_thirdChar has grimThirdCharLetterSeven: 
            -> witch_allSigils_opening

        //Commento sulle appendici
        - grimoire_appendices != () && grimoire_appendices hasnt grimWitchAboutAppendices && player_nameChosen == true:
            -> witch_about_appendices

        //Abilitazione/disabilitazione notifiche
        - notification_notificationCounter >= notification_notificationCounterChoiceProposal && grimoire_witch hasnt grimWitchNotificationChoice && frog_nameDiscovered == true:
            -> witch_notification_choice

        //Invito a trovarsi in cucina
        - grimoire_witch has grimWitchMolotovFour && grimoire_witch hasnt grimWitchMeetMeAthTheKitchen:
            -> witch_meet_me_at_the_kitchen
    }



//Infine:
//Check frase ansiosa di Mentore
    -> talk_to_me

->->