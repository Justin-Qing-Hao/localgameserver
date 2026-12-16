package utils
{
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.res.ResBundle;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.utils.setTimeout;
   import models.managers.ModelManager;
   import models.vo.PetConfigVO;
   
   public class WManResLoader
   {
      
      private var _mans:Array;
      
      private var _bun:ResBundle;
      
      private var cb:Function;
      
      private var args:Array;
      
      public function WManResLoader(param1:int, param2:Function, ... rest)
      {
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:String = null;
         super();
         this.args = rest;
         this.cb = param2;
         this._mans = [param1];
         _bun = new ResBundle(onLoadC,onLoadProgress,onIoError);
         _loc5_ = getMansURls(_mans);
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc4_ = "bytes";
            if(_loc5_[_loc6_].indexOf(".png") > -1)
            {
               _loc4_ = "pic";
            }
            _bun.Add(_loc5_[_loc6_],_loc4_);
            _loc6_++;
         }
         _bun.start();
      }
      
      private function onLoadC(param1:*) : void
      {
         var _loc5_:AssetItem = null;
         var _loc6_:ManResourceVO = null;
         var _loc10_:int = 0;
         var _loc15_:int = 0;
         var _loc2_:ResourceVO = null;
         var _loc16_:int = 0;
         var _loc8_:int = 0;
         var _loc13_:ManResourceVO = null;
         var _loc14_:int = 0;
         var _loc4_:Array = null;
         var _loc7_:Array = null;
         var _loc3_:Array = null;
         var _loc12_:String = null;
         var _loc9_:String = null;
         _mans = ArrayUtils.filterKeepOne(_mans);
         _loc10_ = 0;
         while(_loc10_ < _mans.length)
         {
            _loc15_ = int(_mans[_loc10_]);
            _loc2_ = ModelManager.getManResVO(_loc15_);
            _loc16_ = 0;
            while(_loc16_ < param1.length)
            {
               _loc5_ = param1[_loc16_];
               if(_loc2_.normal && _loc5_.url == _loc2_.getManNormalURL())
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc5_.url,_loc5_.data,_loc2_.resourceType,null);
               }
               if(_loc5_.url == _loc2_.getManBattleURL())
               {
                  _loc8_ = 11;
                  if(_loc2_.resourceType == 12)
                  {
                     _loc8_ = 12;
                  }
                  if(_loc2_.resourceType == 120)
                  {
                     _loc8_ = 120;
                  }
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc5_.url,_loc5_.data,_loc8_,null);
               }
               _loc16_++;
            }
            _loc13_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManBattleURL());
            if(_loc2_.resourceType == 12 || _loc2_.resourceType == 120)
            {
               _loc13_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManNormalURL());
               if(_loc13_)
               {
                  _loc6_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManBattleURL());
                  if(_loc6_)
                  {
                     _loc13_.AddManResourceVo(_loc6_);
                  }
               }
            }
            if(_loc2_.battle2 != null)
            {
               for each(var _loc11_:String in _loc2_.getManBattle2URLs())
               {
                  _loc5_ = AssetManager.getIns().getAsset(_loc11_);
                  _loc14_ = 11;
                  if(_loc2_.resourceType == 12)
                  {
                     _loc14_ = 12;
                  }
                  else if(_loc2_.resourceType == 120)
                  {
                     _loc14_ = 120;
                  }
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc11_,_loc5_.data,_loc14_,null);
                  _loc6_ = ManResourceManager.getIns().getResourceByURL(_loc11_);
                  _loc13_.AddManResourceVo(_loc6_);
               }
            }
            if(_loc2_.battle12 != null)
            {
               _loc13_;
               _loc4_ = _loc2_.getManBattle12URLs();
               _loc7_ = [];
               _loc3_ = [];
               while(_loc4_.length > 0)
               {
                  _loc9_ = _loc4_.shift();
                  if(!_loc12_)
                  {
                     _loc12_ = _loc9_;
                  }
                  SimpleTextLog.getIns().log2("battle12 url",_loc9_);
                  if(_loc7_.length < 4)
                  {
                     _loc5_ = AssetManager.getIns().getAsset(_loc9_);
                     _loc7_.push(_loc5_.data);
                     _loc3_.push(_loc9_);
                  }
                  if(_loc7_.length == 4)
                  {
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc12_,_loc5_.data,12,null,_loc7_);
                     _loc7_ = [];
                     _loc12_ = null;
                  }
               }
            }
            _loc10_++;
         }
         setTimeout(cccc,200);
      }
      
      private function cccc() : void
      {
         if(ManResourceManager.getIns().isAllReady)
         {
            cb && cb.apply(null,args);
            this.destroy();
         }
         else
         {
            setTimeout(cccc,200);
         }
      }
      
      private function destroy() : void
      {
         if(!_mans)
         {
            return;
         }
         this._mans = null;
         this._bun.Destroy();
         this._bun = null;
      }
      
      private function getMansURls(param1:Array) : Array
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:RoleConfigVO = null;
         var _loc4_:int = 0;
         var _loc5_:ResourceVO = null;
         var _loc2_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc6_ = int(param1[_loc7_]);
            _loc3_ = ManModelManager.getIns().getManById(_loc6_);
            _loc4_ = _loc3_.resourceId;
            _loc5_ = ResourceManager.getIns().getResourceByID(_loc4_);
            if(_loc5_.normal)
            {
               _loc2_ = _loc2_.concat(_loc5_.getManNormalURL());
            }
            if(_loc5_.battle)
            {
               _loc2_ = _loc2_.concat(_loc5_.getManBattleURL());
            }
            if(_loc5_.battle2 != null)
            {
               _loc2_ = _loc2_.concat(_loc5_.getManBattle2URLs());
            }
            if(_loc5_.battle12 != null)
            {
               _loc2_ = _loc2_.concat(_loc5_.getManBattle12URLs());
            }
            if(_loc3_ is PetConfigVO)
            {
               _loc4_ = int(PetConfigVO(_loc3_).resource_female);
               _loc5_ = ResourceManager.getIns().getResourceByID(_loc4_);
               if(_loc5_)
               {
                  _loc2_ = _loc2_.concat(_loc5_.getManNormalURL());
                  if(_loc5_.battle)
                  {
                     _loc2_ = _loc2_.concat(_loc5_.getManBattleURL());
                  }
               }
            }
            _loc7_++;
         }
         return _loc2_;
      }
      
      private function onLoadProgress(... rest) : void
      {
      }
      
      private function onIoError(param1:String) : void
      {
         ApplicationFacade.getInstance().sendNotification("NF_LOADING_ASSETS_ERROR","找不到=" + param1);
      }
   }
}

