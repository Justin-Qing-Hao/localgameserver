package prefabs.scripts.roles.wjs
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.SkillConfigVO;
   import models.vo.UserVO;
   
   public class WJGong extends ComponentBase
   {
      
      private var skc:SkillConfigVO;
      
      private var userVo:UserVO;
      
      public function WJGong(param1:SkillConfigVO, param2:UserVO)
      {
         super();
         this.userVo = param2;
         this.skc = param1;
      }
   }
}

