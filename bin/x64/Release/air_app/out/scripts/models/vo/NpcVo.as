package models.vo
{
   import com.wdcgame.utils.VoBasic;
   
   public class NpcVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var visibleAfterTaskId:int;
      
      public var hideAfterTaskId:int;
      
      public var visibleAfterDungeonId:int;
      
      public var visibleAfterLevel:int;
      
      public var talk:String = "";
      
      public var dungeonIds:Array = [];
      
      public var dungeonId:String;
      
      public var iconId:String;
      
      public var describe:String;
      
      public var itemIds:Array = [];
      
      public var itemId:String;
      
      public var openModule:String;
      
      public var openModuleParam:String;
      
      public var openBtnName:String;
      
      public var functionOpenId:String;
      
      public var isTalk:int;
      
      public var resourceId:int;
      
      public function NpcVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         if(dungeonId != "-1")
         {
            dungeonIds = dungeonId.split(";");
         }
         if(itemId != "-1")
         {
            itemIds = itemId.split(";");
         }
      }
   }
}

