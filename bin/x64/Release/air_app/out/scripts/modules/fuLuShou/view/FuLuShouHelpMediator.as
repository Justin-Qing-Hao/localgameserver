package modules.fuLuShou.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.fuLuShou.utils.FuLuShouConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FuLuShouHelpMediator extends EventMediator
   {
      
      private var viewer:FuLuShouHelpView = new FuLuShouHelpView();
      
      public function FuLuShouHelpMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FLS_HELP_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_FLS_HELP_MEDIATOR" === _loc2_)
         {
            if(param1.getBody() <= FuLuShouConst.OPEN_NUM)
            {
               viewer.setData(param1.getBody());
               container.addChild(viewer);
            }
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

