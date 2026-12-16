package modules.pvp2Match.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   
   public class Pvp2WaitView extends BasicView
   {
      
      private var txtTime:TextField;
      
      public function Pvp2WaitView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.mainPanel = this.addMovieClip("sigleWaitPanel");
         this.addBtnEventByName("btn_close");
         txtTime = this.createTextField(440,268,55,26,"left",20,16777215,true,8208164);
         this.addChild(txtTime);
      }
      
      public function startTime() : void
      {
         var _loc1_:ITime = TimeFactory.getIns().createTime(moduleName,"up");
         _loc1_.showNum = 2;
         _loc1_.setBackFunction(onTime);
         _loc1_.setTimeStart(0);
      }
      
      public function stopTime() : void
      {
         TimeFactory.getIns().removeTime(moduleName);
         if(txtTime)
         {
            txtTime.text = "00:00";
         }
      }
      
      private function onTime(param1:Object) : void
      {
         txtTime.text = param1.show;
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.newDispatchEvent("event-click");
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btn_close");
         TimeFactory.getIns().removeTime(moduleName);
         txtTime = null;
         super.dispose();
      }
   }
}

