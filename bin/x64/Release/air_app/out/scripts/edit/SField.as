package edit
{
   import com.bit101.components.CheckBox;
   import com.bit101.components.ComboBox;
   import com.bit101.components.HBox;
   import com.bit101.components.InputText;
   import com.bit101.components.Label;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import models.GameEvent;
   
   public class SField extends HBox
   {
      
      public static var tip:Label = new Label();
      
      private var label:String;
      
      private var data:*;
      
      private var t:InputText;
      
      private var field:String;
      
      private var type:String;
      
      private var _combox:ComboBox;
      
      public function SField(param1:String, param2:String, param3:*, param4:String, param5:*, param6:DisplayObjectContainer = null, param7:Number = 0, param8:Number = 0)
      {
         var b:Label;
         var pb:SButton;
         var checkbox:CheckBox;
         var s:Shape;
         var label:String = param1;
         var field:String = param2;
         var value:* = param3;
         var type:String = param4;
         var data:* = param5;
         var parent:DisplayObjectContainer = param6;
         var xpos:Number = param7;
         var ypos:Number = param8;
         super(parent,xpos,ypos);
         this.type = type;
         this.field = field;
         this.data = data;
         this.label = label;
         b = new Label(this,0,0,label);
         b.width = 160;
         if(value is Point)
         {
            value = value.x + "," + value.y;
         }
         t = new InputText(this,0,0,value);
         t.width = 100;
         t.addEventListener("change",this.onchange);
         if(label == "param")
         {
            pb = new SButton(this,0,0,"编辑",this.onOpenSkill);
         }
         else if(field == "assetLink")
         {
            pb = new SButton(this,0,0,"手选",this.onOpenAsset);
         }
         else if(field == "nextSkillId")
         {
            pb = new SButton(this,0,0,"查看",this.onOpenNextSkill);
         }
         if(STypeConst.getField(this.field) && STypeConst.getField(this.field).vt == "b")
         {
            this.removeChild(t);
            checkbox = new CheckBox(this,0,0,"",function(param1:*):void
            {
               data[field] = checkbox.selected;
            });
            checkbox.selected = this.data[field];
         }
         b.height = b.textField.height;
         s = new Shape();
         s.graphics.beginFill(0,0);
         s.graphics.drawRect(0,0,44,b.height);
         s.graphics.endFill();
         this.addChild(s);
         this.addEventListener("mouseOver",onover);
         this.addEventListener("mouseOut",onout);
      }
      
      protected function onover(param1:MouseEvent) : void
      {
         var _loc2_:String = STypeConst.hasDes(this.field);
         if(!_loc2_)
         {
            return;
         }
         STip.Show(param1.stageX,param1.stageY,_loc2_);
      }
      
      protected function onout(param1:MouseEvent) : void
      {
         STip.Hide();
      }
      
      private function onOpenAsset(param1:*) : void
      {
         this.stage.dispatchEvent(new GameEvent("openSkillAsset",this.data));
      }
      
      private function onOpenSkill(param1:*) : void
      {
         this.stage.dispatchEvent(new Event("openSkillParam"));
      }
      
      private function onOpenNextSkill(param1:*) : void
      {
         this.stage.dispatchEvent(new GameEvent("openNextSkillParam",this.data));
      }
      
      protected function onchange(param1:Event) : void
      {
         var _loc3_:Array = null;
         var _loc2_:* = undefined;
         if(data[this.field] is Point)
         {
            _loc3_ = t.text.split(",");
            data[this.field].x = _loc3_[0];
            data[this.field].y = _loc3_[1];
         }
         else
         {
            _loc2_ = t.text;
            if(this.type == "int")
            {
               data[this.field] = int(_loc2_);
            }
            else if(this.type == "number")
            {
               data[this.field] = Number(_loc2_);
            }
            else if(this.type == "array")
            {
               data[this.field] = t.text.split(",");
            }
            else if(this.type == "b")
            {
               data[this.field] = _loc2_ == "true" || _loc2_ == "1";
            }
            else
            {
               data[this.field] = _loc2_;
            }
         }
         trace("====" + this.label,"" + field,"" + data[this.field]);
         trace("====",JSON.stringify(this.data));
      }
      
      public function showCombobx(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(type == "c")
         {
            this.removeChild(t);
            this._combox = new ComboBox(this,0,0,"选择",param1);
            _combox.width = 180;
            _combox.addEventListener("select",onComboxSelect);
            _loc2_ = 0;
            while(_loc2_ < param1.length)
            {
               if(String(this.data[field]) == String(param1[_loc2_].value))
               {
                  _combox.selectedItem = this._combox.items[_loc2_];
               }
               _loc2_++;
            }
         }
      }
      
      protected function onComboxSelect(param1:Event) : void
      {
         var _loc2_:Object = _combox.selectedItem;
         t.text = _loc2_.value;
         onchange(null);
      }
   }
}

