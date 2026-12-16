package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E901901 extends MonsterEntity
   {
      
      private var _last:String;
      
      public function E901901(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         if(param1 == "skill4")
         {
            CanAI = false;
            if(_stiffTimer)
            {
               GameFrame.juggler.remove(_stiffTimer);
               _stiffTimer = null;
            }
            _isInStiff = false;
         }
         super.toAttack(param1,param2);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(_last == "skill4" && CurrentState != "skill4")
         {
            CanAI = true;
            _last = null;
         }
         if(_last == null && CurrentState == "skill4")
         {
            _last = "skill4";
         }
      }
      
      override protected function deadFade() : void
      {
      }
   }
}

