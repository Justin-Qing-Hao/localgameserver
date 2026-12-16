package models
{
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   
   public class DragonParamLoader
   {
      
      private var callBack:Function;
      
      public function DragonParamLoader(param1:String, param2:Function)
      {
         super();
         this.callBack = param2;
         if(param1)
         {
            AssetManager.getIns().loadAsset(param1,"bytes",onc1,null,0,0,param1);
         }
      }
      
      private function onc1(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         AssetManager.getIns().addBattle(_loc2_);
         var _loc3_:uint = 31;
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc2_.param as String,_loc2_.data,_loc3_,ready);
      }
      
      private function ready(param1:ManResourceVO) : void
      {
         this.callBack.call(null,param1);
      }
   }
}

