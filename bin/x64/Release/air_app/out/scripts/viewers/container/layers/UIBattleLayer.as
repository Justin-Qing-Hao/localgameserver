package viewers.container.layers
{
   import com.wdcgame.engine.animation.ColorShake;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.IDelete;
   import com.wdcgame.events.MyEvent;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.net.vo.AssetVO;
   import com.wdcgame.utils.TimeUtil;
   import com.wdcgame.wui.components.Button;
   import controllers.battle.union.HandUnionBossInfoCmd;
   import controllers.battle.union.HandWorldBossInfoCmd;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.getTimer;
   import localfix.LocalDailyFourUI;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import models.vo.module.VIPVo;
   import modules.ModulesBase;
   import modules.utils.CreateComponent;
   import viewers.component.BottomIconTip;
   import viewers.component.PetTowerSpeed;
   import viewers.component.PetTowerSpeedButton;
   import viewers.container.uis.OtherPlayerInfoViewer;
   import viewers.container.uis.PetInfoViewer;
   import viewers.container.uis.PetInfoViewerMediator;
   import viewers.container.uis.PetPKInfoViewer;
   import viewers.container.uis.PetPKInfoViewerMediator;
   import viewers.container.uis.RoleInfoViewer;
   import viewers.container.uis.RoleInfoViewerMediator;
   import viewers.container.uis.RoleSkillView;
   import viewers.container.uis.RoleSkillViewerMediator;
   import viewers.container.uis.TeamRoleViewer;
   import viewers.container.uis.TeamRoleViewerMediator;
   
   public class UIBattleLayer extends ModulesBase implements IDelete
   {
      
      private var _timeMc:MovieClip;
      
      private var _toolBottomMc:MovieClip;
      
      private var _bottomBtns:Vector.<Button> = new Vector.<Button>();
      
      private var _lastTime:Number;
      
      private var _skillEffect:MovieClip;
      
      private var _heartEffect:MovieClip;
      
      private var _bagEffect:MovieClip;
      
      private var _guide:MovieClip;
      
      private var _currentTime:Number = 0;
      
      private var _speeduptxt:MovieClip;
      
      public var layer0:Sprite;
      
      public function UIBattleLayer(param1:Vector.<AssetVO>, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0)
      {
         super(param1,param2,param3,param4);
      }
      
      override protected function drawUI() : void
      {
         var _loc10_:Class = null;
         var _loc3_:Array = null;
         var _loc11_:String = null;
         var _loc7_:MovieClip = null;
         var _loc15_:int = 0;
         _loc15_ = 0;
         var _loc14_:int = 0;
         _loc14_ = 0;
         var _loc12_:Number = NaN;
         var _loc1_:Button = null;
         var _loc16_:Class = null;
         _loc16_ = null;
         _loc16_ = null;
         super.drawUI();
         this.layer0 = new Sprite();
         this.addChild(this.layer0);
         var _loc6_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         if(_loc6_.isPetPk || _loc6_.isPetLeiTai)
         {
            createPetpkInfo();
            createPetTowerSpeedUp("petLeiTaiSpeed");
         }
         else if(_loc6_.isPetTower)
         {
            createPetTowerInfo();
            createPetTowerSpeedUp("petTowerSpeed");
         }
         else if(_loc6_.Config.isChapter())
         {
            createChapterRoleInfo();
         }
         else if(_loc6_.isPetBrawl)
         {
            createPetbrawlInfo();
            if(GameData.uid == 100)
            {
               createPetTowerSpeedUp("petLeiTaiSpeed");
            }
            else if(_loc6_.isPetBrawlSee)
            {
               createPetTowerSpeedUp("petLeiTaiSpeed");
            }
         }
         else
         {
            createRoleInfo();
         }
         if(_loc6_.isPvPVideo)
         {
            this.createPvpVideoSpeedUp();
         }
         else if(_loc6_.isVideo)
         {
            this.createPvpVideoSpeedUp();
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isQc() || GameFrame.battleModelManager.levelInfo.Config.isXzQc() || GameFrame.battleModelManager.levelInfo.Config.isPk() || GameFrame.battleModelManager.levelInfo.Config.isPvP() || GameFrame.battleModelManager.levelInfo.Config.isPvP2() || GameFrame.battleModelManager.levelInfo.Config.isQc2() || GameFrame.battleModelManager.levelInfo.Config.isTongTian())
         {
            _loc10_ = AssetManager.getIns().getClass("qc","asset_countdown");
            _timeMc = new _loc10_();
         }
         else if(_loc6_.isPetPk || _loc6_.isPetLeiTai || _loc6_.isPetBrawl)
         {
            _loc10_ = AssetManager.getIns().getClass("petpk","asset_countdown");
            _timeMc = new _loc10_();
            if(_loc6_.isPetBrawl)
            {
               _timeMc.txt_time.text = _loc6_.totalTime;
            }
         }
         else if(_loc6_.isPetTower)
         {
            _loc10_ = AssetManager.getIns().getClass("petpk","asset_countdown");
            _timeMc = new _loc10_();
         }
         else if(_loc6_.Config.countdownMode == 3)
         {
            _loc10_ = AssetManager.getIns().getClass("qc","asset_countdown");
            _timeMc = new _loc10_();
         }
         else if(_loc6_.Config.countdownMode > 0)
         {
            _timeMc = getMc("battletimeTower");
         }
         else
         {
            _timeMc = getMc("battletime");
         }
         _timeMc.cacheAsBitmap = true;
         _timeMc.mouseChildren = _timeMc.mouseEnabled = false;
         addChild(_timeMc);
         _timeMc.x = 940 / 2;
         _timeMc.y = _timeMc.height / 2;
         if(GameFrame.battleModelManager.levelInfo.Config.isUnionBossWait())
         {
            _timeMc.txt_time.text = TimeUtil.FormSecondToTime(HandUnionBossInfoCmd.getCountDownOpenTime());
         }
         else if(_loc6_.isCoutDown)
         {
            _timeMc.txt_time.text = TimeUtil.FormSecondToTime(_loc6_.time);
         }
         _toolBottomMc = getMc("toolBottom");
         addChild(_toolBottomMc);
         _toolBottomMc.y = 512;
         _loc3_ = ["btn_bb","btn_zz","btn_xf","btn_fb","btn_lc","btn_sz","btn_exit"];
         for each(_loc11_ in _loc3_)
         {
            _loc7_ = this._toolBottomMc.getChildByName(_loc11_) as MovieClip;
            _loc7_.visible = false;
         }
         var _loc13_:Boolean = UserModelManager.getIns().getXFFull();
         if(_loc13_)
         {
            _loc3_ = ["btn_bb","btn_zz","btn_fb","btn_lc","btn_sz","btn_exit"];
         }
         if(GameFrame.battleModelManager.levelInfo.Config.fixedAttribute)
         {
            if(GameFrame.battleModelManager.levelInfo.Config.isNewPlayer)
            {
               _loc3_ = [];
            }
         }
         else if(GameFrame.battleModelManager.levelInfo.Config.isChapter() || GameFrame.battleModelManager.levelInfo.Config.isHetiBattle())
         {
            _loc3_ = ["btn_sz"];
         }
         if(_loc6_.isPvPVideo == false)
         {
            _loc15_ = _loc3_.indexOf("btn_exit");
            if(_loc15_ > -1)
            {
               _loc3_.splice(_loc15_,1);
            }
         }
         if(_loc6_.isWorldBoss)
         {
            _loc15_ = _loc3_.indexOf("btn_exit");
            if(_loc15_ == -1)
            {
               _loc3_.push("btn_exit");
            }
         }
         if(_loc6_.isPetLeiTai || _loc6_.isLh || _loc6_.isPetBrawlSee)
         {
            _loc3_ = [];
            _loc14_ = _loc3_.indexOf("btn_exit");
            if(_loc14_ == -1)
            {
               _loc3_.push("btn_exit");
            }
         }
         if(_loc6_.isPetBrawl && !_loc6_.isPetBrawlSee)
         {
            _loc3_ = [];
            if(GameData.uid == 100)
            {
               _loc3_.push("btn_exit");
            }
         }
         if(_loc6_.isUnionWar && _loc6_.isVideo)
         {
            _loc3_ = [];
            _loc14_ = _loc3_.indexOf("btn_exit");
            if(_loc14_ == -1)
            {
               _loc3_.push("btn_exit");
            }
         }
         var _loc5_:int = int(_loc3_.length);
         if(_loc3_.indexOf("btn_exit") > -1)
         {
            _loc5_--;
         }
         var _loc4_:int = 63;
         var _loc2_:int = 55;
         var _loc9_:int = _loc4_ * (_loc5_ - 1) + _loc2_;
         var _loc8_:int = 940 / 2 - _loc9_ / 2;
         for each(_loc11_ in _loc3_)
         {
            _loc7_ = this._toolBottomMc.getChildByName(_loc11_) as MovieClip;
            _loc7_.visible = true;
            _loc7_.x = _loc8_;
            _loc12_ = _loc7_.y;
            _loc1_ = new Button(onClick,_toolBottomMc,_loc7_.x,_loc7_.y,"");
            _loc7_.x = 0;
            _loc7_.y = 0;
            _loc1_.name = _loc11_;
            _loc1_.SetSkinMc(_loc7_);
            _bottomBtns.push(_loc1_);
            _loc1_.addEventListener("overa",onBottomOver);
            _loc1_.data = {"tip":getTip(_loc11_)};
            _loc8_ += _loc4_;
            if(GameFrame.battleModelManager.levelInfo.isMultiplayer || GameFrame.battleModelManager.levelInfo.Config.isPk() || _loc6_.isPetPk || _loc6_.isPetTower || _loc6_.isUnionBoss || _loc6_.isWorldBoss || _loc6_.isXingDou || ModelManager.getCanOpenBag() == false)
            {
               _loc1_.filters = [Filter.grayFilter];
               _loc1_.SetEnabled(false);
               if(_loc6_.Config.isRoleTower() && _loc1_.name == "btn_sz")
               {
                  _loc1_.filters = null;
                  _loc1_.SetEnabled(true);
               }
               else if(_loc6_.isUnionBoss && _loc1_.name == "btn_sz")
               {
                  _loc1_.filters = null;
                  _loc1_.SetEnabled(true);
               }
            }
            if(GameFrame.battleModelManager.levelInfo.Config.fixedAttribute || GameFrame.battleModelManager.levelInfo.Config.fixedUserAttribute)
            {
               if(_loc11_ != "btn_sz")
               {
                  _loc1_.filters = [Filter.grayFilter];
                  _loc1_.SetEnabled(false);
               }
            }
            if(_loc11_ == "btn_exit")
            {
               _loc1_.SetEnabled(true);
               _loc1_.filters = null;
            }
            if(_loc11_ == "btn_zz" && _loc1_.enabled)
            {
               _loc16_ = AssetManager.getIns().getClass("toolScene","effect");
               if(_loc16_)
               {
                  _skillEffect = new _loc16_();
                  _toolBottomMc.addChild(_skillEffect);
                  _skillEffect.mouseEnabled = _skillEffect.mouseChildren = false;
                  _skillEffect.visible = false;
                  _skillEffect.x = _loc1_.x;
                  _skillEffect.y = _loc1_.y;
               }
            }
            else if(_loc11_ == "btn_xf" && _loc1_.enabled)
            {
               _loc16_ = AssetManager.getIns().getClass("toolScene","effect");
               if(_loc16_)
               {
                  _heartEffect = new _loc16_();
                  _toolBottomMc.addChild(_heartEffect);
                  _heartEffect.mouseEnabled = _heartEffect.mouseChildren = false;
                  _heartEffect.visible = false;
                  _heartEffect.x = _loc1_.x;
                  _heartEffect.y = _loc1_.y;
               }
            }
            else if(_loc11_ == "btn_bb" && _loc1_.enabled)
            {
               _loc16_ = AssetManager.getIns().getClass("toolScene","effect");
               if(_loc16_)
               {
                  _bagEffect = new _loc16_();
                  _toolBottomMc.addChild(_bagEffect);
                  _bagEffect.mouseEnabled = _bagEffect.mouseChildren = false;
                  _bagEffect.visible = false;
                  _bagEffect.x = _loc1_.x;
                  _bagEffect.y = _loc1_.y;
               }
            }
         }
      }
      
      private function createChapterRoleInfo() : void
      {
         var _loc8_:OtherPlayerInfoViewer = null;
         var _loc2_:RoleSkillView = null;
         var _loc5_:* = null;
         var _loc7_:int = 0;
         var _loc11_:Number = NaN;
         var _loc3_:MovieClip = null;
         var _loc4_:UserVO = null;
         var _loc10_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:* = null;
         var _loc9_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         var _loc12_:int = 0;
         if(_loc9_.isMultiplayer == false)
         {
            _loc7_ = _loc9_.isP2 ? 2 : 1;
            _loc11_ = 0;
            _loc10_ = 247;
            _loc12_ = 0;
            while(_loc12_ < _loc7_)
            {
               _loc4_ = GameFrame.battleModelManager.levelInfo.users[_loc12_] as UserVO;
               if(_loc4_)
               {
                  _loc6_ = _loc12_ + 1;
                  _loc3_ = getMc("otherPlayerInfo" + _loc6_);
                  if(_loc6_ == 2)
                  {
                     _loc11_ = 940 - _loc10_;
                  }
                  _loc8_ = new OtherPlayerInfoViewer(this,_loc11_,0,_loc3_);
                  _loc8_.SetUserVo(GameFrame.battleModelManager.levelInfo.users[_loc12_] as UserVO);
                  _loc8_.createName();
                  _loc8_.createHead();
                  _loc8_.num = _loc6_;
                  ApplicationFacade.getInstance().registerMediator(new RoleInfoViewerMediator(RoleInfoViewerMediator.NAMES[_loc12_],_loc8_));
                  if(!(_loc9_.Config.isPk() && _loc12_ == 1 && GameData.isDebug == false))
                  {
                     if(!(_loc9_.Config.isTongTian() && _loc12_ == 1 && GameData.isDebug == false))
                     {
                        if(!this.getNoSkillInfo(_loc4_))
                        {
                           _loc3_ = getMc("roleSkill" + _loc6_);
                           if(_loc6_ == 2)
                           {
                              _loc11_ = 656;
                           }
                           _loc2_ = new RoleSkillView(this,_loc11_,520,_loc3_);
                           _loc2_.SetUserVo(GameFrame.battleModelManager.levelInfo.users[_loc12_] as UserVO);
                           ApplicationFacade.getInstance().registerMediator(new RoleSkillViewerMediator(RoleSkillViewerMediator.NAMES[_loc12_],_loc2_));
                        }
                     }
                  }
               }
               _loc12_++;
            }
         }
      }
      
      private function createPetpkInfo() : void
      {
         var _loc2_:UserVO = null;
         var _loc1_:MovieClip = null;
         var _loc4_:PetPKInfoViewer = null;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:Number = 12;
         var _loc5_:Number = 13;
         var _loc3_:Boolean = false;
         while(_loc8_ < GameFrame.battleModelManager.levelInfo.users.length)
         {
            _loc2_ = GameFrame.battleModelManager.levelInfo.users[_loc8_] as UserVO;
            if(_loc2_)
            {
               if(_loc2_.isMe)
               {
                  _loc1_ = getPetPkMc("petpkInfo1");
               }
               else
               {
                  if(!_loc3_)
                  {
                     _loc3_ = true;
                     _loc6_ = 498;
                     _loc5_ = 93;
                  }
                  _loc1_ = getPetPkMc("petpkInfo2");
               }
               _loc4_ = new PetPKInfoViewer(this,_loc6_,_loc5_,_loc1_);
               _loc4_.SetUserVo(_loc2_);
               ApplicationFacade.getInstance().registerMediator(new PetPKInfoViewerMediator(PetPKInfoViewerMediator.NAMES[_loc8_],_loc4_));
               _loc6_ += 66;
               if(_loc2_.isMe)
               {
                  _loc5_ += 40;
               }
               else
               {
                  _loc5_ -= 40;
               }
            }
            _loc8_++;
         }
      }
      
      private function createPetbrawlInfo() : void
      {
         var _loc2_:UserVO = null;
         var _loc1_:MovieClip = null;
         var _loc4_:PetPKInfoViewer = null;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:Number = 12;
         var _loc5_:Number = 13;
         var _loc3_:Boolean = false;
         while(_loc8_ < GameFrame.battleModelManager.levelInfo.users.length)
         {
            _loc2_ = GameFrame.battleModelManager.levelInfo.users[_loc8_] as UserVO;
            if(_loc2_)
            {
               if(_loc8_ == 0)
               {
                  _loc1_ = getPetPkMc("petpkInfo1");
                  _loc6_ = 12;
                  _loc5_ = 13;
               }
               else
               {
                  _loc1_ = getPetPkMc("petpkInfo2");
                  _loc6_ = 637;
                  _loc5_ = 13;
               }
               _loc4_ = new PetPKInfoViewer(this,_loc6_,_loc5_,_loc1_);
               _loc4_.SetUserVo(_loc2_);
               ApplicationFacade.getInstance().registerMediator(new PetPKInfoViewerMediator(PetPKInfoViewerMediator.NAMES[_loc8_],_loc4_));
            }
            _loc8_++;
         }
      }
      
      private function createPetTowerInfo() : void
      {
         var _loc2_:UserVO = null;
         var _loc1_:MovieClip = null;
         var _loc4_:PetPKInfoViewer = null;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:Number = 12;
         var _loc5_:Number = 13;
         var _loc3_:Boolean = false;
         while(_loc8_ < GameFrame.battleModelManager.levelInfo.users.length)
         {
            _loc2_ = GameFrame.battleModelManager.levelInfo.users[_loc8_] as UserVO;
            if(_loc2_ && _loc2_.isMe)
            {
               _loc1_ = getPetPkMc("petpkInfo1");
               _loc4_ = new PetPKInfoViewer(this,_loc6_,_loc5_,_loc1_);
               _loc4_.SetUserVo(_loc2_);
               ApplicationFacade.getInstance().registerMediator(new PetPKInfoViewerMediator(PetPKInfoViewerMediator.NAMES[_loc8_],_loc4_));
               _loc5_ += 40;
               if(_loc2_.isMe)
               {
                  _loc6_ += 66;
               }
            }
            _loc8_++;
         }
         _loc8_ = GameFrame.battleModelManager.levelInfo.users.length - 1;
         while(_loc8_ >= 0)
         {
            _loc2_ = GameFrame.battleModelManager.levelInfo.users[_loc8_] as UserVO;
            if(_loc2_ && _loc2_.isMe == false)
            {
               if(!_loc3_)
               {
                  _loc3_ = true;
                  _loc6_ = 630;
                  _loc5_ = 13;
               }
               _loc1_ = getPetPkMc("petpkInfo2");
               _loc4_ = new PetPKInfoViewer(this,_loc6_,_loc5_,_loc1_);
               _loc4_.SetUserVo(_loc2_);
               ApplicationFacade.getInstance().registerMediator(new PetPKInfoViewerMediator(PetPKInfoViewerMediator.NAMES[_loc8_],_loc4_));
               _loc5_ += 40;
               _loc6_ -= 66;
            }
            _loc8_--;
         }
      }
      
      private function createPvpVideoSpeedUp() : void
      {
         var _loc2_:MovieClip = null;
         var _loc1_:MovieClip = null;
         if(!_speeduptxt)
         {
            _speeduptxt = getPetPkMc("speeduptxt");
            _speeduptxt.mouseEnabled = _speeduptxt.mouseChildren = false;
            _speeduptxt.x = 470;
            _speeduptxt.y = 108;
            this.addChild(_speeduptxt);
            _speeduptxt.visible = false;
         }
         _loc2_ = getPetPkMc("btn_ptjs2_1");
         _loc1_ = getPetPkMc("btn_ptjs2_2");
         new PetTowerSpeedButton(this,4,190,_loc2_,_loc1_,1,true);
         _speeduptxt.txt.text = "2倍加速中...";
         this.addEventListener("speedup_open",onspeedup_open);
         this.addEventListener("speedup_close",speedup_close);
      }
      
      private function createPetTowerSpeedUp(param1:String) : void
      {
         var _loc11_:MovieClip = null;
         var _loc5_:MovieClip = null;
         var _loc6_:int = VipModelManager.getIns().vipLevel;
         if(isNaN(CommonConfig.petTowerSpeedVip))
         {
            CommonConfig.petTowerSpeedVip = 1;
         }
         if(isNaN(CommonConfig.petTowerSpeed))
         {
            CommonConfig.petTowerSpeed = 0.5;
         }
         if(!_speeduptxt)
         {
            _speeduptxt = getPetPkMc("speeduptxt");
            _speeduptxt.mouseEnabled = _speeduptxt.mouseChildren = false;
            _speeduptxt.x = 470;
            _speeduptxt.y = 148;
            this.addChild(_speeduptxt);
            _speeduptxt.visible = false;
         }
         var _loc4_:VIPVo = VipModelManager.getIns().getVIPVoById(_loc6_);
         var _loc3_:int = _loc4_.petChallengeRate;
         var _loc9_:int = 0;
         var _loc2_:Array = [];
         while(_loc9_ < _loc6_ + 1)
         {
            _loc4_ = VipModelManager.getIns().getVIPVoById(_loc9_);
            if(_loc2_.indexOf(_loc4_.petChallengeRate) == -1)
            {
               _loc2_.push(_loc4_.petChallengeRate);
            }
            _loc9_++;
         }
         var _loc8_:String = "btn_ptjs" + _loc3_ + "_1";
         var _loc7_:String = "btn_ptjs" + _loc3_ + "_2";
         _loc11_ = getPetPkMc(_loc8_);
         _loc5_ = getPetPkMc(_loc7_);
         var _loc10_:PetTowerSpeed = new PetTowerSpeed(this,4,190,_loc2_);
         _loc10_.InitSavedTowerData(param1);
         this.addEventListener("speedup_open",onspeedup_open);
         this.addEventListener("speedup_close",speedup_close);
      }
      
      protected function onspeedup_open(param1:MyEvent) : void
      {
         if(_speeduptxt)
         {
            if(param1.data)
            {
               _speeduptxt.txt.text = param1.data.speed + 1 + "倍加速中...";
            }
            _speeduptxt.visible = true;
         }
      }
      
      protected function speedup_close(param1:Event) : void
      {
         if(_speeduptxt)
         {
            _speeduptxt.visible = false;
         }
      }
      
      private function getTip(param1:String) : Object
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case "btn_bb":
               _loc2_ = "背包【C】";
               break;
            case "btn_zz":
               _loc2_ = "技能【V】";
               break;
            case "btn_fb":
               _loc2_ = "法宝【N】";
               break;
            case "btn_lc":
               _loc2_ = "灵宠【B】";
               break;
            case "btn_sz":
               _loc2_ = "设置【M】";
         }
         return _loc2_;
      }
      
      protected function onBottomOver(param1:MyEvent) : void
      {
         if(param1.currentTarget.data.tip)
         {
            BottomIconTip.ShowTip(param1.currentTarget.data.tip,param1.currentTarget as DisplayObject);
         }
      }
      
      private function createRoleInfo() : void
      {
         if(LocalDailyFourUI.hud(this,this.getMc,this.getNoSkillInfo))
         {
            return;
         }
         var _loc16_:RoleInfoViewer = null;
         var _loc1_:RoleSkillView = null;
         var _loc3_:* = null;
         var _loc17_:int = 0;
         var _loc10_:Number = NaN;
         var _loc14_:MovieClip = null;
         var _loc4_:UserVO = null;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc13_:Class = null;
         var _loc12_:Number = NaN;
         var _loc18_:int = 0;
         var _loc2_:TeamRoleViewer = null;
         _loc13_ = null;
         var _loc15_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         _loc13_ = null;
         var _loc8_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         var _loc11_:int = 0;
         if(_loc8_.isMultiplayer == false)
         {
            _loc17_ = _loc8_.isP2 ? 2 : 1;
            _loc10_ = 0;
            _loc9_ = 247;
            if(_loc8_.Config.isPk() || _loc8_.isTongTian || this.getPmode() == 2)
            {
               _loc17_ = 2;
            }
            _loc11_ = 0;
            while(_loc11_ < _loc17_)
            {
               _loc4_ = GameFrame.battleModelManager.levelInfo.users[_loc11_] as UserVO;
               if(_loc4_)
               {
                  _loc6_ = _loc11_ + 1;
                  if(_loc4_.ps == 2 && _loc11_ == 0 && _loc17_ == 1 && _loc8_.Config.countdownMode > 0)
                  {
                     _loc6_ = 2;
                  }
                  if(_loc8_.Config.isPk() || _loc8_.Config.isTongTian() || this.getUseqcroleInfo())
                  {
                     _loc13_ = AssetManager.getIns().getClass("qc","qcroleInfo" + _loc6_);
                     _loc14_ = new _loc13_();
                     _loc9_ = _loc14_.width;
                  }
                  else
                  {
                     _loc14_ = getMc("roleInfo" + _loc6_);
                  }
                  if(_loc6_ == 2)
                  {
                     _loc10_ = 940 - _loc9_;
                  }
                  _loc16_ = new RoleInfoViewer(this,_loc10_,0,_loc14_);
                  _loc16_.SetUserVo(GameFrame.battleModelManager.levelInfo.users[_loc11_] as UserVO);
                  _loc16_.num = _loc6_;
                  ApplicationFacade.getInstance().registerMediator(new RoleInfoViewerMediator(RoleInfoViewerMediator.NAMES[_loc11_],_loc16_));
                  if(!(_loc8_.Config.isPk() && _loc11_ == 1 && GameData.isDebug == false))
                  {
                     if(!(_loc8_.Config.isTongTian() && _loc11_ == 1 && GameData.isDebug == false))
                     {
                        if(!this.getNoSkillInfo(_loc4_))
                        {
                           _loc14_ = getMc("roleSkill" + _loc6_);
                           if(_loc6_ == 2)
                           {
                              _loc10_ = 656;
                           }
                           _loc1_ = new RoleSkillView(this,_loc10_,520,_loc14_);
                           _loc1_.SetUserVo(GameFrame.battleModelManager.levelInfo.users[_loc11_] as UserVO);
                           ApplicationFacade.getInstance().registerMediator(new RoleSkillViewerMediator(RoleSkillViewerMediator.NAMES[_loc11_],_loc1_));
                        }
                     }
                  }
               }
               _loc11_++;
            }
         }
         else if(_loc8_.isMultiplayer)
         {
            _loc11_ = 0;
            _loc12_ = 850;
            _loc18_ = 1;
            if(_loc8_.isQc == false && _loc8_.isXzQc == false && _loc8_.isPvP == false && _loc8_.isPvP2 == false)
            {
               while(_loc11_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc4_ = GameFrame.battleModelManager.levelInfo.users[_loc11_] as UserVO;
                  if(_loc4_)
                  {
                     if(_loc4_.isMe)
                     {
                        _loc14_ = getMc("roleInfo1");
                        _loc16_ = new RoleInfoViewer(this,_loc10_,0,_loc14_);
                        _loc16_.SetUserVo(_loc4_);
                        ApplicationFacade.getInstance().registerMediator(new RoleInfoViewerMediator(RoleInfoViewerMediator.NAMES[_loc11_],_loc16_));
                        if(GameFrame.battleModelManager.levelInfo.Config.isShowWifi != 0 && _loc14_["mcPing"])
                        {
                           _loc14_["mcPing"].visible = true;
                        }
                        _loc14_ = getMc("roleSkill1");
                        _loc1_ = new RoleSkillView(this,_loc10_,514,_loc14_);
                        _loc1_.SetUserVo(_loc4_);
                        ApplicationFacade.getInstance().registerMediator(new RoleSkillViewerMediator(RoleSkillViewerMediator.NAMES[_loc11_],_loc1_));
                     }
                     else
                     {
                        _loc14_ = getMc("team");
                        if(GameFrame.battleModelManager.levelInfo.Config.isHalo())
                        {
                           _loc14_ = getMc("team_halo");
                        }
                        _loc2_ = new TeamRoleViewer(this,_loc12_,0,_loc14_,GameFrame.battleModelManager.levelInfo as BattleLevelParam);
                        _loc2_.SetUserVo(_loc4_);
                        ApplicationFacade.getInstance().registerMediator(new TeamRoleViewerMediator(TeamRoleViewerMediator.NAMES[_loc18_],_loc2_));
                        _loc18_++;
                        _loc12_ -= 90;
                     }
                  }
                  _loc11_++;
               }
            }
            else if(_loc8_.isQc || _loc8_.isXzQc || _loc8_.isPvP)
            {
               while(_loc11_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc4_ = GameFrame.battleModelManager.levelInfo.users[_loc11_] as UserVO;
                  if(_loc4_ && _loc4_.isMe)
                  {
                     _loc13_ = AssetManager.getIns().getClass("qc","qcroleInfo1");
                     _loc14_ = new _loc13_();
                     _loc16_ = new RoleInfoViewer(this,_loc10_,0,_loc14_);
                     _loc16_.SetUserVo(_loc4_);
                     ApplicationFacade.getInstance().registerMediator(new RoleInfoViewerMediator(RoleInfoViewerMediator.NAMES[_loc11_],_loc16_));
                     _loc16_.num = 1;
                     _loc14_ = getMc("roleSkill1");
                     _loc1_ = new RoleSkillView(this,_loc10_,520,_loc14_);
                     _loc1_.SetUserVo(_loc4_);
                     ApplicationFacade.getInstance().registerMediator(new RoleSkillViewerMediator(RoleSkillViewerMediator.NAMES[_loc11_],_loc1_));
                  }
                  else if(_loc4_)
                  {
                     _loc13_ = AssetManager.getIns().getClass("qc","qcroleInfo2");
                     _loc14_ = new _loc13_();
                     _loc16_ = new RoleInfoViewer(this,532,0,_loc14_);
                     _loc16_.SetUserVo(_loc4_);
                     ApplicationFacade.getInstance().registerMediator(new RoleInfoViewerMediator(RoleInfoViewerMediator.NAMES[_loc11_],_loc16_));
                     _loc16_.num = 2;
                  }
                  _loc11_++;
               }
            }
            else if(_loc8_.isPvP2)
            {
               while(_loc11_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc4_ = GameFrame.battleModelManager.levelInfo.users[_loc11_] as UserVO;
                  if(_loc4_ && _loc4_.isMe)
                  {
                     _loc15_ = _loc4_.campId;
                  }
                  _loc11_++;
               }
               _loc7_ = 100;
               _loc5_ = 0;
               _loc11_ = 0;
               while(_loc11_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc4_ = GameFrame.battleModelManager.levelInfo.users[_loc11_] as UserVO;
                  if(_loc4_)
                  {
                     if(_loc4_.isMe)
                     {
                        _loc13_ = AssetManager.getIns().getClass("qc","pvp2roleInfo1");
                        _loc14_ = new _loc13_();
                        _loc16_ = new RoleInfoViewer(this,_loc10_,0,_loc14_);
                        _loc16_.SetUserVo(_loc4_);
                        ApplicationFacade.getInstance().registerMediator(new RoleInfoViewerMediator(RoleInfoViewerMediator.NAMES[_loc11_],_loc16_));
                        _loc16_.num = 1;
                        _loc14_ = getMc("roleSkill1");
                        _loc1_ = new RoleSkillView(this,_loc10_,520,_loc14_);
                        _loc1_.SetUserVo(_loc4_);
                        ApplicationFacade.getInstance().registerMediator(new RoleSkillViewerMediator(RoleSkillViewerMediator.NAMES[_loc11_],_loc1_));
                     }
                     else if(_loc4_.campId == _loc15_)
                     {
                        _loc13_ = AssetManager.getIns().getClass("qc","pvp2roleInfo1");
                        _loc14_ = new _loc13_();
                        _loc16_ = new RoleInfoViewer(this,_loc10_,_loc7_,_loc14_);
                        _loc16_.SetUserVo(_loc4_);
                        ApplicationFacade.getInstance().registerMediator(new RoleInfoViewerMediator(RoleInfoViewerMediator.NAMES[_loc11_],_loc16_));
                        _loc16_.num = 1;
                     }
                     else
                     {
                        _loc13_ = AssetManager.getIns().getClass("qc","pvp2roleInfo2");
                        _loc14_ = new _loc13_();
                        _loc16_ = new RoleInfoViewer(this,740,_loc5_,_loc14_);
                        _loc16_.SetUserVo(_loc4_);
                        ApplicationFacade.getInstance().registerMediator(new RoleInfoViewerMediator(RoleInfoViewerMediator.NAMES[_loc11_],_loc16_));
                        _loc16_.num = 2;
                        _loc5_ += 100;
                     }
                  }
                  _loc11_++;
               }
            }
         }
      }
      
      public function addOtherPlayerInfo(param1:Object) : void
      {
         var _loc5_:String = null;
         var _loc7_:AssetItem = null;
         var _loc2_:Class = null;
         var _loc3_:MovieClip = null;
         var _loc10_:Number = NaN;
         var _loc9_:* = undefined;
         var _loc4_:UserVO = param1.userVo;
         var _loc8_:String = param1.assetLink;
         var _loc6_:Array = _loc8_.split(".");
         if(_loc6_[0] == "map")
         {
            _loc5_ = GameFrame.battleModelManager.levelInfo.Config.mapURL;
            _loc5_ = AssetsURL.getMapURL(_loc5_) + ".swf";
            _loc7_ = AssetManager.getIns().getAsset(_loc5_);
            _loc2_ = _loc7_.getClass(_loc6_[1]) as Class;
            _loc3_ = new _loc2_();
            _loc10_ = 0;
            _loc9_ = new OtherPlayerInfoViewer(this,_loc10_,120,_loc3_);
            _loc9_.SetUserVo(_loc4_);
            ApplicationFacade.getInstance().registerMediator(new RoleInfoViewerMediator("OTHER_NAME1",_loc9_));
         }
      }
      
      private function getNoSkillInfo(param1:UserVO) : Boolean
      {
         var _loc2_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         if(_loc2_)
         {
            if(param1.isMe == false && _loc2_.Config.countdownMode == 3)
            {
               return true;
            }
         }
         return false;
      }
      
      private function getPmode() : int
      {
         var _loc1_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         if(_loc1_)
         {
            if(_loc1_.Config.countdownMode == 3)
            {
               return 2;
            }
         }
         return 1;
      }
      
      private function getUseqcroleInfo() : Boolean
      {
         var _loc1_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         if(_loc1_)
         {
            if(_loc1_.Config.countdownMode == 3)
            {
               return true;
            }
         }
         return false;
      }
      
      public function updateUserVo(param1:UserVO) : void
      {
         if(_timeMc && _timeMc.txt_time)
         {
            if(GameFrame.battleModelManager.levelInfo.Config.isFu() || GameFrame.battleModelManager.levelInfo.Config.isLu() || GameFrame.battleModelManager.levelInfo.Config.isShou() || GameFrame.battleModelManager.levelInfo.Config.isQc() || GameFrame.battleModelManager.levelInfo.Config.isXzQc() || GameFrame.battleModelManager.levelInfo.Config.isPk() || BattleLevelParam(GameFrame.battleModelManager.levelInfo).isCard || GameFrame.battleModelManager.levelInfo.Config.isPetPk() || GameFrame.battleModelManager.levelInfo.Config.isPetLeiTai() || GameFrame.battleModelManager.levelInfo.Config.isPetBrawl() || GameFrame.battleModelManager.levelInfo.Config.isPetTower() || BattleLevelParam(GameFrame.battleModelManager.levelInfo).isPvP || BattleLevelParam(GameFrame.battleModelManager.levelInfo).isPvP2 || GameFrame.battleModelManager.levelInfo.Config.isTongTian() || GameFrame.battleModelManager.levelInfo.Config.countdown > 0 || GameFrame.battleModelManager.levelInfo.Config.islh() || GameFrame.battleModelManager.levelInfo
            .isCoutDown)
            {
               if(isNaN(_lastTime) == false)
               {
                  if(GameFrame.battleModelManager.levelInfo.time - _lastTime > 2)
                  {
                     new ColorShake(_timeMc.txt_time,15647003,0.1,0.4,true);
                  }
                  else if(GameFrame.battleModelManager.levelInfo.time - _lastTime < -2)
                  {
                     new ColorShake(_timeMc.txt_time,13896459,0.1,0.4,true);
                  }
               }
               if(GameFrame.battleModelManager.levelInfo.Config.isQc() || GameFrame.battleModelManager.levelInfo.Config.isXzQc() || GameFrame.battleModelManager.levelInfo.Config.isPk() || GameFrame.battleModelManager.levelInfo.Config.isPetPk() || GameFrame.battleModelManager.levelInfo.Config.isPetLeiTai() || GameFrame.battleModelManager.levelInfo.Config.isPetBrawl() || GameFrame.battleModelManager.levelInfo.Config.isPetTower() || GameFrame.battleModelManager.levelInfo.Config.isPvP() || GameFrame.battleModelManager.levelInfo.Config.isPvP2() || GameFrame.battleModelManager.levelInfo.Config.isQc2() || GameFrame.battleModelManager.levelInfo.Config.isTongTian() || GameFrame.battleModelManager.levelInfo.Config.countdownMode > 0 || GameFrame.battleModelManager.levelInfo.isCoutDown)
               {
                  _timeMc.txt_time.text = String(GameFrame.battleModelManager.levelInfo.time);
               }
               else
               {
                  _timeMc.txt_time.text = TimeUtil.FormSecondToTime(GameFrame.battleModelManager.levelInfo.time);
               }
               _lastTime = GameFrame.battleModelManager.levelInfo.time;
            }
            else if(GameFrame.battleModelManager.levelInfo.Config.isUnionBoss())
            {
               if(!HandUnionBossInfoCmd.bossChar)
               {
                  BattleModelManager.getIns().levelInfo.Config.closeRoleAllSkill = true;
                  _timeMc.txt_time.text = TimeUtil.FormSecondToTime(HandUnionBossInfoCmd.getCountDownOpenTime());
               }
               else
               {
                  _timeMc.txt_time.text = TimeUtil.FormSecondToTime(HandUnionBossInfoCmd.getCountDownTime());
                  BattleModelManager.getIns().levelInfo.Config.closeRoleAllSkill = false;
               }
            }
            else if(GameFrame.battleModelManager.levelInfo.Config.isWorldBoss())
            {
               _timeMc.txt_time.text = TimeUtil.FormSecondToHMS(HandWorldBossInfoCmd.getCountDownTime());
               if(HandWorldBossInfoCmd.BattleResponse.Boss.hp <= 0)
               {
                  _timeMc.txt_time.text = TimeUtil.FormSecondToHMS(HandWorldBossInfoCmd.getCountDownOpenTime());
               }
            }
            else if(GameFrame.battleModelManager.levelInfo.Config.isUnionBossWait())
            {
               _timeMc.txt_time.text = TimeUtil.FormSecondToTime(HandUnionBossInfoCmd.getCountDownOpenTime());
               if(HandUnionBossInfoCmd.getCountDownOpenTime() <= 0)
               {
                  HandUnionBossInfoCmd.StartFight();
               }
            }
            else
            {
               _timeMc.txt_time.text = TimeUtil.FormSecondToTime(GameFrame.time);
            }
         }
         if(_currentTime == 0)
         {
            _currentTime = getTimer();
         }
         var _loc2_:Number = getTimer();
         if(_loc2_ - _currentTime > 1000)
         {
            _currentTime = _loc2_;
            if(ModelManager.getNeedCheckSKilHeartEquip())
            {
               if(_skillEffect)
               {
                  if(ModelManager.getPlayerHasSkillCanLearn())
                  {
                     _skillEffect.visible = true;
                  }
                  else
                  {
                     _skillEffect.visible = false;
                  }
               }
               if(_heartEffect)
               {
                  if(ModelManager.getPlayerHasHeartCanLearn())
                  {
                     _heartEffect.visible = true;
                  }
                  else
                  {
                     _heartEffect.visible = false;
                  }
               }
               if(_bagEffect)
               {
                  if(ModelManager.getPlayeCanEquip())
                  {
                     _bagEffect.visible = true;
                  }
                  else
                  {
                     _bagEffect.visible = false;
                  }
               }
            }
         }
      }
      
      private function onClick(param1:Button) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UserVO = null;
         if(param1.name == "btn_zz")
         {
            _loc3_ = 0;
            while(_loc3_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc2_ = GameFrame.battleModelManager.levelInfo.users[_loc3_] as UserVO;
               if(_loc2_ && _loc2_.isTransforming && _loc2_.isMe)
               {
                  CreateComponent.createAutoWarnBar("变身状态下不能打开界面");
                  return;
               }
               _loc3_++;
            }
         }
         ApplicationFacade.getInstance().sendNotification("CMD_CLICK_BATTLE_BOTTOM_BUTTON",{"name":param1.name});
      }
      
      private function getMc(param1:String) : MovieClip
      {
         var _loc2_:* = null;
         var _loc3_:Class = _ass.getClass(param1) as Class;
         return new _loc3_();
      }
      
      private function getPetPkMc(param1:String) : MovieClip
      {
         var _loc2_:* = null;
         var _loc3_:Class = AssetManager.getIns().getClass("petpk",param1);
         return new _loc3_();
      }
      
      public function getBagPos() : Point
      {
         return this._toolBottomMc["btn_bb"].localToGlobal(new Point(27,29));
      }
      
      public function getMagicWeaonPos() : Point
      {
         return this._toolBottomMc["btn_fb"].localToGlobal(new Point(27,29));
      }
      
      public function changePetToHorse(param1:PetUserVO) : void
      {
         var _loc5_:RoleInfoViewerMediator = null;
         var _loc7_:Number = 0;
         var _loc2_:MovieClip = getMc("petInfo" + param1.ps);
         if(param1.ps == 2)
         {
            _loc7_ = 940 - _loc2_.width;
         }
         var _loc4_:Number = 100;
         var _loc6_:Boolean = param1.isHeti() || param1.petUserVo.isHeti();
         if(_loc6_)
         {
            _loc2_ = getMc("hetiInfo" + param1.ps);
            _loc5_ = ApplicationFacade.getInstance().retrieveMediator(RoleInfoViewerMediator.NAMES[param1.ps - 1]) as RoleInfoViewerMediator;
            _loc5_.getview().visible = false;
            _loc4_ = 0;
            _loc7_ = Number(_loc5_.getview().x);
         }
         var _loc3_:PetInfoViewer = new PetInfoViewer(this,_loc7_,_loc4_,_loc2_);
         _loc3_.SetUserVo(param1,_loc6_);
         ApplicationFacade.getInstance().registerMediator(new PetInfoViewerMediator(PetInfoViewerMediator.NAMES[param1.ps - 1],_loc3_));
      }
      
      public function RemovePet(param1:PetUserVO) : void
      {
         var _loc2_:RoleInfoViewerMediator = null;
         if(param1 && param1.isHeti())
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveMediator(RoleInfoViewerMediator.NAMES[param1.ps - 1]) as RoleInfoViewerMediator;
            _loc2_.getview().visible = true;
         }
      }
      
      public function CreatePetView(param1:PetUserVO) : void
      {
         var _loc6_:Number = 0;
         var _loc2_:MovieClip = getMc("petInfo" + param1.ps);
         if(param1.ps == 2)
         {
            _loc6_ = 940 - _loc2_.width;
         }
         var _loc4_:Number = 100;
         var _loc3_:PetInfoViewer = new PetInfoViewer(this,_loc6_,_loc4_,_loc2_);
         _loc3_.SetUserVo(param1,false);
         ApplicationFacade.getInstance().registerMediator(new PetInfoViewerMediator(PetInfoViewerMediator.NAMES[param1.ps - 1],_loc3_));
         var _loc5_:RoleInfoViewerMediator = ApplicationFacade.getInstance().retrieveMediator(RoleInfoViewerMediator.NAMES[param1.ps - 1]) as RoleInfoViewerMediator;
         _loc5_.getview().visible = true;
      }
      
      public function CreateSKillView(param1:UserVO) : void
      {
         var _loc4_:int = param1.ps;
         var _loc2_:MovieClip = getMc("roleSkill" + _loc4_);
         var _loc6_:Number = 0;
         if(_loc4_ == 2)
         {
            _loc6_ = 940 - _loc2_.width;
         }
         var _loc5_:Number = 100;
         if(_loc4_ == 2)
         {
            _loc6_ = 656;
         }
         var _loc3_:RoleSkillView = new RoleSkillView(this,_loc6_,520,_loc2_);
         _loc3_.SetUserVo(param1);
         ApplicationFacade.getInstance().registerMediator(new RoleSkillViewerMediator(RoleSkillViewerMediator.NAMES[_loc4_ - 1],_loc3_));
      }
      
      public function OnStageClear(param1:Object) : void
      {
         var _loc4_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         var _loc2_:Boolean = false;
         if(_loc4_.isMultiplayer && _loc4_.isPvPVideo == false)
         {
            _loc2_ = true;
         }
         else if(_loc4_.Config.countdownMode > 0)
         {
            _loc2_ = true;
         }
         if(_loc2_)
         {
            for each(var _loc3_:Button in _bottomBtns)
            {
               _loc3_.SetEnabled(true);
               _loc3_.filters = null;
            }
         }
      }
      
      public function TransingToMonster(param1:UserVO) : void
      {
         param1;
         var _loc2_:RoleInfoViewerMediator = ApplicationFacade.getInstance().retrieveMediator(RoleInfoViewerMediator.NAMES[param1.ps - 1]) as RoleInfoViewerMediator;
         _loc2_.getview().SetUserVo(param1);
      }
      
      public function updateTime() : void
      {
         _timeMc.txt_time.text = String(GameFrame.battleModelManager.levelInfo.time);
      }
      
      override public function Destroy() : void
      {
         this.removeChildren();
         for each(var _loc1_:Button in _bottomBtns)
         {
            _loc1_.removeEventListener("overa",onBottomOver);
         }
         _bottomBtns.length = 0;
         _bottomBtns = null;
         if(_toolBottomMc)
         {
            _toolBottomMc.stop();
            _toolBottomMc.removeChildren();
            _toolBottomMc = null;
         }
         if(_timeMc)
         {
            _timeMc.stop();
            _timeMc.removeChildren();
         }
         _timeMc = null;
         _ass = null;
         if(_skillEffect)
         {
            _skillEffect.stop();
            _bagEffect.stop();
            _heartEffect.stop();
            _skillEffect.removeChildren();
            _bagEffect.removeChildren();
            _heartEffect.removeChildren();
            _skillEffect = null;
            _bagEffect = null;
            _heartEffect = null;
         }
         super.Destroy();
      }
   }
}

