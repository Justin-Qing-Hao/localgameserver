package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E60718 extends MonsterEntity
   {
      
      public function E60718(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc4_:GameObject = null;
         var _loc3_:MovieClipAnimator = null;
         super.toAttack(param1,param2);
         if(param1 == "protect" || param1 == "skill4")
         {
            _loc4_ = GameObject.FindGameObjectByName("场景特效");
            if(_loc4_)
            {
               _loc4_.active = true;
               _loc3_ = _loc4_.getComponent(MovieClipAnimator) as MovieClipAnimator;
               if(_loc3_)
               {
                  _loc3_.RePlay();
               }
            }
         }
      }
   }
}

