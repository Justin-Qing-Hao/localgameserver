package viewers.entitys.enemys
{
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.ManEntity;
   
   public class E300101 extends ManEntity
   {
      
      private var _skillcontrol:SkillControl;
      
      private var _sended:Boolean;
      
      private var _used:Boolean;
      
      public function E300101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
   }
}

