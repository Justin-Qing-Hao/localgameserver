package viewers.component
{
   import com.wdcgame.engine.display.MovieButton;
   import com.wdcgame.events.MyEvent;
   import com.wdcgame.net.PlayVideServerFrame;
   import com.wdcgame.net.SimulateServerFrame;
   import com.wdcgame.wui.components.Component;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class PetTowerSpeedButton extends Component
   {
      
      private var b1:MovieButton;
      
      private var b2:MovieButton;
      
      public var speed:Number;
      
      private var isPvp:Boolean;
      
      public function PetTowerSpeedButton(param1:DisplayObject, param2:Number, param3:Number, param4:MovieClip, param5:MovieClip, param6:Number, param7:Boolean = false)
      {
         super(param1,param2,param3);
         this.isPvp = param7;
         this.speed = param6;
         b1 = new MovieButton(param4,this.onc1);
         b2 = new MovieButton(param5,this.onc2);
         b2.mc.visible = false;
         this.addChild(b1.mc);
         this.addChild(b2.mc);
      }
      
      public function Click() : void
      {
         this.onc1(null);
      }
      
      private function onc1(param1:Object) : void
      {
         if(isPvp == false)
         {
            SimulateServerFrame.getIns().SetFrameRate(this.speed);
         }
         else
         {
            PlayVideServerFrame.getIns().SetFrameRate(this.speed);
         }
         this.b1.mc.visible = false;
         this.b2.mc.visible = true;
         this.dispatchEvent(new MyEvent("speedup_open",{"speed":this.speed},true));
      }
      
      private function onc2(param1:Object) : void
      {
         if(isPvp == false)
         {
            SimulateServerFrame.getIns().SetFrameRate(0);
         }
         else
         {
            PlayVideServerFrame.getIns().SetFrameRate(0);
         }
         this.b1.mc.visible = true;
         this.b2.mc.visible = false;
         this.dispatchEvent(new Event("speedup_close",true));
      }
      
      public function hide() : void
      {
         this.b1.mc.visible = true;
         this.b2.mc.visible = false;
      }
   }
}

