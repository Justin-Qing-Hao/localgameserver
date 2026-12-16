package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.AIControl;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   
   public class TriggerLev13_2aEntity extends ComponentBase
   {
      
      private var _mid1s:Array;
      
      private var _mid2s:Array;
      
      private var _monster1:Vector.<CharEntity>;
      
      private var _monster2:Vector.<CharEntity>;
      
      private var mid3InStateMid2Enter:Array;
      
      private var actives:Array;
      
      private var _bossGa:GameObject;
      
      private var _autoAttack:Boolean;
      
      private var mid3ToAttack:Array;
      
      public function TriggerLev13_2aEntity()
      {
         super();
         _monster1 = new Vector.<CharEntity>();
         _monster2 = new Vector.<CharEntity>();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _mid1s = String(this.gameObject.objectVo.properties.mid1).split(";");
         _mid2s = String(this.gameObject.objectVo.properties.mid2).split(";");
         this.mid3InStateMid2Enter = this.gameObject.objectVo.properties.mid3InStateMid2Enter.split(";");
         if(String(this.gameObject.objectVo.properties.actives) != "")
         {
            this.actives = String(this.gameObject.objectVo.properties.actives).split(";");
         }
         this.mid3ToAttack = this.gameObject.objectVo.properties.mid3ToAttack.split(";");
         this.mid3ToAttack[1] = int(this.mid3ToAttack[1]);
         this.mid3ToAttack[2] = int(this.mid3ToAttack[2]);
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:CharEntity = null;
         super.doIn1Second();
         if(this._autoAttack)
         {
            var _loc2_:int = 2;
            var _loc3_:Number = this.mid3ToAttack[_loc2_] + 1;
            this.mid3ToAttack[_loc2_] = _loc3_;
            if(this.mid3ToAttack[2] >= this.mid3ToAttack[1])
            {
               this.mid3ToAttack[2] = 0;
               if(this._bossGa && this._bossGa.isDie == false)
               {
                  _loc1_ = this._bossGa.getComponent(CharEntity) as MonsterEntity;
                  _loc1_.ToAttack(this.mid3ToAttack[0]);
               }
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Vector.<CharEntity> = undefined;
         var _loc8_:int = 0;
         var _loc3_:ManEntity = null;
         _loc8_ = 0;
         var _loc5_:AIControl = null;
         var _loc6_:int = 0;
         var _loc7_:GameObject = null;
         _loc6_ = 0;
         _loc7_ = null;
         var _loc4_:int = 0;
         super.doInAdvance(param1);
         if(_monster1.length == 0)
         {
            _loc2_ = GameFrame.battleModelManager.getEntitysByCharId(_mid1s[0]);
            if(_loc2_.length > 0)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc2_.length)
               {
                  if(_monster1.indexOf(_loc2_[_loc8_]) < 0)
                  {
                     _monster1.push(_loc2_[_loc8_]);
                  }
                  _loc8_++;
               }
               _loc2_.length = 0;
            }
         }
         _loc8_ = 0;
         _loc8_ = 0;
         while(_loc8_ < _monster2.length)
         {
            _loc3_ = _monster2[_loc8_];
            if(_loc3_.gameObject.deleted)
            {
               this._monster1[0].gameObject.active = true;
               _monster2.splice(_loc8_,1);
               if(this._bossGa)
               {
                  _loc3_ = this._bossGa.getComponent(CharEntity) as MonsterEntity;
                  BuffManager.getIns().removeEntityBuffByBuffId(_loc3_,[mid3InStateMid2Enter[1]]);
                  _loc3_.CanAI = true;
                  _loc5_ = _bossGa.getComponent(AIControl) as AIControl;
                  if(_loc5_)
                  {
                     _loc5_.SetGetCDConNode(0);
                  }
                  _loc3_.StartCurrentAI();
                  this._autoAttack = false;
                  _loc3_.needWudiEffect = true;
                  RoleConfigVO(_loc3_.userVo.configVo).isMigration = true;
               }
               _loc6_ = 0;
               while(_loc6_ < this.actives.length)
               {
                  _loc7_ = GameObject.FindGameObjectByName(this.actives[_loc6_]);
                  if(_loc7_)
                  {
                     _loc7_.active = false;
                  }
                  _loc6_++;
               }
               break;
            }
            _loc3_.gameObject.zSort = 30;
            _loc8_++;
         }
         if(!this._bossGa)
         {
            this._bossGa = BattleModelManager.getIns().getEntityByCharId(this.gameObject.objectVo.properties.mid3);
         }
         if(this._bossGa)
         {
            _loc3_ = this._bossGa.getComponent(CharEntity) as MonsterEntity;
            if(_loc3_ && _loc3_.CurrentState == this.mid3InStateMid2Enter[0])
            {
               _loc6_ = 0;
               while(_loc6_ < this.actives.length)
               {
                  _loc7_ = GameObject.FindGameObjectByName(this.actives[_loc6_]);
                  if(_loc7_)
                  {
                     _loc7_.active = true;
                  }
                  _loc6_++;
               }
               if(_monster2.length == 0)
               {
                  _loc3_.CanAI = false;
                  _loc3_.PauseCurrentAI();
                  _loc3_.needWudiEffect = false;
                  RoleConfigVO(_loc3_.userVo.configVo).isMigration = false;
                  this.zaoMonster2(this._monster1[0]);
                  this._monster1[0].gameObject.active = false;
                  BuffManager.getIns().createBuffs(mid3InStateMid2Enter[1],_loc3_,_loc3_);
                  this._autoAttack = true;
                  _loc2_ = GameFrame.battleModelManager.getEntitysByCharId(_mid2s[0]);
                  if(_loc2_.length > 0)
                  {
                     _loc4_ = 0;
                     while(_loc4_ < _loc2_.length)
                     {
                        if(_monster2.indexOf(_loc2_[_loc4_]) < 0)
                        {
                           _monster2.push(_loc2_[_loc4_]);
                        }
                        _loc4_++;
                     }
                     _loc2_.length = 0;
                  }
               }
            }
         }
      }
      
      private function zaoMonster1(param1:CharEntity) : void
      {
         var _loc2_:SkillParam = new SkillParam();
         _loc2_.x = _loc2_.y = 0;
         _loc2_.type = 9;
         _loc2_.arrowNum = 1;
         _loc2_.shootFrame = 0;
         _loc2_.summonMonster = _mid1s[0];
         _loc2_.summonCoord = new Rectangle(0,0,0,0);
         _loc2_.summonCoordType = 1;
         GameFrame.scene.Summon2(_loc2_,param1.GetPosition().clone(),1,param1.GetDirection().x);
      }
      
      private function zaoMonster2(param1:CharEntity) : void
      {
         var _loc2_:SkillParam = new SkillParam();
         _loc2_.x = _loc2_.y = 0;
         _loc2_.type = 9;
         _loc2_.arrowNum = 1;
         _loc2_.shootFrame = 0;
         _loc2_.summonMonster = _mid2s[0];
         _loc2_.summonCoord = new Rectangle(0,0,0,0);
         _loc2_.summonCoordType = 1;
         _loc2_.zSort = -100;
         GameFrame.scene.Summon2(_loc2_,param1.GetPosition().clone(),2,param1.GetDirection().x);
      }
   }
}

