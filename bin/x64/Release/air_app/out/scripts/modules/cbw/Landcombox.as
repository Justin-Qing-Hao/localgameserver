package modules.cbw
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.wui.components.Button;
   import com.ywxgame.models.manager.CardHouseManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.LandformConfigVo;
   import models.proxys.LandFormProxy;
   import modules.cardHouse.model.MapItemVo;
   import org.moon.TextManager;
   
   public class Landcombox extends Sprite
   {
      
      private var lissp:Sprite;
      
      private var _currentSelect:LandformConfigVo;
      
      private var txt_name:TextField;
      
      private var _selectedItem:Object;
      
      public function Landcombox(param1:AssetItem, param2:String)
      {
         var _loc12_:int = 0;
         var _loc11_:int = 0;
         var _loc7_:MovieClip = null;
         var _loc3_:TextField = null;
         var _loc5_:Button = null;
         super();
         this.mouseEnabled = false;
         var _loc6_:Class = param1.getClass("landfbgg") as Class;
         var _loc9_:MovieClip = new _loc6_();
         addChild(_loc9_);
         _loc9_.mouseChildren = _loc9_.mouseChildren = false;
         _loc6_ = param1.getClass("btn_xl") as Class;
         var _loc4_:Class = new _loc6_();
         this.addChild(_loc4_);
         _loc4_.x = 206;
         _loc4_.y = 5;
         txt_name = this.createTextField(87,5,116,"center",18,16777215);
         addChild(txt_name);
         txt_name.text = param2;
         var _loc8_:Array = [];
         var _loc10_:Array = CardHouseManager.getIns().maps;
         _loc12_ = 0;
         while(_loc12_ < _loc10_.length)
         {
            if(MapItemVo(_loc10_[_loc12_]).status == 1)
            {
               _loc8_.push(_loc10_[_loc12_].landformVo.id);
            }
            _loc12_++;
         }
         lissp = new Sprite();
         this.addChild(lissp);
         lissp.x = 72;
         lissp.y = 32;
         _loc6_ = param1.getClass("landcomboxitem") as Class;
         _loc11_ = 0;
         while(_loc11_ < _loc8_.length)
         {
            _loc8_[_loc11_] = LandFormProxy.getConfigById(_loc8_[_loc11_]);
            _loc7_ = new _loc6_();
            _loc3_ = createTextField(0,2,146,"center",16,16777215);
            _loc3_.text = _loc8_[_loc11_].name;
            _loc7_.addChild(_loc3_);
            _loc5_ = new Button(this.onItemClick,lissp,0,_loc11_ * 26,"");
            _loc5_.SetSkinMc(_loc7_);
            _loc5_.data = _loc8_[_loc11_];
            _loc11_++;
         }
         _loc4_.addEventListener("click",onListClick);
         lissp.visible = false;
      }
      
      public function get selectedItem() : Object
      {
         return _selectedItem;
      }
      
      public function set selectedItem(param1:Object) : void
      {
         _selectedItem = param1;
      }
      
      private function onItemClick(param1:Button) : void
      {
         _currentSelect = param1.data as LandformConfigVo;
         lissp.visible = false;
         txt_name.text = _currentSelect.name;
         selectedItem = _currentSelect.id;
         dispatchEvent(new Event("change"));
      }
      
      private function onListClick(param1:MouseEvent) : void
      {
         lissp.visible = !lissp.visible;
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6) : TextField
      {
         var _loc8_:TextField = new TextField();
         _loc8_.selectable = false;
         _loc8_.mouseEnabled = false;
         _loc8_.x = param1;
         _loc8_.y = param2;
         _loc8_.width = param3;
         var _loc9_:TextFormat = new TextFormat();
         _loc8_.embedFonts = true;
         _loc9_.leading = param7;
         _loc9_.font = TextManager.fonts[TextManager.fontName];
         _loc9_.size = param5;
         _loc9_.align = param4;
         _loc9_.color = param6;
         _loc8_.defaultTextFormat = _loc9_;
         return _loc8_;
      }
   }
}

