package viewers.entitys.enemys
{
   import com.greensock.TweenLite;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.AIControl;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E234001 extends MonsterEntity
   {
      
      private var initPower:int;
      
      private var poweCd:Number;
      
      private var currCd:Number = 0;
      
      private var addPower_afterAddBuff:int = 0;
      
      private var addBuffs0:Array;
      
      private var addBuffs10:Array;
      
      private var currAddPower:int = 0;
      
      private var _switchStates:Array;
      
      private var _state:int;
      
      private var _skillStates:Array;
      
      private var cus:Object;
      
      public function E234001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Vector.<CharEntity> = undefined;
         var _loc5_:int = 0;
         var _loc4_:AIControl = null;
         super.Awake();
         _switchStates = ["attack1","attack3","attack4","attack5"];
         _skillStates = ["skill1","skill2","skill3","skill4"];
         _state = -1;
         cus = this.manConfig.custom;
         if(cus)
         {
            initPower = this.manConfig.custom.initPower;
            poweCd = this.manConfig.custom.powerCd;
            addBuffs0 = this.manConfig.custom.addBuffs0;
            addBuffs10 = this.manConfig.custom.addBuffs10;
         }
         if(!cus)
         {
            cus = {"logic":{"skill5":{
               "state0":["attack2",234502,234503,234504],
               "state1":["attack2",234501,234503,234504],
               "state2":["attack2",234501,234502,234504],
               "state3":["attack2",234501,234502,234503]
            }}};
            initPower = 5;
         }
         UserVO(this.userVo).UpdatePower(initPower);
         this.hasNoPickUP();
         var _loc1_:Array = cus.logic.removeMidsAI || [];
         while(_loc1_.length > 0)
         {
            _loc3_ = _loc1_.shift();
            _loc2_ = GameFrame.battleModelManager.getEntitysByCharId(_loc3_);
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               if(_loc2_[_loc5_])
               {
                  _loc2_[_loc5_].ToIdle();
                  _loc4_ = _loc2_[_loc5_].gameObject.getComponent(AIControl) as AIControl;
                  if(_loc4_)
                  {
                     _loc4_.ClearEventListenerFunc();
                     _loc4_.Destroy();
                     _loc4_.ClearCurrentAI();
                  }
               }
               _loc5_++;
            }
         }
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc6_:int = 0;
         var _loc5_:Vector.<CharEntity> = undefined;
         var _loc7_:int = 0;
         super.toAttack(param1,param2);
         if(_switchStates.indexOf(CurrentState) > -1)
         {
            if(_state != -1)
            {
               BattleModelManager.getIns().levelInfo.lockKey(_skillStates[_state],false);
            }
            _state = _switchStates.indexOf(CurrentState);
            BattleModelManager.getIns().levelInfo.lockKey(_skillStates[_state],true);
         }
         if(CurrentState == "skill5")
         {
            if(_state != -1)
            {
               _loc3_ = cus.logic.skill5["state" + _state].concat();
               _loc4_ = _loc3_.shift();
               while(_loc3_.length > 0)
               {
                  _loc6_ = _loc3_.shift();
                  _loc5_ = GameFrame.battleModelManager.getEntitysByCharId(_loc6_);
                  _loc7_ = 0;
                  while(_loc7_ < _loc5_.length)
                  {
                     if(_loc5_[_loc7_])
                     {
                        _loc5_[_loc7_].ToIdle();
                        _loc5_[_loc7_].ToAttack(_loc4_);
                     }
                     _loc7_++;
                  }
               }
            }
         }
      }
      
      private function hasNoPickUP() : void
      {
         var i:int;
         var g:GameObject;
         var gs:Vector.<GameObject> = GameObject.FindGameObjectsByName("drop_item_1014");
         var p:GameObject = GameObject.FindGameObjectWithTag("player");
         var rolePos:Point = new Point(940 / 2,590 / 2);
         if(p)
         {
            rolePos.x = p.Position.x;
            rolePos.y = p.Position.y - 60;
         }
         i = 0;
         while(i < gs.length)
         {
            g = gs[i];
            if(!(g && !g.active))
            {
               TweenLite.to(g,0.3,{
                  "x":rolePos.x,
                  "y":rolePos.y,
                  "onComplete":function(param1:*):void
                  {
                     param1.Destroy();
                  },
                  "onCompleteParams":[g]
               });
            }
            i = i + 1;
         }
         GameFrame.juggler.delayCall(reHpMp,0.3);
      }
      
      private function reHpMp() : void
      {
         var _loc5_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:CharEntity = null;
         var _loc1_:int = 0;
         var _loc4_:Vector.<GameObject> = GameFrame.battleModelManager.getManNoMeCamp(2,true);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc5_];
            _loc3_ = _loc2_.getComponent(CharEntity) as CharEntity;
            if(_loc3_ && _loc3_.userVo)
            {
               _loc1_ = _loc3_.userVo.allhpMax - _loc3_.userVo.hp;
               _loc3_.userVo.updateHP(_loc1_,true,"pickupdropitem");
               CommandModelManager.showAddHpNumber(_loc3_,_loc1_,null);
               _loc1_ = _loc3_.userVo.allmpMax - _loc3_.userVo.mp;
               _loc3_.userVo.updateMp(_loc1_,true,"pickupdropitem");
               CommandModelManager.showAddMpNumber(_loc3_,_loc1_,null);
            }
            _loc5_++;
         }
      }
   }
}

