package prefabs.controls
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.MovieClipAni;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.KeySetVO;
   import com.wdcgame.engine.ui.FrameHandler;
   import com.wdcgame.engine.ui.InputInstance;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.Vector2D;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.vo.PetUserVO;
   import modules.utils.CreateComponent;
   import prefabs.scripts.ManEntity;
   import viewers.container.BattleMapBase;
   
   public class ManInTownControl extends ComponentBase
   {
      
      private var keyDir:Vector2D = Vector2D.zero;
      
      private var keyDouble:Boolean = false;
      
      private var _time:Number = 0;
      
      private var _keySet:KeySetVO;
      
      private var _keySet2:KeySetVO;
      
      private var _input:InputInstance;
      
      private var _uid:Number;
      
      private var _md:Boolean;
      
      private var _mousePos:Vector2D = Vector2D.getV2();
      
      private var man:CharEntity;
      
      private var _sendPos:Vector2D;
      
      private var _stayTime:Number = 12;
      
      private var otherData:Object;
      
      public function ManInTownControl(param1:Object)
      {
         this.otherData = param1;
         super();
      }
      
      private function get keySet2() : KeySetVO
      {
         this._keySet2 = EntityBase(this.gameObject.getComponent(EntityBase)).userVo.keyBoard2;
         return this._keySet2 && this._keySet2.isDelete == false ? this._keySet2 : null;
      }
      
      override public function Awake() : void
      {
         _input = new InputInstance();
         man = this.gameObject.getComponent(CharEntity) as CharEntity;
         super.Awake();
         if(man.userVo.isMe)
         {
            GameFrame.stage.addEventListener("click",onMd);
            GameFrame.juggler.delayCall(sendPos,5);
         }
         else
         {
            this.gameObject.buttonMode = true;
            this.gameObject.useHandCursor = true;
            this.gameObject.addEventListener("click",onClick);
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
      }
      
      private function sendPos() : void
      {
         if(man && !man.userVo.isMe)
         {
            return;
         }
         if(!_sendPos)
         {
            return;
         }
         if(otherData && otherData.needSendMoving)
         {
            if(man.userVo.ps == 2)
            {
               return;
            }
            ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
               "op":2,
               "param":{"pos":{
                  "x":_sendPos.x,
                  "y":_sendPos.y
               }}
            });
         }
      }
      
      protected function onMd(param1:MouseEvent) : void
      {
         var _loc3_:TMXLayer = null;
         var _loc2_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:AssetItem = null;
         var _loc5_:Class = null;
         var _loc7_:MovieClipAni = null;
         var _loc6_:Point = null;
         if(deleted)
         {
            return;
         }
         if(param1.target.name == "walkable1")
         {
            _loc3_ = param1.target as TMXLayer;
            _loc2_ = _loc3_.grid;
            _loc8_ = param1.localY / 32;
            _loc9_ = param1.localX / 32;
            if(_loc2_[_loc8_][_loc9_] == 1)
            {
               _mousePos.setXY(param1.localX,param1.localY);
               _md = true;
               _loc4_ = AssetManager.getIns().getAssetByName("mission");
               _loc5_ = _loc4_.getClass("clickArrow") as Class;
               _loc7_ = new MovieClipAni(_loc5_,false);
               _loc6_ = new Point(param1.localX,param1.localY);
               _loc7_.display.x = _loc6_.x;
               _loc7_.display.y = _loc6_.y;
               GameFrame.scene.addChild(_loc7_.display);
            }
         }
         CommandModelManager.RemoveFriendOption();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc20_:ManEntity = null;
         var _loc13_:Boolean = false;
         var _loc6_:GameObject = null;
         var _loc14_:ManEntity = null;
         var _loc11_:PetUserVO = null;
         var _loc17_:Number = NaN;
         gameObject.zSort = this.gameObject.Position.y;
         if(man.userVo.isMe == false)
         {
            return;
         }
         super.doInAdvance(param1);
         keyDouble = false;
         if(!_keySet)
         {
            _keySet = EntityBase(this.gameObject.getComponent(EntityBase)).userVo.keyBoard;
            _keySet2 = EntityBase(this.gameObject.getComponent(EntityBase)).userVo.keyBoard2;
            FrameHandler.getIns().addInputInstance(EntityBase(this.gameObject.getComponent(EntityBase)).userVo.Id,_input);
         }
         var _loc5_:uint = _keySet.getKeyCodeByAction("walkRight");
         var _loc9_:uint = _keySet.getKeyCodeByAction("walkLeft");
         var _loc18_:int = _input.getLastPressDirectionXKeyCode(_loc9_,_loc5_);
         if(_loc18_ == -1 && keySet2)
         {
            _loc5_ = keySet2.getKeyCodeByAction("walkRight");
            _loc9_ = keySet2.getKeyCodeByAction("walkLeft");
            _loc18_ = _input.getLastPressDirectionXKeyCode(_loc9_,_loc5_);
         }
         if(_loc18_ > -1)
         {
            if(_loc18_ == _loc5_)
            {
               keyDir.x = 1;
               keyDouble = _input.GetDuble(_loc5_,_loc9_);
            }
            else if(_loc18_ == _loc9_)
            {
               keyDir.x = -1;
               keyDouble = _input.GetDuble(_loc9_,_loc5_);
            }
         }
         else
         {
            keyDir.x = 0;
         }
         var _loc8_:uint = _keySet.getKeyCodeByAction("walkUp");
         var _loc4_:uint = _keySet.getKeyCodeByAction("walkDown");
         var _loc2_:uint = 0;
         var _loc10_:uint = 0;
         _loc18_ = -1;
         _loc18_ = _input.getLastPressDirectionXKeyCode(_loc8_,_loc4_);
         if(_loc18_ == -1 && keySet2)
         {
            _loc10_ = keySet2.getKeyCodeByAction("walkUp");
            _loc2_ = keySet2.getKeyCodeByAction("walkDown");
            _loc18_ = _input.getLastPressDirectionXKeyCode(_loc10_,_loc2_);
         }
         if(_loc18_ > -1)
         {
            if(_loc18_ == _loc8_ || _loc18_ == _loc10_)
            {
               keyDir.y = -1;
            }
            else if(_loc18_ == _loc4_ || _loc18_ == _loc2_)
            {
               keyDir.y = 1;
            }
         }
         else
         {
            keyDir.y = 0;
         }
         var _loc12_:Boolean = false;
         var _loc15_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc16_:Boolean = false;
         var _loc22_:Boolean = false;
         var _loc21_:Boolean = false;
         var _loc25_:Boolean = false;
         var _loc24_:Boolean = false;
         var _loc23_:Boolean = false;
         if(_md)
         {
            man.GotoPosition(_mousePos,true);
            _md = false;
         }
         if(man.walkByMouse == false)
         {
         }
         man.HandKeyDown(keyDir,keyDouble,_loc12_,_loc7_,_loc15_,false,_loc22_,_loc21_,_loc25_,_loc24_,_loc23_,false,false);
         if(keyDir.length == 0)
         {
            if(!_sendPos)
            {
               _sendPos = Vector2D.weak(0,0);
            }
            if(_sendPos.equals(this.gameObject.Position) == false)
            {
               _sendPos.setXY(this.gameObject.Position.x,this.gameObject.Position.y);
            }
         }
         if(man.CurrentState == "idle")
         {
            if(_stayTime > 0)
            {
               _stayTime -= param1;
            }
            if(_stayTime < 0)
            {
               sendPos();
               _stayTime = 12;
            }
         }
         var _loc3_:int = int(_keySet.getKeyCodeByAction("HORSE"));
         var _loc19_:uint = 0;
         if(this.keySet2)
         {
            _loc19_ = keySet2.getKeyCodeByAction("HORSE");
         }
         if(_input.GetKeyDown(_loc3_) || _input.GetKeyDown(_loc19_))
         {
            if(man.userVo.isTransforming)
            {
               CreateComponent.createAutoWarnBar("变身中无法骑坐骑哦");
               return;
            }
            if(man.userVo.type == "horse")
            {
               _loc20_ = this.gameObject.getComponent(ManEntity) as ManEntity;
               if(_loc20_ && _loc20_.userVo)
               {
                  if(_loc20_.userVo.endurance > _loc20_.userVo.enduranceMax - _loc20_.userVo.reduceEndurance * 3)
                  {
                     CreateComponent.createAutoWarnBar("开完坐骑后3秒内不能换回来");
                     return;
                  }
                  this.gameObject.Destroy();
                  BattleMapBase.Ins.exitHorse(PetUserVO(_loc20_.userVo).petUserVo,this.gameObject.Position.x,this.gameObject.Position.y,true);
                  ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
                     "op":7,
                     "param":{"horseId":0}
                  });
               }
               return;
            }
            _loc13_ = true;
            _loc6_ = GameObject.FindGameObjectByName("pet" + man.userVo.userId + "_" + man.userVo.ps);
            Debug.Log("有没有坐骑宠物" + _loc6_,man.userVo.name);
            _loc13_ = _loc6_ != null;
            if(_loc13_)
            {
               _loc14_ = _loc6_.getComponent(ManEntity) as ManEntity;
               if(_loc14_)
               {
                  _loc11_ = _loc14_.userVo as PetUserVO;
                  if(isNaN(_loc11_.endurance))
                  {
                     _loc11_.endurance = _loc11_.enduranceMax;
                  }
                  if(_loc11_.endurance >= _loc11_.enduranceMax && _loc11_.isDie == false && _loc11_.horseUserVo != null && _loc11_.horseUserVo.switchAble)
                  {
                     _loc13_ = true;
                  }
                  else
                  {
                     _loc13_ = false;
                  }
               }
               else
               {
                  _loc13_ = false;
               }
            }
            if(_loc13_)
            {
               _loc6_.Destroy();
               ApplicationFacade.getInstance().sendNotification("nfRemovePet",_loc11_);
               _loc17_ = _loc11_.horseUserVo.charId;
               ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
                  "op":6,
                  "param":{"horseId":_loc17_}
               });
               this.enterHorse(man.userVo.userId,_loc17_,_loc11_,null);
            }
         }
      }
      
      public function enterHorse(param1:Number, param2:Number, param3:PetUserVO, param4:PetUserVO) : void
      {
         var _loc6_:Vector2D = this.gameObject.Position.clone();
         man.GoToPlay("ride",1);
         var _loc5_:Animator = man.gameObject.getComponent(Animator) as Animator;
         if(_loc5_)
         {
            man.gameObject.RemoveComponent(_loc5_);
         }
         BattleModelManager.getIns().removeEntity(this.gameObject);
         this.gameObject.Destroy();
         BattleMapBase.Ins.createHorse(param3,_loc6_,_loc5_,param1,param2,param4);
      }
      
      override public function Destroy() : void
      {
         GameFrame.stage.removeEventListener("click",onMd);
         super.Destroy();
         _sendPos = null;
         _mousePos.dispose();
         _mousePos = null;
      }
   }
}

