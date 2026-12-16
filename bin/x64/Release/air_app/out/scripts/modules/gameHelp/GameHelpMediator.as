package modules.gameHelp
{
   import modules.BasicMediator;
   import modules.utils.Unify;
   
   public class GameHelpMediator extends BasicMediator
   {
      
      private var viewer:GameHelpModule;
      
      public function GameHelpMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as GameHelpModule;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         super.buttonHandler(btnName);
         if(btnName === "btn_refresh")
         {
            viewer.againSure(1008).backFunction = function():void
            {
               Unify.callJs("location.reload",true);
            };
         }
         else if(btnName === "btn_helpTip")
         {
            Unify.openModule("helpTip");
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

