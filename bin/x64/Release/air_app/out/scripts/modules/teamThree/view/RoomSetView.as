package modules.teamThree.view
{
   import modules.basic.BasicView;
   import org.moon.InputText;
   import org.moon.event.MoonEvent;
   
   public class RoomSetView extends BasicView
   {
      
      private var txtFight:InputText;
      
      private var txtPassword:InputText;
      
      private var roomId:String;
      
      private var powerMin2:Number = 0;
      
      private var powerMax:Number = 0;
      
      public function RoomSetView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         txtFight = new InputText(411,237,205,25,"none",18);
         txtFight.setOrigin("输入想要战力",8870704);
         txtFight.maxChars = 10;
         txtFight.restrict = "0-9";
         txtFight.newAddEventListener("change",onChange);
         txtPassword = new InputText(411,285,205,25,"none",18);
         txtPassword.setOrigin("密码只可输入数字",8870704);
         txtPassword.maxChars = 6;
         txtPassword.restrict = "0-9";
         this.addChild(txtFight);
         this.addChild(txtPassword);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("roomSet");
         super.render();
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         if(Number(param1.data) < this.powerMin2)
         {
            txtFight.value = String(this.powerMin2);
         }
         else
         {
            powerMax = Number(param1.data);
            powerMax = isNaN(powerMax) ? 0 : powerMax;
         }
      }
      
      public function setData(param1:Object) : void
      {
         this.roomId = param1.room.roomId;
         this.powerMin2 = param1.vo.powerMin2;
         var _loc2_:Number = Math.max(powerMax,powerMin2);
         txtFight.setOrigin(String(_loc2_),8870704);
         txtFight.value = String(_loc2_);
      }
      
      public function get param() : Object
      {
         var _loc1_:String = isNaN(Number(txtPassword.value)) ? "" : txtPassword.value;
         var _loc2_:String = txtFight.value;
         return {
            "roomId":roomId,
            "pwd":_loc1_,
            "fightPower":_loc2_
         };
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

