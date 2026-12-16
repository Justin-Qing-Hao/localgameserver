package org.moon.sun
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import org.moon.TextManager;
   import org.moon.tree.TreeCellRenderer;
   
   public class McTreeCellRenderer extends TreeCellRenderer
   {
      
      public static var setPaddingX:int = 0;
      
      public static var fontSize:int = 0;
      
      public static var skinData:Dictionary = new Dictionary();
      
      protected var newSkin:MovieClip;
      
      protected var iconMc:MovieClip;
      
      public function McTreeCellRenderer()
      {
         super();
      }
      
      override protected function initUI() : void
      {
         this.bg = new Sprite();
         this.addChild(this.bg);
         this.mouseArea = new Sprite();
         this.icon = new Sprite();
         paddingX = setPaddingX;
      }
      
      override protected function drawData() : void
      {
         var _loc1_:MovieClip = null;
         drawText();
         var _loc2_:Sprite = this.icon as Sprite;
         _loc2_.height = 6;
         this.labelTextField.text = this.data.label;
         this.addChild(this.labelTextField);
         if(this.hasChildNodes)
         {
            newSkin = new skinData[1]() as MovieClip;
            setPos();
         }
         else
         {
            newSkin = new skinData[2]() as MovieClip;
            if(this.data.hasCan == "true")
            {
               _loc1_ = new skinData[3]() as MovieClip;
               newSkin.addChild(_loc1_);
               newSkin.icon = _loc1_;
            }
            setPos();
         }
         newSkin.stop();
         this.addChildAt(newSkin,0);
         this.addChild(this.mouseArea);
         this._maskHeight = Math.max(this.labelTextField.height,_loc2_.height);
      }
      
      private function drawText() : void
      {
         var _loc1_:int = fontSize;
         if(!this.hasChildNodes)
         {
            _loc1_ = fontSize - 2;
         }
         this.labelTextField = TextManager.createTextField(0,0,123,25,"center",_loc1_,5251584);
      }
      
      private function setPos() : void
      {
         var _loc1_:int = 25;
         if(!this.hasChildNodes)
         {
            _loc1_ = 22;
         }
         labelTextField.x = (newSkin.width - labelTextField.width) / 2;
         labelTextField.y = (newSkin.height - _loc1_) / 2;
      }
      
      override protected function setMouseArea(param1:Number, param2:Number) : void
      {
      }
      
      override protected function setMouseOverBg() : void
      {
         newSkin.gotoAndStop(2);
      }
      
      override protected function setMouseOutBg() : void
      {
         newSkin.gotoAndStop(1);
      }
      
      override protected function setSelectedBg() : void
      {
         newSkin.gotoAndStop(3);
      }
      
      public function removeIconMc() : void
      {
         if(iconMc && this.contains(iconMc))
         {
            this.removeChild(iconMc);
         }
      }
      
      public function addIconMc(param1:MovieClip, param2:int = 0, param3:int = 0) : void
      {
         iconMc = param1;
         iconMc.gotoAndStop(1);
         iconMc.x = param2;
         iconMc.y = param3;
         this.addChild(iconMc);
      }
      
      public function get itemmc() : MovieClip
      {
         return newSkin;
      }
   }
}

