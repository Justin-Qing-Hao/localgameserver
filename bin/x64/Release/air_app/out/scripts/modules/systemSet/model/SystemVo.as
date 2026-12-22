package modules.systemSet.model
{
   import com.wdcgame.utils.VoBasic;
   import models.configs.CommonConfig;
   
   public class SystemVo extends VoBasic
   {
      
      public var gameSound:int = 1;
      
      public var gameQuality:int = 1;
      
      public var screenShowUnion:int = 1;
      
      public var screenShowOther:int = 1;
      
      public var screenShowTeacherStudent:int = 1;
      
      public var screenShowFriend:int = 1;
      
      public var screenReceivePK:int = 1;
      
      public var screenShowPet:int = 1;
      
      public var screenShowNum:Number = CommonConfig.screenDefaultNum;
      
      public var soundEffect:Number = 1;
      
      public var soundHit:Number = 1;
      
      public var soundBackground:Number = 1;
      
      public var toolTopVisible:int = 1;
      
      public var gamePause:int = 0;
      
      public var hideFireWorks:int = 0;
      
      public var hideNew:int = 0;
      
      public var autoPick:int = 0;
      
      public var hideEmoji:int = 0;
      
      public var hideMakeRed:int = 0;

      public var hideNewStrongRed:int = 0;

      public var openActivityDate:String = "";
      
      public var recordIndex:Object;
      
      public var petTowerSpeed:int;
      
      public var petLeiTaiSpeed:int;
      
      public var bossDialogue:Object;
      
      public function SystemVo()
      {
         super();
         recordIndex = {};
      }
      
      public function setGameSound(param1:int = -1) : void
      {
         if(param1 == -1)
         {
            gameSound = 1 - gameSound;
         }
         else
         {
            gameSound = param1;
         }
      }
      
      public function setSoundEffect(param1:Number) : void
      {
         soundEffect = param1;
      }
      
      public function setSoundHit(param1:Number) : void
      {
         soundHit = param1;
      }
      
      public function setSoundBackground(param1:Number) : void
      {
         soundBackground = param1;
      }
      
      public function setToolTopVisible() : void
      {
         toolTopVisible = 1 - toolTopVisible;
      }
      
      public function setGamePause(param1:Number) : void
      {
         gamePause = param1;
      }
      
      public function setGameQuality(param1:Number) : void
      {
         gameQuality = param1;
      }
      
      public function setGameFireworks(param1:Number) : void
      {
         hideFireWorks = param1;
      }
      
      public function sethideNew(param1:Number) : void
      {
         hideNew = param1;
      }
      
      public function setHideMakeRed(param1:Number) : void
      {
         hideMakeRed = 1 - param1;
      }

      public function setHideNewStrongRed(param1:Number) : void
      {
         hideNewStrongRed = 1 - param1;
      }

      public function setAutoPick(param1:Number) : void
      {
         autoPick = 1 - param1;
      }
      
      public function sethideEmoji(param1:Number) : void
      {
         hideEmoji = param1;
      }
   }
}

