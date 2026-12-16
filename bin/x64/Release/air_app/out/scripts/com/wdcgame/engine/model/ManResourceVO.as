package com.wdcgame.engine.model
{
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.engine.textures.TextureAtlas;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.ParamLoader;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.VoBasic;
   import dragonBones.factories.NativeFactory;
   import dragonBones.objects.ArmatureData;
   import dragonBones.objects.DataParser;
   import dragonBones.objects.DragonBonesData;
   import dragonBones.textures.NativeTextureAtlas;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import localfix.ResourceLifecycle;
   import localfix.StageTrace;
   import models.managers.DragonBoneManager;
   
   public class ManResourceVO extends VoBasic
   {
      
      private static var __ID:int = 1;
      
      private var _replaces:Dictionary = new Dictionary();
      
      public var Id:int = __ID++;
      
      public var Url:String;
      
      public var Textures:Vector.<Texture> = new Vector.<Texture>();
      
      public var ABConfigs:Vector.<ABRectConfigVO> = new Vector.<ABRectConfigVO>();
      
      public var TextureAtlass:Vector.<TextureAtlas> = new Vector.<TextureAtlas>();
      
      public var loaderInfo:LoaderInfo;
      
      public var Names:Array = [];
      
      private var pngn:int = 0;
      
      private var _isReady:Boolean;
      
      private var _b:ByteArray;
      
      private var _lasetTime:Number = 0;
      
      private var _abXML:ByteArray;
      
      private var _readyCallBack:Function;
      
      private var _dragonFactory:NativeFactory;
      
      private var _otherCallBacks:Array;
      
      private var type:uint;
      
      private var _handing:Boolean;
      
      private var _deleted:Boolean;
      
      private var _addM:Object = {};
      
      public var armatureNames:Array;
      
      public var DragonFactorys:Vector.<NativeFactory> = new Vector.<NativeFactory>();
      
      public var ArmatureNames:Array = [];
      
      private var _dname:String;
      
      private var lastTime:int;
      
      private var d12Arr:Array;
      
      public var ArmatureDragonArr:Array = [];
      
      public var owner:String;
      
      public function ManResourceVO()
      {
         super();
      }
      
      public function get Deleted() : Boolean
      {
         return _deleted;
      }
      
      public function get dragonFactory() : NativeFactory
      {
         return _dragonFactory;
      }
      
      public function getTexturesByName(param1:String) : Vector.<Texture>
      {
         var _loc4_:int = 0;
         var _loc2_:Vector.<Texture> = undefined;
         if(_replaces[param1])
         {
            return _replaces[param1];
         }
         var _loc3_:Vector.<Texture> = new Vector.<Texture>();
         _loc4_ = 0;
         while(_loc4_ < TextureAtlass.length)
         {
            _loc2_ = TextureAtlass[_loc4_].getTextures(param1);
            if(_loc2_)
            {
               _loc3_ = _loc3_.concat(_loc2_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function getTextureByName(param1:String) : Texture
      {
         var _loc4_:int = 0;
         var _loc2_:Texture = null;
         if(_replaces[param1])
         {
            return _replaces[param1];
         }
         var _loc3_:Vector.<Texture> = new Vector.<Texture>();
         _loc4_ = 0;
         while(_loc4_ < TextureAtlass.length)
         {
            _loc2_ = TextureAtlass[_loc4_].getTexture(param1);
            if(_loc2_)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function getAbRects(param1:String) : Vector.<ABRectConfigVO>
      {
         var _loc3_:int = 0;
         param1 = "ab_" + param1;
         var _loc2_:Vector.<ABRectConfigVO> = new Vector.<ABRectConfigVO>();
         _loc3_ = 0;
         while(_loc3_ < ABConfigs.length)
         {
            if(ABConfigs[_loc3_].name.indexOf(param1) == 0 && ABConfigs[_loc3_].name.length == param1.length + 4)
            {
               _loc2_.push(ABConfigs[_loc3_]);
            }
            _loc3_++;
         }
         if(_loc2_.length == 0)
         {
            _loc2_ = null;
         }
         return _loc2_;
      }
      
      public function getHbRects(param1:String) : Vector.<ABRectConfigVO>
      {
         var _loc3_:int = 0;
         param1 = "hb_" + param1;
         var _loc2_:Vector.<ABRectConfigVO> = new Vector.<ABRectConfigVO>();
         _loc3_ = 0;
         while(_loc3_ < ABConfigs.length)
         {
            if(ABConfigs[_loc3_].name.indexOf(param1) == 0 && ABConfigs[_loc3_].name.length == param1.length + 4)
            {
               _loc2_.push(ABConfigs[_loc3_]);
            }
            _loc3_++;
         }
         if(_loc2_.length == 0)
         {
            _loc2_ = null;
         }
         return _loc2_;
      }
      
      public function createAsset(param1:String, param2:int) : Vector.<Texture>
      {
         var _loc5_:int = 0;
         var _loc4_:Vector.<Texture> = new Vector.<Texture>();
         var _loc3_:Texture = Texture.empty(1,1);
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            _loc4_.push(_loc3_);
            _loc5_++;
         }
         _replaces[param1] = _loc4_;
         return _loc4_;
      }
      
      public function getClass(param1:String) : Class
      {
         return loaderInfo.applicationDomain.getDefinition(param1) as Class;
      }
      
      public function execute() : void
      {
         StageTrace.resource("resource.execute",this,this.type,this._b);
         var _loc9_:Loader = null;
         var _loc8_:Object = null;
         var _loc11_:int = 0;
         var _loc3_:Object = null;
         var _loc5_:ByteArray = null;
         var _loc7_:XML = null;
         var _loc2_:ABRectConfigVO = null;
         this.lastTime = getTimer();
         if(Deleted)
         {
            return;
         }
         _handing = true;
         _lasetTime = getTimer();
         if(type == 31)
         {
            try
            {
               buildDragon(_b);
            }
            catch(error:Error)
            {
               SimpleTextLog.getIns().log(error);
               this.handComplete();
            }
            return;
         }
         if(type == 41)
         {
            _loc9_ = new Loader();
            _loc9_.contentLoaderInfo.addEventListener("complete",onswfloadcomplete);
            _loc9_.loadBytes(_b);
            return;
         }
         if(type == 12)
         {
            this.parseDragonSkill();
            return;
         }
         if(type == 120)
         {
            this.parseDragonSkill2();
            return;
         }
         try
         {
            _loc8_ = _b.readObject();
         }
         catch(error:Error)
         {
            throw new NullError(this.Url);
         }
         var _loc10_:int = int(_loc8_.fn);
         var _loc1_:Object = {};
         _loc11_ = 0;
         while(_loc11_ < _loc10_)
         {
            _loc3_ = _b.readObject();
            ByteArray(_loc3_).inflate();
            _loc8_ = ByteArray(_loc3_).readObject();
            ByteArray(_loc3_).clear();
            _loc3_ = null;
            _loc5_ = _loc8_.data;
            _loc5_.uncompress();
            if(_loc8_.extension == "png")
            {
               if(!_loc1_.hasOwnProperty(_loc8_.prefixName))
               {
                  _loc1_[_loc8_.prefixName] = {};
               }
               pngn = pngn + 1;
               _loc1_[_loc8_.prefixName].png = _loc5_;
            }
            else if(_loc8_.extension == "xml")
            {
               if(!_loc1_.hasOwnProperty(_loc8_.prefixName))
               {
                  _loc1_[_loc8_.prefixName] = {};
               }
               _loc1_[_loc8_.prefixName].xml = _loc5_;
            }
            else if(_loc8_.extension == "ab")
            {
               _abXML = _loc5_;
               _loc7_ = new XML(_abXML.toString());
               if(_loc7_)
               {
                  for each(var _loc6_:XML in _loc7_.SubTexture)
                  {
                     _loc2_ = new ABRectConfigVO();
                     _loc2_.buildFormXMLAttr(_loc6_);
                     _loc2_.initRect();
                     if(_loc6_.hasOwnProperty("points"))
                     {
                        _loc2_.initPoly(_loc6_);
                     }
                     this.ABConfigs.push(_loc2_);
                  }
               }
               _abXML.clear();
            }
            _loc11_++;
         }
         for each(var _loc4_:Object in _loc1_)
         {
            loadPng(_loc4_,_loc4_.png);
         }
      }
      
      private function parseDragonSkill() : void
      {
         var _loc4_:uint = 0;
         var _loc5_:Object = null;
         var _loc7_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:ByteArray = null;
         try
         {
            _loc4_ = _b.readUnsignedInt();
         }
         catch(error:Error)
         {
         }
         _b.position = 0;
         if(_loc4_ == 120)
         {
            parseDragonSkill2();
            return;
         }
         this.d12Arr = [];
         try
         {
            _loc5_ = _b.readObject();
         }
         catch(error:Error)
         {
            throw new NullError(this.Url);
         }
         var _loc6_:int = int(_loc5_.fn);
         var _loc1_:Object = {};
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc5_ = _b.readObject();
            ByteArray(_loc5_).inflate();
            _loc2_ = ByteArray(_loc5_).readObject();
            _loc3_ = _loc2_.data;
            _loc3_.uncompress();
            if(_loc2_.name == "skeleton.json")
            {
               this.d12Arr[0] = _loc3_;
            }
            else if(_loc2_.name == "texture.json")
            {
               this.d12Arr[1] = _loc3_;
            }
            else if(_loc2_.name == "texture.png")
            {
               this.d12Arr[2] = _loc3_;
            }
            else if(_loc2_.extension == "ab")
            {
               this.d12Arr[3] = _loc3_;
            }
            ByteArray(_loc5_).clear();
            _loc7_++;
         }
         if(this.d12Arr[2])
         {
            this.loadDragon(this.d12Arr[2]);
         }
      }
      
      private function parseDragonSkill2() : void
      {
         var _loc1_:ByteArray = null;
         var _loc3_:Object = null;
         var _loc6_:BitmapData = null;
         var _loc7_:int = 0;
         var _loc2_:ArmatureData = null;
         this.d12Arr = [];
         try
         {
            _b.readUnsignedInt();
            _loc1_ = new ByteArray();
            _b.readBytes(_loc1_);
            _loc1_.uncompress("lzma");
            _loc3_ = _loc1_.readObject();
         }
         catch(error:Error)
         {
            throw new NullError(this.Url);
         }
         var _loc4_:int = int(_loc3_.fn);
         try
         {
            _loc6_ = new BitmapData(_loc3_.texture_rect.w,_loc3_.texture_rect.h);
            _loc6_.setPixels(new Rectangle(0,0,_loc3_.texture_rect.w,_loc3_.texture_rect.h),_loc3_.texture as ByteArray);
         }
         catch(error:Error)
         {
            throw new NullError(this.Url + "\t" + _loc3_.texture_rect.w + "X" + _loc3_.texture_rect.h);
         }
         var _loc5_:DragonBonesData = _loc3_.boneData;
         _dragonFactory = DragonBoneManager.getIns().build132(this.Url,_loc6_,_loc3_.texture_json,_loc3_.skeleton_json,_loc5_);
         if(_loc3_.abs)
         {
            this.ABConfigs = this.ABConfigs.concat(_loc3_.abs);
         }
         this.armatureNames = [];
         this.ArmatureDragonArr.unshift([]);
         _loc7_ = 0;
         while(_loc7_ < _loc5_.armatureDataList.length)
         {
            _loc2_ = _loc5_.armatureDataList[_loc7_];
            if(_loc2_)
            {
               this.armatureNames.push(_loc2_.name);
               this.ArmatureDragonArr[0].push(_loc2_.name);
            }
            _loc7_++;
         }
         this.ArmatureNames = this.ArmatureNames.concat(this.armatureNames);
         this.DragonFactorys.push(this._dragonFactory);
         this.ArmatureDragonArr[0].unshift(this._dragonFactory);
         this.onFacComplete(null);
      }
      
      private function buildDragonSkill(param1:* = null) : void
      {
         var _loc6_:XML = null;
         var _loc3_:ABRectConfigVO = null;
         var _loc10_:int = 0;
         var _loc7_:ArmatureData = null;
         if(!this.d12Arr[0])
         {
            return;
         }
         if(param1 && param1.data)
         {
            this.d12Arr[2] = param1.data.content;
         }
         _dragonFactory = new NativeFactory();
         var _loc9_:Object = JSON.parse(this.d12Arr[0].toString());
         var _loc8_:DragonBonesData = DataParser.parseData(_loc9_);
         var _loc4_:* = this.d12Arr[2].bitmapData;
         var _loc2_:NativeTextureAtlas = new NativeTextureAtlas(_loc4_,JSON.parse(this.d12Arr[1].toString()));
         _dragonFactory.fillBitmapSmooth = true;
         _dragonFactory.addSkeletonData(_loc8_);
         _dragonFactory.addTextureAtlas(_loc2_);
         if(this.d12Arr[3])
         {
            _abXML = this.d12Arr[3];
            _loc6_ = new XML(_abXML.toString());
            if(_loc6_)
            {
               for each(var _loc5_:XML in _loc6_.SubTexture)
               {
                  _loc3_ = new ABRectConfigVO();
                  _loc3_.buildFormXMLAttr(_loc5_);
                  _loc3_.initRect();
                  if(_loc5_.hasOwnProperty("points"))
                  {
                     _loc3_.initPoly(_loc5_);
                  }
                  this.ABConfigs.push(_loc3_);
               }
            }
            _abXML.clear();
         }
         this.armatureNames = [];
         this.ArmatureDragonArr.unshift([]);
         _loc10_ = 0;
         while(_loc10_ < _loc8_.armatureDataList.length)
         {
            _loc7_ = _loc8_.armatureDataList[_loc10_];
            if(_loc7_)
            {
               this.armatureNames.push(_loc7_.name);
               this.ArmatureDragonArr[0].push(_loc7_.name);
            }
            _loc10_++;
         }
         this.ArmatureNames = this.ArmatureNames.concat(this.armatureNames);
         this.DragonFactorys.push(this._dragonFactory);
         this.ArmatureDragonArr[0].unshift(this._dragonFactory);
         this.onFacComplete(null);
      }
      
      public function buildBytes(param1:ByteArray, param2:Function, param3:int, param4:Array) : void
      {
         this._readyCallBack = param2;
         _b = new ByteArray();
         param1.readBytes(_b);
         _b.position = 0;
         param1.clear();
         this.type = param3;
         this.d12Arr = param4;
         StageTrace.track(this,this.type,this._b);
      }
      
      private function buildDragon(param1:ByteArray) : void
      {
         _dragonFactory = new NativeFactory();
         _dragonFactory.parseData(param1);
         _dragonFactory.fillBitmapSmooth = true;
         _dragonFactory.useBitmapDataTexture = true;
         _dragonFactory.addEventListener("complete",onFacComplete);
      }
      
      private function onFacComplete(param1:Event) : void
      {
         handComplete();
      }
      
      private function handComplete() : void
      {
         StageTrace.resource("resource.handComplete",this,this.type,this._b);
         var _loc4_:Function = this._readyCallBack;
         var _loc5_:Array = this._otherCallBacks;
         this._readyCallBack = null;
         this._otherCallBacks = null;
         if(!this._isReady)
         {
            this._isReady = true;
            if(this._b)
            {
               this._b.clear();
            }
            this._b = null;
            SimpleTextLog.getIns().log2("Time====",getTimer() - this.lastTime,"mvo.handComplete : ",this.Url,"type=" + this.type);
            if(!this._deleted)
            {
               if(Boolean(_loc4_))
               {
                  ResourceLifecycle.invoke(_loc4_,[this],null);
               }
               if(!this._deleted)
               {
                  if(_loc5_)
                  {
                     for each(var _loc1_:Function in _loc5_)
                     {
                        if(this._deleted)
                        {
                           break;
                        }
                        ResourceLifecycle.invoke(_loc1_,[this],null);
                     }
                  }
               }
            }
         }
         if(this._deleted)
         {
            if(this._dragonFactory)
            {
               this._dragonFactory.dispose();
               this._dragonFactory = null;
            }
         }
      }
      
      private function loadPng(param1:Object, param2:ByteArray) : void
      {
         var _loc3_:ParamLoader = new ParamLoader(param1);
         _loc3_.StartLoad(param2);
         _loc3_.addEventListener("complete",onc1);
      }
      
      private function loadDragon(param1:ByteArray) : void
      {
         var _loc2_:ParamLoader = new ParamLoader({});
         _loc2_.StartLoad(param1);
         _loc2_.addEventListener("complete",this.buildDragonSkill);
      }
      
      private function onFacComplete1(param1:Event) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ArmatureData = null;
         this.armatureNames = [];
         var _loc2_:DragonBonesData = _dragonFactory.getSkeletonData(this._dname);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.armatureDataList.length)
         {
            _loc3_ = _loc2_.armatureDataList[_loc4_];
            if(_loc3_)
            {
               this.armatureNames.push(_loc3_.name);
            }
            _loc4_++;
         }
         handComplete();
      }
      
      protected function onc1(param1:GameEvent) : void
      {
         var _loc7_:int = 0;
         var _loc6_:ParamLoader = param1.currentTarget as ParamLoader;
         _loc6_.removeEventListener("complete",onc1);
         _loc6_.unload();
         var _loc3_:Object = param1.data;
         var _loc2_:BitmapData = _loc3_.content.bitmapData;
         var _loc4_:TextureAtlas = new TextureAtlas(_loc2_,new XML(_loc3_.xml.toString()),false);
         _loc4_.manResource = this;
         TextureAtlass.push(_loc4_);
         onc3(_loc4_,_loc4_.AllNames.concat(),_loc2_);
      }
      
      protected function onc2(param1:TextureAtlas, param2:Array, param3:BitmapData) : void
      {
         if(Deleted)
         {
            return;
         }
         var _loc4_:Vector.<Texture> = param1.getTextures(param2.shift());
         if(param2.length > 1)
         {
         }
         if(param2.length == 0)
         {
            Names = Names.concat(param1.Names);
            pngn = pngn - 1;
            param3.dispose();
            if(pngn == 0)
            {
               handComplete();
            }
         }
         else
         {
            setTimeout(onc2,40,param1,param2,param3);
         }
      }
      
      protected function onc3(param1:TextureAtlas, param2:Array, param3:BitmapData) : void
      {
         if(Deleted)
         {
            return;
         }
         param1.getTexture(param2.shift());
         var _loc4_:int = 10;
         while(_loc4_ > 0)
         {
            if(param2.length > 0)
            {
               param1.getTexture(param2.shift());
            }
            _loc4_--;
         }
         if(param2.length == 0)
         {
            Names = Names.concat(param1.Names);
            pngn = pngn - 1;
            param3.dispose();
            if(pngn == 0)
            {
               handComplete();
            }
         }
         else
         {
            setTimeout(onc3,30,param1,param2,param3);
         }
      }
      
      protected function onc4(param1:TextureAtlas, param2:Array, param3:BitmapData) : void
      {
         if(Deleted)
         {
            return;
         }
         param1.getTexture(param2.shift());
         while(param2.length > 0)
         {
            param1.getTexture(param2.shift());
         }
         if(param2.length == 0)
         {
            Names = Names.concat(param1.Names);
            pngn = pngn - 1;
            param3.dispose();
            if(pngn == 0)
            {
               handComplete();
            }
         }
         else
         {
            setTimeout(onc3,30,param1,param2,param3);
         }
      }
      
      private function onswfloadcomplete(param1:Event) : void
      {
         loaderInfo = param1.currentTarget as LoaderInfo;
         loaderInfo.removeEventListener("complete",onswfloadcomplete);
         handComplete();
      }
      
      protected function onccc(param1:Event) : void
      {
      }
      
      public function get isReady() : Boolean
      {
         return _isReady;
      }
      
      public function get handing() : Boolean
      {
         return _handing;
      }
      
      public function setReady(param1:Boolean) : void
      {
         _isReady = param1;
      }
      
      public function Destroy() : void
      {
         this._readyCallBack = null;
         this._otherCallBacks = null;
         if(!this._handing)
         {
            if(this._b)
            {
               this._b.clear();
               this._b = null;
            }
         }
         var _loc6_:int = 0;
         var _loc1_:Object = null;
         var _loc4_:ByteArray = null;
         var _loc3_:Bitmap = null;
         if(_deleted)
         {
            return;
         }
         _deleted = true;
         SimpleTextLog.getIns().log2("ManResourceVO.Destroy : ",this.Url);
         _loc6_ = 0;
         while(_loc6_ < TextureAtlass.length)
         {
            TextureAtlass[_loc6_].dispose();
            _loc6_++;
         }
         TextureAtlass.length = 0;
         if(loaderInfo)
         {
            loaderInfo.loader.unload();
            loaderInfo = null;
         }
         var _loc2_:AssetItem = AssetManager.getIns().getAsset(this.Url);
         if(_loc2_)
         {
            _loc2_.destory();
         }
         if(this.d12Arr)
         {
            while(this.d12Arr.length > 0)
            {
               _loc1_ = this.d12Arr.shift();
               try
               {
                  _loc4_ = _loc1_ as ByteArray;
                  if(_loc4_)
                  {
                     _loc4_.clear();
                  }
                  _loc3_ = _loc1_ as Bitmap;
                  if(_loc3_)
                  {
                     _loc3_.bitmapData.dispose();
                  }
               }
               catch(error:Error)
               {
                  trace(error);
               }
            }
         }
         if(this._dragonFactory)
         {
            if(this.isReady)
            {
               SimpleTextLog.getIns().log2("ManResourceVO.Destroy :_dragonFactory.dispose ",this.Url);
               this._dragonFactory.dispose();
               this._dragonFactory = null;
            }
         }
         if(_addM)
         {
            for each(var _loc5_:ManResourceVO in _addM)
            {
               _loc5_.Destroy();
            }
         }
         _addM = null;
         if(this.ArmatureDragonArr)
         {
            this.ArmatureDragonArr.length = 0;
         }
         if(this.DragonFactorys)
         {
            this.DragonFactorys.length = 0;
         }
         if(this.ArmatureNames)
         {
            this.ArmatureNames.length = 0;
         }
         if(this.ABConfigs)
         {
            this.ABConfigs.length = 0;
            this.ABConfigs = null;
         }
      }
      
      public function SetLink(param1:Object) : void
      {
         for(var _loc2_:String in param1)
         {
         }
      }
      
      public function AddOtherCallBack(param1:Function) : void
      {
         if(Boolean(param1))
         {
            if(!this._deleted)
            {
               if(this._isReady)
               {
                  ResourceLifecycle.invoke(param1,[this],null);
                  return;
               }
               if(!_otherCallBacks)
               {
                  _otherCallBacks = [];
               }
               _otherCallBacks.push(param1);
               return;
            }
         }
      }
      
      public function AddManResourceVo(param1:ManResourceVO) : void
      {
         SimpleTextLog.getIns().log2("AddManResourceVo=",this.Url,"murl=" + param1.Url);
         if(param1.isReady)
         {
            addRes(param1);
         }
         else
         {
            param1.AddOtherCallBack(addRes);
         }
      }
      
      private function addRes(param1:ManResourceVO) : void
      {
         var _loc2_:TextureAtlas = null;
         var _loc3_:int = 0;
         SimpleTextLog.getIns().log2("addRes",this.Url,param1.Url);
         if(_addM.hasOwnProperty(param1.Url) == false)
         {
            _addM[param1.Url] = param1;
            if(param1.type == 12 || param1.type == 120)
            {
               this.DragonFactorys.push(param1.dragonFactory);
               this.Names = this.Names.concat(param1.armatureNames);
               this.ArmatureNames = this.ArmatureNames.concat(param1.armatureNames);
               this.ABConfigs = this.ABConfigs.concat(param1.ABConfigs);
               this.ArmatureDragonArr = this.ArmatureDragonArr.concat(param1.ArmatureDragonArr);
            }
            else
            {
               SimpleTextLog.getIns().log2("this.Url",this.Url,"m.Url=" + param1.Url);
               _loc3_ = 0;
               while(_loc3_ < param1.TextureAtlass.length)
               {
                  _loc2_ = param1.TextureAtlass[_loc3_];
                  if(this.Names.indexOf(_loc2_.Names[0]) < 0)
                  {
                     this.TextureAtlass.push(_loc2_);
                     _loc2_.getTextures(_loc2_.Names[0]);
                     this.Names = Names.concat(_loc2_.Names);
                     this.ABConfigs = this.ABConfigs.concat(param1.ABConfigs);
                  }
                  _loc3_++;
               }
            }
         }
      }
      
      public function checkRes() : void
      {
         var _loc1_:TextureAtlas = null;
         for each(var _loc2_:ManResourceVO in _addM)
         {
            if(_loc2_.Deleted)
            {
               delete _addM[_loc2_.Url];
            }
         }
         var _loc3_:int = this.TextureAtlass.length - 1;
         while(_loc3_ >= 0)
         {
            _loc1_ = this.TextureAtlass[_loc3_];
            if(_loc1_.deleted)
            {
               this.TextureAtlass.splice(_loc3_,1);
            }
            _loc3_--;
         }
      }
      
      public function removeRes(param1:ManResourceVO) : void
      {
      }
   }
}

