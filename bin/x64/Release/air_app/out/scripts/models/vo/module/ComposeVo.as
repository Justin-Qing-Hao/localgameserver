package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class ComposeVo extends VoBasic
   {
      public var roleConditions:Number;
      
      public var id:Number;
      
      public var name:String;
      
      public var succRate:Number;
      
      public var specialRate:Number;
      
      public var isBonus:Number;
      
      public var specialPropId:Number;
      
      public var mifangId:Number;
      
      public var composeEXP:Number;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var consume_count:String;
      
      public var joinId:String;
      
      public var labelType:Number;
      
      public var label:Number;
      
      public var labelName:String;
      
      public var composeLevel:Number;
      
      public var dungeonId:Number;
      
      public var targetId:Number;
      
      public var order:Number;
      
      public var tabOrder:Number;
      
      public var tipsId:Number;
      
      public function ComposeVo()
      {
         super();
      }
   }
}

