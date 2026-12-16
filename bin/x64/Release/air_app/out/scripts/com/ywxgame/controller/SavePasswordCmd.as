package com.ywxgame.controller
{
   import flash.net.FileReference;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SavePasswordCmd extends BasicCommand
   {
      
      private var data:Object;
      
      public function SavePasswordCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_SAVE_PASSWORD";
         data = param1.getBody();
         createWarn("二级密码创建成功,是否需要把二级密码保存在本机上");
      }
      
      private function createWarn(param1:String) : void
      {
         this.againSure(0,param1).backFunction = savePassword;
      }
      
      private function savePassword() : void
      {
         var _loc1_:FileReference = new FileReference();
         var _loc2_:String = data.newPwd;
         _loc1_.save("你的造梦西游5二级密码是:" + _loc2_,"造梦5二级密码.txt");
      }
   }
}

