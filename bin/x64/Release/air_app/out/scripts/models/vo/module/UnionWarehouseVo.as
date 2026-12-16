package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   import com.ywxgame.models.manager.UnionManager;
   
   public class UnionWarehouseVo extends VoBasic
   {
      
      public var buyMaxDayNum:Number;
      
      public var buy_count:Number;
      
      public var id:Number;
      
      public var itemId:Number;
      
      public var sell_count:Number;
      
      public var sellMaxDayNum:Number;
      
      public var unionMoney:Number;
      
      public var unionMoneyBuyMaxDayNum:Number;
      
      public var name:String;
      
      public var dayBuy:String;
      
      public function UnionWarehouseVo()
      {
         super();
      }
      
      public function get buyMaxDayNum2() : int
      {
         return UnionManager.getIns().getMyBuyNumber();
      }
   }
}

