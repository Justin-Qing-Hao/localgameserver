package controllers.battle
{
   import com.wdcgame.utils.Debug;
   import flash.events.Event;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CatchPetCmd extends SimpleCommand
   {
      
      public static var CATCH_ANI_COMPLETE:Boolean = false;
      
      private var ivo:ItemVo;
      
      private var uvo:UserVO;
      
      private var itemId:Object;
      
      private var petId:Object;
      
      private var callBack:Function;
      
      private var petMonster:Object;
      
      public function CatchPetCmd()
      {
         super();
         "cmdCatchPet";
      }
      
      override public function execute(param1:INotification) : void
      {
         itemId = param1.getBody().itemId;
         petId = param1.getBody().petId;
         callBack = param1.getBody().callBack;
         petMonster = param1.getBody().petMonster;
         var _loc3_:String = "scene.petHandler.capture";
         var _loc2_:RequestVO = new RequestVO(_loc3_,{
            "itemId":itemId,
            "petId":petId
         });
         _loc2_.callBackFunc = onComplete;
         facade.sendNotification("cmdRequestServer",_loc2_);
         Debug.Log("CatchPetCmd." + itemId,petId);
      }
      
      protected function onAniComplete(param1:Event) : void
      {
         CATCH_ANI_COMPLETE = true;
      }
      
      private function onComplete(param1:Object) : void
      {
         if(param1.hasOwnProperty("code"))
         {
            if(param1.code == 200)
            {
               facade.sendNotification("CMD_CONSUME_ITEM",param1);
               facade.sendNotification("CMD_GIVE_ITEM",param1);
               facade.sendNotification("UPDATE_ITEM");
               facade.sendNotification("CMD_CATCH_PET_COMPLETE",param1);
            }
            if(param1.error)
            {
               CreateComponent.createAutoWarnBar(param1.error);
            }
         }
         if(callBack != null)
         {
            callBack.call(null,param1,petMonster);
         }
      }
   }
}

