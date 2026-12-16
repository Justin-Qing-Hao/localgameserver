package modules.collect.model
{
   import com.ywxgame.models.manager.CollectManager;
   import com.ywxgame.models.vo.CollectServerVo;
   import models.GameData;
   import models.proxys.RequestProxy;
   import models.vo.module.CollectVo;
   import modules.utils.Unify;
   
   public class CollectProxy extends RequestProxy
   {
      
      public static const NAME:String = "CollectProxy";
      
      public static var selectPos:int = 0;
      
      public static var must:int = 0;
      
      public function CollectProxy(param1:String = null, param2:Object = null)
      {
         super("CollectProxy",param2);
      }
      
      public function collectStart(param1:Object) : void
      {
         sendMessage("scene.petHandler.collect",collectStartBack,param1);
      }
      
      private function collectStartBack(param1:Object) : void
      {
         trace(param1);
         GameData.serverTime = param1.time;
         CollectManager.getIns().initData(param1);
         facade.sendNotification("CLOSE_VIEW");
         facade.sendNotification("UPDATE_COLLECT");
      }
      
      public function collectFinishTicket(param1:Object) : void
      {
         var vo:CollectVo;
         var str:String;
         var data:Object = param1;
         var o:Object = CollectManager.getIns().collectData[data.pos];
         var severVo:CollectServerVo = new CollectServerVo();
         severVo.buildFromObject(o);
         vo = Unify.vo(severVo.collectId,"Collect") as CollectVo;
         str = Unify.tip(601,Math.ceil(vo.cdTicket * (severVo.remainTime / 60000)));
         againSure(0,str).backFunction = (function():*
         {
            var back:Function;
            return back = function():void
            {
               sendMessage("scene.petHandler.collectFinishWithTicket",collectFinishTicketBack,data);
            };
         })();
      }
      
      private function collectFinishTicketBack(param1:Object) : void
      {
         CollectManager.getIns().initData(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_COLLECT");
      }
      
      public function removeData(param1:Object) : void
      {
         var data:Object = param1;
         againSure(600).backFunction = (function():*
         {
            var back:Function;
            return back = function():void
            {
               sendMessage("scene.petHandler.resetCollect",removeDataBack,data);
            };
         })();
      }
      
      private function removeDataBack(param1:Object) : void
      {
         CollectManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_COLLECT");
      }
      
      public function collectReward(param1:Object) : void
      {
         var vo:CollectVo;
         var doubleTicket:int;
         var str:String;
         var data:Object = param1;
         var send:* = function():void
         {
            sendMessage("scene.petHandler.getCollectReward",collectRewardBack,data);
         };
         var o:Object = CollectManager.getIns().collectData[data.pos];
         var severVo:CollectServerVo = new CollectServerVo();
         severVo.buildFromObject(o);
         vo = Unify.vo(severVo.collectId,"Collect") as CollectVo;
         data["must"] = must;
         if(data.double == 1)
         {
            doubleTicket = Math.ceil(vo.doubleReceive.split(";")[severVo.gear]);
            str = Unify.tip(602,doubleTicket);
            if(must == 0)
            {
               againSure(0,str).backFunction = send;
            }
            else if(must == 1)
            {
               againSure(0,Unify.tip(1034,vo.mustTicket + doubleTicket)).backFunction = send;
            }
         }
         else if(must == 1)
         {
            againSure(0,Unify.tip(1032,vo.mustTicket)).backFunction = send;
         }
         else
         {
            send();
         }
      }
      
      private function collectRewardBack(param1:Object) : void
      {
         CollectManager.getIns().initData(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_PHOTO",param1);
         facade.sendNotification("UPDATE_COLLECT");
      }
      
      public function photoReward(param1:Object) : void
      {
         sendMessage("scene.petHandler.getCollectPhotoReward",photoRewardBack,param1);
      }
      
      private function photoRewardBack(param1:Object) : void
      {
         CollectManager.getIns().initData(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_PHOTO_REWARD");
      }
      
      public function photoRemove(param1:Object) : void
      {
         sendMessage("scene.petHandler.removePetAlbum",photoRemoveBack,param1);
      }
      
      private function photoRemoveBack(param1:Object) : void
      {
         alert(0,"删除成功");
         CollectManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_PHOTO");
      }
   }
}

