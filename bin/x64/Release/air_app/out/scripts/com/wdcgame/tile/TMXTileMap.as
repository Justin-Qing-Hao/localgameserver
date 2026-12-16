package com.wdcgame.tile
{
   import com.wdcgame.engine.animation.MovieClipAdvance;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ImageLayerVO;
   import com.wdcgame.tile.model.LayerVO;
   import com.wdcgame.tile.model.ObjectLayerVO;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.tile.model.TileLayerVO;
   import com.wdcgame.tile.model.Tileset;
   import com.wdcgame.tile.utils.TMXResource;
   import com.wdcgame.utils.Base64;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedSuperclassName;
   
   public class TMXTileMap extends EventDispatcher
   {
      
      public static const ORIENTATION_NORMAL:String = "orientation";
      
      public static const ORIENTATION_ISO:String = "isometric";
      
      public static const LAYER_WALKABLE:String = "walkable";
      
      private var _mapHeight:int;
      
      private var _mapWidth:int;
      
      private var _tileHeight:int;
      
      private var _tileWidth:int;
      
      private var _XML:XML;
      
      private var _layers:Vector.<TMXLayer>;
      
      protected var _tilesets:Vector.<Tileset>;
      
      protected var _path:String;
      
      private var _tileInd:int;
      
      protected var _imgTotal:uint = 0;
      
      protected var _imgInd:uint = 0;
      
      private var _layerVos:Vector.<LayerVO>;
      
      private var _needDrawLayer:Array;
      
      private var _objectLayers:Vector.<ObjectLayerVO>;
      
      public var standAlone:Boolean;
      
      private var _needLoadAssets:Array = [];
      
      private var mouseEnabled:Boolean;
      
      private var _orientation:String;
      
      private var _display:Sprite = new Sprite();
      
      public var properties:Dictionary;
      
      private var _layer4:Sprite = new Sprite();
      
      private var _layer3:Sprite = new Sprite();
      
      private var _layer2:Sprite = new Sprite();
      
      private var _layer1:Sprite = new Sprite();
      
      public var onlyParse:Boolean;
      
      private var tmxRes:TMXResource;
      
      public function TMXTileMap()
      {
         super();
         _layers = new Vector.<TMXLayer>();
         _objectLayers = new Vector.<ObjectLayerVO>();
         _layerVos = new Vector.<LayerVO>();
      }
      
      public function get layer4() : Sprite
      {
         return _layer4;
      }
      
      public function get layer3() : Sprite
      {
         return _layer3;
      }
      
      public function get layer2() : Sprite
      {
         return _layer2;
      }
      
      public function get layer1() : Sprite
      {
         return _layer1;
      }
      
      public function get Display() : Sprite
      {
         return _display;
      }
      
      public function get needLoadAssets() : Array
      {
         return _needLoadAssets;
      }
      
      public function load(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = param1.split("/");
         _path = "";
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length - 1)
         {
            _path += _loc3_[_loc2_] + "/";
            _loc2_++;
         }
         AssetManager.getIns().loadAsset(param1,"bytes",onC);
      }
      
      private function onC(param1:AssetItem, param2:Number) : void
      {
         trace("地图加载完成)=",param1.url);
         var _loc3_:ByteArray = param1.data;
         parse(XML(_loc3_.toString()));
         param1.destory();
      }
      
      public function parse(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc4_:int = 0;
         _XML = param1;
         _mapWidth = _XML.@width;
         _mapHeight = _XML.@height;
         _tileHeight = _XML.@tileheight;
         _tileWidth = _XML.@tilewidth;
         _orientation = _XML.@orientation;
         _tilesets = new Vector.<Tileset>();
         properties = new Dictionary();
         for each(var _loc3_:XML in param1.properties.property)
         {
            properties[String(_loc3_.@name)] = String(_loc3_.@value);
         }
         for each(_loc2_ in param1.children())
         {
            initChildern(_loc2_);
         }
         _loc4_ = 0;
         while(_loc4_ < _layerVos.length)
         {
            _loc4_++;
         }
         if(standAlone == false)
         {
            initTileAsset();
         }
      }
      
      public function setTileBitmapData(param1:String, param2:BitmapData) : void
      {
         if(!_tilesets)
         {
            throw new Error("还没有parse ");
         }
         for each(var _loc3_:Tileset in _tilesets)
         {
            if(_loc3_.image == param1)
            {
               _loc3_.bitmapData = param2;
               break;
            }
         }
      }
      
      private function initChildern(param1:XML) : void
      {
         var _loc3_:String = param1.name();
         var _loc2_:String = param1.@name;
         switch(_loc3_)
         {
            case "tileset":
               if(!onlyParse)
               {
                  parseTileset(param1);
               }
               break;
            case "layer":
               parseTileLayer(param1);
               break;
            case "objectgroup":
               parseObjectLayer(param1);
               break;
            case "imagelayer":
               parseImageLayer(param1);
         }
      }
      
      private function initTileAsset() : void
      {
         loadTileaAsset();
      }
      
      private function loadTileaAsset() : void
      {
         if(_imgInd >= _tilesets.length)
         {
            DrawLayer();
            return;
         }
         var _loc2_:Tileset = _tilesets[_imgInd];
         var _loc3_:String = this._path + _loc2_.image;
         var _loc1_:Loader = new Loader();
         _loc1_.load(new URLRequest(_loc3_));
         _loc1_.contentLoaderInfo.addEventListener("ioError",onIoError);
         _loc1_.contentLoaderInfo.addEventListener("complete",onAssetLoadComplete);
      }
      
      private function onIoError(param1:IOErrorEvent) : void
      {
         trace("e: " + param1);
      }
      
      private function onAssetLoadComplete(param1:Event) : void
      {
         var _loc2_:Bitmap = LoaderInfo(param1.currentTarget).loader.content as Bitmap;
         var _loc3_:BitmapData = _loc2_.bitmapData;
         _tilesets[_imgInd].bitmapData = _loc3_;
         _imgInd = _imgInd + 1;
         loadTileaAsset();
      }
      
      private function parseTileset(param1:XML) : void
      {
         var _loc2_:Tileset = new Tileset();
         _loc2_.buildFormXMLAttr(param1);
         _tilesets.push(_loc2_);
         _needLoadAssets.push(_loc2_.image);
      }
      
      public function setTmxResource(param1:TMXResource) : void
      {
         var _loc9_:BitmapData = null;
         var _loc3_:LayerVO = null;
         var _loc5_:Object = null;
         var _loc10_:int = 0;
         var _loc2_:Object = null;
         var _loc4_:Class = null;
         var _loc8_:String = null;
         var _loc7_:Boolean = false;
         this.tmxRes = param1;
         parse(param1.tmx);
         if(!_tilesets)
         {
            throw new Error("还没有parse ");
         }
         for each(var _loc6_:Tileset in _tilesets)
         {
            _loc9_ = param1.getTileBdByName(_loc6_.name);
            _loc6_.bitmapData = _loc9_;
         }
         _loc10_ = 0;
         while(_loc10_ < _layerVos.length)
         {
            _loc3_ = _layerVos[_loc10_];
            if(_loc3_.type == "imagelayer")
            {
               _loc2_ = param1.getImageByName(ImageLayerVO(_loc3_).source,_loc3_.name);
               if(_loc2_ is BitmapData)
               {
                  ImageLayerVO(_layerVos[_loc10_]).bd = _loc2_ as BitmapData;
               }
               else
               {
                  _loc4_ = _loc2_ as Class;
                  if(_loc4_)
                  {
                     _loc5_ = new _loc4_();
                     _loc8_ = getQualifiedSuperclassName(_loc5_);
                     if(_loc8_ == "flash.display::BitmapData")
                     {
                        ImageLayerVO(_layerVos[_loc10_]).bd = _loc5_ as BitmapData;
                     }
                     else if(_loc8_ == "flash.display::MovieClip")
                     {
                        _loc7_ = true;
                        if(_loc3_.properties.hasOwnProperty("loop"))
                        {
                           _loc7_ = Boolean(_loc3_.properties.loop);
                        }
                        new MovieClipAdvance(_loc5_ as MovieClip,_loc7_);
                        ImageLayerVO(_layerVos[_loc10_]).displayObject = _loc5_ as DisplayObject;
                     }
                  }
               }
            }
            _loc10_++;
         }
      }
      
      private function parseTileLayer(param1:XML) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:TileLayerVO = new TileLayerVO();
         _loc4_.buildFormXMLAttr(param1);
         _loc4_.tileWidth = this._tileWidth;
         _loc4_.tileHeight = this._tileHeight;
         var _loc3_:String = param1.data;
         var _loc5_:ByteArray = Base64.decodeToByteArray(_loc3_);
         _loc5_.uncompress();
         _loc5_.endian = "littleEndian";
         _loc4_.grid = [];
         _loc7_ = 0;
         while(_loc7_ < _loc4_.height)
         {
            _loc4_.grid[_loc7_] = [];
            _loc6_ = 0;
            while(_loc6_ < _loc4_.width)
            {
               _loc2_ = _loc5_.readInt();
               _loc4_.grid[_loc7_][_loc6_] = _loc2_;
               _loc6_++;
            }
            _loc7_++;
         }
         _loc4_.type = "tile";
         _loc5_.clear();
         _loc5_ = null;
         _layerVos.push(_loc4_);
      }
      
      private function parseImageLayer(param1:XML) : void
      {
         var _loc2_:ImageLayerVO = new ImageLayerVO();
         _loc2_.buildFormXMLAttr(param1);
         _loc2_.type = "imagelayer";
         _layerVos.push(_loc2_);
         if(!onlyParse)
         {
            _needLoadAssets.push(_loc2_.source);
         }
      }
      
      private function parseObjectLayer(param1:XML) : void
      {
         var _loc2_:ObjectLayerVO = new ObjectLayerVO();
         _loc2_.buildFormXMLAttr(param1);
         _loc2_.type = "objectgroup";
         _objectLayers.push(_loc2_);
         _layerVos.push(_loc2_);
      }
      
      public function DrawLayer() : void
      {
         var _loc3_:TMXLayer = null;
         var _loc4_:int = 0;
         var _loc2_:LayerVO = null;
         var _loc1_:Class = null;
         _layers = new Vector.<TMXLayer>();
         _loc4_ = 0;
         while(_loc4_ < _layerVos.length)
         {
            _loc2_ = _layerVos[_loc4_];
            _loc1_ = getDataLayerClass(_loc2_);
            _loc3_ = new _loc1_();
            _loc3_.name = _loc2_.name;
            _loc3_.buildFromLayerVo(_loc2_,_tilesets,_orientation);
            _loc3_.x = _loc2_.offsetx;
            _loc3_.y = _loc2_.offsety;
            _layers.push(_loc3_);
            _loc3_.StartPositon = new Vector2D(_loc3_.x,_loc3_.y);
            if(_loc2_.properties.hasOwnProperty("layer"))
            {
               addToLayer(_loc3_,_loc2_.properties["layer"],_loc2_.properties["speedX"],_loc2_.properties["speedY"]);
            }
            else
            {
               _display.addChild(_loc3_);
            }
            _loc4_++;
         }
         dispatchEvent(new Event("complete"));
         DebugGrid();
      }
      
      private function addToLayer(param1:TMXLayer, param2:int, param3:Number, param4:Number) : void
      {
         this["layer" + param2].addChild(param1);
      }
      
      public function DebugGrid() : void
      {
         var _loc3_:Shape = null;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         if(this._orientation == "isometric")
         {
            _loc3_ = new Shape();
            this.Display.addChild(_loc3_);
            _loc3_.graphics.lineStyle(0.1,13421772);
            _loc6_ = 0;
            while(_loc6_ < this._mapHeight + 1)
            {
               _loc7_ = (this._mapHeight - _loc6_) * this._tileWidth / 2;
               _loc5_ = _loc6_ * this._tileHeight / 2;
               _loc1_ = _loc7_ + this._mapWidth * this._tileWidth / 2;
               _loc2_ = _loc5_ + this._mapWidth * this._tileHeight / 2;
               _loc3_.graphics.moveTo(_loc7_,_loc5_);
               _loc3_.graphics.lineTo(_loc1_,_loc2_);
               _loc6_++;
            }
            _loc4_ = 0;
            while(_loc4_ < this._mapWidth + 1)
            {
               _loc7_ = this._mapHeight * this._tileWidth / 2 + _loc4_ * _tileWidth / 2;
               _loc5_ = _loc4_ * this._tileHeight / 2;
               _loc1_ = _loc4_ * this._tileWidth / 2;
               _loc2_ = _loc5_ + this._mapHeight * this._tileHeight / 2;
               _loc3_.graphics.moveTo(_loc7_,_loc5_);
               _loc3_.graphics.lineTo(_loc1_,_loc2_);
               _loc4_++;
            }
         }
      }
      
      protected function getDataLayerClass(param1:LayerVO) : Class
      {
         return TMXLayer;
      }
      
      public function get layers() : Vector.<TMXLayer>
      {
         return _layers;
      }
      
      public function get objectLayers() : Vector.<ObjectLayerVO>
      {
         return _objectLayers;
      }
      
      public function get MouseEnabled() : Boolean
      {
         return mouseEnabled;
      }
      
      public function set MouseEnabled(param1:Boolean) : void
      {
         mouseEnabled = param1;
         this._display.mouseEnabled = this._display.mouseChildren = false;
      }
      
      public function getObjectLayerByName(param1:String) : ObjectLayerVO
      {
         var _loc3_:int = 0;
         var _loc2_:ObjectLayerVO = null;
         _loc3_ = 0;
         while(_loc3_ < _objectLayers.length)
         {
            _loc2_ = _objectLayers[_loc3_];
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getObjectVo(param1:Vector.<ObjectVO>, param2:String) : ObjectVO
      {
         var _loc4_:int = 0;
         var _loc3_:ObjectVO = null;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_];
            if(_loc3_.name == param2)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         layer1.removeChildren();
         layer2.removeChildren();
         layer3.removeChildren();
         layer4.removeChildren();
         this._display.removeChildren();
         _loc2_ = 0;
         while(_loc2_ < _layers.length)
         {
            _layers[_loc2_].destroy();
            _loc2_++;
         }
         _loc1_ = 0;
         while(_loc1_ < _layerVos.length)
         {
            _layerVos[_loc1_].Destroy();
            _loc1_++;
         }
         _layerVos.length = 0;
         _layerVos = null;
         _layers.splice(0,_layers.length);
         _layers = null;
         _XML = null;
         if(_tilesets)
         {
            _tilesets.splice(0,_tilesets.length - 1);
         }
         _tilesets = null;
         if(tmxRes)
         {
            tmxRes.destroy();
         }
         tmxRes = null;
         _layer1 = null;
         _layer2 = null;
         _layer3 = null;
         _layer4 = null;
      }
      
      public function getBound() : Rectangle
      {
         return new Rectangle(0,0,_mapWidth * _tileWidth,_mapHeight * _tileHeight);
      }
      
      public function GetLayerByName(param1:String) : TMXLayer
      {
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         _loc3_ = 0;
         while(_loc3_ < _layers.length)
         {
            _loc2_ = _layers[_loc3_];
            if(!_loc2_.deleted)
            {
               if(_loc2_.name == param1)
               {
                  return _loc2_;
               }
            }
            _loc3_++;
         }
         return null;
      }
      
      public function GetLayerByNames(param1:String) : Array
      {
         var _loc4_:int = 0;
         var _loc2_:TMXLayer = null;
         var _loc3_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _layers.length)
         {
            _loc2_ = _layers[_loc4_];
            if(!_loc2_.deleted)
            {
               if(_loc2_.name == param1)
               {
                  _loc3_.push(_loc2_);
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function DrawNape() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TMXLayer = null;
         _loc2_ = 0;
         while(_loc2_ < this.layers.length)
         {
            _loc1_ = this.layers[_loc2_];
            if(_loc1_.name == "Ground" || _loc1_.name == "Floor" || _loc1_.name == "Wall" || _loc1_.name == "MEdge")
            {
               Nape.Ins.shapeFactory.createByTmxLayer(_loc1_.layerVo as ObjectLayerVO,1);
            }
            _loc2_++;
         }
      }
      
      public function UpdateFrontLayerOpacity(param1:Rectangle, param2:Vector.<GameObject>) : void
      {
         var _loc11_:DisplayObject = null;
         var _loc15_:TMXLayer = null;
         var _loc8_:String = null;
         var _loc3_:Array = null;
         var _loc4_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Array = null;
         var _loc5_:int = 0;
         var _loc7_:Rectangle = null;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc12_:Number = 1;
         while(_loc10_ < layer4.numChildren)
         {
            _loc11_ = layer4.getChildAt(_loc10_);
            if(_loc11_ is TMXLayer)
            {
               _loc15_ = _loc11_ as TMXLayer;
               if(_loc15_.layerVo.properties.hasOwnProperty("barrierAlpha"))
               {
                  _loc12_ = Number(_loc15_.layerVo.properties["barrierAlpha"]);
                  _loc8_ = _loc15_.layerVo.properties.noTriggerTags;
                  if(_loc8_ && _loc8_ != "")
                  {
                     _loc3_ = _loc8_.split(";");
                  }
                  _loc4_ = 1;
                  if(_loc15_.layerVo.properties.hasOwnProperty("barrierOutAlpha"))
                  {
                     _loc4_ = Number(_loc15_.layerVo.properties["barrierOutAlpha"]);
                  }
                  _loc13_ = 0;
                  _loc14_ = [];
                  _loc5_ = 0;
                  while(_loc5_ < param2.length)
                  {
                     if(!(param2[_loc5_].campId < 1 || param2[_loc5_].tags.indexOf("magicWeapon") > -1))
                     {
                        _loc7_ = new Rectangle(param2[_loc5_].Position.x - 40,param2[_loc5_].Position.y - 80,80,80);
                        if(_loc11_.getBounds(_loc11_.parent).intersects(_loc7_))
                        {
                           _loc14_.push(param2[_loc5_]);
                        }
                     }
                     _loc5_++;
                  }
                  _loc6_ = 0;
                  while(_loc6_ < _loc14_.length)
                  {
                     if(_loc3_)
                     {
                        _loc9_ = 0;
                        while(_loc9_ < _loc3_.length)
                        {
                           if(_loc14_[_loc6_].tags.indexOf(_loc3_[_loc9_]) <= -1)
                           {
                              _loc4_ = _loc12_;
                              break;
                           }
                           _loc9_++;
                        }
                     }
                     else
                     {
                        _loc4_ = _loc12_;
                     }
                     _loc6_++;
                  }
                  _loc14_ = null;
                  _loc11_.alpha = _loc4_;
               }
            }
            _loc10_++;
         }
      }
      
      public function UpdatePos(param1:Number, param2:Number, param3:Number) : void
      {
         var _loc6_:int = 0;
         var _loc5_:TMXLayer = null;
         var _loc4_:Point = null;
         _loc4_ = null;
         _loc6_ = 0;
         while(_loc6_ < _layers.length)
         {
            _loc5_ = _layers[_loc6_];
            if(!_loc5_.deleted)
            {
               _loc5_.x = _loc5_.StartPositon.x - param1 * _loc5_.SpeeX / param3;
               _loc5_.y = _loc5_.StartPositon.y - param2 * _loc5_.SpeeY / param3;
               if(_loc5_.layerVo.properties.hasOwnProperty("isFixedX"))
               {
                  if(_loc5_.layerVo.properties.isFixedX == true)
                  {
                     _loc4_ = _loc5_.localToGlobal(new Point());
                     _loc5_.x = -(_loc4_.x + _loc5_.StartPositon.x);
                  }
               }
               if(_loc5_.layerVo.properties.hasOwnProperty("isFixedY"))
               {
                  if(_loc5_.layerVo.properties.isFixedY == true)
                  {
                     _loc4_ = _loc5_.localToGlobal(new Point());
                     _loc5_.y = -(_loc4_.y + _loc5_.StartPositon.y);
                  }
               }
               if(_loc5_.layerVo.properties.hasOwnProperty("isFixedScreen"))
               {
                  if(_loc5_.layerVo.properties.isFixedScreen == true)
                  {
                     _loc5_.x = -param1;
                  }
               }
               if(_loc5_.layerVo.properties.hasOwnProperty("inside_loop"))
               {
                  _loc5_.Update();
               }
               _loc5_.MoveByInsideobj();
               _loc5_.moveItems();
            }
            _loc6_++;
         }
      }
      
      public function checkDel(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:LayerVO = null;
         _loc3_ = _layers.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = _layers[_loc3_].layerVo;
            if(_loc2_ && _loc2_.properties.hasOwnProperty("delNoScreen"))
            {
               SimpleTextLog.getIns().log2("delNoScreen","noscreen=" + param1,_loc2_.name + "=" + _loc2_.properties.delNoScreen);
               if(param1 != _loc2_.properties.delNoScreen)
               {
                  _layers[_loc3_].destroy();
                  _layers.splice(_loc3_,1);
               }
            }
            _loc3_--;
         }
      }
   }
}

