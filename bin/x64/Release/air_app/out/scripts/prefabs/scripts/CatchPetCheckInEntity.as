package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class CatchPetCheckInEntity extends ComponentBase
   {
      
      private static const DIST:Number = 200;
      
      private var _time2:Number = 0;
      
      public function CatchPetCheckInEntity()
      {
         super();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         _time2 += param1;
         if(_time2 >= 0.5)
         {
            do1();
            _time2 -= 0.5;
         }
      }
      
      private function do1() : void
      {
         var _loc2_:Boolean = false;
         var _loc5_:GameObject = null;
         var _loc8_:int = 0;
         var _loc6_:ManEntity = null;
         var _loc3_:Number = NaN;
         var _loc7_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("player");
         var _loc4_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("monster");
         if(_loc4_.length < 1)
         {
            return;
         }
         for each(var _loc1_:GameObject in _loc7_)
         {
            if(_loc1_ && _loc1_.isDie == false)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc4_.length)
               {
                  _loc5_ = _loc4_[_loc8_];
                  _loc6_ = _loc5_.getComponent(ManEntity) as ManEntity;
                  if(_loc6_)
                  {
                     if(RoleConfigVO(_loc6_.userVo.configVo).canCatch == 1)
                     {
                        _loc3_ = _loc5_.Position.dist(_loc1_.Position);
                        if(_loc3_ < 200)
                        {
                           _loc2_ = true;
                           break;
                        }
                     }
                  }
                  _loc8_++;
               }
            }
         }
         showTip(_loc2_);
      }
      
      private function showTip(param1:Boolean) : void
      {
         ApplicationFacade.getInstance().sendNotification("NF_SHOW_CATECH_PET_TIP",{"hasIn":param1});
      }
   }
}

