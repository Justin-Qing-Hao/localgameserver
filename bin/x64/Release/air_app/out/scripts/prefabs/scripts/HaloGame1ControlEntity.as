package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.MovieClipAni;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import controllers.battle.qc.QCOnServerFrame;
   import dragonBones.events.AnimationEvent;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   
   public class HaloGame1ControlEntity extends HaloGameControlBaseEntity
   {
      
      public static const State_pause:int = 0;
      
      public static const State_show:int = 1;
      
      public static const State_answer:int = 2;
      
      public static const State_response:int = 3;
      
      private var _state:int = 0;
      
      private var posArr:Array;
      
      private var items:Array;
      
      private var turnActions:Array;
      
      private var playTime:Number;
      
      private var currPlayTime:Number;
      
      public var currTurnGameObject:GameObject;
      
      private var times:Array;
      
      private var keys:Array;
      
      private var total:int;
      
      private var nohandlerTime:Number;
      
      public var skillId:int;
      
      private var stayTime:Number;
      
      private var currStayTime:Number;
      
      private var item2:GameObject;
      
      private var key2:GameObject;
      
      private var item1:GameObject;
      
      private var key1:GameObject;
      
      private var currInCorrectNum:int;
      
      private var inCorrectNum:int;
      
      private var correctNum:int;
      
      private var inCorrectNumToDead:int;
      
      private var currKeyGameObject:GameObject;
      
      private var currTipMc:MovieClip;
      
      private var test:Array;
      
      private var _testind:int = -1;
      
      private var hideItemNoScreen:Boolean;
      
      public function HaloGame1ControlEntity()
      {
         super();
      }
      
      public function get State() : int
      {
         return this._state;
      }
      
      override public function Awake() : void
      {
         var _loc5_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:int = 0;
         var _loc4_:GameObject = null;
         super.Awake();
         this.currInCorrectNum = 0;
         var _loc1_:int = int(this.gameObject.objectVo.properties.screen);
         this.posArr = [];
         this.items = [];
         var _loc6_:Array = this.gameObject.objectVo.properties["items"].split(";");
         this.hideItemNoScreen = false;
         if(this.gameObject.objectVo.properties.hasOwnProperty("hideItemNoScreen"))
         {
            this.hideItemNoScreen = this.gameObject.objectVo.properties.hideItemNoScreen;
            if(this.hideItemNoScreen)
            {
               this.hideItemNoScreen = GameFrame.battleModelManager.levelInfo.nowScreen != _loc1_;
            }
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc2_ = GameObject.FindGameObjectByName(_loc6_[_loc5_]);
            if(_loc2_)
            {
               this.items.push(_loc2_);
               this.posArr.push(_loc2_.Position.clone());
               _loc2_.screenRangeConfigVo = BattleModelManager.getIns().levelInfo.Config.screenStart[_loc1_ - 1];
               if(this.hideItemNoScreen)
               {
                  _loc2_.getComponent(Animator).Display.visible = false;
               }
            }
            _loc5_++;
         }
         this.posArr;
         this.turnActions = this.gameObject.objectVo.properties.turnActions.split(";");
         this.times = this.gameObject.objectVo.properties.times.split(";");
         this.keys = this.gameObject.objectVo.properties.keys.split(";");
         _loc3_ = 0;
         while(_loc3_ < this.keys.length)
         {
            _loc4_ = GameObject.FindGameObjectByName(this.keys[_loc3_]);
            this.keys[_loc3_] = _loc4_;
            _loc3_++;
         }
         this.skillId = this.gameObject.objectVo.properties.skillId || 3093001;
         this.stayTime = this.gameObject.objectVo.properties.stayTime || 5;
         this.inCorrectNumToDead = this.gameObject.objectVo.properties.inCorrectNumToDead || 4;
         this.currStayTime = this.stayTime;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc6_:GameObject = null;
         var _loc4_:DragonBoneAnimator = null;
         var _loc3_:GameObject = null;
         var _loc5_:GameObject = null;
         var _loc2_:Keytriggerhalo_1Entity = null;
         super.doInAdvance(param1);
         if(this.currStayTime > 0)
         {
            this.currStayTime -= param1;
            if(this.currStayTime <= 0)
            {
               this.ToNext();
            }
         }
         if(this.currPlayTime > 0)
         {
            this.currPlayTime -= param1;
            if(this.currTipMc && this.currTipMc.txt_time)
            {
               this.currTipMc.txt_time.text = "(" + int(this.currPlayTime) + ")";
            }
            if(this.currPlayTime <= 0)
            {
               this.total = 0;
               _loc7_ = 0;
               while(_loc7_ < this.items.length)
               {
                  _loc6_ = this.items[_loc7_];
                  if(_loc6_.name != this.currTurnGameObject.name)
                  {
                     _loc4_ = _loc6_.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
                     if(_loc4_)
                     {
                        this.total++;
                        _loc4_.Play(this.turnActions[2]);
                        if(this.turnActions[3])
                        {
                           _loc4_.armature.addEventListener("complete",this.onAniComplete2);
                        }
                     }
                  }
                  _loc7_++;
               }
               this._state = 2;
               SimpleTextLog.getIns().log("this._state=" + this._state,QCOnServerFrame.cliCurrFrame);
               addTip("tip_answer",true);
               this.nohandlerTime = parseFloat(this.gameObject.objectVo.properties.nohandlerTime);
            }
         }
         if(this.nohandlerTime > 0)
         {
            if(this.isOver)
            {
               return;
            }
            this.nohandlerTime -= param1;
            if(this.currTipMc && this.currTipMc.txt_time)
            {
               this.currTipMc.txt_time.text = "(" + int(this.nohandlerTime) + ")";
            }
            if(this.nohandlerTime <= 0)
            {
               _loc3_ = this.item1;
               _loc5_ = this.key1;
               if(this.currTurnGameObject == this.item1)
               {
                  _loc3_ = this.item2;
                  _loc5_ = this.key2;
               }
               SimpleTextLog.getIns().log("this.nohandlerTime2=" + this.nohandlerTime,QCOnServerFrame.cliCurrFrame);
               _loc2_ = _loc5_.getComponent(Keytriggerhalo_1Entity) as Keytriggerhalo_1Entity;
               _loc2_.onPressProgress(1);
            }
         }
      }
      
      public function Check(param1:GameObject) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         if(test)
         {
            _testind = _testind + 1;
            return test[_testind];
         }
         _loc3_ = 0;
         while(_loc3_ < this.items.length)
         {
            _loc2_ = [this.items[_loc3_],this.items[_loc3_ + 1]];
            if(_loc2_.indexOf(this.currTurnGameObject) > -1 && _loc2_.indexOf(param1) > -1)
            {
               return true;
            }
            _loc3_ += 2;
         }
         return false;
      }
      
      public function SetState(param1:int) : void
      {
         this._state = param1;
      }
      
      private function turn() : void
      {
         var _loc3_:int = 0;
         var _loc2_:GameObject = null;
         var _loc1_:DragonBoneAnimator = null;
         this._state = 1;
         this.total = this.items.length;
         _loc3_ = 0;
         while(_loc3_ < this.items.length)
         {
            _loc2_ = this.items[_loc3_];
            _loc1_ = _loc2_.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
            if(_loc1_)
            {
               _loc1_.Play(this.turnActions[0]);
               _loc1_.armature.addEventListener("complete",this.onAniComplete);
            }
            _loc3_++;
         }
      }
      
      protected function onAniComplete2(param1:AnimationEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:GameObject = null;
         var _loc2_:DragonBoneAnimator = null;
         param1.target.removeEventListener("complete",this.onAniComplete2);
         if(this.total == 0)
         {
            _loc4_ = 0;
            while(_loc4_ < this.items.length)
            {
               _loc3_ = this.items[_loc4_];
               _loc2_ = _loc3_.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
               if(_loc2_)
               {
                  _loc2_.Play(this.turnActions[3]);
               }
               _loc4_++;
            }
         }
      }
      
      protected function onAniComplete(param1:AnimationEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:GameObject = null;
         var _loc2_:DragonBoneAnimator = null;
         param1.target.removeEventListener("complete",this.onAniComplete);
         this.total--;
         if(this.total == 0)
         {
            addTip("tip_start",true);
            _loc4_ = 0;
            while(_loc4_ < this.items.length)
            {
               _loc3_ = this.items[_loc4_];
               _loc2_ = _loc3_.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
               if(_loc2_)
               {
                  _loc2_.Play(this.turnActions[1]);
                  this.currPlayTime = this.playTime;
               }
               _loc4_++;
            }
         }
      }
      
      public function ToNext() : void
      {
         SimpleTextLog.getIns().log("ToNext",this.times.length,"isTimeOver" + isTimeOver,"isOver=" + isOver,this.gameObject.objectVo.name);
         if(this.times.length == 0 && !isOver)
         {
            this.overTime = this.overWaitTime;
            this.isWin = true;
            this.overTrigger();
            SimpleTextLog.getIns().log("ToverTrigger3");
            this.addWaitMc();
            this.isOver = true;
            return;
         }
         SimpleTextLog.getIns().log("QCOnServerFrame.cliCurrFrame=" + QCOnServerFrame.cliCurrFrame);
         this.randPos();
         var _loc1_:int = GameFrame.battleModelManager.getRandom("halo") * this.items.length;
         this.currTurnGameObject = this.items[_loc1_];
         SimpleTextLog.getIns().log("this.currTurnGameObject.name=" + this.currTurnGameObject.name,_loc1_);
         this.currKeyGameObject = this.keys[_loc1_];
         this.playTime = this.times.shift();
         this.turn();
      }
      
      private function randPos() : void
      {
         var _loc3_:int = 0;
         var _loc1_:GameObject = null;
         var _loc2_:Array = ArrayUtils.randNum(0,this.items.length - 1,true);
         SimpleTextLog.getIns().log2("rnd=" + _loc2_);
         _loc3_ = 0;
         while(_loc3_ < this.items.length)
         {
            _loc1_ = this.items[_loc3_];
            _loc1_.setPosition(this.posArr[_loc2_[_loc3_]]);
            this.keys[_loc3_].setPosition(this.posArr[_loc2_[_loc3_]]);
            if(_loc2_[_loc3_] == 0)
            {
               this.item1 = _loc1_;
               this.key1 = this.keys[_loc3_];
            }
            else if(_loc2_[_loc3_] == 1)
            {
               this.item2 = _loc1_;
               this.key2 = this.keys[_loc3_];
            }
            _loc3_++;
         }
      }
      
      public function ReadyToNext() : void
      {
         SimpleTextLog.getIns().log("ReadyToNext" + QCOnServerFrame.cliCurrFrame);
         this.currStayTime = this.stayTime;
      }
      
      public function Answer(param1:Boolean) : void
      {
         removeTip();
         if(!param1)
         {
            this.currInCorrectNum++;
            this.inCorrectNum++;
            addTip("tip_fail");
         }
         if(param1)
         {
            this.correctNum++;
            addTip("tip_success");
         }
      }
      
      private function removeTip() : void
      {
         if(this.currTipMc && this.currTipMc.parent && this.currTipMc.parent.contains(this.currTipMc))
         {
            this.currTipMc.parent.removeChild(this.currTipMc);
         }
         this.currTipMc = null;
      }
      
      public function TurnNoSkill(param1:Boolean) : void
      {
         var _loc2_:Keytriggerhalo_1Entity = null;
         if(this.currTurnGameObject && this.currKeyGameObject)
         {
            _loc2_ = this.currKeyGameObject.getComponent(Keytriggerhalo_1Entity) as Keytriggerhalo_1Entity;
            if(_loc2_)
            {
               _loc2_.TurnNoSkill(param1);
            }
         }
      }
      
      public function OnReleaseSkill() : void
      {
         if(this.currInCorrectNum >= this.inCorrectNumToDead)
         {
            if(this.uservo)
            {
               this.uservo.updateHP(-this.uservo.allhpMax,false,"");
            }
            this.currInCorrectNum = 0;
         }
      }
      
      public function addTip(param1:String, param2:Boolean = false) : void
      {
         var _loc8_:String = null;
         var _loc7_:String = null;
         var _loc5_:String = null;
         var _loc6_:AssetItem = null;
         var _loc3_:Class = null;
         var _loc4_:MovieClipAni = null;
         removeTip();
         if(!this.uservo || this.uservo.isMe == false)
         {
            return;
         }
         var _loc9_:ObjectVO = this.gameObject.objectVo;
         if(_loc9_.properties[param1])
         {
            _loc8_ = _loc9_.properties[param1].split(".")[0];
            _loc7_ = _loc9_.properties[param1].split(".")[1];
            if(_loc8_ == "map")
            {
               _loc5_ = GameFrame.battleModelManager.levelInfo.Config.mapURL;
               _loc5_ = AssetsURL.getMapURL(_loc5_) + ".swf";
               _loc6_ = AssetManager.getIns().getAsset(_loc5_);
               try
               {
                  _loc3_ = _loc6_.getClass(_loc7_) as Class;
                  _loc4_ = new MovieClipAni(_loc3_,param2);
                  _loc4_.display.x = 940 / 2;
                  GameFrame.stage.addChild(_loc4_.display);
                  this.addTipMc(_loc4_.display);
                  this.currTipMc = _loc4_.display;
               }
               catch(error:Error)
               {
                  SimpleTextLog.getIns().log2(error.message);
               }
            }
         }
      }
      
      override protected function onOver() : void
      {
         super.onOver();
         SimpleTextLog.getIns().log2("结束","正确=" + this.correctNum,"不正确=" + this.inCorrectNum);
         this.removeTip();
      }
   }
}

