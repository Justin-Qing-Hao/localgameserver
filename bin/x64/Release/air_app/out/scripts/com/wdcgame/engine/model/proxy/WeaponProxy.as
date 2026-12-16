package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.csv.CsvVo;
   import com.wdcgame.engine.error.NotImplementedError;
   import com.wdcgame.engine.model.WeaponConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import flash.utils.Dictionary;
   
   public class WeaponProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "WeaponProxy";
      
      private var _dataDict:Dictionary = new Dictionary();
      
      public function WeaponProxy(param1:* = null)
      {
         super("WeaponProxy",param1);
      }
      
      public static function getConfigById(param1:int) : WeaponConfigVO
      {
         var _loc2_:WeaponProxy = ApplicationFacade.getInstance().retrieveProxy("WeaponProxy") as WeaponProxy;
         var _loc3_:WeaponConfigVO = _loc2_.dataDict[param1];
         if(!_loc3_)
         {
            _loc3_ = new WeaponConfigVO();
            _loc3_.buildFromObject(_loc2_.getData()[param1]);
         }
         return _loc3_;
      }
      
      public function get dataDict() : Dictionary
      {
         return _dataDict;
      }
      
      protected function parseAll(param1:*) : void
      {
         if(param1 is XML)
         {
            for each(var _loc2_:XML in param1.RECORD)
            {
               parse(_loc2_);
            }
         }
         else
         {
            parseCsv(param1);
         }
      }
      
      private function parse(param1:XML) : void
      {
         throw new NotImplementedError();
      }
      
      override public function parseCsv(param1:CsvVo) : void
      {
         var _loc3_:WeaponConfigVO = null;
         for each(var _loc2_:Array in param1.filedDatas)
         {
            _loc3_ = new WeaponConfigVO();
            _loc3_.buildFromCSV(param1.fieldNames,_loc2_);
            _dataDict[_loc3_.id] = _loc3_;
         }
      }
      
      public function parseData(param1:CsvVo) : void
      {
         parseCsv(param1);
      }
   }
}

