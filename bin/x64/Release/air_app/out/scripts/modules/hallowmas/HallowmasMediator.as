package modules.hallowmas
{
   import models.proxys.RequestProxy;
   import modules.BasicMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HallowmasMediator extends BasicMediator
   {
      
      private var viewer:HallowmasModule;
      
      private var proxy:RequestProxy;
      
      public function HallowmasMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as HallowmasModule;
         proxy = new RequestProxy();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         if(param1 == "btn_close")
         {
            removeMySelf();
         }
         else if(param1 != "btn_help")
         {
            _loc2_ = int(param1.split("_")[1]);
            _loc3_ = viewer.getParamByIndex(_loc2_);
            if(int(_loc3_) > 0)
            {
               proxy.buyShop({
                  "shopId":_loc3_,
                  "count":1
               });
            }
            else
            {
               proxy.openModule(_loc3_,null,true);
            }
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_MONEY" === _loc2_)
         {
            viewer.update();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_MONEY");
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

