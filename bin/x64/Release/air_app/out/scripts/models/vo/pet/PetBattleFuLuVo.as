package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetBattleFuLuVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var nameType:String;
      
      public var type:String;
      
      public var resourceId:Number;
      
      public var quality:Number;
      
      public var isSell:Number;
      
      public var describe:String;
      
      public var level:Number;
      
      public var levelUp_type:Number;
      
      public var levelUp_subType:Number;
      
      public var levelUp_count:Number;
      
      public var targetId:Number;
      
      public var price:Number;
      
      public var effect_type:int;
      
      public var target_me:int;
      
      public var target_me_petIds:Array;
      
      public var target_me_buffIds:Array;
      
      public var target_enemy:int;
      
      public var target_enemy_petIds:Array;
      
      public var target_enemy_buffIds:Array;
      
      public var icon:String;
      
      public var priorityLevel:int;
      
      public var param:String;
      
      public function PetBattleFuLuVo()
      {
         super();
      }
   }
}

