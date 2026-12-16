package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E960701 extends MonsterEntity
   {
      
      public function E960701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:GameObject = null;
         super.toAttack(param1,param2);
         if(param1 == "skill5")
         {
            _loc5_ = ["下雨触发器"];
            _loc4_ = 0;
            while(_loc4_ < _loc5_.length)
            {
               _loc3_ = GameObject.FindGameObjectByName(_loc5_[_loc4_]);
               if(_loc3_)
               {
                  _loc3_.TriggerIn(this.gameObject);
               }
               _loc4_++;
            }
         }
      }
   }
}

