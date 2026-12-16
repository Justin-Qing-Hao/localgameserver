package models.proxys
{
   import com.wdcgame.engine.model.proxy.BaseConfigProxy;
   import models.configs.CommonConfig;
   
   public class CommonProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "CommonProxy";
      
      public function CommonProxy(param1:Object = null, param2:String = "json")
      {
         super("CommonProxy",param1,param2);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Object = null;
         super.onRegister();
         if(typeof this._data != "string")
         {
            _loc1_ = this.data["1"];
            for(var _loc2_:String in _loc1_)
            {
               CommonConfig[_loc2_] = _loc1_[_loc2_];
            }
            CommonConfig.PVPcorrectionConfigObject = JSON.parse(CommonConfig.PVPcorrectionConfig);
            CommonConfig.gameWinIconSpace = JSON.parse(String(CommonConfig.gameWinIconSpace));
         }
      }
      
      override public function parseJson(param1:String) : void
      {
         super.parseJson(param1);
         var _loc2_:Object = this.data["1"];
         for(var _loc3_:String in _loc2_)
         {
            CommonConfig[_loc3_] = _loc2_[_loc3_];
         }
         CommonConfig.PVPcorrectionConfigObject = JSON.parse(CommonConfig.PVPcorrectionConfig);
         CommonConfig.gameWinIconSpace = JSON.parse(String(CommonConfig.gameWinIconSpace));
      }
   }
}

