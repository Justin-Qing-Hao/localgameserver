package modules.refine.view
{
   import flash.display.Sprite;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ExtractMediator extends AbcRefineMediator
   {
      
      public function ExtractMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new ExtractView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var exp:int;
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            viewer.removeFromParent();
            viewer.itemVo = null;
         }
         else if(btnName == "btnMax")
         {
            ExtractView(viewer).setPropMax();
         }
         else if(btnName == "btnSumbit")
         {
            exp = int(ExtractView(viewer).getMaxMoreExp());
            if(exp > 0)
            {
               viewer.againSure(0,Unify.tip(809,exp)).backFunction = (function():*
               {
                  var call:Function;
                  return call = function():void
                  {
                     proxy.extract(ExtractView(viewer).param);
                  };
               })();
            }
            else
            {
               proxy.extract(ExtractView(viewer).param);
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_EXTRACT_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_EXTRACT_MEDIATOR" === _loc2_)
         {
            container.addChild(viewer);
            this.itemVo = param1.getBody() as ItemVo;
            if(ExtractView(viewer).isMaxLevel)
            {
               viewer.removeFromParent();
               ExtractView(viewer).alertMaxTips();
            }
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

