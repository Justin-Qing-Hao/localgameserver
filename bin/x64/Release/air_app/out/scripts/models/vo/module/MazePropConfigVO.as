package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class MazePropConfigVO extends VoBasic
   {
      
      public var quality:int;
      
      public var addnumber:String;
      
      public var name:String;
      
      public var id:Number;
      
      public var effect:String;
      
      public var career:int;
      
      public var resourceId:Number;
      
      public var text:String;
      
      public var number:String;
      
      public var time:int;
      
      public var Column15:Number;
      
      public var dataType:String;
      
      public var numberType:String;
      
      public var type:int;
      
      public var lvMax:int;
      
      public var beUsable:Number;
      
      public var propType:Number;
      
      public var randomnumber:String;
      
      public var param:Object;
      
      public var summonedCanUse:Boolean;
      
      public function MazePropConfigVO()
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
      }
   }
}

