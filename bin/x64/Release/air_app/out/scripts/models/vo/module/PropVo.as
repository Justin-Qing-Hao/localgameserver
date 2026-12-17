package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class PropVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var isConsume:int;
      
      public var isBattle:int;
      
      public var isUse:int;
      
      public var isSell:int;
      
      public var isFeed:int;
      
      public var isBatch:int;
      
      public var propType:int;
      
      public var propSubType:int;
      
      public var roleConditions:int;
      
      public var quality:int;
      
      public var userLevel:int;
      
      public var attributeT1:String;
      
      public var attributeV1:String;
      
      public var attributeT2:String;
      
      public var attributeV2:String;
      
      public var attributeT3:String;
      
      public var attributeV3:String;
      
      public var describe:String;
      
      public var price:Number;
      
      public var resourceId:int;
      
      public var shipEquId:Number;
      
      public var isAutoPick:Boolean;
      
      public var cd:Number = 0;
      
      public var nameType:String = "道具";
      
      public var bodySize:int;
      
      public var canUseBattleIds:Array;
      
      public var isCanChangeInBattle:int;
      
      public var order:int;
      
      public var handbookOrder:int;
      
      public function PropVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         if(id == 101000020 || id == 101000029)
         {
            isUse = 1;
            isBatch = 1;
            attributeT1 = "coin";
            attributeT2 = "direct";
            attributeV1 = id == 101000020 ? "trialStone" : "lingyu";
            attributeV2 = "1";
         }
      }

      public function get clone() : PropVo
      {
         var _loc1_:PropVo = new PropVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

