package com.wdcgame.tile.display
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.tile.model.ImageLayerVO;
   import com.wdcgame.tile.model.LayerVO;
   import com.wdcgame.tile.model.TileLayerVO;
   import com.wdcgame.tile.model.Tileset;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.Armature;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.IOErrorEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.DragonBoneManager;
   import models.proxys.DragonBone13Loader;
   
   public class TMXLayer extends Sprite
   {
      
      private var _type:String;
      
      private var _imgSource:String;
      
      private var _grid:Array;
      
      private var _layerWidth:int;
      
      private var _layerHeight:int;
      
      private var _path:String;
      
      private var _tilesets:Vector.<Tileset>;
      
      private var _onImageLoadComplete:Function;
      
      private var _properties:Dictionary;
      
      private var _itemIds:Array;
      
      private var _deleted:Boolean = false;
      
      private var _decorMc:MovieClip;
      
      private var _layerVo:LayerVO;
      
      private var _tiles:Vector.<Object>;
      
      private var _orientation:String;
      
      private var _bitmap:Bitmap;
      
      private var _bd:BitmapData;
      
      public var StartPositon:Vector2D;
      
      private var _bps:Vector.<Bitmap>;
      
      private var _moveInsideObj:Object;
      
      public var ars:Array = [];
      
      private var _aniPath:Array;
      
      private var _armatureGameObject:GameObject;
      
      public function TMXLayer()
      {
         super();
         _itemIds = [];
         _tiles = new Vector.<Object>();
      }
      
      public function get deleted() : Boolean
      {
         return _deleted;
      }
      
      public function get layerVo() : LayerVO
      {
         return _layerVo;
      }
      
      public function get armatureGameObject() : GameObject
      {
         return this._armatureGameObject;
      }
      
      public function get grid() : Array
      {
         return _grid;
      }
      
      public function get SpeeX() : Number
      {
         if(this.layerVo.properties.hasOwnProperty("speedX"))
         {
            return this.layerVo.properties["speedX"];
         }
         return 0;
      }
      
      public function get SpeeY() : Number
      {
         if(this.layerVo.properties.hasOwnProperty("speedY"))
         {
            return this.layerVo.properties["speedY"];
         }
         return 0;
      }
      
      public function buildFromLayerVo(param1:LayerVO, param2:Vector.<Tileset>, param3:String) : void
      {
         _orientation = param3;
         _layerVo = param1;
         _tilesets = param2;
         if(_layerVo.properties.hasOwnProperty("aniPath"))
         {
            _aniPath = _layerVo.properties.aniPath.split(",");
         }
         if(_layerVo.type == "tile")
         {
            _grid = TileLayerVO(_layerVo).grid;
            if(name != "walkable")
            {
               draw();
            }
         }
         else if(_layerVo.type == "imagelayer")
         {
            drawImage();
         }
         this.visible = param1.visible;
         this.alpha = param1.opacity;
      }
      
      private function drawImage() : void
      {
         var i:int;
         var bp:Bitmap;
         var lab:TextField;
         var tf:TextFormat;
         var url:String;
         var loader:Loader;
         if(_layerVo.properties.body == true)
         {
            return;
         }
         if(_aniPath)
         {
            buildDragon(_aniPath[0]);
            return;
         }
         if(ImageLayerVO(_layerVo).bd)
         {
            this._bps = new Vector.<Bitmap>();
            i = 0;
            while(i < ImageLayerVO(_layerVo).repeat)
            {
               bp = new Bitmap(ImageLayerVO(_layerVo).bd,"auto",true);
               addChild(bp);
               bp.x = i * bp.width;
               this._bps.push(bp);
               i = i + 1;
            }
            SimpleTextLog.getIns().DebugMem(name,ImageLayerVO(_layerVo).bd);
            return;
         }
         if(ImageLayerVO(_layerVo).displayObject)
         {
            addChild(ImageLayerVO(_layerVo).displayObject);
            if(GameData.isDevelopLocal && LevelModelManager.canFlashIds.indexOf(BattleModelManager.getIns().levelInfo.Config.id) == -1)
            {
               lab = new TextField();
               tf = new TextFormat();
               tf.color = 16777215;
               lab.defaultTextFormat = tf;
               lab.autoSize = "left";
               lab.text = "2024.7.22后新建地图不再支持fla影片动画，请改骨骼aniPath:url,骨架名";
               lab.filters = [new GlowFilter(0,1,2,2,4)];
               addChild(lab);
               setTimeout(function():void
               {
                  if(lab.parent.contains(lab))
                  {
                     lab.parent.removeChild(lab);
                  }
               },10000);
            }
            return;
         }
         url = ImageLayerVO(_layerVo).source;
         if(url == "")
         {
            return;
         }
         loader = new Loader();
         loader.load(new URLRequest(url));
         loader.contentLoaderInfo.addEventListener("ioError",ioerr);
         addChild(loader);
      }
      
      protected function ioerr(param1:IOErrorEvent) : void
      {
         trace(param1,this);
      }
      
      public function draw() : void
      {
         var _loc1_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc14_:Tileset = null;
         var _loc12_:BitmapData = null;
         var _loc7_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc10_:Point = null;
         var _loc9_:Rectangle = null;
         var _loc11_:Point = null;
         var _loc2_:Number = -_grid[0].length * this.layerVo.tileWidth / 2;
         _loc2_ = 0;
         var _loc3_:Number = -_grid.length * this.layerVo.tileHeight / 2;
         _loc3_ = 0;
         _bd = new BitmapData(_grid[0].length * this.layerVo.tileWidth,_grid.length * this.layerVo.tileHeight,true,0);
         _bitmap = new Bitmap(_bd);
         addChild(_bitmap);
         var _loc13_:int = this.layerVo.tileWidth;
         var _loc4_:int = this.layerVo.tileHeight;
         _loc8_ = 0;
         while(_loc8_ < _grid.length)
         {
            _loc5_ = 0;
            while(_loc5_ < _grid[_loc8_].length)
            {
               _loc1_ = int(_grid[_loc8_][_loc5_]);
               if(_loc1_ != 0)
               {
                  _loc14_ = getTileset(_loc1_);
                  if(_loc14_.bitmapData == null)
                  {
                     throw new Error("找不到tileset图:" + _loc14_.name);
                  }
                  _loc12_ = _loc14_.bitmapData;
                  _loc7_ = 0;
                  _loc6_ = 0;
                  _loc10_ = _loc14_.getXY(_loc1_);
                  _loc7_ = _loc10_.x;
                  _loc6_ = _loc10_.y;
                  _loc9_ = new Rectangle(_loc7_,_loc6_,this.layerVo.tileWidth,this.layerVo.tileHeight);
                  _loc11_ = new Point(_loc5_ * _loc13_,_loc8_ * _loc4_);
                  _bd.copyPixels(_loc12_,_loc9_,_loc11_);
               }
               _loc5_++;
            }
            _loc8_++;
         }
      }
      
      protected function drawTile(param1:int) : DisplayObject
      {
         var _loc4_:Tileset = getTileset(param1);
         if(_loc4_.bitmapData == null)
         {
            throw new Error("找不到tileset图:" + _loc4_.name);
         }
         var _loc3_:BitmapData = _loc4_.getBitmapData(param1);
         var _loc2_:Bitmap = new Bitmap(_loc3_);
         addChild(_loc2_);
         return _loc2_;
      }
      
      private function getTileset(param1:int) : Tileset
      {
         var _loc3_:int = 0;
         var _loc2_:Tileset = null;
         _loc3_ = 0;
         while(_loc3_ < _tilesets.length)
         {
            _loc2_ = _tilesets[_loc3_];
            if(_loc2_.contain(param1))
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return _tilesets[0];
      }
      
      public function get type() : String
      {
         return _layerVo.type;
      }
      
      public function get imgSource() : Object
      {
         return _imgSource;
      }
      
      public function get itemIds() : Array
      {
         return _itemIds;
      }
      
      public function get tilesets() : Vector.<Tileset>
      {
         return _tilesets;
      }
      
      public function get tiles() : Vector.<Object>
      {
         return _tiles;
      }
      
      protected function afterDrawTile(param1:DisplayObject) : void
      {
      }
      
      public function Update() : void
      {
         var _loc2_:Bitmap = null;
         var _loc4_:int = 0;
         var _loc1_:Bitmap = null;
         var _loc3_:int = -100;
         _loc4_ = 0;
         while(_loc4_ < this._bps.length)
         {
            _loc1_ = this._bps[_loc4_];
            _loc1_.x += Number(this.layerVo.properties.inside_speedX);
            _loc3_ = Math.max(_loc1_.x + _loc1_.width,_loc3_);
            if(_loc1_.x <= -_loc1_.width)
            {
               _loc2_ = _loc1_;
            }
            _loc4_++;
         }
         if(_loc2_)
         {
            _loc2_.x = _loc3_;
         }
      }
      
      public function MoveByInsideobj() : void
      {
         var _loc3_:int = 0;
         var _loc1_:DisplayObject = null;
         var _loc2_:Vector2D = null;
         if(this._moveInsideObj)
         {
            this._moveInsideObj.t -= GameFrame.PerTime;
            _loc3_ = 0;
            while(_loc3_ < this.numChildren)
            {
               _loc1_ = this.getChildAt(_loc3_);
               if(_loc1_)
               {
                  if(_loc1_ is GameObject)
                  {
                     _loc2_ = GameObject(_loc1_).Position.clone();
                     _loc2_.x += this._moveInsideObj.x;
                     _loc2_.y += this._moveInsideObj.y;
                     GameObject(_loc1_).setPosition(_loc2_);
                  }
                  else
                  {
                     _loc1_.x += this._moveInsideObj.x;
                     _loc1_.y += this._moveInsideObj.y;
                  }
               }
               _loc3_++;
            }
            if(this._moveInsideObj.t <= 0)
            {
               this._moveInsideObj = null;
            }
         }
      }
      
      public function destroy() : void
      {
         if(_deleted)
         {
            return;
         }
         _deleted = true;
         _layerVo.Destroy();
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         if(this._armatureGameObject)
         {
            this._armatureGameObject = null;
         }
      }
      
      public function MoveInsideBy(param1:Number, param2:Number, param3:Number) : void
      {
         this._moveInsideObj = {
            "x":param1,
            "y":param2,
            "t":param3
         };
      }
      
      public function moveItems() : void
      {
         var _loc1_:GameObject = null;
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         if(this.layerVo.properties && this.layerVo.properties.hasOwnProperty("moveItem"))
         {
            _loc1_ = GameObject.FindGameObjectByName(this.layerVo.properties.moveItem);
            if(_loc1_)
            {
               _loc3_ = _loc1_.objectVo.getCenter().x + this.x;
               _loc2_ = _loc1_.objectVo.getCenter().y + this.y;
               _loc1_.setPositionXY(_loc3_,_loc2_);
            }
         }
      }
      
      private function buildDragon(param1:String) : void
      {
         new DragonBone13Loader(AssetsURL.getMapURL(param1),onAniPathLoadComplete);
      }
      
      private function onAniPathLoadComplete() : void
      {
         var _loc1_:GameObject = null;
         var _loc2_:DragonBoneAnimator = null;
         if(deleted)
         {
            return;
         }
         var _loc3_:Armature = DragonBoneManager.getIns().getByUrlAndArmatureName(AssetsURL.getMapURL(_aniPath[0]),_aniPath[1]);
         if(_loc3_)
         {
            _loc3_.animation.play();
            _loc1_ = new GameObject();
            _loc1_.name = _aniPath[1];
            _loc1_.noZsort = true;
            if(_layerVo.properties.hasOwnProperty("noZsort"))
            {
               _loc1_.noZsort = _layerVo.properties.noZsort;
            }
            _loc2_ = new DragonBoneAnimator();
            _loc2_.addArmature(_loc3_);
            _loc1_.addComponent(_loc2_);
            this.addChild(_loc1_);
            _loc1_.start();
            this._armatureGameObject = _loc1_;
         }
      }
      
      private function onccc1(... rest) : void
      {
         var ass:AssetItem;
         var self:TMXLayer;
         var args:Array = rest;
         if(deleted)
         {
            return;
         }
         ass = args[0];
         self = this;
         DragonBoneManager.getIns().build31(ass.url,ass.data,function():void
         {
            var _loc1_:GameObject = null;
            var _loc2_:DragonBoneAnimator = null;
            if(deleted)
            {
               return;
            }
            AssetManager.getIns().addBattle(ass);
            var _loc3_:Armature = DragonBoneManager.getIns().getByUrlAndArmatureName(ass.url,_aniPath[1]);
            if(_loc3_)
            {
               _loc3_.animation.play();
               _loc1_ = new GameObject();
               _loc1_.name = this.layerVo.name;
               _loc2_ = new DragonBoneAnimator();
               _loc2_.addArmature(_loc3_);
               _loc1_.addComponent(_loc2_);
               self.addChild(_loc1_);
               _loc1_.start();
            }
         });
      }
   }
}

