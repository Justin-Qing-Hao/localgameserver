package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E970111 extends MonsterEntity
   {
      
      private var skill1Monsters:Array = [[26,970112],[40,970114],[54,970115],[68,970113]];
      
      private var _temp_skill1Monsters:Array;
      
      private var _zindex:int;
      
      public function E970111(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      private function ttt() : void
      {
         BuffManager.getIns().createBuffs(21007001,this.gameObject,this);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         this._zindex = 0;
         this._temp_skill1Monsters = this.skill1Monsters.concat();
         super.ToAttack(param1,param2);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:Array = null;
         var _loc8_:Number = NaN;
         var _loc7_:Vector.<CharEntity> = undefined;
         var _loc9_:int = 0;
         var _loc2_:GameObject = null;
         _loc9_ = 0;
         var _loc5_:BuffVO = null;
         var _loc6_:SkillConfigVO = null;
         super.doInAdvance(param1);
         if(CurrentState == "skill1")
         {
            if(this._temp_skill1Monsters.length > 0)
            {
               if(this._animator.currentFrame >= this._temp_skill1Monsters[0][0])
               {
                  _loc4_ = this._temp_skill1Monsters.shift();
                  _loc8_ = Number(_loc4_[1]);
                  _loc7_ = GameFrame.battleModelManager.getEntitysByCharId(_loc8_);
                  _loc9_ = 0;
                  while(_loc9_ < _loc7_.length)
                  {
                     if(_loc7_[_loc9_])
                     {
                        _loc7_[_loc9_].ToAttack("skill1");
                     }
                     _loc9_++;
                  }
               }
            }
         }
         var _loc3_:Vector.<GameObject> = GameFrame.battleModelManager.getCamp1();
         _loc9_ = 0;
         while(_loc9_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc9_];
            if(_loc2_.tags.indexOf("man") > -1)
            {
               _loc5_ = BuffManager.getIns().getEntityBuffByBuffConfigId(_loc2_.getComponent(CharEntity) as CharEntity,99002001);
               if(_loc5_)
               {
                  if(!_loc5_.childrens)
                  {
                  }
               }
               if(_loc5_ && _loc5_.childrens && _loc5_.childrens.length >= 3)
               {
                  _loc6_ = SkillModelManager.getIns().getSkillConfigVOByID(3087803);
                  this.RelaseSkill(_loc6_,this.GetPosition().clone(),this.GetDirection().clone());
                  GameFrame.juggler.delayCall(this.removeBuff,0.1,_loc2_);
                  BuffManager.getIns().createBuffs(99002101,this,_loc2_.getComponent(CharEntity) as CharEntity);
                  break;
               }
            }
            _loc9_++;
         }
      }
      
      private function removeBuff(param1:GameObject) : void
      {
         BuffManager.getIns().removeEntityBuffByBuffId(param1.getComponent(CharEntity) as CharEntity,[99002001]);
      }
      
      override public function OnSummonBefore(param1:int) : int
      {
         while(param1 + 50 >= this.gameObject.zSort)
         {
            param1 -= 50;
         }
         this._zindex++;
         return param1 + this._zindex;
      }
   }
}

