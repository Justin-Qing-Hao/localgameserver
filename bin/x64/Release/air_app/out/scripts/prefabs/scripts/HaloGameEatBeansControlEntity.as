package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.MovieClipAni;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import org.puremvc.as3.interfaces.IMediator;
   
   public class HaloGameEatBeansControlEntity extends HaloGameControlBaseEntity
   {
      
      private var posArr:Array;
      
      private var items:Array;
      
      private var turnActions:Array;
      
      private var _firstTime:Number;
      
      public var buffs:Array;
      
      private var currPlayer:GameObject;
      
      private var currTipMc:MovieClip;
      
      private var currPlayTime:Number;
      
      private var currNextWaitTime:Number;
      
      private var dealBuffs:Array;
      
      private var showBuffs:Array;
      
      private var buffTimes:Array;
      
      private var playTime:Array;
      
      private var damages:Array;
      
      private var currRandTime:Number;
      
      private var hideItemNoScreen:Boolean;
      
      public function HaloGameEatBeansControlEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc4_:int = 0;
         var _loc3_:GameObject = null;
         var _loc2_:RigidBody = null;
         super.Awake();
         var _loc1_:int = int(this.gameObject.objectVo.properties.screen);
         this.posArr = [];
         this.items = [];
         var _loc5_:Array = this.gameObject.objectVo.properties["items"].split(";");
         this.hideItemNoScreen = false;
         if(this.gameObject.objectVo.properties.hasOwnProperty("hideItemNoScreen"))
         {
            this.hideItemNoScreen = this.gameObject.objectVo.properties.hideItemNoScreen;
            if(this.hideItemNoScreen)
            {
               this.hideItemNoScreen = GameFrame.battleModelManager.levelInfo.nowScreen != _loc1_;
            }
         }
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc3_ = GameObject.FindGameObjectByName(_loc5_[_loc4_]);
            if(_loc3_)
            {
               this.items.push(_loc3_);
               this.posArr.push(_loc3_.Position.clone());
               _loc3_.screenRangeConfigVo = BattleModelManager.getIns().levelInfo.Config.screenStart[_loc1_ - 1];
               _loc2_ = _loc3_.getComponent(RigidBody) as RigidBody;
               if(_loc2_)
               {
                  _loc2_.collisionGroup = 1048576;
                  _loc2_.sensorGroup = 1048576;
                  _loc2_.sensorMask = 2;
                  _loc2_.setSensor(true,1048576,2);
               }
               HaloEatBeans(_loc3_.getComponent(HaloEatBeans)).setControl(this);
               _loc3_.active = false;
               if(this.hideItemNoScreen)
               {
                  _loc3_.getComponent(Animator).Display.visible = false;
               }
            }
            _loc4_++;
         }
         this.buffs = this.gameObject.objectVo.properties["buffs"].split(";");
         this.buffTimes = this.gameObject.objectVo.properties["buffTimes"].split(";");
         this.damages = this.gameObject.objectVo.properties["damages"].split(";");
         this.dealBuffs = this.gameObject.objectVo.properties["dealBuffs"].split(";");
         this.showBuffs = this.gameObject.objectVo.properties["showBuffs"].split(";");
         this.turnActions = this.gameObject.objectVo.properties.turnActions.split(";");
         this.playTime = this.gameObject.objectVo.properties.playTime.split(";");
         this._firstTime = 2;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc3_:GameObject = null;
         var _loc2_:HaloEatBeans = null;
         super.doInAdvance(param1);
         if(!this.uservo || this.uservo.isDie)
         {
            return;
         }
         if(this._firstTime > 0)
         {
            _firstTime -= param1;
            if(_firstTime <= 0)
            {
               this.firstStart();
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
               this.removeTip();
               _loc4_ = 0;
               while(_loc4_ < this.items.length)
               {
                  _loc3_ = this.items[_loc4_];
                  if(_loc3_)
                  {
                     _loc2_ = _loc3_.getComponent(HaloEatBeans) as HaloEatBeans;
                     if(_loc2_ && _loc2_.isEnter == false)
                     {
                        _loc2_.Turn_dead();
                     }
                  }
                  _loc4_++;
               }
               this.currNextWaitTime = this.gameObject.objectVo.properties.nextWaitTime;
               this.playTime.shift();
               this.deal();
            }
         }
         if(this.currNextWaitTime > 0)
         {
            this.currNextWaitTime -= param1;
            if(this.currNextWaitTime <= 0)
            {
               if(this.playTime.length > 0)
               {
                  this.firstStart();
               }
               else
               {
                  this.overTime = this.overWaitTime;
                  this.isWin = true;
                  this.overTrigger();
                  this.addWaitMc();
                  this.isOver = true;
               }
            }
         }
      }
      
      private function deal() : void
      {
         var _loc3_:BuffVO = null;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:BuffVO = null;
         var _loc8_:int = 0;
         var _loc1_:int = 0;
         var _loc6_:int = 0;
         _loc1_ = 0;
         var _loc5_:CharEntity = this.currPlayer.getComponent(CharEntity) as CharEntity;
         var _loc4_:Array = this.buffs;
         _loc9_ = 0;
         while(_loc9_ < _loc4_.length)
         {
            _loc2_ = int(_loc4_[_loc9_]);
            _loc7_ = BuffManager.getIns().getEntityBuffByBuffConfigId(_loc5_,_loc2_);
            if(_loc9_ == 0 && _loc7_)
            {
               BuffManager.getIns().createBuffs(this.dealBuffs[_loc9_],_loc5_,_loc5_);
               _loc3_ = BuffManager.getIns().getEntityBuffByBuffConfigId(_loc5_,this.dealBuffs[_loc9_]);
               _loc8_ = 1;
               if(_loc7_.childrens)
               {
                  _loc8_ += _loc7_.childrens.length;
               }
               if(_loc3_)
               {
                  _loc3_.totalTime = _loc8_ * Number(this.buffTimes[0]);
               }
               BuffManager.getIns().createBuffs(this.showBuffs[0],_loc5_,_loc5_);
               _loc1_ = _loc5_.userVo.allhpMax * Number(this.damages[0]) * _loc8_;
               GameFrame.juggler.delayCall(dealHp,0.2,_loc1_,_loc5_);
            }
            else if(_loc9_ == 1 && _loc7_)
            {
               BuffManager.getIns().createBuffs(this.dealBuffs[_loc9_],_loc5_,_loc5_);
               _loc3_ = BuffManager.getIns().getEntityBuffByBuffConfigId(_loc5_,this.dealBuffs[_loc9_]);
               _loc6_ = 1;
               if(_loc7_.childrens)
               {
                  _loc6_ += _loc7_.childrens.length;
               }
               _loc3_.totalTime = _loc6_ * Number(this.buffTimes[1]);
               BuffManager.getIns().createBuffs(this.showBuffs[1],_loc5_,_loc5_);
               _loc1_ = _loc5_.userVo.allhpMax * Number(this.damages[1]) * _loc6_;
               GameFrame.juggler.delayCall(dealHp,0.2,_loc1_,_loc5_);
            }
            _loc9_++;
         }
         BuffManager.getIns().removeEntityBuffByBuffId(_loc5_,_loc4_);
      }
      
      private function dealHp(param1:int, param2:CharEntity) : void
      {
         param2.userVo.updateHP(-param1,false,"onDamage");
         CommandModelManager.showAddHpNumber(param2,-param1,param2.userVo.configVo.bleedOffset);
      }
      
      private function firstStart() : void
      {
         var _loc3_:CharEntity = null;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:GameObject = null;
         var _loc2_:HaloEatBeans = null;
         var _loc6_:Number = GameFrame.battleModelManager.getRandom("halogameeatbeans");
         if(this.uservo && !this.currPlayer)
         {
            this.currPlayer = GameFrame.battleModelManager.getEntityByUserVo(this.uservo);
         }
         if(this.currPlayer)
         {
            _loc3_ = this.currPlayer.getComponent(CharEntity) as CharEntity;
            if(!_loc3_)
            {
               return;
            }
            _loc1_ = int(this.buffs[int(_loc6_ * this.buffs.length)]);
            _loc4_ = 4;
            while(_loc4_ > 0)
            {
               BuffManager.getIns().createBuffs(_loc1_,_loc3_,_loc3_);
               _loc4_--;
            }
         }
         this.randPos();
         _loc7_ = 0;
         while(_loc7_ < this.items.length)
         {
            _loc5_ = this.items[_loc7_];
            if(_loc5_)
            {
               _loc5_.active = true;
               _loc2_ = _loc5_.getComponent(HaloEatBeans) as HaloEatBeans;
               _loc2_.Appear(this.turnActions);
               _loc5_.advanceTime(0.03);
               _loc5_.advanceTime(0.03);
            }
            _loc7_++;
         }
         this.currPlayTime = this.playTime[0];
         this.addTip("tip_start",true);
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
            _loc3_++;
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
                  this.getUILayer().addChild(_loc4_.display);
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
      
      private function removeTip() : void
      {
         if(this.currTipMc && this.currTipMc.parent && this.currTipMc.parent.contains(this.currTipMc))
         {
            this.currTipMc.parent.removeChild(this.currTipMc);
         }
         this.currTipMc = null;
      }
      
      override protected function onOver() : void
      {
         super.onOver();
         this.removeTip();
      }
      
      public function getUILayer() : Object
      {
         var _loc1_:IMediator = ApplicationFacade.getInstance().retrieveMediator("uilayer");
         if(_loc1_)
         {
            return _loc1_.getViewComponent();
         }
         return GameFrame.stage;
      }
   }
}

