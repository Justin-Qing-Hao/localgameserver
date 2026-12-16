package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class MonsterCardVo extends VoBasic
   {
      
      public var id:Number;
      
      public var levelMax:Number;
      
      public var quality:Number;
      
      public var order:Number;
      
      public var newOrder:Number;
      
      public var operate:String;
      
      public var describe:String;
      
      public var name:String;
      
      public var survival:Number;
      
      public var skills:Vector.<String>;
      
      public var atk:Number;
      
      public var resourceId:Number;
      
      public var smart:Number;
      
      public var basicCd:Number;
      
      public var isOpen:Number;
      
      public var cd:Number = 0;
      
      public var nameType:String;
      
      public var propType:Number;
      
      public function MonsterCardVo()
      {
         super();
      }
      
      public function get clone() : MonsterCardVo
      {
         var _loc1_:MonsterCardVo = new MonsterCardVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

