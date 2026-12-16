package com.bit101.components
{
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class PasswordPanel extends Panel
   {
      
      private var wNum:Number;
      
      private var hNum:Number;
      
      public var password:String = "zmpet";
      
      private var inputValue:String = "";
      
      public function PasswordPanel(param1:DisplayObjectContainer = null, param2:Number = 0, param3:Number = 0, param4:Number = 100, param5:Number = 100)
      {
         this.wNum = param4;
         this.hNum = param5;
         super(param1,param2,param3);
      }
      
      override protected function init() : void
      {
         super.init();
         setSize(wNum,hNum);
         this.createView();
      }
      
      private function createView() : void
      {
         new Label(this,wNum * 0.5 - 50,hNum * 0.5 - 50,"请输入密码");
         new InputText(this,wNum * 0.5 - 50,hNum * 0.5,"",onChangeText);
         new PushButton(this,wNum * 0.5 - 50,hNum * 2 / 3,"确定",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(param1.target.label == "确定")
         {
            if(password == inputValue)
            {
               this.parent.removeChild(this);
            }
         }
      }
      
      private function onChangeText(param1:Event) : void
      {
         inputValue = param1.target.text;
      }
   }
}

