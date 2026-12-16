package com.ywxgame.controller
{
   import org.moon.sun.McPassword;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PasswordCmd extends BasicUICommand
   {
      
      protected var data:Object;
      
      protected var title:String;
      
      protected var type:int;
      
      public function PasswordCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         data = param1.getBody();
         title = data.title || "请输入密码（纯数字）";
         type = data.type || 0;
         this.createPassword();
      }
      
      protected function createPassword() : void
      {
         var _loc1_:McPassword = new McPassword(title);
         _loc1_.addBtnCancel();
         _loc1_.backFunction = callBack;
         this.addChild(_loc1_);
      }
      
      protected function callBack(param1:String) : void
      {
      }
   }
}

