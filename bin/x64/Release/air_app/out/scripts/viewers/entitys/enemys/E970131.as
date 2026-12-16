package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   import prefabs.scripts.WindEntity;
   import viewers.container.BattleMapBase;
   
   public class E970131 extends MonsterEntity
   {
      
      private var _currQiuJinChar:CharEntity;
      
      private var windTime:Number = 0;
      
      public function E970131(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:TMXLayer = null;
         var _loc3_:TMXLayer = null;
         super.doInAdvance(param1);
         if(this.windTime > 0)
         {
            this.windTime -= param1;
            if(this.windTime <= 0)
            {
               _loc2_ = BattleMapBase.Ins.map.GetLayerByName("wind1");
               _loc2_.visible = false;
               GameObject.FindGameObjectByName("wind1").active = false;
               _loc3_ = BattleMapBase.Ins.map.GetLayerByName("wind2");
               _loc3_.visible = false;
               GameObject.FindGameObjectByName("wind2").active = false;
            }
         }
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc12_:GameObject = null;
         var _loc3_:Vector.<GameObject> = undefined;
         var _loc8_:int = 0;
         var _loc5_:UserVO = null;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:CharEntity = null;
         var _loc10_:Array = null;
         var _loc7_:int = 0;
         var _loc11_:TMXLayer = null;
         var _loc13_:WindEntity = null;
         var _loc14_:TMXLayer = null;
         var _loc15_:WindEntity = null;
         super.toAttack(param1,param2);
         if(param1 == "protect" || param1 == "skill5")
         {
            _loc3_ = new Vector.<GameObject>();
            if(GameFrame.battleModelManager.levelInfo)
            {
               _loc8_ = 0;
               while(_loc8_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc5_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc8_]);
                  if(_loc5_ && _loc5_.isDie == false && _loc5_.isNotJoinBattle == false)
                  {
                     _loc12_ = GameFrame.battleModelManager.getEntityByUserVo(_loc5_);
                     if(_loc12_)
                     {
                        _loc3_.push(_loc12_);
                     }
                  }
                  _loc8_++;
               }
            }
            _loc12_ = null;
            _loc9_ = GameFrame.battleModelManager.getRandom("e970131") * _loc3_.length;
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               if(_loc6_ == _loc9_)
               {
                  _loc12_ = _loc3_[_loc6_];
                  break;
               }
               _loc6_++;
            }
            if(_loc12_)
            {
               _loc4_ = _loc12_.getComponent(CharEntity) as CharEntity;
               _loc4_.ToIdle();
               _loc4_.canManual = false;
               this._currQiuJinChar = _loc4_;
               this.summon(_loc4_.GetPosition().clone(),_loc4_.GetDirection().clone());
            }
            _loc10_ = [];
            _loc7_ = 0;
            while(_loc7_ < _loc3_.length)
            {
               if(_loc3_[_loc7_] != this._currQiuJinChar.gameObject)
               {
                  _loc4_ = _loc3_[_loc7_].getComponent(CharEntity) as CharEntity;
                  if(_loc4_ && _loc4_.userVo)
                  {
                     _loc10_.push(_loc4_.userVo.teamPs);
                  }
               }
               _loc7_++;
            }
            if(this.GetDirection().x == 1)
            {
               _loc11_ = BattleMapBase.Ins.map.GetLayerByName("wind1");
               _loc11_.visible = true;
               _loc13_ = GameObject.FindGameObjectByName("wind1").getComponent(WindEntity) as WindEntity;
               if(_loc13_)
               {
                  _loc13_.set_whoTriggerPosTag(_loc10_);
               }
               GameObject.FindGameObjectByName("wind1").active = true;
            }
            else if(this.GetDirection().x == -1)
            {
               _loc14_ = BattleMapBase.Ins.map.GetLayerByName("wind2");
               _loc14_.visible = true;
               _loc15_ = GameObject.FindGameObjectByName("wind2").getComponent(WindEntity) as WindEntity;
               if(_loc15_)
               {
                  _loc15_.set_whoTriggerPosTag(_loc10_);
               }
               GameObject.FindGameObjectByName("wind2").active = true;
            }
            this.windTime = 10;
            if(this.manConfig.custom)
            {
               windTime = this.manConfig.custom.windTime;
            }
         }
      }
      
      private function summon(param1:Vector2D, param2:Vector2D) : void
      {
         if(isDie)
         {
            return;
         }
         var _loc4_:SkillParam = new SkillParam();
         _loc4_.x = _loc4_.y = 0;
         _loc4_.type = 9;
         _loc4_.arrowNum = 1;
         _loc4_.shootFrame = 0;
         var _loc3_:int = 970132;
         _loc4_.summonMonster = _loc3_;
         _loc4_.summonCoord = new Rectangle(param1.x,param1.y - 0,0,0);
         _loc4_.summonCoordType = 4;
         _loc4_.summonDeadWay_Idle = 20;
         addSkillEntity(_loc4_,param1,param2,null,0);
         SimpleTextLog.getIns().log("summon",param1.x,param1.y);
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc2_:E970132 = null;
         super.OnSummon(param1);
         if(param1)
         {
            param1.zSort = this._currQiuJinChar.gameObject.zSort + 10;
            _loc2_ = param1.getComponent(E970132) as E970132;
            if(_loc2_)
            {
               _loc2_.SetQiuJian(this._currQiuJinChar);
            }
            GameObject.Sort();
         }
      }
   }
}

