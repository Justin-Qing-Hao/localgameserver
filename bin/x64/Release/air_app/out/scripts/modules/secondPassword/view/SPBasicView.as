package modules.secondPassword.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import org.moon.TextManager;
   
   public class SPBasicView extends BasicView
   {
      
      protected var txtInput:TextField;
      
      protected var new2Input:TextField;
      
      public function SPBasicView()
      {
         super();
      }
      
      protected function getTxtInput(param1:int, param2:int, param3:Boolean = true, param4:int = 6) : TextField
      {
         var _loc5_:TextField = TextManager.createInputTextField(param1,param2,226,28,"none",20);
         _loc5_.maxChars = param4;
         if(param3)
         {
            _loc5_.restrict = "0-9";
         }
         this.addChild(_loc5_);
         return _loc5_;
      }
      
      public function get password() : String
      {
         return txtInput.text;
      }
      
      public function get hasRightPassword() : Boolean
      {
         if(txtInput.text == "")
         {
            alert(0,"密码不能为空");
            return false;
         }
         if(txtInput.text != new2Input.text)
         {
            alert(0,"两次密码不一样");
            return false;
         }
         return true;
      }
   }
}

