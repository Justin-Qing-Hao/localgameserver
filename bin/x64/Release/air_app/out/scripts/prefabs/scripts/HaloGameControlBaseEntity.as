package prefabs.scripts
{
   import com.greensock.TweenLite;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.utils.SimpleTextLog;
   import controllers.battle.qc.QCOnServerFrame;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import flash.utils.setTimeout;
   import localfix.LocalDailyFourUI;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.GateWayParam;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.IMediator;
   import prefabs.scripts.roles.Wk;
   import viewers.container.BattleMapBase;
   
   public class HaloGameControlBaseEntity extends ComponentBase
   {
      
      protected var isTimeOver:Boolean;
      
      protected var uservo:UserVOBase;
      
      private var _hasDead:Boolean;
      
      private var transferPrefab:GameObject;
      
      private var ist:Boolean;
      
      private var isKillBoss:Boolean;
      
      private var isLive:Boolean;
      
      private var screen:int;
      
      private var _bossChar:CharEntity;
      
      private var isTransfer:Boolean;
      
      private var openDoor:Boolean;
      
      protected var overTime:Number;
      
      protected var isOver:Boolean;
      
      protected var overWaitTime:int;
      
      private var waitMc:MovieClip;
      
      protected var isWin:Boolean;
      
      private var close:Boolean;
      
      private var closed:Boolean;
      
      private var _tipmcs:Array = [];
      
      public function HaloGameControlBaseEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc2_:int = 0;
         super.Awake();
         screen = this.gameObject.objectVo.properties.screen;
         this.transferPrefab = GameObject.FindGameObjectByName(this.gameObject.objectVo.properties.transferPrefabName);
         this.isKillBoss = this.gameObject.objectVo.properties.isKillBoss;
         this.isLive = this.gameObject.objectVo.properties.isLive;
         this.overWaitTime = this.gameObject.objectVo.properties.overWaitTime || 5;
         if(isNaN(this.overWaitTime))
         {
            this.overWaitTime = 5;
         }
         var _loc1_:Vector.<UserVOBase> = GameFrame.battleModelManager.levelInfo.users;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(!_loc1_[_loc2_] && this.screen == _loc2_ + 1)
            {
               this.close = true;
               this.overTrigger();
            }
            _loc2_++;
         }
         SimpleTextLog.getIns().log("this.close1=",this.close,this.gameObject.objectVo.name);
         this.showScore(false);
         if(LocalDailyFourUI.inactiveSeat(this.screen))
         {
            this.close = true;
            this.overTrigger();
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc10_:ScreenRangeConfigVO = null;
         var _loc8_:Rectangle = null;
         var _loc12_:Vector.<UserVOBase> = undefined;
         var _loc5_:int = 0;
         var _loc7_:GameObject = null;
         _loc10_ = null;
         _loc8_ = null;
         var _loc13_:Vector.<GameObject> = undefined;
         var _loc6_:int = 0;
         _loc10_ = null;
         _loc8_ = null;
         _loc13_ = undefined;
         _loc6_ = 0;
         var _loc3_:CharEntity = null;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Number = NaN;
         var _loc11_:int = 0;
         super.doInAdvance(param1);
         if(!this.uservo)
         {
            _loc10_ = BattleModelManager.getIns().levelInfo.getScreenRangeConfigVOByScreenId(screen);
            _loc8_ = new Rectangle(_loc10_.x,_loc10_.y,_loc10_.width,_loc10_.height);
            _loc12_ = GameFrame.battleModelManager.levelInfo.users;
            _loc5_ = 0;
            while(_loc5_ < _loc12_.length)
            {
               _loc7_ = GameFrame.battleModelManager.getEntityByUserVo(_loc12_[_loc5_]);
               if(_loc7_ && _loc8_.contains(_loc7_.Position.x,_loc7_.Position.y))
               {
                  this.uservo = _loc12_[_loc5_];
               }
               _loc5_++;
            }
            this.showScore(false);
         }
         if(this.close && !closed)
         {
            this.overTrigger();
         }
         if((this.isKillBoss || this.isLive) && !_bossChar)
         {
            _loc10_ = BattleModelManager.getIns().levelInfo.getScreenRangeConfigVOByScreenId(screen);
            _loc8_ = new Rectangle(_loc10_.x,_loc10_.y,_loc10_.width,_loc10_.height);
            _loc13_ = GameFrame.battleModelManager.getCamp2();
            _loc6_ = 0;
            while(_loc6_ < _loc13_.length)
            {
               if(_loc13_[_loc6_] && _loc8_.contains(_loc13_[_loc6_].Position.x,_loc13_[_loc6_].Position.y))
               {
                  _bossChar = _loc13_[_loc6_].getComponent(CharEntity) as CharEntity;
                  SimpleTextLog.getIns().log2("_bossChar=" + _bossChar);
                  break;
               }
               _loc6_++;
            }
         }
         if(this.isKillBoss && !isOver)
         {
            if(this._bossChar && this._bossChar.isDie && !isTimeOver)
            {
               overTime = overWaitTime;
               isOver = true;
               this.isWin = true;
               this.overTrigger();
               SimpleTextLog.getIns().log("ToverTrigger_bossDead");
               this.addWaitMc();
            }
         }
         if(this.uservo && !isOver)
         {
            if(this.uservo.isDie && this._hasDead == false)
            {
               this._hasDead = true;
            }
            if(this._hasDead && this.uservo.isDie == false)
            {
               this._hasDead = false;
            }
            if(this.uservo.isDie)
            {
               this.isOver = true;
               this.isWin = false;
               overTime = this.overWaitTime;
               this.overTrigger();
               SimpleTextLog.getIns().log("ToverTrigger_playerDead");
               this.addWaitMc();
            }
         }
         if(!this.isTimeOver && GameFrame.battleModelManager.levelInfo.time <= 0 && isOver == false)
         {
            this.isTimeOver = true;
            isOver = true;
            this.overTime = this.overWaitTime;
            if(this.isLive)
            {
               if(this.uservo && this.uservo.isDie == false)
               {
                  this.isWin = true;
               }
            }
            this.overTrigger();
            SimpleTextLog.getIns().log("ToverTrigger_timeOver");
            this.addWaitMc();
         }
         if(this.overTime > 0 && isOver)
         {
            if(_bossChar)
            {
               _bossChar.userVo.SetHp(0);
               _bossChar = null;
            }
            _loc10_ = BattleModelManager.getIns().levelInfo.getScreenRangeConfigVOByScreenId(screen);
            _loc8_ = new Rectangle(_loc10_.x,_loc10_.y,_loc10_.width,_loc10_.height);
            _loc13_ = GameFrame.battleModelManager.getCamp2();
            _loc6_ = 0;
            while(_loc6_ < _loc13_.length)
            {
               if(_loc13_[_loc6_] && _loc8_.contains(_loc13_[_loc6_].Position.x,_loc13_[_loc6_].Position.y))
               {
                  _loc3_ = _loc13_[_loc6_].getComponent(CharEntity) as CharEntity;
                  if(_loc3_ && _loc3_.userVo && !_loc3_.isDie)
                  {
                     _loc3_.userVo.SetHp(0);
                  }
               }
               _loc6_++;
            }
            this.overTime -= param1;
            if(this.overTime < 0)
            {
               this.overTime = 0;
            }
            if(this.waitMc)
            {
               this.waitMc.txt_countdown.text = "（" + int(this.overTime) + "）";
            }
            this.onOver();
            if(this.uservo && !this.uservo.haloResult)
            {
               if(this.uservo.haloState == 1)
               {
                  if(this.isWin)
                  {
                     this.uservo.haloState = 3;
                  }
                  else
                  {
                     this.uservo.haloState = 4;
                  }
               }
               this.uservo.haloResult = {
                  "win":isWin,
                  "uid":this.uservo.userId,
                  "hp":this.uservo.hp,
                  "hpMax":this.uservo.hpMax,
                  "frame":QCOnServerFrame.cliCurrFrame,
                  "remainTime":Math.ceil(GameFrame.battleModelManager.levelInfo.time),
                  "time":GameFrame.battleModelManager.levelInfo.Config.countdown,
                  "remainHpPercent":Math.ceil(this.uservo.hp / this.uservo.allhpMax * 1000)
               };
               if(this.uservo.isDie)
               {
                  this.uservo.haloResult.hp = 0;
                  this.uservo.haloResult.remainTime = 0;
                  this.uservo.haloResult.remainHpPercent = 0;
               }
               if(this.gameObject.objectVo.properties.hasOwnProperty("calScore"))
               {
                  _loc9_ = int(this.gameObject.objectVo.properties.calScore);
                  _loc4_ = 0;
                  if(this.isWin)
                  {
                     _loc4_ = 1;
                  }
                  _loc2_ = this.uservo.haloResult.remainHpPercent / 1000;
                  _loc11_ = int(this.uservo.haloResult.remainTime);
                  if(_loc9_ == 1)
                  {
                     this.uservo.haloResult.score = Math.min(Math.floor((0.2 + _loc11_ / (_loc11_ + 80) * 4) * 1000) * _loc4_,1000);
                  }
                  else if(_loc9_ == 2)
                  {
                     this.uservo.haloResult.score = Math.min(Math.floor(_loc2_ * 800 + 200) * _loc4_,1000);
                  }
                  else if(_loc9_ == 3)
                  {
                     this.uservo.haloResult.score = Math.min(Math.floor(_loc2_ * 600 + 400) * _loc4_,1000);
                  }
                  SimpleTextLog.getIns().log("this.uservo.haloResult.score=" + this.uservo.haloResult.score);
               }
            }
            if(this.overTime <= 0)
            {
               if(this.uservo && this.uservo.isDie)
               {
                  this.uservo.Init();
                  BattleMapBase.Ins.Reveie(this.uservo as UserVO);
               }
               this.showScore(true);
               this.transfer(true);
               this.gameObject.FlagDelete();
               if(this.waitMc && this.waitMc.parent && this.waitMc.parent.contains(this.waitMc))
               {
                  this.waitMc.parent.removeChild(this.waitMc);
                  this.waitMc = null;
               }
            }
         }
      }
      
      protected function onOver() : void
      {
      }
      
      protected function addWaitMc() : void
      {
         var _loc1_:Class = null;
         var _loc2_:IMediator = null;
         if(this.uservo && this.uservo.userId == UserModelManager.getIns().getCurretPlayerInfo().uid)
         {
            _loc1_ = AssetManager.getIns().getClass("mission","halo_wait_transfer");
            this.waitMc = new _loc1_();
            _loc2_ = ApplicationFacade.getInstance().retrieveMediator("UIBattleTopLayer");
            _loc2_.getViewComponent().addChild(this.waitMc);
            this.waitMc.x = 452;
            this.waitMc.y = 256;
            this.waitMc.mc_f.visible = this.isWin == false;
            this.waitMc.mc_s.visible = this.isWin;
            this.waitMc.alpha = 0;
            setTimeout(fadeOut,300);
         }
      }
      
      private function fadeOut() : void
      {
         TweenLite.to(this.waitMc,0.6666666666666666,{"alpha":1});
      }
      
      protected function overTrigger() : void
      {
         var _loc10_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:String = null;
         var _loc8_:Array = null;
         var _loc1_:String = null;
         var _loc2_:* = undefined;
         var _loc6_:String = null;
         var _loc9_:GameObject = null;
         var _loc7_:PlayMovie = null;
         var _loc5_:Array = this.gameObject.objectVo.properties.overPlayNames.split(";");
         _loc10_ = 0;
         while(_loc10_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc10_].split("-");
            _loc3_ = _loc4_[0];
            _loc8_ = _loc4_[1].split(",");
            _loc1_ = _loc8_[0];
            _loc2_ = _loc8_[1];
            _loc6_ = _loc2_;
            if(this.isWin)
            {
               _loc6_ = _loc1_;
            }
            _loc9_ = GameObject.FindGameObjectByName(_loc3_);
            if(_loc9_)
            {
               if(this.close)
               {
                  _loc9_.FlagDelete();
                  return;
               }
               _loc7_ = _loc9_.getComponent(PlayMovie) as PlayMovie;
               if(_loc7_)
               {
                  SimpleTextLog.getIns().log("pm.play=",_loc6_);
                  _loc7_.Play(_loc6_);
               }
            }
            _loc10_++;
         }
      }
      
      protected function showScore(param1:Boolean) : void
      {
         var _loc7_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:String = null;
         var _loc6_:GameObject = null;
         var _loc5_:PlayMovie = null;
         var _loc4_:Array = this.gameObject.objectVo.properties.overPlayNames.split(";");
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc7_].split("-");
            _loc2_ = _loc3_[0];
            _loc6_ = GameObject.FindGameObjectByName(_loc2_);
            if(_loc6_)
            {
               _loc5_ = _loc6_.getComponent(PlayMovie) as PlayMovie;
               if(_loc5_ && _loc5_.mc && _loc5_.mc.txt_score)
               {
                  _loc5_.mc.txt_score.visible = param1;
                  _loc5_.mc.mc_img.visible = param1;
                  if(this.uservo && param1)
                  {
                     _loc5_.mc.txt_score.text = "分数：" + this.uservo.haloResult.score;
                  }
               }
            }
            _loc7_++;
         }
      }
      
      protected function transfer(param1:Boolean) : void
      {
         var _loc2_:GameObject = null;
         var _loc3_:TransferCircleFadeToScreenEntity = null;
         var _loc4_:Wk = null;
         if(this.isTransfer)
         {
            return;
         }
         this.isTransfer = true;
         if(_bossChar)
         {
            _bossChar.userVo.SetHp(0);
         }
         if(this.transferPrefab)
         {
            _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(this.uservo);
            this.transferPrefab.TriggerIn(_loc2_);
            if(param1)
            {
               _loc3_ = this.transferPrefab.getComponent(TransferCircleFadeToScreenEntity) as TransferCircleFadeToScreenEntity;
               _loc3_.Transfer(_loc2_,this.uservo && this.uservo.isMe,this.onback);
            }
            if(this.uservo)
            {
               GameFrame.battleModelManager.levelInfo.clientResult[this.uservo.userId] = this.isWin;
               if(_loc2_)
               {
                  _loc2_.visible = true;
                  _loc2_.noSkin = false;
                  _loc4_ = _loc2_.getComponent(Wk) as Wk;
                  if(_loc4_)
                  {
                     _loc4_.ToRemoveSkill5();
                  }
               }
               SimpleTextLog.getIns().log("this.uservo.haloResult=" + JSON.stringify(this.uservo.haloResult));
            }
         }
      }
      
      private function onback() : void
      {
         var _loc8_:int = 0;
         var _loc1_:GameObject = null;
         var _loc7_:int = 0;
         var _loc4_:GateWayParam = null;
         GameFrame.battleModelManager.levelInfo.transTotal++;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         for(var _loc2_:String in GameFrame.battleModelManager.levelInfo.clientResult)
         {
            if(GameFrame.battleModelManager.levelInfo.clientResult[_loc2_])
            {
               _loc5_++;
            }
         }
         var _loc6_:Vector.<UserVOBase> = GameFrame.battleModelManager.levelInfo.users;
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            if(_loc6_[_loc8_])
            {
               _loc1_ = GameFrame.battleModelManager.getEntityByUserVo(_loc6_[_loc8_]);
               if(_loc1_)
               {
                  _loc3_++;
               }
            }
            _loc8_++;
         }
         SimpleTextLog.getIns().log("this._transTotal=" + GameFrame.battleModelManager.levelInfo.transTotal,"t=" + _loc3_,"winNum=" + _loc5_);
         if(GameFrame.battleModelManager.levelInfo.transTotal >= _loc3_)
         {
            _loc7_ = 1;
            _loc4_ = new GateWayParam(_loc7_,0,null,true);
            _loc4_.otherData = {"win":_loc5_ > 0};
            ApplicationFacade.getInstance().sendNotification("CMDenterGateway",_loc4_);
         }
      }
      
      protected function addTipMc(param1:MovieClip) : void
      {
         this._tipmcs.push(param1);
      }
      
      override public function OnDestroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:* = undefined;
         _loc2_ = 0;
         while(_loc2_ < this._tipmcs.length)
         {
            _loc1_ = this._tipmcs[_loc2_];
            if(_loc1_ && _loc1_.parent && _loc1_.parent.contains(_loc1_))
            {
               _loc1_.parent.removeChild(_loc1_);
            }
            _loc2_++;
         }
         super.OnDestroy();
      }
   }
}

