package edit
{
   import com.bit101.components.Label;
   import com.bit101.components.Panel;
   import flash.display.DisplayObjectContainer;
   import models.GameData;
   
   public class STip extends Panel
   {
      
      public static var ins:STip;
      
      private var _string:String;
      
      private var label:Label;
      
      public function STip(param1:DisplayObjectContainer = null, param2:Number = 0, param3:Number = 0)
      {
         super(param1,param2,param3);
         this.label = new Label(this,6,6,"aaa");
      }
      
      public static function Show(param1:Number, param2:Number, param3:String) : void
      {
         if(!STip.ins)
         {
            STip.ins = new STip(GameData.stage);
         }
         else
         {
            STip.ins.visible = true;
         }
         STip.ins.string = param3;
         STip.ins.x = param1;
         STip.ins.y = param2;
         GameData.stage.addChild(STip.ins);
      }
      
      public static function Hide() : void
      {
         if(STip.ins)
         {
            STip.ins.visible = false;
         }
      }
      
      public function get string() : String
      {
         return _string;
      }
      
      public function set string(param1:String) : void
      {
         _string = param1;
         this.label.text = param1;
         this.width = this.label.width + 12;
         this.height = this.label.height + 12;
      }
   }
}

