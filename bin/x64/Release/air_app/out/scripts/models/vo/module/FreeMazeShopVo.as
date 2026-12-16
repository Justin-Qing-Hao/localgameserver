package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class FreeMazeShopVo extends VoBasic
   {
      
      public var id:String;
      
      public var name:String;
      
      public var type:Number;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var consume_count:Number;
      
      public var order:Number;
      
      public var isOpen:Number;
      
      public var icon:String;
      
      public var tips:String;
      
      public function FreeMazeShopVo()
      {
         super();
      }
   }
}

