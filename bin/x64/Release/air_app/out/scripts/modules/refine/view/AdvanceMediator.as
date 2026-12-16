package modules.refine.view
{
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.display.Sprite;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AdvanceMediator extends AbcRefineMediator
   {
      
      public function AdvanceMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new AdvanceView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var ticket:int;
         var advance:*;
         var names:Array;
         var num:int;
         var data:Object;
         var btnName:String = param1;
         if(btnName == "btn_submit")
         {
            advance = function():void
            {
               proxy.advance(itemVo);
            };
            if(AdvanceView(viewer).hasItem == false)
            {
               viewer.alert(0,"道具不足");
               return;
            }
            if(AdvanceView(viewer).hasConfig == false)
            {
               viewer.alert(132,"未配置");
               return;
            }
            ticket = int(AdvanceView(viewer).ticket);
            if(AdvanceView(viewer).isTicket)
            {
               if(Unify.checkTicket(ticket))
               {
                  viewer.againSure(0,Unify.tip(596,ticket)).backFunction = (function():*
                  {
                     var back:Function;
                     return back = function():void
                     {
                        proxy.advanceTicket(itemVo);
                     };
                  })();
               }
            }
            else if(ticket > 0 && JudgmentManager.getIns().itemVoMaxAttr(itemVo))
            {
               viewer.againSure(1132).backFunction = function():void
               {
                  advance();
               };
            }
            else
            {
               advance();
            }
         }
         else
         {
            names = btnName.split("btnGoGet");
            if(names.length == 2)
            {
               num = int(names[1]);
               data = viewer.targetIdNum[num];
               Unify.openModule("propExchange",data);
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_ADVANCE_MEDIATOR","UPDATE_SHOP","scene.itemHandler.propExchange"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_ADVANCE_MEDIATOR":
               container.addChild(viewer);
               break;
            case "UPDATE_SHOP":
            case "scene.itemHandler.propExchange":
               viewer.buyCallBack();
         }
      }
   }
}

