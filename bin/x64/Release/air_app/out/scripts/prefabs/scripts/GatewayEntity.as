package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.KeySetVO;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.ui.Input;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.StringUtil;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.SharedObject;
   import models.managers.CommandModelManager;
   import models.managers.DateModelManager;
   import models.managers.ModelManager;
   import models.vo.GateWayParam;
   import viewers.component.DialogShowPickup;
   import viewers.component.UseSpiritToEnterBattle;
   
   public class GatewayEntity extends ComponentBase
   {
      
      private var rigid:RigidBody;
      
      private var obj:ObjectVO;
      
      private var _opened:Boolean;
      
      private var _howEnter:int;
      
      private var _enterKeys:Array;
      
      private var _enterMans:Array = [];
      
      private var _clearStageOnOpen:Boolean;
      
      private var _hasEntered:Boolean;
      
      private var dialog:DialogShowPickup;
      
      private var _useprveBid:int;
      
      private var _delayOpenTime:int;
      
      private var _s01:Number = 0;
      
      public function GatewayEntity(param1:ObjectVO)
      {
         var _loc2_:String = null;
         super();
         this.obj = param1;
         _opened = false;
         _clearStageOnOpen = true;
         if(this.obj.properties.hasOwnProperty("opened") && this.obj.properties.opened == true)
         {
            this._opened = true;
         }
         if(this.obj.properties.hasOwnProperty("clearStageOnOpen"))
         {
            this._clearStageOnOpen = this.obj.properties.clearStageOnOpen;
         }
         this._howEnter = 0;
         if(this.obj.properties.hasOwnProperty("howEnter_auto") && this.obj.properties.howEnter_auto == true)
         {
            this._howEnter = 1;
         }
         if(this.obj.properties.hasOwnProperty("howEnter_key"))
         {
            _loc2_ = "W|UP";
            if(StringUtil.isWhitespace(_loc2_) == false)
            {
               this._howEnter = 2;
               this._enterKeys = _loc2_.split("|");
            }
         }
         if(this.obj.properties.hasOwnProperty("howEnter_onOpen"))
         {
            this._howEnter = 3;
         }
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.rigid = gameObject.getComponent(RigidBody) as RigidBody;
         if(this._opened == false)
         {
            this.gameObject.visible = false;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc8_:int = 0;
         var _loc7_:String = null;
         var _loc6_:int = 0;
         var _loc2_:GameObject = null;
         var _loc4_:ManEntity = null;
         var _loc3_:KeySetVO = null;
         var _loc5_:KeySetVO = null;
         _s01 += param1;
         if(_s01 >= 0.1)
         {
            _s01 -= 0.1;
            this.checkMonsterDead();
         }
         super.doInAdvance(param1);
         if(this._opened == false)
         {
            if(_delayOpenTime > 0)
            {
               _delayOpenTime -= param1;
               if(_delayOpenTime <= 0)
               {
                  this.Open();
               }
            }
         }
         else if(this._howEnter == 2)
         {
            _loc8_ = 0;
            while(_loc8_ < _enterKeys.length)
            {
               _loc7_ = this._enterKeys[_loc8_];
               if(Input.GetKeyCharr(_loc7_))
               {
                  _loc6_ = 0;
                  while(_loc6_ < _enterMans.length)
                  {
                     _loc2_ = _enterMans[_loc6_];
                     if(_loc2_)
                     {
                        _loc4_ = _loc2_.getComponent(ManEntity) as ManEntity;
                        if(_loc4_ && _loc4_.userVo && _loc4_.userVo.isDie == false)
                        {
                           if(!(_loc4_ is RoleTownEntity && _loc4_.userVo.isMe == false))
                           {
                              if(!(_loc4_.userVo.isTeam && _loc4_.userVo.isMe == false))
                              {
                                 _loc3_ = _loc4_.userVo.keyBoard;
                                 _loc5_ = _loc4_.userVo.keyBoard2;
                                 if(Input.GetKeyCode(_loc7_) == _loc3_.getKeyCodeByAction("walkUp"))
                                 {
                                    enter(_enterMans[_loc6_],false);
                                 }
                                 else if(_loc5_ && Input.GetKeyCode(_loc7_) == _loc5_.getKeyCodeByAction("walkUp"))
                                 {
                                    enter(_enterMans[_loc6_],false);
                                 }
                              }
                           }
                        }
                     }
                     _loc6_++;
                  }
               }
               _loc8_++;
            }
         }
      }
      
      private function hasNoPickUP() : Boolean
      {
         var _loc5_:int = 0;
         var _loc1_:GameObject = null;
         var _loc3_:Point = null;
         var _loc4_:Vector.<GameObject> = GameObject.FindGameObjectsByName("drop_can_give_item");
         var _loc2_:Rectangle = new Rectangle(0,0,940,590);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc5_];
            if(!(_loc1_ && !_loc1_.active))
            {
               _loc3_ = new Point(0,0);
               _loc3_ = _loc1_.localToGlobal(_loc3_);
               if(_loc2_.contains(_loc3_.x,_loc3_.y))
               {
                  return true;
               }
            }
            _loc5_++;
         }
         return false;
      }
      
      private function showNoPickUPDialog() : Boolean
      {
         var _loc2_:SharedObject = SharedObject.getLocal("pickup");
         var _loc1_:Object = _loc2_.data;
         if(_loc1_.date == DateModelManager.getIns().getFullDate())
         {
            return false;
         }
         return true;
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
      }
      
      private function checkMonsterDead() : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc1_:Boolean = false;
         var _loc3_:int = 0;
         if(this._opened == false)
         {
            if(this.obj.properties.howOpens)
            {
               this.checkOpen(this.obj.properties.howOpens);
            }
            else if(this.obj.properties.howOpen == 1)
            {
               if(GameFrame.battleModelManager.getAllMonsterDead())
               {
                  open();
               }
            }
            else if(this.obj.properties.howOpen == 2)
            {
               if(GameFrame.battleModelManager.getBossDead())
               {
                  open();
               }
            }
            else if(this.obj.properties.howOpen == 3)
            {
               _loc2_ = this.obj.properties.mids;
               if(GameFrame.battleModelManager.getMonsterIsDeadById(_loc2_[0]))
               {
                  _loc2_.shift();
               }
               if(_loc2_.length == 0)
               {
                  open();
               }
            }
            else if(this.obj.properties.howOpen == 5)
            {
               if(GameFrame.battleModelManager.levelInfo.time <= 0)
               {
                  open();
               }
            }
            else if(this.obj.properties.howOpen == 6)
            {
               _loc2_ = this.obj.properties.mids;
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  _loc1_ = GameFrame.battleModelManager.getMonsterBirthAllDead(_loc2_[_loc4_]);
                  if(_loc1_)
                  {
                     _loc2_[_loc4_] = null;
                  }
                  _loc4_++;
               }
               _loc3_ = _loc2_.length - 1;
               while(_loc3_ >= 0)
               {
                  if(_loc2_[_loc3_] == null)
                  {
                     _loc2_.splice(_loc3_,1);
                  }
                  _loc3_--;
               }
               if(_loc2_.length == 0)
               {
                  open();
               }
            }
         }
      }
      
      private function checkOpen(param1:Array) : void
      {
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:Boolean = false;
         var _loc2_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param1[_loc6_];
            if(_loc4_ == 1)
            {
               if(GameFrame.battleModelManager.getAllMonsterDead())
               {
                  _loc2_++;
               }
            }
            else if(_loc4_ == 2)
            {
               if(GameFrame.battleModelManager.getBossDead())
               {
                  _loc2_++;
               }
            }
            else if(_loc4_ == 3)
            {
               _loc5_ = this.obj.properties.mids;
               if(GameFrame.battleModelManager.getMonsterIsDeadById(_loc5_[0]))
               {
                  _loc5_.shift();
               }
               if(_loc5_.length == 0)
               {
                  _loc2_++;
               }
            }
            else if(_loc4_ == 5)
            {
               if(GameFrame.battleModelManager.levelInfo.time <= 0)
               {
                  _loc2_++;
               }
            }
            else if(_loc4_ == 6)
            {
               _loc5_ = this.obj.properties.mids;
               _loc3_ = GameFrame.battleModelManager.getMonsterBirthAllDead(_loc5_[0]);
               if(_loc3_)
               {
                  _loc5_.shift();
               }
               if(_loc5_.length == 0)
               {
                  _loc2_++;
               }
            }
            _loc6_++;
         }
         if(_loc2_ >= param1.length)
         {
            this.open();
         }
      }
      
      private function open() : void
      {
         var _loc3_:String = null;
         var _loc6_:Array = null;
         var _loc8_:int = 0;
         var _loc2_:String = null;
         var _loc5_:GameObject = null;
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         var _loc1_:Boolean = false;
         this._opened = true;
         this.gameObject.visible = true;
         if(_clearStageOnOpen)
         {
            ApplicationFacade.getInstance().sendNotification("cmdStageClear",null,"gate");
         }
         if(this.obj.properties.hasOwnProperty("openTriggerNames"))
         {
            _loc3_ = this.obj.properties["openTriggerNames"];
            _loc6_ = _loc3_.split(";");
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               _loc2_ = _loc6_[_loc8_];
               _loc5_ = GameObject.FindGameObjectByName(_loc2_);
               if(_loc5_)
               {
                  _loc5_.TriggerIn(this.gameObject);
               }
               _loc8_++;
            }
         }
         if(this._howEnter == 3)
         {
            _loc4_ = [];
            if(this.obj.properties.hasOwnProperty("canOnOpenEnterBIds"))
            {
               _loc4_ = this.obj.properties.canOnOpenEnterBIds.split(";");
               _loc7_ = 0;
               while(_loc7_ < _loc4_.length)
               {
                  _loc4_[_loc7_] = Number(_loc4_[_loc7_]);
                  _loc7_++;
               }
            }
            _loc1_ = true;
            if(_loc4_.length > 0 && GameFrame.battleModelManager.levelInfo)
            {
               _loc1_ = _loc4_.indexOf(GameFrame.battleModelManager.levelInfo.Config.id) > -1;
            }
            if(_loc1_)
            {
               this.enter(null,true);
            }
         }
      }
      
      public function Open() : void
      {
         if(this.obj.properties.hasOwnProperty("delay"))
         {
            _delayOpenTime = obj.properties["delay"];
            return;
         }
         this.open();
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         if(param1.body == this.rigid)
         {
            _enterMans.push(param1.otherGameObject);
            if(this._howEnter == 1)
            {
               GameFrame.juggler.delayCall(enter,0.5,param1.otherGameObject);
            }
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc2_:int = 0;
         super.OnSensorExit(param1);
         if(param1.body == this.rigid)
         {
            _loc2_ = _enterMans.indexOf(param1.otherGameObject);
            if(_loc2_ > -1)
            {
               _enterMans.splice(_loc2_,1);
            }
            if(_enterMans.length == 0)
            {
               if(this.obj.properties.hasOwnProperty("onEnterTriggerNames"))
               {
                  this._hasEntered = false;
               }
            }
         }
      }
      
      public function enter(param1:GameObject, param2:Boolean = false) : void
      {
         var _loc10_:int = 0;
         var _loc18_:int = 0;
         var _loc16_:int = 0;
         var _loc9_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:Boolean = false;
         var _loc14_:String = null;
         var _loc17_:Array = null;
         var _loc11_:int = 0;
         var _loc13_:String = null;
         var _loc15_:GameObject = null;
         var _loc6_:GateWayParam = null;
         var _loc12_:LevelConfigVO = null;
         var _loc3_:Boolean = false;
         if(_hasEntered)
         {
            return;
         }
         if(!this._opened)
         {
            return;
         }
         var _loc7_:String = this.obj.properties.whoCanEnterTag;
         var _loc8_:Array = _loc7_.split(";");
         if(param1)
         {
            param2 = _loc8_.indexOf(param1.tag) > -1;
         }
         if(this.obj.properties.hasOwnProperty("screen") && param2)
         {
            if(this.obj.properties.script == "prefabs.scripts.TransferCircleFadeEntity" && param2)
            {
               this.gameObject.SendMessage("enter",this.obj);
               return;
            }
            this.gameObject.SendMessage("enter",this.obj);
            return;
         }
         if(this.obj.properties.hasOwnProperty("toScreen") && param2)
         {
            if(this.obj.properties.script == "prefabs.scripts.TransferCircleFadeToScreenEntity" && param2)
            {
               this.gameObject.SendMessage("enter",{
                  "obj":this.obj,
                  "enterGa":param1
               });
               return;
            }
            this.gameObject.SendMessage("enter",{
               "obj":this.obj,
               "enterGa":param1
            });
            return;
         }
         if(param2)
         {
            Debug.Log("OnSensorEnter=",this);
            _loc10_ = 1;
            _loc18_ = 0;
            _loc16_ = 0;
            _loc18_ = int(this.obj.properties.bId);
            _loc16_ = int(this.obj.properties.tId);
            if(_loc18_ > 0)
            {
               _loc10_ = 2;
            }
            else if(_loc18_ == -1)
            {
               _loc10_ = -1;
               if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.countdownMode > 0)
               {
                  _loc10_ = 6;
               }
            }
            if(_loc18_ == 0)
            {
               if(_loc16_ > 0)
               {
                  _loc18_ = _loc16_;
                  _loc10_ = 5;
               }
            }
            if(this.obj.properties.hasOwnProperty("randomBIds"))
            {
               _loc9_ = String(this.obj.properties["randomBIds"]).split(";");
               _loc9_ = ArrayUtils.randArray(_loc9_);
               Debug.Log("rids====" + _loc9_);
               _loc9_.length = this.obj.properties["randomCount"];
               _loc4_ = [];
               if(this.obj.properties.hasOwnProperty("randomBIdsPush"))
               {
                  _loc4_ = this.obj.properties["randomBIdsPush"].split(";");
               }
               _loc9_ = _loc9_.concat(_loc4_);
               _loc18_ = _loc9_.shift();
               Debug.Log("bid====" + _loc18_,"bids=" + _loc9_);
            }
            _loc5_ = false;
            if(this.obj.properties.hasOwnProperty("usePrevRandomBId"))
            {
               _loc5_ = Boolean(this.obj.properties["usePrevRandomBId"]);
            }
            if(_loc5_)
            {
               _loc9_ = GameFrame.battleModelManager.levelInfo.bids;
               if(_useprveBid == 0)
               {
                  _loc18_ = _loc9_.shift();
                  Debug.Log("bid====" + _loc18_,"bids=" + _loc9_);
                  _useprveBid = _loc18_;
               }
               _loc18_ = _useprveBid;
            }
            if(this.obj.properties.hasOwnProperty("onEnterTriggerNames"))
            {
               _loc14_ = this.obj.properties["onEnterTriggerNames"];
               if(_loc14_ != "")
               {
                  _loc17_ = _loc14_.split(";");
                  _loc11_ = 0;
                  while(_loc11_ < _loc17_.length)
                  {
                     _loc13_ = _loc17_[_loc11_];
                     _loc15_ = GameObject.FindGameObjectByName(_loc13_);
                     if(_loc15_)
                     {
                        _loc15_.TriggerIn(this.gameObject);
                     }
                     _loc11_++;
                  }
               }
            }
            else
            {
               _loc6_ = new GateWayParam(_loc10_,_loc18_,_loc9_,false);
               if(param1)
               {
                  _loc6_.whoPos = new Vector2D(this.gameObject.objectVo.x + this.gameObject.objectVo.width / 2,this.gameObject.objectVo.y - 100);
               }
               if(_loc6_.battleId > 0)
               {
                  _loc12_ = LevelModelManager.getIns().getLevelByID(_loc6_.battleId);
                  _loc3_ = ModelManager.getIns().getObjectIsSpirit(_loc12_.consume_type,_loc12_.consume_subType);
                  if(_loc3_)
                  {
                     new UseSpiritToEnterBattle(_loc12_,onUseCallBack,_loc6_);
                     _hasEntered = true;
                     return;
                  }
               }
               if(this._howEnter == 2)
               {
                  if(hasNoPickUP() && showNoPickUPDialog() && !this.dialog)
                  {
                     this.dialog = new DialogShowPickup(this.callBackEnter,_loc6_,this.cancelCallBack);
                     _hasEntered = true;
                     CommandModelManager.pause();
                     return;
                  }
               }
               ApplicationFacade.getInstance().sendNotification("CMDenterGateway",_loc6_);
            }
            _hasEntered = true;
         }
      }
      
      private function onUseCallBack(param1:Boolean, param2:GateWayParam) : void
      {
         if(param1)
         {
            ApplicationFacade.getInstance().sendNotification("CMDenterGateway",param2);
         }
         else
         {
            _hasEntered = false;
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc2_:int = 0;
         super.TriggerIn(param1);
         if(this.obj.properties.howOpens)
         {
            _loc2_ = 0;
            while(_loc2_ < this.obj.properties.howOpens.length)
            {
               if(this.obj.properties.howOpens[_loc2_] == 4)
               {
                  this.obj.properties.howOpens.splice(_loc2_,1);
                  break;
               }
               _loc2_++;
            }
            this.checkOpen(this.obj.properties.howOpens);
         }
         else if(this.obj.properties.howOpen == 4)
         {
            open();
         }
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(this.dialog)
         {
            this.dialog.destroy();
            this.dialog = null;
         }
      }
      
      private function callBackEnter(param1:*) : void
      {
         ApplicationFacade.getInstance().sendNotification("CMDenterGateway",param1);
         if(this.dialog)
         {
            CommandModelManager.resume();
            this.dialog.destroy();
            this.dialog = null;
         }
      }
      
      private function cancelCallBack() : void
      {
         this._hasEntered = false;
         if(this.dialog)
         {
            CommandModelManager.resume();
            this.dialog.destroy();
            this.dialog = null;
         }
      }
   }
}

