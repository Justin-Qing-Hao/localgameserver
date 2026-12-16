package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class SecretSkillVo extends VoBasic
   {
      
      public var id:Number;
      
      public var bindSkillId:Number;
      
      public var attributeT:String;
      
      public var attributeV:Array;
      
      public var attributeT2:String;
      
      public var attributeV2:Array;
      
      public var attributeT3:String;
      
      public var attributeV3:Array;
      
      public var skillAttrT:String;
      
      public var skillAttrV:Array;
      
      public var consumeId:Array;
      
      public var describe:String;
      
      public var name:String;
      
      public var paramLink:Number;
      
      public var custom:Number;
      
      public var resourceId:Number;
      
      public var type:Number;
      
      public var levelMax:Number;
      
      public var quality:Number;
      
      public var resetConsumeId:Number;
      
      public function SecretSkillVo()
      {
         super();
      }
   }
}

