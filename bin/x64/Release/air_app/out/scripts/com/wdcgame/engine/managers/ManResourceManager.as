package com.wdcgame.engine.managers
{
   import com.wdcgame.bitmap.BitmapUtils;
   import com.wdcgame.engine.display.FrameData;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.ABRectConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.proxy.ResourceProxy;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.engine.textures.TextureAtlas;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.utils.McUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.wdcgame.utils.StackUtils;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import flash.utils.setInterval;
   import localfix.StageTrace;
   import models.managers.DragonBoneManager;
   
   public class ManResourceManager extends Singleton
   {
      
      private static const AB_HB_SCALE:Number = 1;
      
      private static const FILL:Boolean = false;
      
      private var _resource:Dictionary = new Dictionary();
      
      private var _resourceRole:Dictionary = new Dictionary();
      
      private var _ride:Object = {};
      
      private var _resourceMC:Dictionary = new Dictionary();
      
      private var _acLink:Dictionary = new Dictionary();
      
      private var _stack:StackUtils = new StackUtils();
      
      private var _zm5GuardTimer:uint = 0;
      
      private var _zm5GuardStart:int = 0;
      
      private var _zm5GuardLastCount:int = -1;
      
      private var _zm5GuardLastChange:int = 0;
      
      private var _zm5GuardReported:Boolean = false;
      
      private var _zm5GuardForced:Boolean = false;
      
      private var _zm5GuardForceCount:int = 0;
      
      public function ManResourceManager()
      {
         super();
         try
         {
            _zm5GuardStart = getTimer();
            _zm5GuardLastChange = _zm5GuardStart;
            _zm5GuardTimer = setInterval(zm5GuardTick,500);
         }
         catch(_zg:*)
         {
         }
      }
      
      public static function getIns() : ManResourceManager
      {
         return Singleton.getIns(ManResourceManager);
      }
      
      private function zm5GuardTick() : void
      {
         var per:Array = null;
         var n:int = 0;
         var total:int = 0;
         var idle:int = 0;
         var forced:int = 0;
         try
         {
            per = this.getReadyPerArr();
            n = int(per[0]);
            total = int(per[1]);
            if(n != _zm5GuardLastCount)
            {
               _zm5GuardLastCount = n;
               _zm5GuardLastChange = getTimer();
            }
            idle = getTimer() - _zm5GuardLastChange;
            if(total == 0 || n >= total)
            {
               _zm5GuardLastChange = getTimer();
               return;
            }
            if(idle > 15000)
            {
               forced = this.zm5ForceReadyAll();
               _zm5GuardLastChange = getTimer();
            }
         }
         catch(_zge:*)
         {
         }
      }
      
      public function get stack() : StackUtils
      {
         return _stack;
      }
      
      public function buildResource(param1:AssetItem) : void
      {
         var _loc4_:Class = null;
         var _loc8_:MovieClip = null;
         var _loc3_:Vector.<Texture> = undefined;
         var _loc2_:Vector.<Texture> = undefined;
         var _loc11_:int = 0;
         var _loc5_:String = null;
         var _loc9_:Number = getTimer();
         var _loc10_:String = param1.url;
         if(_resource[_loc10_])
         {
            return;
         }
         _resource[_loc10_] = new Dictionary();
         _resource[_loc10_]["ac"] = new Dictionary();
         _resource[_loc10_]["ab"] = new Dictionary();
         _resource[_loc10_]["hb"] = new Dictionary();
         _resourceMC[_loc10_] = new Dictionary();
         var _loc7_:Array = param1.classLink.concat();
         var _loc6_:int = int(_loc7_.length);
         _loc11_ = 0;
         while(_loc11_ < _loc6_)
         {
            _loc5_ = _loc7_[_loc11_];
            _loc4_ = param1.loaderInfo.applicationDomain.getDefinition(_loc5_) as Class;
            if(_loc4_)
            {
               _loc8_ = new _loc4_();
               _resourceMC[_loc10_][_loc5_] = _loc8_;
               _loc3_ = Texture.drawMcToTextures(_loc8_,false);
               if(_loc5_.indexOf("ab_") == 0)
               {
                  _loc5_ = _loc5_.substr(3);
                  _loc2_ = Texture.drawMcToTextures(_loc8_,false,-1,1);
                  _resource[_loc10_]["ab"][_loc5_] = [_loc3_,_loc2_];
               }
               else if(_loc5_.indexOf("hb_") == 0)
               {
                  _loc5_ = _loc5_.substr(3);
                  _loc2_ = Texture.drawMcToTextures(_loc8_,false,-1,1);
                  _resource[_loc10_]["hb"][_loc5_] = [_loc3_,_loc2_];
               }
               else
               {
                  _resource[_loc10_]["ac"][_loc5_] = _loc3_;
                  _loc2_ = Texture.drawMcToTextures(_loc8_,false,-1,1);
                  _resource[_loc10_]["hb"][_loc5_] = [_loc3_,_loc2_];
               }
            }
            _loc11_++;
         }
         trace("花费: =" + (getTimer() - _loc9_),"ms,allLink.length=" + _loc7_.length);
      }
      
      public function buildResourceNoAH(param1:AssetItem) : void
      {
         var _loc4_:Class = null;
         var _loc8_:MovieClip = null;
         var _loc3_:Vector.<Texture> = undefined;
         var _loc2_:* = undefined;
         var _loc11_:int = 0;
         var _loc5_:String = null;
         var _loc9_:Number = getTimer();
         var _loc10_:String = param1.url;
         if(_resource[_loc10_])
         {
            return;
         }
         _resource[_loc10_] = new Dictionary();
         _resource[_loc10_]["ac"] = new Dictionary();
         _resource[_loc10_]["ab"] = new Dictionary();
         _resourceMC[_loc10_] = new Dictionary();
         var _loc7_:Array = param1.classLink.concat();
         trace("allLink: " + _loc7_,param1.url);
         var _loc6_:int = int(_loc7_.length);
         _loc11_ = 0;
         while(_loc11_ < _loc6_)
         {
            _loc5_ = _loc7_[_loc11_];
            _loc4_ = param1.loaderInfo.applicationDomain.getDefinition(_loc5_) as Class;
            if(_loc4_)
            {
               if(_loc5_.indexOf("ab_") == 0)
               {
                  _loc8_ = new _loc4_();
                  _resourceMC[_loc10_][_loc5_] = _loc8_;
               }
               else if(_loc5_.indexOf("hb_") != 0)
               {
                  _loc8_ = new _loc4_();
                  _resourceMC[_loc10_][_loc5_] = _loc8_;
                  _loc3_ = Texture.drawMcToTextures(_loc8_,false);
                  _resource[_loc10_]["ac"][_loc5_] = _loc3_;
               }
            }
            _loc11_++;
         }
         trace("花费: =" + (getTimer() - _loc9_),"ms,allLink.length=" + _loc7_.length);
      }
      
      private function handFd(param1:Vector.<FrameData>) : void
      {
         var _loc3_:int = 0;
         var _loc2_:FrameData = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            if(!_loc2_.bd)
            {
               if(!_loc2_.bounds || _loc2_.bounds.width != 0 && _loc2_.bounds.height != 0)
               {
                  _loc2_.bodyEntity = _loc2_.parent.bodyEntity;
               }
            }
            _loc3_++;
         }
      }
      
      private function buildRemain(param1:Array, param2:AssetItem, param3:int) : void
      {
         var _loc6_:Class = null;
         var _loc8_:MovieClip = null;
         var _loc5_:Vector.<Texture> = undefined;
         var _loc4_:Vector.<Texture> = undefined;
         var _loc9_:int = 0;
         var _loc7_:String = null;
         _loc9_ = 0;
         for(; _loc9_ < param1.length; _loc9_++)
         {
            _loc7_ = param1[_loc9_];
            if(!(_loc7_ == "ride" || _loc7_.indexOf("fashion_") > -1))
            {
               if(_loc7_.indexOf("mc_") <= -1)
               {
                  _loc6_ = param2.loaderInfo.applicationDomain.getDefinition(_loc7_) as Class;
                  try
                  {
                     _loc8_ = new _loc6_();
                  }
                  catch(error:Error)
                  {
                     _resource[param3]["ac"][_loc7_] = _loc6_;
                     continue;
                  }
                  _loc5_ = Texture.drawMcToTextures(_loc8_,false);
                  if(_loc7_.indexOf("ab_") == 0)
                  {
                     _loc7_ = _loc7_.substr(3);
                     _loc4_ = Texture.drawMcToTextures(_loc8_,false,-1,1);
                     _resource[param3]["ab"][_loc7_] = [_loc5_,_loc4_];
                  }
                  else if(_loc7_.indexOf("hb_") == 0)
                  {
                     _loc7_ = _loc7_.substr(3);
                     _loc4_ = Texture.drawMcToTextures(_loc8_,false,-1,1);
                     _resource[param3]["hb"][_loc7_] = [_loc5_,_loc4_];
                  }
                  else
                  {
                     _loc8_ = new _loc6_();
                     _resource[param3]["ac"][_loc7_] = _loc5_;
                  }
               }
            }
         }
      }
      
      private function remove(param1:Array, param2:String) : *
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_] == param2)
            {
               return param1.splice(_loc3_,1);
            }
            _loc3_++;
         }
         return -1;
      }
      
      public function getResourceByURL(param1:String) : ManResourceVO
      {
         if(!_resource[param1])
         {
            return null;
         }
         return _resource[param1];
      }
      
      public function getResourceByCharId(param1:int) : ManResourceVO
      {
         var _loc3_:RoleConfigVO = ManModelManager.getIns().getManById(param1);
         var _loc2_:ResourceVO = ResourceProxy.getConfigById(_loc3_.resourceId);
         if(!_resource[_loc2_.battle])
         {
            throw new NullError(_loc2_.battle);
         }
         return _resource[_loc2_.battle];
      }
      
      public function getAllResource() : Dictionary
      {
         return _resource;
      }
      
      public function getResourceByURL1(param1:String) : Dictionary
      {
         return _resource[param1];
      }
      
      public function addResource(param1:String, param2:ManResourceVO) : void
      {
         _resource[param1] = param2;
      }
      
      public function getResource(param1:AssetItem) : Dictionary
      {
         var _loc7_:MovieClip = null;
         var _loc11_:int = 0;
         var _loc4_:String = null;
         var _loc8_:Vector.<FrameData> = undefined;
         var _loc10_:String = param1.url;
         var _loc3_:Dictionary = _resource[_loc10_];
         var _loc2_:Dictionary = new Dictionary();
         _loc2_["ac"] = _loc3_["ac"];
         _loc2_["ab"] = new Dictionary();
         var _loc9_:Number = getTimer();
         var _loc6_:Array = param1.classLink.concat();
         var _loc5_:int = int(_loc6_.length);
         _loc11_ = 0;
         while(_loc11_ < _loc5_)
         {
            _loc4_ = _loc6_[_loc11_];
            if(_loc4_.indexOf("ab_") == 0)
            {
               _loc7_ = _resourceMC[_loc10_][_loc4_];
               _loc8_ = McUtils.getFrameData(_loc7_);
               BitmapUtils.drawMcByFrameDatas(_loc8_,_loc7_);
               handFd(_loc8_);
               _loc4_ = _loc4_.substr(3);
               _loc2_["ab"][_loc4_] = _loc8_;
            }
            _loc11_++;
         }
         return _loc2_;
      }
      
      public function getResourceByRoleId(param1:Number, param2:int) : Dictionary
      {
         var _loc3_:String = param1 + "_" + param2;
         return _resourceRole[_loc3_];
      }
      
      public function setResourceByUrl(param1:String, param2:TextureAtlas) : void
      {
         _resource[param1] = param2;
      }
      
      public function destroy() : void
      {
         for each(var _loc1_:ManResourceVO in _resource)
         {
            Dispose(_loc1_);
         }
         DragonBoneManager.getIns().clear();
      }
      
      private function dispose(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Vector.<Texture> = param1 as Vector.<Texture>;
         if(!_loc2_)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc2_[_loc3_].bd.dispose();
            _loc3_++;
         }
         _loc2_.length = 0;
      }
      
      public function getMcByCharId(param1:int, param2:String) : MovieClip
      {
         return _resourceMC[param1][param2];
      }
      
      public function setMcByCharId(param1:int, param2:String, param3:MovieClip) : void
      {
         _resourceMC[param1][param2] = param3;
      }
      
      public function buildResourceByTextureAlatsWidthAB(param1:BitmapData, param2:XML, param3:XML, param4:String, param5:Boolean = false) : ManResourceVO
      {
         var _loc7_:ABRectConfigVO = null;
         var _loc6_:ManResourceVO = new ManResourceVO();
         _loc6_.Url = param4;
         _resource[param4] = _loc6_;
         var _loc8_:TextureAtlas = new TextureAtlas(param1,param2,param5);
         _loc6_.TextureAtlass.push(_loc8_);
         _loc6_.Names = [];
         _loc6_.Names = _loc6_.Names.concat(_loc8_.Names);
         if(param3)
         {
            for each(var _loc9_:XML in param3.SubTexture)
            {
               _loc7_ = new ABRectConfigVO();
               _loc7_.buildFormXMLAttr(_loc9_);
               _loc7_.initRect();
               if(_loc9_.hasOwnProperty("points"))
               {
                  _loc7_.initPoly(_loc9_);
               }
               _loc6_.ABConfigs.push(_loc7_);
            }
         }
         _loc6_.setReady(true);
         return _loc6_;
      }
      
      public function BuildManResourceVOByLoad(param1:String, param2:ByteArray, param3:int, param4:Function, param5:Array = null) : void
      {
         var _loc6_:ManResourceVO = _resource[param1];
         StageTrace.build(param1,param2,param3,_loc6_);
         SimpleTextLog.getIns().log2("BuildManResourceVOByLoad",param1,param3);
         if(!_loc6_)
         {
            _loc6_ = new ManResourceVO();
            _loc6_.Url = param1;
            try
            {
               _loc6_.buildBytes(param2,param4,param3,param5);
            }
            catch(error:Error)
            {
               throw new Error(_loc6_.Url + " type=" + param3);
            }
            _resource[param1] = _loc6_;
            _stack.add(_loc6_);
         }
         else if(param4 != null)
         {
            if(_loc6_.isReady)
            {
               param4.call(null,_loc6_);
            }
            else
            {
               _loc6_.AddOtherCallBack(param4);
            }
         }
      }
      
      public function BuildDragonManResourceVOByLoad(param1:String, param2:ByteArray, param3:Function) : void
      {
         var _loc4_:ManResourceVO = null;
         if(!_resource[param1])
         {
            _loc4_ = new ManResourceVO();
            _loc4_.Url = param1;
            _loc4_.buildBytes(param2,param3,31,null);
            _resource[param1] = _loc4_;
         }
      }
      
      public function Dispose(param1:ManResourceVO) : void
      {
         param1.Destroy();
         delete _resource[param1.Url];
      }
      
      public function RemoveResouseByUrl(param1:String) : void
      {
         var _loc2_:ManResourceVO = getResourceByURL(param1);
         if(_loc2_)
         {
            Dispose(_loc2_);
         }
      }
      
      public function get isAllReady() : Boolean
      {
         for each(var _loc1_ in this._resource)
         {
            if(_loc1_ is ManResourceVO)
            {
               if(!_loc1_.Deleted)
               {
                  if(!_loc1_.isReady)
                  {
                     return false;
                  }
               }
            }
         }
         return true;
      }
      
      public function zm5NotReadyUrls() : String
      {
         var out:Array = [];
         var shortName:String = null;
         for each(var vo in this._resource)
         {
            if(vo is ManResourceVO && !vo.Deleted && !vo.isReady)
            {
               shortName = String(vo.Url);
               if(shortName.indexOf("/") >= 0)
               {
                  shortName = shortName.substring(shortName.lastIndexOf("/") + 1);
               }
               out.push(shortName);
               if(out.length >= 6)
               {
                  break;
               }
            }
         }
         return out.join("|");
      }
      
      public function zm5ForceReadyAll() : int
      {
         var n:int = 0;
         for each(var vo in this._resource)
         {
            if(vo is ManResourceVO && !vo.Deleted && !vo.isReady)
            {
               (vo as ManResourceVO).setReady(true);
               n++;
            }
         }
         return n;
      }
      
      public function getReadyPerArr() : Array
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         for each(var _loc1_ in this._resource)
         {
            if(_loc1_ is ManResourceVO)
            {
               if(!_loc1_.Deleted)
               {
                  _loc3_++;
                  if(_loc1_.isReady)
                  {
                     _loc2_++;
                  }
               }
            }
         }
         return [_loc2_,_loc3_];
      }
   }
}

