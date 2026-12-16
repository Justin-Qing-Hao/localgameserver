package com.wdcgame.engine.managers
{
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.proxy.ResourceProxy;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.vo.AssetVO;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.manager.WardRobeManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import models.managers.CGModelManager;
   import models.managers.ModelManager;
   import models.vo.UserVO;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TitleVo;
   import modules.utils.Unify;
   
   public class ResourceManager extends Singleton
   {
      
      private static var _CONFIG:String = "";
      
      private var _assets:AssetManager = AssetManager.getIns();
      
      private var _dicts:Dictionary;
      
      private var _assetvo:Vector.<AssetVO>;
      
      private var _starlingFactory:Dictionary = new Dictionary();
      
      private var _manTextures:Dictionary = new Dictionary();
      
      private var _manTexturesAssetItems:Array = [];
      
      private var _resources:Dictionary = new Dictionary();
      
      private var _assetsDict:Dictionary = new Dictionary();
      
      private var _assetPreloads:Vector.<AssetVO> = new Vector.<AssetVO>();
      
      private var _appearCache:Array = [];
      
      public function ResourceManager()
      {
         super();
         _dicts = new Dictionary();
         _assetvo = new Vector.<AssetVO>();
      }
      
      public static function get CONFIG() : String
      {
         return _CONFIG;
      }
      
      public static function set CONFIG(param1:String) : void
      {
         _CONFIG = param1;
      }
      
      public static function getIns() : ResourceManager
      {
         return Singleton.getIns(ResourceManager);
      }
      
      public function get assetPreloads() : Vector.<AssetVO>
      {
         return _assetPreloads;
      }
      
      public function get assetsDict() : Dictionary
      {
         return _assetsDict;
      }
      
      public function addAssetVo(param1:AssetVO, param2:Boolean, param3:String) : void
      {
         _assetsDict[param1.data.name] = param1;
         if(param2)
         {
            _assetPreloads.push(param1);
         }
      }
      
      public function removeAssetVos() : void
      {
         var _loc2_:int = 0;
         var _loc1_:AssetVO = null;
         _loc2_ = 0;
         while(_loc2_ < _assetvo.length)
         {
            _loc1_ = _assetvo[_loc2_];
            _loc1_ = null;
            _loc2_++;
         }
         _assetvo.splice(0,_assetvo.length);
      }
      
      public function getAssetURLByName(param1:String) : String
      {
         var _loc4_:String = null;
         var _loc3_:AssetItem = null;
         var _loc2_:AssetVO = getAssetVO(param1);
         if(_loc2_)
         {
            _loc4_ = _loc2_.url;
         }
         else
         {
            _loc3_ = getAsset(param1,null);
            if(_loc3_)
            {
               return _loc3_.url;
            }
         }
         return _loc4_;
      }
      
      public function getAsset(param1:String, param2:String) : AssetItem
      {
         var _loc3_:AssetItem = _assets.getAsset(param1);
         return null;
      }
      
      public function getAssetVO(param1:String) : AssetVO
      {
         return _assetsDict[param1];
      }
      
      public function getUIByName(param1:String) : DisplayObject
      {
         return null;
      }
      
      public function setResources(param1:Dictionary) : void
      {
         _resources = param1;
      }
      
      public function getResourceByID(param1:int) : ResourceVO
      {
         if(param1 < 0)
         {
            return null;
         }
         if(CGModelManager.isUse)
         {
            return CGModelManager.getIns().getConfigVoById(param1,"Resource");
         }
         if(!_resources[param1])
         {
            _resources[param1] = ResourceProxy.getConfigById(param1);
         }
         return _resources[param1];
      }
      
      public function getAppearMc(param1:String) : MovieClip
      {
         var _loc2_:MovieClip = null;
         var _loc3_:Class = null;
         if(this._appearCache.length > 0)
         {
            _loc2_ = this._appearCache.shift();
         }
         if(!_loc2_)
         {
            _loc3_ = ModelManager.getMissionClass(param1);
            _loc2_ = new _loc3_();
            _loc2_.cacheAsBitmap = true;
            _loc2_.mouseChildren = _loc2_.mouseEnabled = false;
         }
         return _loc2_;
      }
      
      public function putAppearMc(param1:MovieClip) : void
      {
         this._appearCache.push(param1);
      }
      
      public function getTitleResourceByUserVo(param1:UserVO) : ResourceVO
      {
         var _loc2_:Boolean = false;
         var _loc3_:TitleVo = null;
         var _loc4_:Number = -1;
         if(param1.equipments.title)
         {
            _loc4_ = param1.equipments.title.resourceId;
         }
         if(UserVO(param1).equipments.wardRobeTitle > -1)
         {
            _loc4_ = Number(EquipmentVo(ItemVoManager.getIns().getConfigVoById(UserVO(param1).equipments.wardRobeTitle)).resourceId);
            _loc2_ = WardRobeManager.getIns().getCheckVipTitle(UserVO(param1).equipments.wardRobeTitle);
            if(_loc2_ && Unify.uidIsMySelf(param1.userId))
            {
               _loc3_ = WardRobeManager.getIns().getVipTitle();
               if(_loc3_)
               {
                  _loc4_ = _loc3_.resourceId;
               }
            }
         }
         if(_loc4_ > 0)
         {
            return getResourceByID(_loc4_);
         }
         return null;
      }
   }
}

