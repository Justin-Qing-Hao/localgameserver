package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class FreeMazeItemVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var limitCount:Number;
      
      public var isRotation:Number;
      
      public var isPlay:Number;
      
      public function FreeMazeItemVo()
      {
         super();
      }
      
      public function get tips() : String
      {
         return name + ",个数限制" + limitCount + "个";
      }
   }
}

