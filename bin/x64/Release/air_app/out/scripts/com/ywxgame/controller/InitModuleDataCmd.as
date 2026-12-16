package com.ywxgame.controller
{
   import flash.text.Font;
   import modules.utils.MaterialManager;
   import org.moon.MoonTheme;
   import org.moon.TextManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class InitModuleDataCmd extends SimpleCommand
   {
      
      public function InitModuleDataCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_INIT_MODULE_DATA";
         var _loc3_:String = TextManager.fontName;
         var _loc2_:Class = MaterialManager.getIns().getClass(_loc3_);
         var _loc4_:Font = new _loc2_();
         TextManager.setFont(_loc2_,_loc3_,_loc4_.fontName);
         new MoonTheme();
      }
   }
}

