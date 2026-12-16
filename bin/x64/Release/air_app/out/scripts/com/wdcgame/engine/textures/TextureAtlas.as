package com.wdcgame.engine.textures
{
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.utils.Alert;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class TextureAtlas
   {
      
      protected var _atlasXml:XML;
      
      private var mTextureRegions:Dictionary;
      
      private var mTextureFrames:Dictionary;
      
      private var mTextures:Dictionary;
      
      private var mAtlasTexture:BitmapData;
      
      protected var mTexturePivots:Dictionary;
      
      private var _textures:Vector.<BitmapData>;
      
      private var _fill:Boolean;
      
      private var _mNames:Array = [];
      
      private var _allNames:Array = [];
      
      private var _deleted:Boolean;
      
      public var manResource:ManResourceVO;
      
      public function TextureAtlas(param1:BitmapData, param2:XML = null, param3:Boolean = false)
      {
         super();
         _fill = param3;
         _atlasXml = param2;
         _textures = new Vector.<BitmapData>();
         mTextureFrames = new Dictionary();
         mTextureRegions = new Dictionary();
         mTextures = new Dictionary();
         mTexturePivots = new Dictionary();
         mAtlasTexture = param1;
         parse();
      }
      
      public function get deleted() : Boolean
      {
         return _deleted;
      }
      
      public function get Names() : Array
      {
         return _mNames;
      }
      
      public function get AllNames() : Array
      {
         return _allNames;
      }
      
      protected function parse() : void
      {
         var _loc9_:String = null;
         var _loc15_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc2_:Rectangle = null;
         var _loc6_:Rectangle = null;
         var _loc1_:String = null;
         var _loc8_:Point = new Point();
         for each(var _loc14_:XML in _atlasXml.SubTexture)
         {
            _loc9_ = _loc14_.attribute("name");
            _loc15_ = parseFloat(_loc14_.attribute("x"));
            _loc13_ = parseFloat(_loc14_.attribute("y"));
            _loc5_ = parseFloat(_loc14_.attribute("width"));
            _loc7_ = parseFloat(_loc14_.attribute("height"));
            _loc11_ = parseFloat(_loc14_.attribute("frameX"));
            _loc12_ = parseFloat(_loc14_.attribute("frameY"));
            _loc10_ = parseFloat(_loc14_.attribute("frameWidth"));
            _loc16_ = parseFloat(_loc14_.attribute("frameHeight"));
            _loc3_ = parseFloat(_loc14_.attribute("pivotX"));
            _loc4_ = parseFloat(_loc14_.attribute("pivotY"));
            _loc2_ = new Rectangle(_loc15_,_loc13_,_loc5_,_loc7_);
            _loc6_ = _loc10_ > 0 && _loc16_ > 0 ? new Rectangle(_loc11_,_loc12_,_loc10_,_loc16_) : new Rectangle(0,0,_loc5_,_loc7_);
            addRegion(_loc9_,_loc2_,_loc6_);
            if(!isNaN(_loc3_))
            {
               _loc8_ = new Point(-_loc3_,-_loc4_);
            }
            mTexturePivots[_loc9_] = _loc8_;
            _loc1_ = _loc9_.slice(0,_loc9_.length - 4);
            if(_mNames.indexOf(_loc1_) == -1)
            {
               _mNames.push(_loc1_);
            }
            _allNames.push(_loc9_);
         }
      }
      
      public function addRegion(param1:String, param2:Rectangle, param3:Rectangle = null) : void
      {
         mTextureRegions[param1] = param2;
         mTextureFrames[param1] = param3;
      }
      
      public function getTexture(param1:String) : Texture
      {
         var _loc4_:String = null;
         var _loc3_:Texture = null;
         var _loc5_:Point = null;
         var _loc2_:Rectangle = mTextureRegions[param1];
         if(_loc2_ == null)
         {
            return null;
         }
         if(!mTextures)
         {
            _loc4_ = "this.manResource=" + this.manResource ? "true" : "false";
            if(this.manResource)
            {
               _loc4_ += "Url=" + this.manResource.Url + "_isReady=" + this.manResource.isReady + "_Deleted=" + this.manResource.Deleted + "_handing=" + this.manResource.handing;
            }
            SimpleTextLog.getIns().log2("getTexture",param1,this._deleted,_loc4_);
            Alert.show("CodeErr=" + _loc4_);
         }
         if(mTextures[param1])
         {
            return mTextures[param1];
         }
         for each(var _loc6_:Texture in mTextures)
         {
            if(_loc6_.region.equals(_loc2_))
            {
               _loc3_ = _loc6_;
               break;
            }
         }
         if(!_loc3_)
         {
            _loc3_ = fromTexture(mAtlasTexture,_loc2_,mTextureFrames[param1]);
            _loc3_.region = _loc2_;
            mTextures[param1] = _loc3_;
            _loc3_.frame = new Rectangle();
            _loc5_ = getPivot(param1);
            _loc3_.pivot = _loc5_;
         }
         return _loc3_;
      }
      
      private function getPivot(param1:String) : Point
      {
         for(var _loc2_:String in mTexturePivots)
         {
            if(_loc2_.indexOf(param1) == 0)
            {
               return mTexturePivots[_loc2_];
            }
         }
         return null;
      }
      
      private function fromTexture(param1:BitmapData, param2:Rectangle, param3:Rectangle) : Texture
      {
         var _loc5_:BitmapData = null;
         if(_fill)
         {
            _loc5_ = new BitmapData(param3.width,param3.height,true,0);
            _loc5_.copyPixels(param1,param2,new Point(-param3.x,-param3.y));
         }
         else
         {
            if(param2.width == 0 || param2.width == 0)
            {
               return Texture.Empty;
            }
            _loc5_ = new BitmapData(param2.width + -param3.x,param2.height + -param3.y,true,0);
            _loc5_.copyPixels(param1,param2,new Point(-param3.x,-param3.y));
         }
         return new Texture(_loc5_);
      }
      
      public function getTextures(param1:String) : Vector.<Texture>
      {
         var _loc3_:Vector.<String> = new Vector.<String>();
         var _loc2_:Vector.<Texture> = new Vector.<Texture>();
         getNames(param1,_loc3_);
         for each(var _loc4_:String in _loc3_)
         {
            _loc2_.push(getTexture(_loc4_));
         }
         if(_loc2_.length == 0)
         {
            return null;
         }
         return _loc2_;
      }
      
      public function getNames(param1:String = "", param2:Vector.<String> = null) : Vector.<String>
      {
         for(var _loc3_:String in mTextureRegions)
         {
            if(_loc3_.indexOf(param1) == 0 && _loc3_.length == param1.length + 4)
            {
               param2.push(_loc3_);
            }
         }
         param2.sort(1);
         return param2;
      }
      
      public function dispose() : void
      {
         if(_deleted)
         {
            return;
         }
         _deleted = true;
         mAtlasTexture.dispose();
         for each(var _loc1_:Texture in mTextures)
         {
            _loc1_.dispose();
         }
         mTextures = null;
         mAtlasTexture = null;
      }
   }
}

