package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class StrongerShowVo extends VoBasic
   {
      
      public var isOpen:Number;
      
      public var resourcesType:Number;
      
      public var part:String;
      
      public var id:String;
      
      public var targetId:Number;
      
      public var strongerResources:String;
      
      public var title:String;
      
      public var name:String;
      
      public var iconName:String;
      
      public var describe:String;
      
      public var describe2:String;
      
      public var describe3:String = "null";
      
      public var icon:String;
      
      public var openModule:String = "null";
      
      public var openModuleParam:String = null;
      
      public function StrongerShowVo()
      {
         super();
      }
   }
}

