package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E906302 extends MonsterEntity
   {
      
      public function E906302(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc3_:GameObject = null;
         var _loc4_:ManEntity = null;
         super.toAttack(param1,param2);
         if(param1 == "skill5")
         {
            _loc3_ = GameFrame.battleModelManager.getEntityByCharId(906313);
            if(!_loc3_)
            {
               _loc3_ = GameFrame.battleModelManager.getEntityByCharId(906303);
            }
            if(_loc3_)
            {
               _loc4_ = _loc3_.getComponent(ManEntity) as ManEntity;
               if(_loc4_ && _loc4_.isDie == false)
               {
                  _loc4_.ClearCurrentAI();
                  _loc3_.setPosition(this.gameObject.Position.clone());
                  _loc3_.SetDirection(this.GetDirection().clone());
                  _loc4_.ToAttack(param1);
               }
            }
         }
      }
   }
}

