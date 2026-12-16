package controllers.createModule
{
   import com.greensock.TweenLite;
   import com.greensock.easing.Expo;
   import com.wdcgame.engine.core.GameFrame;
   import flash.display.Sprite;
   import models.GameData;
   import models.constants.Const;
   import models.managers.CommandModelManager;
   import models.managers.ModuleManager;
   import modules.BasicMediator;
   import modules.BasicModule;
   import org.moon.basic.BasicUI;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import platforms.Platrom870;
   
   public class CloseModuleCmd extends SimpleCommand
   {
      
      private var module:BasicModule;
      
      private var mediator:BasicMediator;
      
      private var assetName:String;
      
      private var mask:Sprite;
      
      public function CloseModuleCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CLOSE_MODULE";
         assetName = param1.getType();
         facade.sendNotification(Const.MODULE_START_REMOVE,assetName);
         if(facade.hasMediator(assetName))
         {
            mediator = facade.retrieveMediator(assetName) as BasicMediator;
            module = mediator.getViewComponent() as BasicModule;
            facade.sendNotification(Const.NF_beforeTweenClose,{"assetName":assetName});
            mask = BasicUI.getRect(940,590);
            module.addChild(mask);
            TweenLite.to(module,0.5,{
               "x":-50,
               "y":-50,
               "alpha":0,
               "scaleX":1.1,
               "scaleY":1.1,
               "onComplete":onComplete,
               "ease":Expo.easeOut
            });
         }
         if(assetName == "closeAllModule")
         {
            for(var _loc2_:String in ModuleManager.getIns().module)
            {
               if(facade.hasMediator(_loc2_) && !noColseModule(_loc2_))
               {
                  mediator = facade.retrieveMediator(_loc2_) as BasicMediator;
                  mediator.removeMySelf();
               }
            }
         }
         if(GameFrame && GameFrame.current && colseModuleResume(assetName))
         {
            CommandModelManager.resume();
         }
         Platrom870.getIns().closeModule(assetName);
      }
      
      private function onComplete() : void
      {
         GameData.stage.focus = null;
         module.removeFromParent(false);
         module = null;
         facade.removeMediator(assetName);
         mediator = null;
         facade.sendNotification(Const.MODULE_COMPLETE_REMOVE,assetName);
      }
      
      private function noColseModule(param1:String) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [undefined,"toolScene","gameEnter","taskNavigate","pvpMatch","pvp2Match","petWorldCup"];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_] == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      private function colseModuleResume(param1:String) : Boolean
      {
         if(param1 == "petEquip")
         {
            if(facade.hasMediator("petHorse"))
            {
               return false;
            }
         }
         else if(param1 == "petBadge")
         {
            if(facade.hasMediator("petHorse"))
            {
               return false;
            }
         }
         else if(param1 == "petElf")
         {
            if(facade.hasMediator("petHorse"))
            {
               return false;
            }
         }
         else
         {
            if(param1 == "secondPassword")
            {
               return false;
            }
            if(param1 == "reportMessage")
            {
               return false;
            }
            if(param1 == "secretSkill")
            {
               return false;
            }
         }
         return true;
      }
   }
}

