                    /* ---------------------------------
                    
                       ELEMENTI DI GESTIONE DEL GIOCO
                    
                     ----------------------------------*/
    
    INCLUDE main.ink

//File con gli appunti di gestione del progetto, la formattazione etc.
    INCLUDE Notes\FileManagement.ink

//File dedicati alla gestione complessiva del progetto
    
    INCLUDE Code\ObjectAndCharList.ink
    INCLUDE Code\PGManagement.ink
    INCLUDE Code\ChangePlaces.ink
    INCLUDE Code\PlacesContentsAndFunctions.ink
    INCLUDE Code\BackgroundsAndSounds.ink
    INCLUDE Code\NestDialogue.ink
    INCLUDE Code\TextFunctions.ink
    INCLUDE Code\Notifications.ink
  
    INCLUDE GamerOReaderModeMaterial\Settings.ink
    INCLUDE GamerOReaderModeMaterial\Achievements.ink
    INCLUDE GamerOReaderModeMaterial\Carla\TutorialManagement.ink
    INCLUDE GamerOReaderModeMaterial\Carla\TutorialStorylets.ink
    INCLUDE GamerOReaderModeMaterial\Carla\Carla.ink
    INCLUDE GamerOReaderModeMaterial\VariablesAndFunctions.ink

//Debug
    INCLUDE Debug\Debug.ink
    INCLUDE Debug\DebugKnot.ink
    INCLUDE Debug\DebugFunctions.ink

    
//File dedicati alla gestione delle personagge
    INCLUDE CommonPNGElements\ScheduleFunctions.ink
    INCLUDE CommonPNGElements\InkManagement.ink
    INCLUDE CommonPNGElements\CommonStorylets.ink
    INCLUDE CommonPNGElements\OnMovementsEvents.ink
    INCLUDE CommonPNGElements\GiftsAndIngredientFunctions.ink
    INCLUDE CommonPNGElements\NamingFunctions.ink
    INCLUDE CommonPNGElements\SpeakerTagManagers.ink
    INCLUDE CommonPNGElements\Functions.ink
    INCLUDE CommonPNGElements\AutomaticStorylets.ink
    INCLUDE CommonPNGElements\OpeningPlacesStorylets.ink
    INCLUDE CommonPNGElements\NonnaEMostroStorylets.ink
    INCLUDE CommonPNGElements\ChoicesManagement\SigilsTranslator.ink
    INCLUDE CommonPNGElements\ChoicesManagement\GlyphsVarAndLists.ink
    INCLUDE CommonPNGElements\ChoicesManagement\ChoicesManager.ink
    INCLUDE CommonPNGElements\ChoicesManagement\Glyph&SigilsFunctions.ink


    
                    /* ---------------------------------
                    
                                CONTENUTI
                    
                     ----------------------------------*/

//Personagge
    //Di supporto/non riscrivibili
    INCLUDE Characters\Mentor\Mentor.ink
    INCLUDE Characters\Mentor\MentorManagement.ink
    INCLUDE Characters\Mentor\StoryletsManagement.ink
    INCLUDE Characters\Mentor\MentorStorylets.ink
    INCLUDE Characters\Mentor\HelpfulMentor.ink
    INCLUDE Characters\Mentor\MentorTutorial.ink
    INCLUDE Characters\Mentor\CharsFeedbacks.ink
    INCLUDE Characters\Mentor\MentorSpecialStorylets.ink

    INCLUDE Characters\Witch\Witch.ink
    INCLUDE Characters\Witch\WitchManagement.ink
    INCLUDE Characters\Witch\WitchStoryletsManagement.ink
    INCLUDE Characters\Witch\WitchStorylets.ink
    INCLUDE Characters\Witch\WitchTutorial.ink
    INCLUDE Characters\Witch\WitchFeedbacks.ink
    INCLUDE Characters\Witch\WitchFunctionalStorylets.ink
   
    //Riscrivibili
    INCLUDE Characters\FirstChar\FirstCharDialogueManager.ink
    INCLUDE Characters\FirstChar\FirstChar.ink
    INCLUDE Characters\FirstChar\FirstCharManagement.ink
    INCLUDE Characters\FirstChar\FirstCharStoryletsManagement.ink
    INCLUDE Characters\FirstChar\FirstCharStorylets.ink
    INCLUDE Characters\FirstChar\FirstCharSpecialStorylets.ink
    INCLUDE Characters\FirstChar\FirstCharRewriting.ink
    INCLUDE Characters\FirstChar\FirstCharArchive.ink
    
    INCLUDE Characters\SecondChar\SecondCharDialogueManager.ink
    INCLUDE Characters\SecondChar\SecondChar.ink
    INCLUDE Characters\SecondChar\SecondCharManagement.ink
    INCLUDE Characters\SecondChar\SecondCharStoryletsManagement.ink
    INCLUDE Characters\SecondChar\SecondCharStorylets.ink
    INCLUDE Characters\SecondChar\SecondCharSpecialStorylets.ink
    INCLUDE Characters\SecondChar\SecondCharRewriting.ink
    
    INCLUDE Characters\ThirdChar\ThirdChar.ink
    INCLUDE Characters\ThirdChar\ThirdCharacterManagement.ink
    INCLUDE Characters\ThirdChar\ThirdCharStorylets.ink
    INCLUDE Characters\ThirdChar\ThirdCharSpecialStorylets.ink
    INCLUDE Characters\ThirdChar\ThirdCharDialogueManager.ink
    INCLUDE Characters\ThirdChar\ThirdCharStoryletsManagement.ink
    INCLUDE Characters\ThirdChar\ThirdCharRewriting.ink
 
    INCLUDE Characters\FourthChar\FourthChar.ink
    INCLUDE Characters\FourthChar\FourthCharacterManagement.ink
    INCLUDE Characters\FourthChar\FourthCharStorylets.ink
    INCLUDE Characters\FourthChar\FourthCharSpecialStorylets.ink
    INCLUDE Characters\FourthChar\FourthCharDialogueManager.ink
    INCLUDE Characters\FourthChar\FourthCharStoryletsManagement.ink
    INCLUDE Characters\FourthChar\FourthCharRewriting.ink
 
    INCLUDE Characters\FifthChar\FifthChar.ink
    INCLUDE Characters\FifthChar\FifthCharacterManagement.ink
    INCLUDE Characters\FifthChar\FifthCharStorylets.ink
    INCLUDE Characters\FifthChar\FifthCharSpecialStorylets.ink
    INCLUDE Characters\FifthChar\FifthCharDialogueManager.ink
    INCLUDE Characters\FifthChar\FifthCharStoryletsManagement.ink
    INCLUDE Characters\FifthChar\FifthCharRewriting.ink


//Storia orizzontale
    INCLUDE HorizontalStory\Storylets.ink
    INCLUDE HorizontalStory\VarAndFunctions.ink

//Gestione del Grimorio
    INCLUDE Grimoire\FirstLevel.ink

    INCLUDE Grimoire\VarAndFunctions\VarAndLists.ink
    INCLUDE Grimoire\VarAndFunctions\Functions.ink
    INCLUDE Grimoire\VarAndFunctions\Strings.ink
    INCLUDE Grimoire\VarAndFunctions\FrancoMissions.ink

 
    INCLUDE Grimoire\SecondLevels\Greenhouse.ink
    INCLUDE Grimoire\SecondLevels\Sigils.ink
    INCLUDE Grimoire\SecondLevels\Characters.ink
    INCLUDE Grimoire\SecondLevels\Appendices.ink
    INCLUDE Grimoire\SecondLevels\Witch.ink
    INCLUDE Grimoire\SecondLevels\Franco.ink


    INCLUDE Grimoire\ThirdLevels\Greenhouse.ink
    INCLUDE Grimoire\ThirdLevels\Appendices.ink
    INCLUDE Grimoire\ThirdLevels\Rules.ink
    INCLUDE Grimoire\ThirdLevels\Plants.ink
    INCLUDE Grimoire\ThirdLevels\Sigils.ink
    //Personagge
    INCLUDE Grimoire\ThirdLevels\FirstCharacter.ink
    INCLUDE Grimoire\ThirdLevels\SecondCharacter.ink
    INCLUDE Grimoire\ThirdLevels\ThirdCharacter.ink
    INCLUDE Grimoire\ThirdLevels\FourthCharacter.ink
    INCLUDE Grimoire\ThirdLevels\FifthCharacter.ink

    
    
//Bedroom
    INCLUDE Bedroom\Bedroom.ink

//Train Stop
    INCLUDE TrainStop\TrainStop.ink
    INCLUDE TrainStop\TrainLetters.ink

//Forest
    INCLUDE Forest\Forest.ink
    

//Greenhouse
    INCLUDE Greenhouse\Greenhouse.ink
    INCLUDE Greenhouse\Cultivable.ink
    INCLUDE Greenhouse\CultivableManagement.ink
    
//Pond
    //Vecchio materiale
    
    INCLUDE Pond\FrancoOld\Franco.ink
    INCLUDE Pond\FrancoOld\FrancoStorylets.ink
    INCLUDE Pond\FrancoOld\FrancoStoryletsManagement.ink
    INCLUDE Pond\FrancoOld\FrancoOtherFunctions.ink
    INCLUDE Pond\FrancoOld\FrancoMissionsFunction.ink
    INCLUDE Pond\FrancoOld\FrancoGiftsFunctions.ink
    INCLUDE Pond\FrancoOld\FrancoNewMissionStorylets.ink
    INCLUDE Pond\FrancoOld\FrancoMissionUpdateStorylets.ink
    INCLUDE Pond\FrancoOld\FrancoGiftsManagement.ink

    //Nuovo materiale
    INCLUDE Pond\Pond.ink
    INCLUDE Pond\Franco2.ink
    INCLUDE Pond\FrancoVarAndLists.ink
    INCLUDE Pond\FrancoSpecialMissionsStorylets.ink

//Nest
    INCLUDE Nest\Nest.ink
    INCLUDE Nest\NestVarsAndLists.ink

//Kitchen
    INCLUDE Kitchen\Kitchen.ink
    INCLUDE Kitchen\KitchenCode.ink
    
    INCLUDE Kitchen\CookingAlone.ink
    INCLUDE Kitchen\FirstCharFoodChat.ink
    INCLUDE Kitchen\SecondCharFoodChat.ink
    INCLUDE Kitchen\ThirdCharFoodChat.ink
    INCLUDE Kitchen\FourthCharFoodChat.ink
    INCLUDE Kitchen\FifthCharFoodChat.ink
    INCLUDE Kitchen\WitchCooking.ink

//Library
    INCLUDE Library\Library.ink
    INCLUDE Library\FirstStory.ink
    INCLUDE Library\SecondStory.ink
    INCLUDE Library\ThirdStory.ink
    INCLUDE Library\FourthStory.ink
    INCLUDE Library\LibraryManagement.ink

//Dump
    INCLUDE Dump\Dump.ink
    INCLUDE Dump\Var&Functions.ink

//Starting point
    -> main











