package models
{
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import models.vo.UserVO;
   
   public class EquipmentParamLoader
   {
      
      private var _currentEquipmentParam:EquipmentParam;
      
      private var eqs:Array;
      
      private var userVo:UserVO;
      
      private var callBack:Function;
      
      public function EquipmentParamLoader(param1:EquipmentParam, param2:Function)
      {
         var _loc3_:String = null;
         super();
         this.callBack = param2;
         if(param1)
         {
            _currentEquipmentParam = param1;
            _loc3_ = param1.getResUrl();
            if(_loc3_)
            {
               AssetManager.getIns().loadAsset(_loc3_,"bytes",onc1,null,0,0,_loc3_);
            }
         }
      }
      
      public function load2(param1:EquipmentParam, param2:EquipmentParam) : void
      {
         this.eqs = [param1,param2];
         this.load();
      }
      
      private function load() : void
      {
         var _loc2_:* = this.eqs.shift();
         this._currentEquipmentParam = _loc2_;
         var _loc1_:String = _loc2_.getResUrl();
         if(_loc1_)
         {
            AssetManager.getIns().loadAsset(_loc1_,"bytes",onc1,null,0,0,_loc1_);
         }
      }
      
      private function onc1(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         AssetManager.getIns().addBattle(_loc2_);
         var _loc3_:uint = 31;
         if(this._currentEquipmentParam)
         {
            _loc3_ = uint(this._currentEquipmentParam.getResType());
         }
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc2_.param as String,_loc2_.data,_loc3_,ready);
      }
      
      private function ready(param1:ManResourceVO) : void
      {
         this.callBack.call(null,param1,this._currentEquipmentParam);
         if(this.eqs && this.eqs.length > 0)
         {
            this.load();
         }
      }
   }
}

