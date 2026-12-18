package prefabs.controls
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.entitys.controls.PlayerControlBase;
   import com.wdcgame.engine.model.KeySetVO;
   import com.wdcgame.engine.ui.FrameHandler;
   import com.wdcgame.engine.ui.InputInstance;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.PetModelManamger;
   import models.vo.PetUserVO;
   import modules.utils.CreateComponent;
   import prefabs.scripts.ManEntity;
   import viewers.container.BattleMapBase;
   import viewers.entitys.weapons.Fly;
   
   public class ManFrameControl extends PlayerControlBase
   {
      
      private var keyDir:Vector2D = Vector2D.zero;
      
      private var keyDouble:Boolean = false;
      
      private var _time:Number = 0;
      
      private var _keySet:KeySetVO;
      
      private var _keySet2:KeySetVO;
      
      private var _uid:Number;
      
      private var manType:String;
      
      public function ManFrameControl(param1:String)
      {
         super();
         this.manType = param1;
      }
      
      private function get keySet2() : KeySetVO
      {
         return this._keySet2 && this._keySet2.isDelete == false ? this._keySet2 : null;
      }
      
      override public function Awake() : void
      {
         _input = new InputInstance();
         super.Awake();
      }
      
      override public function getKeyS() : Boolean
      {
         var _loc1_:Boolean = _input.GetKey(_keySet.getKeyCodeByAction("walkDown"));
         if(!_loc1_ && keySet2)
         {
            _loc1_ = _input.GetKey(keySet2.getKeyCodeByAction("walkDown"));
         }
         return _loc1_;
      }
      
      override public function getKeyW() : Boolean
      {
         var _loc1_:Boolean = false;
         if(!_keySet)
         {
            return false;
         }
         _loc1_ = _input.GetKey(_keySet.getKeyCodeByAction("walkUp"));
         if(!_loc1_ && keySet2)
         {
            _loc1_ = _input.GetKey(keySet2.getKeyCodeByAction("walkUp"));
         }
         return _loc1_;
      }
      
      override public function getKeyA() : Boolean
      {
         var _loc1_:Boolean = false;
         _loc1_ = _input.GetKey(_keySet.getKeyCodeByAction("walkLeft"));
         if(!_loc1_ && this.keySet2)
         {
            _loc1_ = _input.GetKey(keySet2.getKeyCodeByAction("walkLeft"));
         }
         return _loc1_;
      }
      
      override public function getKeyD() : Boolean
      {
         var _loc1_:Boolean = false;
         _loc1_ = _input.GetKey(_keySet.getKeyCodeByAction("walkRight"));
         if(!_loc1_ && this.keySet2)
         {
            _loc1_ = _input.GetKey(keySet2.getKeyCodeByAction("walkRight"));
         }
         return _loc1_;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc57_:ManEntity = null;
         var _loc20_:Boolean = false;
         var _loc58_:Boolean = false;
         var _loc12_:GameObject = null;
         var _loc52_:ManEntity = null;
         var _loc51_:PetUserVO = null;
         var _loc6_:Vector2D = null;
         var _loc16_:* = null;
         var _loc22_:* = undefined;
         var _loc21_:Animator = null;
         super.doInAdvance(param1);
         keyDouble = false;
         if(!_keySet)
         {
            _keySet = EntityBase(this.gameObject.getComponent(EntityBase)).userVo.keyBoard;
            _keySet2 = EntityBase(this.gameObject.getComponent(EntityBase)).userVo.keyBoard2;
            FrameHandler.getIns().addInputInstance(EntityBase(this.gameObject.getComponent(EntityBase)).userVo.Id,_input);
         }
         var _loc44_:uint = _keySet.getKeyCodeByAction("walkRight");
         var _loc48_:uint = _keySet.getKeyCodeByAction("walkLeft");
         var _loc13_:uint = _keySet.getKeyCodeByAction("walkUp");
         var _loc43_:uint = _keySet.getKeyCodeByAction("walkDown");
         var _loc40_:uint = 0;
         var _loc17_:uint = 0;
         if(keySet2)
         {
            _loc17_ = keySet2.getKeyCodeByAction("walkUp");
            _loc40_ = keySet2.getKeyCodeByAction("walkDown");
         }
         var _loc55_:int = _input.getLastPressDirectionXKeyCode(_loc48_,_loc44_);
         if(_loc55_ == -1 && keySet2)
         {
            _loc44_ = keySet2.getKeyCodeByAction("walkRight");
            _loc48_ = keySet2.getKeyCodeByAction("walkLeft");
            _loc55_ = _input.getLastPressDirectionXKeyCode(_loc48_,_loc44_);
         }
         if(_loc55_ > -1)
         {
            if(_loc55_ == _loc44_)
            {
               keyDir.x = 1;
               keyDouble = _input.GetDuble(_loc44_,_loc48_);
            }
            else if(_loc55_ == _loc48_)
            {
               keyDir.x = -1;
               keyDouble = _input.GetDuble(_loc48_,_loc44_);
            }
         }
         else
         {
            keyDir.x = 0;
         }
         keyDir.y = 0;
         var _loc23_:Boolean = false;
         var _loc50_:CharEntity = this.gameObject.getComponent(CharEntity) as CharEntity;
         if(manType == "horse")
         {
            if(_loc50_.manConfig.moveType == 2)
            {
               _loc23_ = true;
            }
            else
            {
               keyDir.y = 0;
            }
         }
         if(this.gameObject.getComponent(Fly))
         {
            _loc23_ = true;
         }
         if(_loc23_)
         {
            if(_input.GetKey(_loc13_) || _input.GetKey(_loc17_))
            {
               keyDir.y = -1;
            }
            else if(_input.GetKey(_loc43_) || _input.GetKey(_loc40_))
            {
               keyDir.y = 1;
            }
            else
            {
               keyDir.y = 0;
            }
         }
         var _loc4_:uint = _keySet.getKeyCodeByAction("jumpNormal");
         var _loc3_:uint = 0;
         if(keySet2)
         {
            _loc3_ = keySet2.getKeyCodeByAction("jumpNormal");
         }
         var _loc18_:Boolean = _input.GetKeyDown(_loc4_) || _input.GetKeyDown(_loc3_);
         var _loc25_:Boolean = _input.GetKey(_loc43_) || _input.GetKey(_loc40_);
         if(_loc50_.buff_reverse_keys.length > 0)
         {
            _loc25_ = _input.GetKey(_loc13_) || _input.GetKey(_loc17_);
         }
         var _loc24_:uint = _keySet.getKeyCodeByAction("attack1");
         var _loc46_:uint = _keySet.getKeyCodeByAction("skill1");
         var _loc49_:uint = _keySet.getKeyCodeByAction("skill2");
         var _loc45_:uint = _keySet.getKeyCodeByAction("skill3");
         var _loc26_:uint = _keySet.getKeyCodeByAction("skill4");
         var _loc15_:uint = _keySet.getKeyCodeByAction("skill5");
         var _loc10_:uint = _keySet.getKeyCodeByAction("Item1");
         var _loc5_:uint = _keySet.getKeyCodeByAction("Item2");
         var _loc41_:uint = _keySet.getKeyCodeByAction("PET_BACK");
         var _loc8_:uint = 0;
         var _loc7_:uint = 0;
         var _loc38_:uint = 0;
         var _loc29_:uint = 0;
         var _loc28_:uint = 0;
         var _loc54_:uint = 0;
         var _loc33_:uint = 0;
         var _loc2_:uint = 0;
         var _loc27_:uint = 0;
         var _loc37_:uint = 0;
         var _loc19_:uint = 0;
         if(this.keySet2)
         {
            _loc8_ = keySet2.getKeyCodeByAction("attack1");
            _loc7_ = keySet2.getKeyCodeByAction("skill1");
            _loc38_ = keySet2.getKeyCodeByAction("skill2");
            _loc29_ = keySet2.getKeyCodeByAction("skill3");
            _loc28_ = keySet2.getKeyCodeByAction("skill4");
            _loc54_ = keySet2.getKeyCodeByAction("skill5");
            _loc33_ = keySet2.getKeyCodeByAction("Item1");
            _loc2_ = keySet2.getKeyCodeByAction("Item2");
            _loc27_ = keySet2.getKeyCodeByAction(ActionState.WU_SHUAN);
            _loc37_ = keySet2.getKeyCodeByAction("WingSkill");
            _loc19_ = keySet2.getKeyCodeByAction("PET_BACK");
         }
         var _loc47_:Boolean = _input.GetKeyDown(_loc24_) || input.GetKeyDown(_loc8_);
         var _loc53_:Boolean = false;
         var _loc32_:Boolean = _input.GetKeyDown(_loc46_) || _input.GetKeyDown(_loc7_);
         var _loc30_:Boolean = _input.GetKeyDown(_loc49_) || _input.GetKeyDown(_loc38_);
         var _loc36_:Boolean = _input.GetKeyDown(_loc45_) || _input.GetKeyDown(_loc29_);
         var _loc35_:Boolean = _input.GetKeyDown(_loc26_) || _input.GetKeyDown(_loc28_);
         var _loc34_:Boolean = _input.GetKeyDown(_loc15_) || _input.GetKeyDown(_loc54_);
         var _loc11_:Boolean = _input.GetKeyDown(_loc10_) || _input.GetKeyDown(_loc33_);
         var _loc9_:Boolean = _input.GetKeyDown(_loc5_) || _input.GetKeyDown(_loc2_);
         if(_time > 1)
         {
         }
         if(manType == "horse")
         {
            keyDouble = false;
         }
         if(_loc25_)
         {
            if(_loc18_ == false)
            {
               _loc25_ = false;
            }
            else
            {
               _loc18_ = false;
            }
         }
         if(_loc50_)
         {
            if(_loc50_.CurrentState == "runAttack")
            {
               _input.SetDuble(_loc48_,false);
               _input.SetDuble(_loc44_,false);
            }
         }
         if(_loc50_.buff_yun_xian || _loc50_.buff_still || _loc50_.buff_hold || !_loc50_.canManual)
         {
            keyDir.setXY(0,0);
            keyDouble = false;
            _loc18_ = false;
            _loc47_ = false;
            _loc25_ = false;
            _loc53_ = false;
            _loc32_ = false;
            _loc30_ = false;
            _loc36_ = false;
            _loc35_ = false;
            _loc34_ = false;
         }
         if(_loc50_.buff_jing_zu)
         {
            keyDir.setXY(0,0);
            keyDouble = false;
            _loc18_ = false;
            _loc25_ = false;
         }
         if(_loc50_.buff_cheng_mo || _loc50_.isOnlyCanWalk || _loc50_.buff_cheng_mo2)
         {
            _loc53_ = false;
            _loc32_ = false;
            _loc30_ = false;
            _loc36_ = false;
            _loc35_ = false;
            _loc34_ = false;
         }
         if(_loc50_.buff_can_not_attack || _loc50_.isOnlyCanWalk)
         {
            _loc47_ = false;
         }
         if(_loc50_.isOnlyCanWalk)
         {
            _loc18_ = false;
            _loc25_ = false;
         }
         if(_loc50_.buff_reverse_keys.length > 0)
         {
            keyDir.x *= -1;
            keyDir.y *= -1;
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.Config.closeRoleSkill)
         {
            _loc32_ = false;
            _loc30_ = false;
            _loc36_ = false;
            _loc35_ = false;
            _loc34_ = false;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.closeRoleAllSkill)
         {
            _loc32_ = false;
            _loc30_ = false;
            _loc36_ = false;
            _loc35_ = false;
            _loc34_ = false;
            _loc11_ = _loc9_ = false;
            _loc47_ = false;
         }
         _loc50_.HandKeyDown(keyDir,keyDouble,_loc18_,_loc47_,_loc25_,_loc53_,_loc32_,_loc30_,_loc36_,_loc35_,_loc34_,_loc11_,_loc9_);
         var _loc31_:int = int(_keySet.getKeyCodeByAction(ActionState.WU_SHUAN));
         if(_loc50_.buff_yun_xian || _loc50_.buff_cheng_mo || _loc50_.buff_still || _loc50_.buff_hold || !_loc50_.canManual || _loc50_.isOnlyCanWalk || _loc50_.buff_cheng_mo2)
         {
            _loc31_ = 0;
            _loc27_ = 0;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.closeRoleAllSkill)
         {
            _loc31_ = 0;
            _loc27_ = 0;
         }
         if(_input.GetKeyDown(_loc31_) || _input.GetKeyDown(_loc27_))
         {
            _loc50_.toWushuan();
         }
         _loc31_ = int(_keySet.getKeyCodeByAction("WingSkill"));
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.closeRoleAllSkill)
         {
            _loc31_ = 0;
         }
         if((_input.GetKeyDown(_loc31_) || _input.GetKeyDown(_loc37_)) && GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.canTakeWingSkill)
         {
            _loc50_.toWingSkill();
         }
         _loc50_.HandSkillKeyUp(_input.GetKeyUp(_loc46_) || _input.GetKeyUp(_loc7_),_input.GetKeyUp(_loc49_) || _input.GetKeyUp(_loc38_),_input.GetKeyUp(_loc45_) || _input.GetKeyUp(_loc29_),_input.GetKeyUp(_loc26_) || _input.GetKeyUp(_loc28_),_input.GetKeyUp(_loc15_) || _input.GetKeyUp(_loc54_));
         var _loc14_:int = int(_keySet.getKeyCodeByAction("magicWeapon"));
         var _loc42_:int = int(_keySet.getKeyCodeByAction("HORSE"));
         var _loc39_:uint = 0;
         var _loc56_:uint = 0;
         if(this.keySet2)
         {
            _loc39_ = keySet2.getKeyCodeByAction("magicWeapon");
            _loc56_ = keySet2.getKeyCodeByAction("HORSE");
         }
         if(_loc50_.buff_yun_xian || _loc50_.buff_hold || !_loc50_.canManual || _loc50_.isOnlyCanWalk)
         {
            _loc14_ = 0;
            _loc39_ = 0;
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.Config.closeRoleSkill)
         {
            _loc14_ = 0;
            _loc39_ = 0;
         }
         if(_input.GetKeyDown(_loc14_) || _input.GetKeyDown(_loc39_))
         {
            _loc50_.toMagicWeapon();
         }
         if(_input.GetKeyDown(_loc41_) || _input.GetKeyDown(_loc19_))
         {
            ApplicationFacade.getInstance().sendNotification("NF_ON_OFF_PET",_loc50_.userVo);
         }
         if(this.keySet2)
         {
            _loc39_ = keySet2.getKeyCodeByAction("magicWeapon");
            _loc56_ = keySet2.getKeyCodeByAction("HORSE");
         }
         if(_loc50_.buff_yun_xian || _loc50_.buff_cheng_mo || _loc50_.buff_still || _loc50_.buff_hold || !_loc50_.canManual || _loc50_.isOnlyCanWalk || _loc50_.buff_cheng_mo2)
         {
            _loc42_ = 0;
            _loc56_ = 0;
         }
         if(_loc50_.userVo.isMonsterTransforming)
         {
            _loc42_ = 0;
            _loc56_ = 0;
         }
         if(_input.GetKeyDown(_loc42_) || _input.GetKeyDown(_loc56_))
         {
            if(_loc50_.userVo.isTransforming)
            {
               CreateComponent.createAutoWarnBar("变身中无法骑坐骑哦");
               return;
            }
            if(manType == "horse")
            {
               _loc57_ = this.gameObject.getComponent(ManEntity) as ManEntity;
               if(_loc57_ && _loc57_.userVo)
               {
                  if(_loc57_.userVo.endurance > _loc57_.userVo.enduranceMax - _loc57_.userVo.reduceEndurance * 3)
                  {
                     CreateComponent.createAutoWarnBar("开完坐骑后3秒内不能换回来");
                     return;
                  }
                  _loc57_.userVo.endurance = 0;
               }
               return;
            }
            _loc20_ = true;
            _loc58_ = false;
            _loc12_ = PetModelManamger.getIns().getHasHorse(_loc50_.userVo.userId,_loc50_.userVo.ps);
            SimpleTextLog.getIns().log2("有没有坐骑宠物" + _loc12_,_loc50_.userVo.name);
            _loc20_ = _loc12_ != null;
            if(_loc20_)
            {
               _loc52_ = _loc12_.getComponent(ManEntity) as ManEntity;
               if(_loc52_)
               {
                  _loc51_ = _loc52_.userVo as PetUserVO;
                  SimpleTextLog.getIns().log2("petvo.horseUserVo!=null" + (_loc51_.horseUserVo != null),"xp=" + _loc50_.userVo.xp);
                  if(_loc51_.endurance >= _loc51_.enduranceMax && _loc51_.isDie == false && _loc51_.horseUserVo != null && _loc51_.horseUserVo.switchAble)
                  {
                     _loc20_ = true;
                     _loc58_ = _loc51_.isHeti() || _loc51_.horseUserVo.isHeti();
                  }
                  else
                  {
                     _loc20_ = false;
                  }
               }
               else
               {
                  _loc20_ = false;
               }
            }
            if(_loc58_ && _loc20_)
            {
               if(_loc50_.userVo.xpMax <= 0 || !_loc50_.GetXpFull() || _loc50_.userVo.isUsingWuShuan)
               {
                  _loc20_ = false;
               }
               else
               {
                  _loc50_.userVo.updateXP(-_loc50_.userVo.xp);
                  _loc50_.userVo.xp = 0;
               }
            }
            if(_loc20_)
            {
               _loc6_ = this.gameObject.Position.clone();
               _loc12_.Destroy();
               ApplicationFacade.getInstance().sendNotification("nfRemovePet",_loc51_);
               if(!_loc58_)
               {
                  _loc21_ = _loc50_.gameObject.getComponent(Animator) as Animator;
                  if(_loc21_)
                  {
                     _loc22_ = _loc21_;
                     _loc50_.gameObject.RemoveComponent(_loc21_);
                  }
               }
               this.gameObject.Destroy();
               BattleMapBase.Ins.createHorse(_loc51_,_loc6_,_loc22_,-1,-1,null,this.gameObject.DirectionX);
            }
         }
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(_keySet)
         {
            FrameHandler.getIns().removeInputInstance(_input);
            _keySet = null;
         }
      }
   }
}

