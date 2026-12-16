package modules.formations.view
{
   import modules.basic.BasicViewWash;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ForYanWashMediator extends ForBagMediator
   {
      
      public function ForYanWashMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function createViewer() : void
      {
         viewer = new ForYanWashView();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(ForYanWashView(viewer).itemValue.checkIsShowTips())
         {
            proxy.againSure(333).backFunction = sendMessage;
         }
         else
         {
            sendMessage();
         }
      }
      
      protected function get tabbarIndex() : int
      {
         return ForYanWashView(viewer).tabbarIndex;
      }
      
      private function sendMessage() : void
      {
         var _loc3_:Object = null;
         var _loc1_:BasicViewWash = ForYanWashView(viewer).itemValue;
         var _loc2_:int = _loc1_.money;
         if(tabbarIndex == 0)
         {
            send();
         }
         else if(tabbarIndex == 1)
         {
            if(Unify.itemIsEnough(101026004,_loc2_))
            {
               send();
            }
         }
         else if(tabbarIndex == 2)
         {
            _loc3_ = BasicViewWash(_loc1_).itemWashData;
            if(Unify.checkBagItemIsEnough(_loc3_.id,_loc2_))
            {
               send();
            }
            else
            {
               viewer.fastBuyItem({
                  "itemId":_loc3_.id,
                  "backFun":send,
                  "totalNum":_loc2_
               });
            }
         }
      }
      
      private function send() : void
      {
         facade.sendNotification("UPDATE_SURE_OLD_DATA",ForYanWashView(viewer).flagItemVo);
         proxy.wash(ForYanWashView(viewer).param);
      }
      
      override public function listNotificationInterests() : Array
      {
         var _loc1_:Array = nameList;
         _loc1_.push("OPEN_WASH_YAN");
         _loc1_.push("UPDATE_NEW_FLAG");
         _loc1_.push("UPDATE_MONEY");
         return _loc1_;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_WASH_YAN":
               container.addChild(viewer);
               ForYanWashView(viewer).updateLight();
               break;
            case "UPDATE_NEW_FLAG":
               if(viewer.parent)
               {
                  ForYanWashView(viewer).updateNewItem(param1.getBody());
               }
               break;
            case "UPDATE_MONEY":
               if(viewer.parent)
               {
                  ForYanWashView(viewer).updateMoney();
               }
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

