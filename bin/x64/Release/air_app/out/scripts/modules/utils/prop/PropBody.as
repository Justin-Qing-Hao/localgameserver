package modules.utils.prop
{
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.vo.players.ItemVo;
   import modules.basic.BasicSprite;
   import org.moon.TextManager;
   
   public class PropBody extends BasicSprite
   {
      
      private var propBg:MovieClip;
      
      private var _pos:int;
      
      private var _prop:Prop;
      
      private var curClickNum:uint = 0;
      
      private var resetClickNumTimer:uint;
      
      private var _isDoubleClick:Boolean = false;
      
      private var numTxt:TextField;
      
      private var _icon:DisplayObject;
      
      public var rect:Rectangle;
      
      public var data:Object = {};
      
      public var isCenter:Boolean = true;
      
      public function PropBody(param1:MovieClip)
      {
         super();
         this.propBg = param1;
         this.propBg.gotoAndStop(1);
         this.addChild(param1);
         this.rect = new Rectangle(0,0,param1.width,param1.height);
         createNumTxt();
      }
      
      private function createNumTxt() : void
      {
         var _loc1_:int = 50;
         var _loc2_:int = 14;
         numTxt = TextManager.createTextField(0,0,_loc1_,_loc2_,"right",12,16777215);
      }
      
      public function addEvent() : void
      {
         this.buttonMode = true;
         this.useHandCursor = true;
         this.addEventListener("click",checkIsDoubleClick);
         this.addEventListener("mouseOver",checkIsDoubleClick);
      }
      
      public function removeEvent() : void
      {
         this.buttonMode = false;
         this.useHandCursor = false;
         this.removeEventListener("click",checkIsDoubleClick);
         this.removeEventListener("mouseOver",checkIsDoubleClick);
      }
      
      private function checkIsDoubleClick(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         if(event.type == "click")
         {
            if(_isDoubleClick)
            {
               if(curClickNum == 0)
               {
                  curClickNum = curClickNum + 1;
                  this.resetClickNumTimer = setTimeout(function(param1:PropBody):void
                  {
                     param1.curClickNum = 0;
                     param1.newDispatchEvent("click");
                  },200,this);
               }
               else if(curClickNum == 1)
               {
                  clearTimeout(this.resetClickNumTimer);
                  this.newDispatchEvent("doubleClick",false);
                  curClickNum = 0;
               }
            }
            else
            {
               this.newDispatchEvent("click");
            }
         }
         else if(event.type == "mouseOver")
         {
            this.newDispatchEvent("mouseOver");
         }
      }
      
      public function addProp(param1:Prop) : void
      {
         removeProp();
         _prop = param1;
         _prop.isCenter = isCenter;
         this.addChild(_prop);
         this.propBg.gotoAndStop(param1.Quality.quality + 2);
         setPropCenter();
         this.newDispatchEvent("add");
      }
      
      public function removeProp() : void
      {
         removeNumText();
         if(_prop)
         {
            _prop.removeFromParent(true);
            _prop = null;
         }
         this.propBg.gotoAndStop(1);
         this.newDispatchEvent("remove");
      }
      
      public function addPropByItemVo(param1:ItemVo) : void
      {
         if(!param1)
         {
            return;
         }
         removeProp();
         var _loc2_:Prop = new Prop(param1.id);
         _loc2_.itemVo = param1;
         addProp(_loc2_);
         removeNumText();
         if(_loc2_.itemType == "item" || _loc2_.itemType == "petBtlFuLu" || _loc2_.itemType == "petBtlTianFu")
         {
            addNumText(param1.count);
         }
      }
      
      private function removeNumText() : void
      {
         numTxt.text = "";
      }
      
      private function addNumText(param1:int) : void
      {
         if(param1 > 0)
         {
            numTxt.text = param1.toString();
            setNumTxtSeat();
            this.addChild(numTxt);
         }
      }
      
      private function setNumTxtSeat() : void
      {
         numTxt.x = propBg.width - numTxt.width - 4;
         numTxt.y = propBg.height - numTxt.height + 1;
      }
      
      public function addFenShu(param1:String, param2:uint = 16777215) : void
      {
         this.addChild(numTxt);
         numTxt.textColor = param2;
         numTxt.text = param1;
         this.setNumTxtSeat();
      }
      
      public function addFzFm(param1:int, param2:int) : void
      {
         var _loc3_:uint = param1 >= param2 ? 62470 : 16766976;
         this.addFenShu(param1 + "/" + param2,_loc3_);
      }
      
      public function setShowConsume(param1:ConsumeVo) : void
      {
         this.addFenShu(param1.numFormat,param1.colorItem);
      }
      
      public function addGlowFilter(param1:uint = 0) : void
      {
         var _loc2_:GlowFilter = new GlowFilter(param1,1,3,3,4);
         numTxt.filters = [_loc2_];
      }
      
      public function setNumTxtPosByOff(param1:Number, param2:Number) : void
      {
         numTxt.x += param1;
         numTxt.y += param2;
      }
      
      public function getNumTxtString() : String
      {
         return numTxt.text;
      }
      
      public function get pos() : int
      {
         return _pos;
      }
      
      public function set pos(param1:int) : void
      {
         _pos = param1;
      }
      
      public function get prop() : Prop
      {
         return _prop;
      }
      
      public function setProp(param1:Prop) : void
      {
         _prop = param1;
         setPropCenter();
      }
      
      public function setPropCenter() : void
      {
         if(isCenter)
         {
            if(prop.getIcon())
            {
               prop.x = this.rect.width - prop.getIcon().width >> 1;
               prop.y = this.rect.height - prop.getIcon().height >> 1;
            }
         }
      }
      
      public function get hasProp() : Boolean
      {
         return _prop != null;
      }
      
      public function resetPropBody(param1:MovieClip, param2:int = 0, param3:int = 0) : void
      {
         if(propBg)
         {
            this.removeChild(propBg);
            propBg = null;
         }
         propBg = param1;
         propBg.x = param2;
         propBg.y = param3;
         this.addChildAt(propBg,0);
      }
      
      public function getPropBg() : MovieClip
      {
         return propBg;
      }
      
      public function get isDoubleClick() : Boolean
      {
         return _isDoubleClick;
      }
      
      public function set isDoubleClick(param1:Boolean) : void
      {
         _isDoubleClick = param1;
      }
      
      public function get icon() : DisplayObject
      {
         return _icon;
      }
      
      public function addIcon(param1:DisplayObject, param2:Number = 0, param3:Number = 0) : void
      {
         _icon = param1;
         _icon.x = param2;
         _icon.y = param3;
         this.addChild(param1);
      }
      
      public function addEquipName(param1:String) : void
      {
         var _loc2_:TextField = TextManager.createTextField(0,0,36,22,"center",14,14995392,false);
         _loc2_.text = param1;
         var _loc3_:Number = 61 - _loc2_.width >> 1;
         addIcon(_loc2_,_loc3_,19);
      }
      
      public function removeIcon() : void
      {
         if(_icon && this.contains(_icon))
         {
            this.removeChild(_icon);
            _icon = null;
         }
      }
      
      public function addBg(param1:DisplayObject, param2:Number = 0, param3:Number = 0, param4:int = 0) : void
      {
         param1.x = param2;
         param1.y = param3;
         this.addChildAt(param1,param4);
      }
      
      public function setPosition(param1:Number, param2:Number) : void
      {
         this.x = param1;
         this.y = param2;
      }
      
      override public function dispose() : void
      {
         removeEvent();
         this.removeChildAll(true);
         propBg = null;
         _prop = null;
         data = null;
         super.dispose();
      }
   }
}

