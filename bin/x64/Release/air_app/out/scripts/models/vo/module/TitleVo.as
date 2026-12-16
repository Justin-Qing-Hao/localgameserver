package models.vo.module
{
   public class TitleVo extends EquipmentVo
   {
      
      public var nextTitleId:int;
      
      public var wayDescribe:String;
      
      public var status:int = 0;
      
      public var order:int;
      
      public var lv:int;
      
      public var usefulLife:int;
      
      public var isBuff:int;
      
      public var showData:String;
      
      public var showDataJson:Object;
      
      public function TitleVo()
      {
         super();
      }
      
      override public function get clone() : *
      {
         var _loc1_:TitleVo = new TitleVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         if(showData != "0")
         {
            showDataJson = JSON.parse(showData);
         }
      }
   }
}

