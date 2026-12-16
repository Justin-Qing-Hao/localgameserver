package models.vo.module
{
   import modules.utils.Unify;
   
   public class WashItemVo extends EquipmentVo
   {
      
      public var washItemId:int;
      
      public var washNum:int;
      
      public var washTicket:int;
      
      public var isWash:int = 1;
      
      public var itemWash:String;
      
      public function WashItemVo()
      {
         super();
      }
      
      public function get itemWashData() : Object
      {
         return Unify.getWashItem(itemWash);
      }
   }
}

