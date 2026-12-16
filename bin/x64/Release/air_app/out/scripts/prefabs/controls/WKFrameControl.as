package prefabs.controls
{
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.entitys.controls.PlayerControlBase;
   import com.wdcgame.engine.model.KeySetVO;
   import com.wdcgame.engine.ui.FrameHandler;
   import com.wdcgame.engine.ui.InputInstance;
   import com.wdcgame.utils.Vector2D;
   
   public class WKFrameControl extends PlayerControlBase
   {
      
      private var keyDir:Vector2D = Vector2D.zero;
      
      private var keyDouble:Boolean = false;
      
      private var _time:Number = 0;
      
      private var _keySet:KeySetVO;
      
      private var _uid:Number;
      
      public function WKFrameControl()
      {
         super();
      }
      
      override public function Awake() : void
      {
         _input = new InputInstance();
         super.Awake();
      }
      
      override public function getKeyS() : Boolean
      {
         return _input.GetKey(_keySet.getKeyCodeByAction("walkDown"));
      }
      
      override public function getKeyW() : Boolean
      {
         return _input.GetKey(_keySet.getKeyCodeByAction("walkUp"));
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc11_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc10_:Boolean = false;
         var _loc9_:Boolean = false;
         var _loc16_:Boolean = false;
         var _loc15_:Boolean = false;
         var _loc13_:Boolean = false;
         var _loc8_:int = 0;
         super.doInAdvance(param1);
         keyDouble = false;
         if(!_keySet)
         {
            _keySet = EntityBase(this.gameObject.getComponent(EntityBase)).userVo.keyBoard;
            FrameHandler.getIns().addInputInstance(EntityBase(this.gameObject.getComponent(EntityBase)).userVo.Id,_input);
         }
         var _loc6_:uint = _keySet.getKeyCodeByAction("walkRight");
         var _loc12_:uint = _keySet.getKeyCodeByAction("walkLeft");
         var _loc7_:int = _input.getLastPressDirectionXKeyCode(_loc12_,_loc6_);
         var _loc14_:CharEntity = this.gameObject.getComponent(CharEntity) as CharEntity;
         if(_time > 1)
         {
         }
         if(_loc14_)
         {
            if(_loc14_.CurrentState == "runAttack")
            {
               _input.SetDuble(_loc12_,false);
               _input.SetDuble(_loc6_,false);
            }
         }
         _loc14_.HandKeyDown(keyDir,keyDouble,_loc2_,_loc11_,_loc4_,false,_loc10_,_loc9_,_loc16_,_loc15_,_loc13_,false,false);
         if(_input.GetKeyDown(_loc8_))
         {
            _loc14_.toWushuan();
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

