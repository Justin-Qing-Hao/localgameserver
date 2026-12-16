package models.vo
{
   import com.wdcgame.utils.VoBasic;
   import models.managers.ModelManager;
   
   public class DropVO extends VoBasic
   {
      
      public static const TYPE_NAME_coin:String = "coin";
      
      public static const TYPE_NAME_item:String = "item";
      
      public static const TYPE_NAME_exp:String = "exp";
      
      public var isAutoPick:Boolean;
      
      public var count:int;
      
      public var index:int;
      
      public var monsterId:Number;
      
      public var subType:String;
      
      public var type:String;
      
      public var hasPick:Boolean;
      
      public var DropIndex:int;
      
      public function DropVO()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
      }
      
      public function getIsExp() : Boolean
      {
         return ModelManager.getIns().getObjectIsExp(this.type,this.subType);
      }
      
      public function getIsPetExp() : Boolean
      {
         return ModelManager.getIns().getObjectIsPetExp(this.type,this.subType);
      }
      
      public function getIsXP() : Boolean
      {
         return false;
      }
      
      public function getIsSpirit() : Boolean
      {
         return ModelManager.getIns().getObjectIsSpirit(this.type,this.subType);
      }
      
      public function getIsItem() : Boolean
      {
         return ModelManager.getIns().getObjectIsItem(this.type,this.subType);
      }
      
      public function getIsEquip() : Boolean
      {
         return ModelManager.getIns().getObjectIsEquip(this.type,this.subType);
      }
      
      public function getIsFeather() : Boolean
      {
         return ModelManager.getIns().getObjectIsFeather(this.type,this.subType);
      }
      
      public function getIsRune() : Boolean
      {
         return ModelManager.getIns().getObjectIsRune(this.type,this.subType);
      }
      
      public function clone() : DropVO
      {
         var _loc1_:DropVO = new DropVO();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
      
      override public function toString() : String
      {
         return type + "" + subType + "" + count;
      }
   }
}

