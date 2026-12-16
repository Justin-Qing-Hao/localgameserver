package modules.teacherStudent.view.wantReward
{
   import flash.display.Sprite;
   import modules.teacherStudent.view.TSBasicMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ChushiRewardMediator extends TSBasicMediator
   {
      
      private var viewer:ChushiRewardView = new ChushiRewardView();
      
      public function ChushiRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnSure")
         {
            proxy.chushi(viewer.param);
         }
         viewer.removeFromParent();
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("OPEN_CHUSHI_REWARD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_CHUSHI_REWARD" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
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

