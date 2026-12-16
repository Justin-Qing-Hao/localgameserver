package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E970102 extends MonsterEntity
   {
      
      private var _skill3_1:GameObject;
      
      private var _target:GameObject;
      
      private var _skill3Time:Number;
      
      public function E970102(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
      }
      
      override public function onDamage(param1:Number) : void
      {
         var _loc2_:E970101 = null;
         super.onDamage(param1);
         var _loc3_:GameObject = GameFrame.battleModelManager.getEntityByCharId(970101) as GameObject;
         if(_loc3_)
         {
            _loc2_ = _loc3_.getComponent(E970101) as E970101;
            if(_loc2_)
            {
               _loc2_.userVo.updateHP(param1,false,"");
               _loc2_.userVo.totalHurtDamage += param1;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc2_:String = null;
         super.doInAdvance(param1);
         if(!this._skill3_1)
         {
            _loc3_ = this.getSkillByAc("skill3");
            _loc2_ = this.userVo.Id + "_" + 2 + "_+skillid=" + _loc3_.id.toString() + "_skill3_1";
            this._skill3_1 = GameObject.FindGameObjectByName(_loc2_);
            if(this._skill3_1)
            {
               this.getTarget();
               if(this._target)
               {
                  BuffManager.getIns().createBuffs(5021601,this.gameObject,this._target.getComponent(CharEntity) as CharEntity);
                  this._skill3Time = 2;
               }
            }
         }
         else
         {
            if(isNaN(this._skill3Time) != false)
            {
               this._skill3_1 = null;
               return;
            }
            this._skill3Time -= param1;
            if(this._skill3Time <= 0)
            {
               BuffManager.getIns().createBuffs(5021701,this.gameObject,this._target.getComponent(CharEntity) as CharEntity);
               this.checkDamageOtherPlayer(this._skill3_1.Position.clone());
               this._skill3_1.Destroy();
               this._skill3_1 = null;
               this._skill3Time = NaN;
               return;
            }
            if(this._target)
            {
               this._skill3_1.setPosition(Vector2D.weak(this._target.x,720));
            }
         }
      }
      
      private function checkDamageOtherPlayer(param1:Vector2D) : void
      {
         var _loc3_:GameObject = null;
         var _loc6_:int = 0;
         var _loc5_:Rectangle = null;
         var _loc4_:CharEntity = null;
         var _loc2_:Rectangle = new Rectangle(-218,-800,436,1600);
         _loc6_ = 0;
         while(_loc6_ < GameFrame.battleModelManager.getCamp1().length)
         {
            _loc3_ = GameFrame.battleModelManager.getCamp1()[_loc6_];
            if(_loc3_ != this._target && _loc3_.tags.indexOf("man") > -1)
            {
               _loc5_ = new Rectangle(param1.x + _loc2_.x,param1.y + _loc2_.y,_loc2_.width,_loc2_.height);
               if(_loc5_.contains(_loc3_.Position.x,_loc3_.Position.y))
               {
                  _loc4_ = _loc3_.getComponent(CharEntity) as CharEntity;
                  if(_loc4_ && _loc4_.isWudi() == false)
                  {
                     BuffManager.getIns().createBuffs(5021801,this.gameObject,_loc4_);
                  }
               }
            }
            _loc6_++;
         }
      }
      
      private function getTarget() : void
      {
         var _loc1_:GameObject = null;
         var _loc5_:int = 0;
         var _loc4_:UserVO = null;
         var _loc2_:Array = [];
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc5_ = 0;
            while(_loc5_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc4_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc5_]);
               if(_loc4_ && _loc4_.isDie == false && _loc4_.isNotJoinBattle == false)
               {
                  _loc1_ = GameFrame.battleModelManager.getEntityByUserVo(_loc4_);
                  _loc2_.push(_loc1_);
               }
               _loc5_++;
            }
         }
         var _loc3_:int = GameFrame.battleModelManager.getRandom("e970102") * _loc2_.length;
         if(_loc2_.length > 0)
         {
            _loc1_ = _loc2_[_loc3_];
         }
         if(!_loc1_)
         {
            _loc1_ = UserModelManager.getIns().getPlayerHorses();
         }
         this._target = _loc1_;
      }
   }
}

