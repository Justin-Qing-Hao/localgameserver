package modules.cardHouse.model
{
   import com.wdcgame.utils.VoBasic;
   import models.vo.module.LandformVo;
   
   public class MapItemVo extends VoBasic
   {
      
      public var landformVo:LandformVo;
      
      public var status:int = 0;
      
      public function MapItemVo()
      {
         super();
      }
   }
}

