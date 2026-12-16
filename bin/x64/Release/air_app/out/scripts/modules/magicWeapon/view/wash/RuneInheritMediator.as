package modules.magicWeapon.view.wash
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.magicWeapon.model.MagicWeaponProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RuneInheritMediator extends EventMediator
   {
      
      protected var viewer:RuneInheritView = new RuneInheritView();
      
      private var proxy:MagicWeaponProxy;
      
      public function RuneInheritMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MagicWeaponProxy") as MagicWeaponProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(viewer.canSend)
         {
            if(Unify.checkTicket(viewer.money))
            {
               proxy.againSure(0,Unify.tip(1130,viewer.money)).backFunction = function():void
               {
                  proxy.inheritRune(viewer.param);
               };
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push("OPEN_INHERIT_RUNE");
         _loc1_.push("UPDATE_INHERIT_RUNE");
         return _loc1_;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "OPEN_INHERIT_RUNE":
               container.addChild(viewer);
               viewer.addData(_loc2_);
               break;
            case "UPDATE_INHERIT_RUNE":
               viewer.update(_loc2_);
               viewer.removeFromParent();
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

