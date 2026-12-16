package modules.unionBoss.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.unionBoss.model.UnionBossProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnBossSetTimeMediator extends EventMediator
   {
      
      private var viewer:UnBossSetTimeView = new UnBossSetTimeView();
      
      private var proxy:UnionBossProxy;
      
      public function UnBossSetTimeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("UnionBossProxy") as UnionBossProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var data:Object;
         var week:String;
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(btnName == "btn_fight")
         {
            data = viewer.checkTimeIsRight();
            if(data.boo)
            {
               week = UnionBossProxy.fightWeek;
               viewer.againSure(0,"联盟BOSS挑战时间确定设置为" + week + data.timeStr + "？").backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     proxy.setTime({
                        "hour":data.time,
                        "bossId":data.bossId
                     });
                     viewer.removeFromParent();
                  };
               })();
            }
            else
            {
               viewer.alert(0,"请设定规定的时间8点－22点之间");
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TIME"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_TIME" === _loc2_)
         {
            container.addChild(viewer);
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

