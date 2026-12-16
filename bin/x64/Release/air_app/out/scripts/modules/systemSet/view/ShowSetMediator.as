package modules.systemSet.view
{
   import flash.display.Sprite;
   import models.vo.GameDataSystemData;
   import modules.EventMediator;
   import modules.systemSet.model.SystemVo;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShowSetMediator extends EventMediator
   {
      
      private var viewer:ShowSetView = new ShowSetView();
      
      public function ShowSetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:SystemVo = GameDataSystemData.systemData.readSo();
         var _loc2_:Object = param1.data;
         switch(_loc2_.label)
         {
            case "num":
               _loc3_.screenShowNum = _loc2_.num;
               break;
            case "tm":
               _loc3_.screenShowUnion = 1 - _loc3_.screenShowUnion;
               break;
            case "st":
               _loc3_.screenShowTeacherStudent = 1 - _loc3_.screenShowTeacherStudent;
               break;
            case "hy":
               _loc3_.screenShowFriend = 1 - _loc3_.screenShowFriend;
               break;
            case "qt":
               _loc3_.screenShowOther = 1 - _loc3_.screenShowOther;
               break;
            case "receivePk":
               _loc3_.screenReceivePK = 1 - _loc3_.screenReceivePK;
               break;
            case "showPet":
               _loc3_.screenShowPet = 1 - _loc3_.screenShowPet;
         }
         GameDataSystemData.systemData.writeSo(_loc3_);
         facade.sendNotification("UPDATE_SCREEN_MAN");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOW_SET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SHOW_SET" === _loc2_)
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

