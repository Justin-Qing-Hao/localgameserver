package prefabs.controls
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.entitys.controls.PlayerControlBase;
   import com.wdcgame.engine.model.KeySetVO;
   import com.wdcgame.engine.ui.FrameHandler;
   import com.wdcgame.engine.ui.InputInstance;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Vector2D;
   import viewers.entitys.weapons.Fly;
   
   public class ManTransingFrameControl extends PlayerControlBase
   {
      
      private var keyDir:Vector2D = Vector2D.zero;
      
      private var keyDouble:Boolean = false;
      
      private var _time:Number = 0;
      
      private var _keySet:KeySetVO;
      
      private var _keySet2:KeySetVO;
      
      private var _uid:Number;
      
      private var manType:String;
      
      public function ManTransingFrameControl(param1:String)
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
         var _loc1_:Boolean = _input.GetKey(_keySet.getKeyCodeByAction("walkUp"));
         if(!_loc1_ && keySet2)
         {
            _loc1_ = _input.GetKey(keySet2.getKeyCodeByAction("walkUp"));
         }
         return _loc1_;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         keyDouble = false;
         if(!_keySet)
         {
            _keySet = EntityBase(this.gameObject.getComponent(EntityBase)).userVo.keyBoard;
            _keySet2 = EntityBase(this.gameObject.getComponent(EntityBase)).userVo.keyBoard2;
            FrameHandler.getIns().addInputInstance(EntityBase(this.gameObject.getComponent(EntityBase)).userVo.Id,_input);
         }
         var _loc12_:uint = _keySet.getKeyCodeByAction("walkRight");
         var _loc23_:uint = _keySet.getKeyCodeByAction("walkLeft");
         var _loc22_:uint = _keySet.getKeyCodeByAction("walkUp");
         var _loc11_:uint = _keySet.getKeyCodeByAction("walkDown");
         var _loc39_:int = _input.getLastPressDirectionXKeyCode(_loc23_,_loc12_);
         var _loc8_:uint = 0;
         var _loc27_:uint = 0;
         if(keySet2)
         {
            _loc27_ = keySet2.getKeyCodeByAction("walkUp");
            _loc8_ = keySet2.getKeyCodeByAction("walkDown");
         }
         if(_loc39_ == -1 && keySet2)
         {
            _loc12_ = keySet2.getKeyCodeByAction("walkRight");
            _loc23_ = keySet2.getKeyCodeByAction("walkLeft");
            _loc39_ = _input.getLastPressDirectionXKeyCode(_loc23_,_loc12_);
         }
         if(_loc39_ > -1)
         {
            if(_loc39_ == _loc12_)
            {
               keyDir.x = 1;
               keyDouble = _input.GetDuble(_loc12_,_loc23_);
            }
            else if(_loc39_ == _loc23_)
            {
               keyDir.x = -1;
               keyDouble = _input.GetDuble(_loc23_,_loc12_);
            }
         }
         else
         {
            keyDir.x = 0;
         }
         var _loc30_:Boolean = false;
         var _loc25_:CharEntity = this.gameObject.getComponent(CharEntity) as CharEntity;
         if(_loc25_.manConfig.moveType == 2 || this.gameObject.getComponent(Fly))
         {
            _loc30_ = true;
         }
         if(_loc30_)
         {
            if(_input.GetKey(_loc22_))
            {
               keyDir.y = -1;
            }
            else if(_input.GetKey(_loc11_))
            {
               keyDir.y = 1;
            }
            else
            {
               keyDir.y = 0;
            }
         }
         else
         {
            keyDir.y = 0;
         }
         var _loc7_:uint = _keySet.getKeyCodeByAction("jumpNormal");
         var _loc6_:uint = 0;
         if(keySet2)
         {
            _loc6_ = keySet2.getKeyCodeByAction("jumpNormal");
         }
         var _loc29_:Boolean = _input.GetKeyDown(_loc7_) || input.GetKeyDown(_loc6_);
         var _loc32_:Boolean = _input.GetKey(_loc11_) || _input.GetKey(_loc8_);
         if(_loc25_.buff_reverse_keys.length > 0)
         {
            _loc32_ = _input.GetKey(_loc22_) || _input.GetKey(_loc27_);
         }
         var _loc31_:uint = _keySet.getKeyCodeByAction("attack1");
         var _loc19_:uint = _keySet.getKeyCodeByAction("skill1");
         var _loc26_:uint = _keySet.getKeyCodeByAction("skill2");
         var _loc13_:uint = _keySet.getKeyCodeByAction("skill3");
         var _loc35_:uint = _keySet.getKeyCodeByAction("skill4");
         var _loc24_:uint = _keySet.getKeyCodeByAction("skill5");
         var _loc18_:uint = _keySet.getKeyCodeByAction("Item1");
         var _loc9_:uint = _keySet.getKeyCodeByAction("Item2");
         var _loc10_:uint = _keySet.getKeyCodeByAction("PET_BACK");
         var _loc15_:uint = 0;
         var _loc16_:uint = 0;
         var _loc5_:uint = 0;
         var _loc37_:uint = 0;
         var _loc36_:uint = 0;
         var _loc38_:uint = 0;
         var _loc44_:uint = 0;
         var _loc3_:uint = 0;
         var _loc34_:uint = 0;
         var _loc2_:uint = 0;
         var _loc28_:uint = 0;
         if(this.keySet2)
         {
            _loc15_ = keySet2.getKeyCodeByAction("attack1");
            _loc16_ = keySet2.getKeyCodeByAction("skill1");
            _loc5_ = keySet2.getKeyCodeByAction("skill2");
            _loc37_ = keySet2.getKeyCodeByAction("skill3");
            _loc36_ = keySet2.getKeyCodeByAction("skill4");
            _loc38_ = keySet2.getKeyCodeByAction("skill5");
            _loc44_ = keySet2.getKeyCodeByAction("Item1");
            _loc3_ = keySet2.getKeyCodeByAction("Item2");
            _loc34_ = keySet2.getKeyCodeByAction(ActionState.WU_SHUAN);
            _loc2_ = keySet2.getKeyCodeByAction("WingSkill");
            _loc28_ = keySet2.getKeyCodeByAction("PET_BACK");
         }
         var _loc20_:Boolean = _input.GetKeyDown(_loc31_) || input.GetKeyDown(_loc15_);
         var _loc33_:Boolean = false;
         var _loc43_:Boolean = _input.GetKeyDown(_loc19_) || _input.GetKeyDown(_loc16_);
         var _loc42_:Boolean = _input.GetKeyDown(_loc26_) || _input.GetKeyDown(_loc5_);
         var _loc47_:Boolean = _input.GetKeyDown(_loc13_) || _input.GetKeyDown(_loc37_);
         var _loc46_:Boolean = _input.GetKeyDown(_loc35_) || _input.GetKeyDown(_loc36_);
         var _loc45_:Boolean = _input.GetKeyDown(_loc24_) || _input.GetKeyDown(_loc38_);
         var _loc17_:Boolean = _input.GetKeyDown(_loc18_) || _input.GetKeyDown(_loc44_);
         var _loc14_:Boolean = _input.GetKeyDown(_loc9_) || _input.GetKeyDown(_loc3_);
         if(_time > 1)
         {
         }
         keyDouble = false;
         if(_loc32_)
         {
            if(_loc29_ == false)
            {
               _loc32_ = false;
            }
            else
            {
               _loc29_ = false;
            }
         }
         if(_loc25_.buff_yun_xian || _loc25_.buff_still || _loc25_.buff_hold || !_loc25_.canManual)
         {
            keyDir.setXY(0,0);
            keyDouble = false;
            _loc29_ = false;
            _loc20_ = false;
            _loc32_ = false;
            _loc33_ = false;
            _loc43_ = false;
            _loc42_ = false;
            _loc47_ = false;
            _loc46_ = false;
            _loc45_ = false;
         }
         if(_loc25_.buff_jing_zu)
         {
            keyDir.setXY(0,0);
            keyDouble = false;
            _loc29_ = false;
            _loc32_ = false;
         }
         if(_loc25_.buff_cheng_mo || _loc25_.buff_cheng_mo2)
         {
            _loc33_ = false;
            _loc43_ = false;
            _loc42_ = false;
            _loc47_ = false;
            _loc46_ = false;
            _loc45_ = false;
         }
         if(_loc25_.buff_reverse_keys.length > 0)
         {
            keyDir.x *= -1;
            keyDir.y *= -1;
         }
         _loc25_.HandKeyDown(keyDir,keyDouble,_loc29_,_loc20_,_loc32_,_loc33_,_loc43_,_loc42_,_loc47_,_loc46_,_loc45_,_loc17_,_loc14_);
         var _loc41_:int = int(_keySet.getKeyCodeByAction(ActionState.WU_SHUAN));
         _loc41_ = 0;
         _loc25_.HandSkillKeyUp(_input.GetKeyUp(_loc19_) || _input.GetKeyUp(_loc16_),_input.GetKeyUp(_loc26_) || _input.GetKeyUp(_loc5_),_input.GetKeyUp(_loc13_) || _input.GetKeyUp(_loc37_),_input.GetKeyUp(_loc35_) || _input.GetKeyUp(_loc36_),_input.GetKeyUp(_loc24_) || _input.GetKeyUp(_loc38_));
         var _loc21_:int = int(_keySet.getKeyCodeByAction("magicWeapon"));
         var _loc4_:uint = 0;
         var _loc40_:uint = 0;
         if(this.keySet2)
         {
            _loc4_ = keySet2.getKeyCodeByAction("magicWeapon");
            _loc40_ = keySet2.getKeyCodeByAction("HORSE");
         }
         if(_loc25_.buff_yun_xian || _loc25_.buff_hold || !_loc25_.canManual)
         {
            _loc21_ = 0;
            _loc4_ = 0;
         }
         if(_input.GetKeyDown(_loc21_) || _input.GetKeyDown(_loc4_))
         {
            _loc25_.toMagicWeapon();
         }
         if(_input.GetKeyDown(_loc10_) || _input.GetKeyDown(_loc28_))
         {
            ApplicationFacade.getInstance().sendNotification("NF_ON_OFF_PET",_loc25_.userVo);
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

