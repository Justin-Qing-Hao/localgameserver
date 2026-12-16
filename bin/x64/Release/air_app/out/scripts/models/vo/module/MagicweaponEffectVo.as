package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class MagicweaponEffectVo extends VoBasic
   {
      
      public var name:String;
      
      public var describe:String;
      
      public var dataType:String;
      
      public var id:Number;
      
      public var level:Number;
      
      public var addnumber:Number;
      
      public var number:String;
      
      public var param:Object;
      
      public var resourceId:Number;
      
      public var numberType:String;
      
      public var effect:String;
      
      public var triggerWay:int;
      
      public var randomnumber:String;
      
      public function MagicweaponEffectVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         if(param && param != "")
         {
            param = JSON.parse(String(param));
         }
         else
         {
            param = null;
         }
      }
   }
}

