package com.ywxgame.controller
{
   import com.adobe.crypto.MD5;
   import com.ywxgame.models.manager.SecondPasswordManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SecondPasswordCmd extends BasicCommand
   {
      
      private var type:String;
      
      private var data:Object;
      
      private var route:String;
      
      private var callBack:Function;
      
      private var closeBack:Function;
      
      public function SecondPasswordCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_SECOND_PASSWORD";
         type = param1.getType();
         data = param1.getBody();
         if(data)
         {
            callBack = data.callBack;
            route = data.route;
            closeBack = data.closeBack;
         }
         openModule();
      }
      
      private function openModule() : void
      {
         var _loc1_:SecondPasswordManager = SecondPasswordManager.getIns();
         switch(type)
         {
            case "reset":
               if(_loc1_.resetExpiredTime <= 0)
               {
                  return;
               }
               if(UserModelManager.getIns().playerUserVo1.level <= 2)
               {
                  return;
               }
               break;
            case "input":
               if(_loc1_.hasSecondPassword == false)
               {
                  if(Boolean(this.callBack))
                  {
                     this.callBack();
                  }
                  return;
               }
               if(isNeedPassword == false)
               {
                  if(Boolean(this.callBack))
                  {
                     this.callBack();
                  }
                  return;
               }
               if(_loc1_.password != "")
               {
                  if(Boolean(this.callBack))
                  {
                     this.callBack();
                  }
                  return;
               }
         }
         facade.sendNotification("CMD_CREATE_MODULE",{
            "type":type,
            "callBack":callBack,
            "closeBack":closeBack
         },"secondPassword");
      }
      
      private function get isNeedPassword() : Boolean
      {
         var _loc2_:Object = ItemVoManager.getIns().getConfigData("SecondPassword");
         return _loc2_.hasOwnProperty(MD5.hash(route));
      }
   }
}

