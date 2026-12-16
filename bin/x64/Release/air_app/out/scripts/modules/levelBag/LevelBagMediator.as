package modules.levelBag
{
   import com.ywxgame.models.manager.GiftBagManager;
   import localfix.LocalLevelBagUI;
   import models.proxys.RequestProxy;
   import modules.BasicMediator;
   import org.moon.event.MoonEvent;
   
   public class LevelBagMediator extends BasicMediator
   {
      
      private var viewer:LevelBagModule;
      
      private var proxy:RequestProxy = new RequestProxy();
      
      public function LevelBagMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as LevelBagModule;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         if(LocalLevelBagUI.isLocal())
         {
            LocalLevelBagUI.claim(this.viewer,param1.data);
            return;
         }
         proxy.sendMessage("scene.giftHandler.getLevelGift",callBack,param1.data);
      }
      
      private function callBack(param1:Object) : void
      {
         GiftBagManager.getIns().initData(param1);
         proxy.updateSaveData(param1);
         viewer.updateView();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

