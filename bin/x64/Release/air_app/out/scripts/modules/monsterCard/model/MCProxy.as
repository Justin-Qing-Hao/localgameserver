package modules.monsterCard.model
{
   import com.ywxgame.models.manager.MCardManager;
   import models.proxys.RequestProxy;
   
   public class MCProxy extends RequestProxy
   {
      
      public static const NAME:String = "MonsterCardProxy";
      
      private var index:int;
      
      public function MCProxy(param1:String = null, param2:Object = null)
      {
         super("MonsterCardProxy",param2);
      }
      
      public function upgrade(param1:Object) : void
      {
         index = int(String(param1.id).split("_")[1]);
         sendMessage("scene.monsterCardHandler.upgrade",upgradeBack,param1);
      }
      
      private function upgradeBack(param1:Object) : void
      {
         alert(0,index == 0 ? "激活成功" : "升级成功");
         MCardManager.getIns().initData(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE");
         playEffect("monsterCard","s1");
      }
   }
}

