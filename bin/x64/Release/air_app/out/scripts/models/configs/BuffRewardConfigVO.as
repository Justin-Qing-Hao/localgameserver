package models.configs
{
   import com.wdcgame.utils.VoBasic;
   import models.vo.BuffSceneConfigVo;
   import models.vo.module.ItemVoManager;
   
   public class BuffRewardConfigVO extends VoBasic
   {
      
      public var id:Number;
      
      public var integral:Array;
      
      public var buffSceneId:Array;
      
      public function BuffRewardConfigVO()
      {
         super();
      }
      
      public function getBuffSceneConfigVo(param1:int) : BuffSceneConfigVo
      {
         var _loc4_:int = 0;
         var _loc3_:BuffSceneConfigVo = null;
         _loc4_ = 0;
         while(_loc4_ < integral.length)
         {
            if(param1 <= integral[_loc4_])
            {
               break;
            }
            _loc4_++;
         }
         var _loc2_:int = int(buffSceneId[_loc4_]);
         if(_loc2_ > 0)
         {
            _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"BuffScene") as BuffSceneConfigVo;
         }
         return _loc3_;
      }
   }
}

