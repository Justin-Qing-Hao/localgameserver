package prefabs.controls
{
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.entitys.controls.PlayerControlBase;
   import com.wdcgame.engine.model.KeySetVO;
   import com.wdcgame.engine.ui.FrameHandler;
   import com.wdcgame.engine.ui.InputInstance;
   import com.wdcgame.utils.Vector2D;
   
   public class ManShouFrameControl extends PlayerControlBase
   {
      
      private var keyDir:Vector2D = Vector2D.zero;
      
      private var keyDouble:Boolean = false;
      
      private var _time:Number = 0;
      
      private var _keySet:KeySetVO;
      
      private var _keySet2:KeySetVO;
      
      private var _uid:Number;
      
      private var manType:String;
      
      public function ManShouFrameControl(param1:String)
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
         var _loc9_:uint = _keySet.getKeyCodeByAction("walkRight");
         var _loc17_:uint = _keySet.getKeyCodeByAction("walkLeft");
         var _loc18_:uint = _keySet.getKeyCodeByAction("walkUp");
         var _loc8_:uint = _keySet.getKeyCodeByAction("walkDown");
         var _loc12_:int = _input.getLastPressDirectionXKeyCode(_loc17_,_loc9_);
         var _loc4_:uint = 0;
         var _loc23_:uint = 0;
         if(keySet2)
         {
            _loc23_ = keySet2.getKeyCodeByAction("walkUp");
            _loc4_ = keySet2.getKeyCodeByAction("walkDown");
         }
         if(_loc12_ == -1 && keySet2)
         {
            _loc9_ = keySet2.getKeyCodeByAction("walkRight");
            _loc17_ = keySet2.getKeyCodeByAction("walkLeft");
            _loc12_ = _input.getLastPressDirectionXKeyCode(_loc17_,_loc9_);
         }
         if(_loc12_ > -1)
         {
            if(_loc12_ == _loc9_)
            {
               keyDir.x = 1;
               keyDouble = _input.GetDuble(_loc9_,_loc17_);
            }
            else if(_loc12_ == _loc17_)
            {
               keyDir.x = -1;
               keyDouble = _input.GetDuble(_loc17_,_loc9_);
            }
         }
         else
         {
            keyDir.x = 0;
         }
         var _loc21_:CharEntity = this.gameObject.getComponent(CharEntity) as CharEntity;
         var _loc5_:uint = _keySet.getKeyCodeByAction("jumpNormal");
         var _loc3_:uint = 0;
         if(keySet2)
         {
            _loc3_ = keySet2.getKeyCodeByAction("jumpNormal");
         }
         var _loc2_:Boolean = _input.GetKeyDown(_loc5_) || _input.GetKeyDown(_loc3_);
         var _loc6_:Boolean = _input.GetKey(_loc8_) || _input.GetKey(_loc4_);
         if(_loc21_.buff_reverse_keys.length > 0)
         {
            _loc6_ = _input.GetKey(_loc18_) || _input.GetKey(_loc23_);
         }
         var _loc15_:Boolean = _input.GetKeyDown(_keySet.getKeyCodeByAction("attack1"));
         var _loc7_:Boolean = false;
         var _loc14_:Boolean = _input.GetKeyDown(_keySet.getKeyCodeByAction("skill1"));
         var _loc13_:Boolean = _input.GetKeyDown(_keySet.getKeyCodeByAction("skill2"));
         var _loc22_:Boolean = _input.GetKeyDown(_keySet.getKeyCodeByAction("skill3"));
         var _loc20_:Boolean = _input.GetKeyDown(_keySet.getKeyCodeByAction("skill4"));
         var _loc19_:Boolean = _input.GetKeyDown(_keySet.getKeyCodeByAction("skill5"));
         var _loc11_:Boolean = _input.GetKeyDown(_keySet.getKeyCodeByAction("Item1"));
         var _loc10_:Boolean = _input.GetKeyDown(_keySet.getKeyCodeByAction("Item2"));
         if(_loc6_)
         {
            if(_loc2_ == false)
            {
               _loc6_ = false;
            }
            else
            {
               _loc2_ = false;
            }
         }
         if(_loc21_)
         {
            if(_loc21_.CurrentState == "runAttack")
            {
               _input.SetDuble(_loc17_,false);
               _input.SetDuble(_loc9_,false);
            }
         }
         if(_loc21_.buff_yun_xian || _loc21_.buff_still || _loc21_.buff_hold || !_loc21_.canManual)
         {
            keyDir.setXY(0,0);
            keyDouble = false;
            _loc2_ = false;
            _loc15_ = false;
            _loc6_ = false;
            _loc7_ = false;
            _loc14_ = false;
            _loc13_ = false;
            _loc22_ = false;
            _loc20_ = false;
            _loc19_ = false;
         }
         if(_loc21_.buff_jing_zu)
         {
            keyDir.setXY(0,0);
            keyDouble = false;
            _loc2_ = false;
            _loc6_ = false;
         }
         if(_loc21_.buff_cheng_mo || _loc21_.buff_cheng_mo2)
         {
            _loc7_ = false;
            _loc14_ = false;
            _loc13_ = false;
            _loc22_ = false;
            _loc20_ = false;
            _loc19_ = false;
         }
         if(_loc21_.buff_reverse_keys.length > 0)
         {
            keyDir.x *= -1;
            keyDir.y *= -1;
         }
         _loc2_ = false;
         _loc6_ = false;
         _loc15_ = false;
         _loc7_ = false;
         _loc14_ = false;
         _loc13_ = false;
         _loc22_ = false;
         _loc20_ = false;
         _loc19_ = false;
         if(keyDir.x != 0)
         {
            keyDouble = true;
         }
         _loc21_.HandKeyDown(keyDir,keyDouble,_loc2_,_loc15_,_loc6_,_loc7_,_loc14_,_loc13_,_loc22_,_loc20_,_loc19_,_loc11_,_loc10_);
         _loc21_.HandSkillKeyUp(_input.GetKeyUp(_keySet.getKeyCodeByAction("skill1")),_input.GetKeyUp(_keySet.getKeyCodeByAction("skill2")),_input.GetKeyUp(_keySet.getKeyCodeByAction("skill3")),_input.GetKeyUp(_keySet.getKeyCodeByAction("skill4")),_input.GetKeyUp(_keySet.getKeyCodeByAction("skill5")));
         var _loc16_:int = int(_keySet.getKeyCodeByAction("magicWeapon"));
         if(_loc21_.buff_yun_xian || _loc21_.buff_hold || !_loc21_.canManual)
         {
            _loc16_ = 0;
         }
         _loc16_ = 0;
         if(_input.GetKeyDown(_loc16_))
         {
            _loc21_.toMagicWeapon();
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

