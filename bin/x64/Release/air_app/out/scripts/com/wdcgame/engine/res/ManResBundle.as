package com.wdcgame.engine.res
{
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import flash.utils.setTimeout;
   
   public class ManResBundle
   {
      
      private var _total:int;
      
      private var _onProgressFunc:Function;
      
      protected var completeFunc:Function;
      
      protected var _assets:Array;
      
      private var onIoError:Function;
      
      private var _rvos:Vector.<ResourceVO> = new Vector.<ResourceVO>();
      
      public function ManResBundle(param1:Function, param2:Function, param3:Function)
      {
         super();
         this.onIoError = param3;
         this._onProgressFunc = param2;
         this.completeFunc = param1;
         _assets = [];
         _total = 0;
      }
      
      public function get assets() : Array
      {
         return _assets;
      }
      
      public function set onProgressFunc(param1:Function) : void
      {
         _onProgressFunc = param1;
      }
      
      public function Add(param1:ResourceVO) : void
      {
         _rvos.push(param1);
         if(param1.normal && param1.normal != "")
         {
            AssetManager.getIns().addAssets(param1.getManNormalURL(),"bytes",null,onLoadComplete,onProgress,0,0,onIoError);
            _total = _total + 1;
         }
         if(param1.battle && param1.battle != "")
         {
            AssetManager.getIns().addAssets(param1.getManBattleURL(),"bytes",null,onLoadComplete,onProgress,0,0,onIoError);
            _total = _total + 1;
         }
      }
      
      public function AddOther(param1:String) : void
      {
         AssetManager.getIns().addAssets(param1,"bytes",null,onLoadComplete,onProgress,0,0,onIoError);
         _total = _total + 1;
      }
      
      private function onProgress(... rest) : void
      {
         if(_onProgressFunc != null)
         {
            _onProgressFunc.call(null,rest);
         }
      }
      
      private function onLoadComplete(... rest) : void
      {
         var _loc2_:ResourceVO = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:ManResourceVO = null;
         var _loc3_:ManResourceVO = null;
         _total = _total - 1;
         var _loc5_:AssetItem = rest[0];
         _loc7_ = 0;
         while(_loc7_ < _rvos.length)
         {
            _loc2_ = _rvos[_loc7_];
            if(_loc5_.url == _loc2_.getManNormalURL())
            {
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc5_.url,_loc5_.data,_loc2_.resourceType,null);
            }
            if(_loc5_.url == _loc2_.getManBattleURL())
            {
               _loc4_ = 11;
               if(_loc2_.resourceType == 12)
               {
                  _loc4_ = 12;
               }
               else if(_loc2_.resourceType == 120)
               {
                  _loc4_ = 120;
               }
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc5_.url,_loc5_.data,_loc4_,null);
            }
            _loc3_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManBattleURL());
            if(_loc2_.resourceType == 12 || _loc2_.resourceType == 120)
            {
               _loc3_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManNormalURL());
               if(_loc3_)
               {
                  _loc6_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManBattleURL());
                  if(_loc6_)
                  {
                     _loc3_.AddManResourceVo(_loc6_);
                  }
               }
            }
            _loc7_++;
         }
         _assets.push(rest[0]);
         if(_total == 0)
         {
            setTimeout(cccc,100);
         }
      }
      
      private function cccc() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ManResourceVO = null;
         _loc2_ = 0;
         while(_loc2_ < _assets.length)
         {
            _loc1_ = ManResourceManager.getIns().getResourceByURL(_assets[_loc2_].url);
            if(_loc1_ && _loc1_.isReady == false)
            {
               setTimeout(cccc,100);
               return;
            }
            _loc2_++;
         }
         onC();
      }
      
      protected function onC() : void
      {
         completeFunc.call(null);
      }
      
      public function start() : void
      {
         AssetManager.getIns().startLoadReadyAssets();
      }
      
      public function Destroy() : void
      {
         for each(var _loc1_:AssetItem in _assets)
         {
            _loc1_.destory();
         }
      }
   }
}

