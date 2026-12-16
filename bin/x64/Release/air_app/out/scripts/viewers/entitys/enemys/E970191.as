package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.Vector2D;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E970191 extends MonsterEntity
   {
      
      private var _targets:Array;
      
      private var currTaget:GameObject;
      
      private var _hasBuffObj:Object;
      
      private var baoSkc1:SkillConfigVO;
      
      private var baoSkc2:SkillConfigVO;
      
      private var _buffs:Array;
      
      private var _mans:Array;
      
      public function E970191(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _hasBuffObj = {};
         _buffs = [];
         _mans = [];
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc3_:Object = null;
         super.ToAttack(param1,param2);
         if(CurrentState == "skill2")
         {
            getTarget();
            if(this._targets.length > 0)
            {
               _loc3_ = this.manConfig.custom;
               currTaget = _targets[0];
               BuffManager.getIns().createBuffs(_loc3_.buffId,this,currTaget.getComponent(CharEntity) as CharEntity);
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc10_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:BuffVO = null;
         var _loc7_:ManEntity = null;
         var _loc5_:SkillConfigVO = null;
         var _loc4_:int = 0;
         var _loc8_:Vector2D = null;
         super.doInAdvance(param1);
         var _loc11_:int = int(this.manConfig.custom.buffId);
         var _loc2_:Vector.<BuffVO> = BuffManager.getIns().getBuffsBySender(this);
         _loc10_ = 0;
         while(_loc10_ < _loc2_.length)
         {
            if(_loc2_[_loc10_] && _loc2_[_loc10_].config.id == _loc11_)
            {
               if(!_hasBuffObj.hasOwnProperty(_loc2_[_loc10_].id))
               {
                  _hasBuffObj[_loc2_[_loc10_].id] = 1;
                  _buffs.push(_loc2_[_loc10_]);
                  _mans.push(_loc2_[_loc10_].receiveEntity);
               }
            }
            _loc10_++;
         }
         var _loc9_:int = -1;
         _loc6_ = 0;
         while(_loc6_ < _buffs.length)
         {
            _loc3_ = this._buffs[_loc6_];
            if(_loc3_ && _loc3_.Deleted)
            {
               _loc7_ = _mans[_loc6_] as ManEntity;
               if(_loc7_)
               {
                  if(!this.baoSkc1)
                  {
                     this.baoSkc1 = SkillModelManager.getIns().getSkillConfigVOByID(this.manConfig.custom.skillIds[0],true);
                  }
                  if(!this.baoSkc2)
                  {
                     this.baoSkc2 = SkillModelManager.getIns().getSkillConfigVOByID(this.manConfig.custom.skillIds[1],true);
                  }
                  if(_loc3_.childrenNum >= 4)
                  {
                     _loc5_ = this.baoSkc2;
                  }
                  else
                  {
                     _loc5_ = this.baoSkc1;
                  }
                  _loc4_ = 1;
                  if(_loc3_.childrens && _loc3_.childrens.length > 0)
                  {
                     _loc4_ += _loc3_.childrens.length;
                  }
                  _loc5_.skillDefault = this.manConfig.custom.skillDefaultA + this.manConfig.custom.skillDefaultB * _loc4_;
                  _loc8_ = _loc7_.GetPosition().clone();
                  RelaseSkill(_loc5_,_loc8_,Vector2D.right);
               }
               delete this._hasBuffObj[_loc3_.id];
               _buffs[_loc6_] = null;
               _mans[_loc6_] = null;
               _loc9_ = _loc6_;
            }
            _loc6_++;
         }
         if(_loc9_ > -1)
         {
            this._buffs.splice(_loc9_,1);
            this._mans.splice(_loc9_,1);
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
         this.checkBuff(param2 as ManEntity);
      }
      
      private function checkBuff(param1:ManEntity) : void
      {
         var _loc3_:int = int(this.manConfig.custom.buffId);
         var _loc2_:BuffVO = BuffManager.getIns().getEntityBuffByBuffConfigId(param1,_loc3_);
         if(_loc2_)
         {
            BuffManager.getIns().createBuffs(_loc3_,this,param1);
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
         var _loc3_:int = GameFrame.battleModelManager.getRandom("e970191") * _loc2_.length;
         if(_loc2_.length > 0)
         {
            _loc1_ = _loc2_[_loc3_];
         }
         if(!_loc1_)
         {
            _loc1_ = UserModelManager.getIns().getPlayerHorses();
            if(_loc1_)
            {
               _loc2_.push(_loc1_);
            }
         }
         this._targets = _loc2_;
      }
      
      override public function OnDestroy() : void
      {
         if(this._buffs)
         {
            this._buffs.length = 0;
         }
         if(this._mans)
         {
            this._mans.length = 0;
         }
         super.OnDestroy();
      }
   }
}

