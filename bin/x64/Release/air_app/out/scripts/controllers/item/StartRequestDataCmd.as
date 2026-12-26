package controllers.item
{
   import com.ywxgame.controller.BasicCommand;
   import com.ywxgame.models.manager.MailManager;
   import com.ywxgame.models.manager.TSManager;
   import models.GameData;
   import modules.double11Dog.model.D11DProxy;
   import modules.shop.model.ShopProxy;
   import modules.wishPool.model.WishPoolProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class StartRequestDataCmd extends BasicCommand
   {
      
      public function StartRequestDataCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         "CMD_START_REQUEST_DATA";
         var _loc3_:Array = GameData.isDevelopLocal ? ["mail","shop"] : ["mail","shop","double11Dog","wishPool","teacherStudent"];
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(_loc3_[_loc4_] == "mail")
            {
               getMail({});
            }
            else if(_loc2_ == "shop")
            {
               sendMessage("scene.shopHandler.getMysteryShop",backMystery,null);
            }
            else if(_loc2_ == "double11Dog")
            {
               get11Data({});
            }
            else if(_loc2_ == "teacherStudent")
            {
               getTeacherStudent({});
            }
            _loc4_++;
         }
      }
      
      public function getMail(param1:Object) : void
      {
         sendMessage("scene.mailHandler.getAllMail",getMailBack,param1);
      }
      
      private function getMailBack(param1:Object) : void
      {
         MailManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_MAIL");
      }
      
      public function get11Data(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getDouble11Data",get11DataBack,param1);
      }
      
      private function get11DataBack(param1:Object) : void
      {
         D11DProxy.initData(param1);
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
      }
      
      public function getWishData(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getWishPoolInfo",getWishDataBack,param1);
      }
      
      private function getWishDataBack(param1:Object) : void
      {
         WishPoolProxy.initData(param1);
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
      }
      
      private function backMystery(param1:Object) : void
      {
         ShopProxy.mysteryCount = param1.mysteryShop.count;
      }
      
      private function getTeacherStudent(param1:Object) : void
      {
         sendMessage("scene.apprenticeshipHandler.getApprenticeshipSimpleData",getTeacherStudentBack,param1);
      }
      
      private function getTeacherStudentBack(param1:Object) : void
      {
         TSManager.getIns().initSimpleData(param1);
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
      }
   }
}

