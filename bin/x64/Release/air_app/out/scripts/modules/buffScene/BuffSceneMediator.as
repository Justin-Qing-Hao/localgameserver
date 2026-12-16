package modules.buffScene
{
   import modules.BasicMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BuffSceneMediator extends BasicMediator
   {
      
      private var viewer:BuffSceneModule;
      
      public function BuffSceneMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as BuffSceneModule;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_BUFF":
               viewer.update();
               break;
            case "CMD_CREATE_MODULE":
               viewer.visible = false;
               break;
            case "CMD_CLOSE_MODULE":
               viewer.visible = true;
               break;
            case "CLOSE_TOOL_MAIN":
               viewer.setBattlePosition();
               break;
            case "OPEN_TOOL_MAIN":
               viewer.setScenePosition();
               break;
            case "NF_ON_TOWN":
               viewer.visible = true;
               break;
            case "NF_ON_TOWN_WORLD":
               viewer.visible = false;
               break;
            case "IS_SHOW_BUFF":
               viewer.visible = param1.getBody();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_BUFF","CMD_CLOSE_MODULE","CMD_CREATE_MODULE","CLOSE_TOOL_MAIN","OPEN_TOOL_MAIN","NF_ON_TOWN","NF_ON_TOWN_WORLD","IS_SHOW_BUFF"];
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

