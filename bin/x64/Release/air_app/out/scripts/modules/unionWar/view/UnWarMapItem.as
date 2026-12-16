package modules.unionWar.view
{
   import com.wdcgame.filters.Filter;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.union.UnionWarVo;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import modules.unionWar.model.UnionWarManager;
   import org.moon.TextManager;
   
   public class UnWarMapItem
   {
      
      private var _camp:int;
      
      private var _cfg:Object;
      
      private var b:Bitmap;
      
      private var _display:Sprite;
      
      private var dir:int;
      
      private var _mouseSprite:Sprite;
      
      private var _data:Object;
      
      private var isEdit:Boolean;
      
      private var _deployBp:Bitmap;
      
      private var _ass:AssetItem;
      
      private var _bs:Array = [];
      
      private var _topContainer:Sprite;
      
      public function UnWarMapItem(param1:Boolean, param2:Object, param3:Object, param4:BitmapData, param5:int, param6:AssetItem)
      {
         var _loc8_:Array = null;
         super();
         this._ass = param6;
         this.isEdit = param1;
         this._data = param3;
         this.dir = param5;
         this._cfg = param2.data;
         this._camp = param2.camp;
         b = new Bitmap(param4);
         if(param5 == -1)
         {
            b.scaleX = -1;
            b.x += b.width;
         }
         _display = new Sprite();
         _display.name = "UnWarMapItem" + cfg.id;
         _display.addChild(b);
         _display.mouseEnabled = false;
         _topContainer = new Sprite();
         _display.addChild(_topContainer);
         if(typeof cfg.titleLabelOffset == "string")
         {
            _loc8_ = cfg.titleLabelOffset.split(",");
            cfg.titleLabelOffset = _loc8_;
            cfg.titleLabelOffset[0] = int(cfg.titleLabelOffset[0]);
            cfg.titleLabelOffset[1] = int(cfg.titleLabelOffset[1]);
         }
         var _loc7_:TextField = createTextField(cfg.titleLabelOffset[0],cfg.titleLabelOffset[1],b.width,1,"center",15,3487029);
         _loc7_.text = this.cfg.name;
         _display.addChild(_loc7_);
         _loc7_.filters = [new GlowFilter(16777215,1,4,4,4)];
         _deployBp = new Bitmap();
         _display.addChild(_deployBp);
         createButton();
         refreshIcon();
         refreshLv();
         if(cfg.id == 1)
         {
         }
         EventManager.on("evt_buildingChangeBoss",evt_buildingChangeBoss);
         EventManager.on("evt_buildingChangeLv",evt_buildingChangeLv);
      }
      
      public function get data() : Object
      {
         return _data;
      }
      
      public function get camp() : int
      {
         return _camp;
      }
      
      public function get cfg() : Object
      {
         return _cfg;
      }
      
      protected function get unionWarVo() : UnionWarVo
      {
         return UnionManager.getIns().unionWarVo;
      }
      
      private function refreshLv() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         var _loc2_:TextField = null;
         _loc6_ = 0;
         var _loc1_:Bitmap = null;
         var _loc3_:Bitmap = null;
         if(isEdit && this.data && this.dir == 1 && data.bossIds)
         {
            _loc4_ = unionWarVo.isLeader() || unionWarVo.isManager();
            if(!_loc4_)
            {
               return;
            }
            _loc5_ = false;
            _loc6_ = 0;
            while(_loc6_ < data.bossIds.length)
            {
               if(data.bossIds[_loc6_] > 0)
               {
                  _loc5_ = true;
                  break;
               }
               _loc6_++;
            }
            _topContainer.removeChildren();
            if(!_loc5_ && this.data.lv < 1)
            {
               return;
            }
            _loc2_ = createTextField(cfg.titleLabelOffset[0],cfg.titleLabelOffset[1] - 130,this.b.width,1,"center",15,3487029);
            _loc2_.text = "LV." + this.data.lv;
            _topContainer.addChild(_loc2_);
            _loc2_.filters = [new GlowFilter(16777215,1,4,4,4)];
            _loc6_ = 0;
            while(_loc6_ < 3)
            {
               _loc1_ = getBitmap("map_item_bz1");
               _topContainer.addChild(_loc1_);
               _loc1_.x = (_loc1_.width + 4) * _loc6_ + 36;
               _loc1_.y = cfg.titleLabelOffset[1] - 98;
               _bs.push(_loc1_.bitmapData);
               if(this.data.bossIds[_loc6_] > 0)
               {
                  _loc3_ = getBitmap("map_item_bz2");
                  _topContainer.addChild(_loc3_);
                  _loc3_.x = (_loc1_.width + 4) * _loc6_ + 36;
                  _loc3_.y = cfg.titleLabelOffset[1] - 98;
                  _bs.push(_loc3_.bitmapData);
               }
               _loc6_++;
            }
         }
      }
      
      private function refreshIcon() : void
      {
         var _loc2_:String = null;
         var _loc1_:Array = null;
         var _loc4_:String = null;
         _loc4_ = null;
         var _loc3_:Boolean = false;
         var _loc5_:int = 0;
         if(_cfg.type == 2 && !isEdit)
         {
            if(data && data.length >= 3)
            {
               _loc4_ = AssetsURL.getIconUrl("unionWar/challenge.png");
               AssetManager.getIns().loadAsset(_loc4_,"pic",onc3);
               if(data.length >= 3)
               {
                  _loc2_ = this._cfg.iconArr[this._camp - 1];
                  _loc1_ = _loc2_.split(".");
                  _loc2_ = _loc1_[0] + "_1." + _loc1_[1];
                  _loc4_ = AssetsURL.getIconUrl("unionWar/" + _loc2_);
                  AssetManager.getIns().loadAsset(_loc4_,"pic",onLoadNewIcon);
               }
            }
         }
         else if(cfg.type == 1)
         {
            if(isEdit)
            {
               if(data)
               {
                  data.bossIds ||= [];
                  if(data.bossIds.length > 0)
                  {
                     _loc3_ = false;
                     _loc5_ = 0;
                     while(_loc5_ < data.bossIds.length)
                     {
                        if(data.bossIds[_loc5_] > 0)
                        {
                           _loc3_ = true;
                           break;
                        }
                        _loc5_++;
                     }
                     if(_loc3_)
                     {
                        _loc4_ = AssetsURL.getIconUrl("unionWar/deploy.png");
                        AssetManager.getIns().loadAsset(_loc4_,"pic",onc3);
                     }
                  }
               }
            }
            else if(dir == -1 && data.score > 0)
            {
               _loc4_ = AssetsURL.getIconUrl("unionWar/challenge.png");
               AssetManager.getIns().loadAsset(_loc4_,"pic",onc32);
            }
            else if(dir == 1 && data > 0)
            {
               _loc4_ = AssetsURL.getIconUrl("unionWar/challenge.png");
               AssetManager.getIns().loadAsset(_loc4_,"pic",onc32);
            }
         }
      }
      
      private function evt_buildingChangeBoss(param1:Object) : void
      {
         if(this.camp == UnionWarManager.getIns().myCamp)
         {
            if(param1.cfg.id == this.cfg.id)
            {
               if(_deployBp.bitmapData)
               {
                  _deployBp.bitmapData.dispose();
               }
               this.data.bossIds = param1.data.bossIds;
               this.data.lv = param1.data.lv;
               refreshIcon();
               refreshLv();
            }
         }
      }
      
      private function evt_buildingChangeLv(param1:Object) : void
      {
         if(this.camp == UnionWarManager.getIns().myCamp)
         {
            if(param1.cfg.id == this.cfg.id)
            {
               this.data.lv = param1.data.lv;
               refreshLv();
            }
         }
      }
      
      private function onLoadNewIcon(... rest) : void
      {
         if(!_display)
         {
            return;
         }
         var _loc2_:AssetItem = rest[0];
         this.b.bitmapData = _loc2_.bitmap.bitmapData.clone();
      }
      
      private function onc3(... rest) : void
      {
         if(!_display)
         {
            return;
         }
         var _loc3_:AssetItem = rest[0];
         var _loc2_:Bitmap = _loc3_.bitmap;
         _deployBp.bitmapData = _loc2_.bitmapData.clone();
      }
      
      private function onc32(... rest) : void
      {
         if(!_display)
         {
            return;
         }
         var _loc4_:AssetItem = rest[0];
         var _loc3_:Bitmap = _loc4_.bitmap;
         var _loc2_:Bitmap = new Bitmap(_loc3_.bitmapData.clone());
         _display.addChild(_loc2_);
      }
      
      private function createButton() : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc1_:Number = NaN;
         var _loc4_:Number = NaN;
         _loc4_ = 0;
         _loc3_ = 0;
         _loc2_ = _display.width;
         _loc1_ = _display.height;
         if(cfg.type == 3)
         {
            _loc4_ = 321;
            _loc3_ = 37;
            _loc2_ = 240;
            _loc1_ = 260;
            if(dir == -1)
            {
               _loc4_ -= _loc2_;
            }
         }
         _mouseSprite = new Sprite();
         _mouseSprite.buttonMode = true;
         _mouseSprite.graphics.beginFill(0,0);
         _mouseSprite.graphics.drawRect(_loc4_,_loc3_,_loc2_,_loc1_);
         _mouseSprite.graphics.endFill();
         _display.addChild(_mouseSprite);
         _mouseSprite.addEventListener("mouseOver",onover);
         _mouseSprite.addEventListener("mouseOut",onout);
         _mouseSprite.addEventListener("mouseUp",onup);
      }
      
      protected function onup(param1:MouseEvent) : void
      {
         EventManager.emit("evt_UnWarMapItemClick",{
            "cfg":cfg,
            "camp":this.camp,
            "data":this.data
         });
      }
      
      protected function onover(param1:MouseEvent) : void
      {
         b.filters = [Filter.unwarMapItemFilter];
      }
      
      protected function onout(param1:MouseEvent) : void
      {
         b.filters = null;
      }
      
      protected function createTextField(param1:int, param2:int, param3:int = 1, param4:int = 1, param5:String = "center", param6:int = 16, param7:uint = 6233605, param8:Boolean = false, param9:uint = 0, param10:String = "") : TextField
      {
         var _loc11_:TextField = TextManager.createTextField(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         _loc11_.text = param10;
         return _loc11_;
      }
      
      public function getBitmap(param1:String) : Bitmap
      {
         var _loc3_:Class = getClass(param1);
         var _loc2_:BitmapData = new _loc3_();
         return new Bitmap(_loc2_);
      }
      
      public function getClass(param1:String) : Class
      {
         return _ass.getClass(param1) as Class;
      }
      
      public function get display() : Sprite
      {
         return _display;
      }
      
      public function destroy() : void
      {
         var _loc1_:int = 0;
         _mouseSprite.removeEventListener("mouseOver",onover);
         _mouseSprite.removeEventListener("mouseOut",onout);
         _mouseSprite.removeEventListener("mouseUp",onup);
         _mouseSprite.graphics.clear();
         _mouseSprite = null;
         _display.removeChildren();
         _display = null;
         b.bitmapData.dispose();
         if(_bs)
         {
            _loc1_ = 0;
            while(_loc1_ < _bs.length)
            {
               _bs[_loc1_].dispose();
               _loc1_++;
            }
            _bs.length = 0;
            _bs = null;
         }
         b = null;
         _cfg = null;
         EventManager.off("evt_buildingChangeBoss",evt_buildingChangeBoss);
         EventManager.off("evt_buildingChangeLv",evt_buildingChangeLv);
      }
   }
}

