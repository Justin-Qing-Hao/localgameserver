package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E230701 extends MonsterEntity
   {
      
      private var sons:Vector.<E231101> = new Vector.<E231101>();
      
      public function E230701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc5_:int = 0;
         var _loc4_:E231101 = null;
         super.onAttacked(param1,param2,param3);
         if(param2 && param2.userVo.type == "role")
         {
            _loc5_ = this.sons.length - 1;
            while(_loc5_ >= 0)
            {
               _loc4_ = this.sons[_loc5_];
               if(_loc4_ && !_loc4_.deleted)
               {
                  _loc4_.ToNext();
                  UserVO(this.userVo).UpdatePower(1);
               }
               else
               {
                  this.sons.splice(_loc5_,1);
               }
               _loc5_--;
            }
         }
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc2_:E231101 = null;
         super.OnSummon(param1);
         if(param1)
         {
            _loc2_ = param1.getComponent(CharEntity) as E231101;
            if(_loc2_ is E231101)
            {
               this.sons.push(_loc2_);
            }
         }
      }
   }
}

