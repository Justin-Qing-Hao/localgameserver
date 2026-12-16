package modules.petEquip.view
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
            ticket = int(AdvanceView(viewer).ticket);
            if(AdvanceView(viewer).isTicket)
            {
               if(Unify.ticket > ticket)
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
               else
               {
                  viewer.alert(0,"点券不足");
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
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_PET_REFINE_VIEW","UPDATE_ITEM_DATA","OPEN_ADVANCE_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_ADVANCE_MEDIATOR" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
   }
}

