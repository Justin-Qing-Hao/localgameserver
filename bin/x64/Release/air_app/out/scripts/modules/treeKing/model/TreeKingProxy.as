package modules.treeKing.model
{
   import localfix.LocalDailyUI;
   import models.proxys.RequestProxy;
   
   public class TreeKingProxy extends RequestProxy
   {
      
      public static const NAME:String = "MidAutumnProxy";
      
      public function TreeKingProxy(param1:String = null, param2:Object = null)
      {
         super("MidAutumnProxy",param2);
      }
      
      public function getId(param1:Object) : void
      {
         if(LocalDailyUI.blockNativeDifficulty())
         {
            return;
         }
         sendMessage("scene.copyHandler.getDungeonWingId",getIdBack,param1);
      }
      
      private function getIdBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_ID",param1);
      }
      
      public function buyId(param1:Object) : void
      {
         sendMessage("scene.copyHandler.buyDungeonWingCnt",buyIdBack,param1);
      }
      
      private function buyIdBack(param1:Object) : void
      {
         this.alert(0,"购买成功");
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_ID",param1);
      }
      
      public function getCountBack(param1:Function) : void
      {
         var cb:Function = param1;
         sendMessage("scene.copyHandler.getDungeonWingId",function(param1:Object):void
         {
            cb && cb(param1);
         },{});
      }
      
      public function buyCount(param1:Object, param2:Function, param3:Function) : void
      {
         var data:Object = param1;
         var cb:Function = param2;
         var acb:Function = param3;
         var self:* = this;
         sendMessage("scene.copyHandler.buyDungeonWingCnt",function(param1:Object):void
         {
            self.updateSaveData(param1);
            self.facade.sendNotification("UPDATE_ID",param1);
            cb && cb();
         },data,acb);
      }
   }
}

