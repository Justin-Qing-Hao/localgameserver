package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.ui.Input;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.SimpleTextLog;
   import prefabs.controls.ManFrameControl;
   import prefabs.scripts.Keytrigger21_2bEntity;
   import prefabs.scripts.Keytrigger21_3Entity;
   import prefabs.scripts.Keytrigger_20_3aEntity;
   import prefabs.scripts.Keytrigger_team107Entity;
   import prefabs.scripts.Keytrigger_team108Entity;
   import prefabs.scripts.Keytriggerhalo_1Entity;
   
   public class KeyTriggerEntity extends ComponentBase
   {
      
      private var objectVo:ObjectVO;
      
      private var body:RigidBody;
      
      private var _enterKeys:Array;
      
      private var _pressTime:Number;
      
      private var _nowPressTime:Number;
      
      private var _ining:Boolean;
      
      private var _enterMans:Array = [];
      
      private var isCharW:Boolean;
      
      private var _enabled:Boolean = true;
      
      public function KeyTriggerEntity(param1:ObjectVO)
      {
         this.objectVo = param1;
         super();
      }
      
      public function get enabled() : Boolean
      {
         return _enabled;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         _enabled = param1;
      }
      
      public function get ining() : Boolean
      {
         return this._enterMans.length > 0;
      }
      
      override public function Awake() : void
      {
         var _loc1_:int = 0;
         super.Awake();
         this.body = this.gameObject.getComponent(RigidBody) as RigidBody;
         _enterKeys = String(this.objectVo.properties.key).split("|");
         _loc1_ = 0;
         while(_loc1_ < _enterKeys.length)
         {
            _loc1_++;
         }
         _pressTime = this.objectVo.properties["pressTime"];
         _nowPressTime = _pressTime;
         this.isCharW = this.gameObject.getComponent(Keytriggerhalo_1Entity);
         if(!this.isCharW)
         {
            this.isCharW = this.gameObject.getComponent(Keytrigger_team107Entity);
         }
         if(!this.isCharW)
         {
            this.isCharW = this.gameObject.getComponent(Keytrigger_team108Entity);
         }
         if(!this.isCharW)
         {
            this.isCharW = this.gameObject.getComponent(Keytrigger_20_3aEntity);
         }
         if(!this.isCharW)
         {
            this.isCharW = this.gameObject.getComponent(Keytrigger21_2bEntity);
         }
         if(!this.isCharW)
         {
            this.isCharW = this.gameObject.getComponent(Keytrigger21_3Entity);
         }
         this.enabled = true;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:GameObject = null;
         var _loc4_:CharEntity = null;
         var _loc3_:ManFrameControl = null;
         super.doInAdvance(param1);
         if(ining && enabled)
         {
            _loc7_ = 0;
            while(_loc7_ < this._enterKeys.length)
            {
               _loc2_ = Input.GetKeyCharr(this._enterKeys[_loc7_]);
               if(this.isCharW)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _enterMans.length)
                  {
                     _loc6_ = _enterMans[_loc5_];
                     if(_loc6_)
                     {
                        _loc4_ = _loc6_.getComponent(CharEntity) as CharEntity;
                        _loc3_ = _loc6_.getComponent(ManFrameControl) as ManFrameControl;
                        if(_loc3_)
                        {
                           _loc2_ = _loc3_.getKeyW();
                           if(_loc2_)
                           {
                              break;
                           }
                        }
                     }
                     _loc5_++;
                  }
               }
               if(_loc2_)
               {
                  _nowPressTime -= param1;
                  this.gameObject.SendMessage("onPressProgress",1 - _nowPressTime / this._pressTime);
                  if(_nowPressTime < 0)
                  {
                     enter();
                  }
                  break;
               }
               _loc7_++;
            }
            if(!_loc2_)
            {
               hadnUp();
            }
         }
         else
         {
            hadnUp();
         }
      }
      
      private function hadnUp() : void
      {
         _nowPressTime = _pressTime;
         this.gameObject.SendMessage("onPressProgress",0);
      }
      
      public function TotriggerKeyW() : void
      {
         this.gameObject.SendMessage("onPressProgress",1);
      }
      
      private function enter() : void
      {
         Debug.Log("KeyTriggerEntity.enter");
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         if(param1.body == this.body)
         {
            SimpleTextLog.getIns().log2("KeyTriggerEntity.OnSensorEnter");
            if(param1.otherGameObject.tags.indexOf(this.objectVo.properties["whoTriggerTag"]) > -1)
            {
               _ining = true;
               _enterMans.push(param1.otherGameObject);
            }
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc2_:int = 0;
         super.OnSensorExit(param1);
         if(param1.body == this.body)
         {
            if(param1.otherGameObject.tags.indexOf(this.objectVo.properties["whoTriggerTag"]) > -1)
            {
               _ining = false;
               _loc2_ = _enterMans.indexOf(param1.otherGameObject);
               if(_loc2_ > -1)
               {
                  _enterMans.splice(_loc2_,1);
               }
            }
         }
      }
   }
}

