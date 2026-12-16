package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.SkillParam;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import viewers.entitys.enemys.E70701;
   
   public class TriggerLev7_3Entity extends ComponentBase
   {
      
      private var _mid1s:Array;
      
      private var _mid2s:Array;
      
      private var _monster1:Vector.<CharEntity>;
      
      private var _monster2:Vector.<CharEntity>;
      
      private var mid2DeadDelaySummonMid1:int;
      
      private var mid1HurtSkillId:Array;
      
      public function TriggerLev7_3Entity()
      {
         super();
         _monster1 = new Vector.<CharEntity>();
         _monster2 = new Vector.<CharEntity>();
      }
      
      override public function Awake() : void
      {
         var _loc1_:int = 0;
         super.Awake();
         _mid1s = String(this.gameObject.objectVo.properties.mid1).split(";");
         _mid2s = String(this.gameObject.objectVo.properties.mid2).split(";");
         this.mid2DeadDelaySummonMid1 = this.gameObject.objectVo.properties.mid2DeadDelaySummonMid1;
         if(String(this.gameObject.objectVo.properties.mid1HurtSkillId) != "")
         {
            this.mid1HurtSkillId = String(this.gameObject.objectVo.properties.mid1HurtSkillId).split(";");
         }
         if(this.mid1HurtSkillId)
         {
            _loc1_ = 0;
            while(_loc1_ < mid1HurtSkillId.length)
            {
               mid1HurtSkillId[_loc1_] = int(mid1HurtSkillId[_loc1_]);
               _loc1_++;
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Vector.<CharEntity> = undefined;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:CharEntity = null;
         _loc7_ = 0;
         var _loc4_:GameObject = null;
         var _loc5_:E70701 = null;
         super.doInAdvance(param1);
         _loc2_ = GameFrame.battleModelManager.getEntitysByCharId(_mid1s[0]);
         if(_loc2_.length > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc2_.length)
            {
               if(_monster1.indexOf(_loc2_[_loc7_]) < 0)
               {
                  _loc2_[_loc7_].canHurtSkillIds = this.mid1HurtSkillId;
                  _monster1.push(_loc2_[_loc7_]);
               }
               _loc7_++;
            }
            _loc2_.length = 0;
         }
         _loc2_ = GameFrame.battleModelManager.getEntitysByCharId(_mid2s[0]);
         if(_loc2_.length > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc2_.length)
            {
               if(_monster2.indexOf(_loc2_[_loc6_]) < 0)
               {
                  _monster2.push(_loc2_[_loc6_]);
               }
               _loc6_++;
            }
            _loc2_.length = 0;
         }
         if(_monster1)
         {
            _loc7_ = 0;
            _loc7_ = 0;
            while(_loc7_ < _monster1.length)
            {
               _loc3_ = _monster1[_loc7_];
               if(_loc3_.gameObject.deleted)
               {
                  zaoMonster2(_loc3_);
                  _monster1.splice(_loc7_,1);
                  break;
               }
               _loc7_++;
            }
         }
         if(_monster2)
         {
            _loc7_ = 0;
            _loc7_ = 0;
            while(_loc7_ < _monster2.length)
            {
               _loc3_ = _monster2[_loc7_];
               if(_loc3_ && _loc3_.isDie == true)
               {
                  GameFrame.juggler.delayCall(zaoMonster1,this.mid2DeadDelaySummonMid1,_loc3_);
                  _loc4_ = BattleModelManager.getIns().getEntityByCharId(this.gameObject.objectVo.properties.mid3);
                  if(_loc4_)
                  {
                     _loc5_ = _loc4_.getComponent(CharEntity) as E70701;
                     _loc5_.TOAttack();
                  }
                  _monster2.splice(_loc7_,1);
                  break;
               }
               _loc7_++;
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
         GameFrame.scene.Summon2(_loc2_,param1.GetPosition().clone(),2,param1.GetDirection().x);
      }
   }
}

