package modules.systemSet.view
{
   import flash.display.Sprite;
   import models.constants.Const;
   import models.vo.GameDataSystemData;
   import modules.EventMediator;
   import modules.systemSet.model.SystemVo;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoundSetMediator extends EventMediator
   {
      
      private var viewer:SoundSetView = new SoundSetView();
      
      public function SoundSetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("event-up",onSendMessage);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:SystemVo = GameDataSystemData.systemData.readSo();
         var _loc2_:Object = param1.data;
         switch(_loc2_.type)
         {
            case "openClose":
               _loc3_.setGameSound();
               facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,_loc3_.gameSound);
               GameDataSystemData.systemData.writeSo(_loc3_);
               break;
            case "openSound":
               _loc3_.setGameSound(_loc2_.value);
               facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,_loc3_.gameSound);
               GameDataSystemData.systemData.writeSo(_loc3_);
               break;
            case "effect":
               _loc3_.setSoundHit(_loc2_.value);
               if(param1.type == "event-up")
               {
                  facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,4,_loc2_.value);
                  GameDataSystemData.systemData.writeSo(_loc3_);
               }
               break;
            case "background":
               _loc3_.setSoundBackground(_loc2_.value);
               if(param1.type == "event-up")
               {
                  facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,3,_loc2_.value);
                  GameDataSystemData.systemData.writeSo(_loc3_);
               }
               break;
            case "skill":
               _loc3_.setSoundEffect(_loc2_.value);
               if(param1.type == "event-up")
               {
                  facade.sendNotification(Const.CMD_GAME_SOUND_CHANGE,2,_loc2_.value);
                  GameDataSystemData.systemData.writeSo(_loc3_);
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SOUND_SET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SOUND_SET" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

