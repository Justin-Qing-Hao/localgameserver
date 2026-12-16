package modules.Overs
{
   import com.bit101.components.HBox;
   import com.greensock.TweenMax;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ImageLoader;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.net.vo.AssetVO;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.wui.components.Button;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.HaloManager;
   import com.ywxgame.models.manager.PetTowerManager;
   import com.ywxgame.models.manager.PvpMatchManager;
   import com.ywxgame.models.vo.PvpSeasonVo;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.system.System;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.setTimeout;
   import localfix.LocalDailyFourUI;
   import localfix.LocalPetTrialUI;
   import models.configs.BuffRewardConfigVO;
   import models.configs.CommonConfig;
   import models.configs.DungeonGradeConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.proxys.BuffRewardProxy;
   import models.proxys.DungeonGradeProxy;
   import models.proxys.NewBattleHander;
   import models.vo.BattleLevelParam;
   import models.vo.BuffSceneConfigVo;
   import models.vo.LevelResultParam;
   import models.vo.PetUserVO;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.PvpGradeVo;
   import models.vo.module.RoleIconVo;
   import models.vo.module.VIPVo;
   import models.vo.players.ItemVo;
   import models.vo.wing.DungeonWingHelperVo;
   import modules.ModulesBase;
   import modules.treeKing.model.TreeKingProxy;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.MenuManager;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.IMediator;
   import viewers.component.IconBase;
   import viewers.container.uis.ReportPVPView;
   import viewers.container.uis.TeamRoleViewer;
   import xingdou.MazeDungeonManager;
   
   public class GameOverView extends ModulesBase
   {
      
      private static const JianCha:Boolean = true;
      
      private static const UseTicket:Boolean = false;
      
      private static const UseItem:Boolean = true;
      
      private var data:LevelResultParam;
      
      private var _mc:MovieClip;
      
      private var _sc:MovieClip;
      
      private var _sh:MovieClip;
      
      private var _st:MovieClip;
      
      private var _icons:Array = [];
      
      private var _b:Button;
      
      private var dg:DungeonGradeConfigVO;
      
      private var _startmcs:Array;
      
      private var _propsBtns:Array = [];
      
      private var _hasMazeClick:Boolean;
      
      private var _hasClick:Boolean;
      
      private var _tipEvents:Array = [];
      
      private var _zm5FallbackReturn:Sprite;
      
      private var nextLevel:LevelConfigVO;
      
      public function GameOverView(param1:Vector.<AssetVO>, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0, param5:Object = null)
      {
         this.data = param5 as LevelResultParam;
         super(param1,param2,param3,param4);
      }
      
      override protected function loadAsset(param1:Vector.<AssetVO>) : void
      {
         this.addLoadingBar();
         super.loadAsset(param1);
      }
      
      override protected function drawUI() : void
      {
         var _loc29_:String;
         var _loc25_:BattleLevelParam;
         var _loc3_:Class;
         var _loc49_:TextField = null;
         var _loc28_:Class = null;
         var _loc14_:MovieClip = null;
         var _loc51_:Number = Number(NaN);
         var _loc18_:TextField = null;
         var _loc45_:int = 0;
         var _loc1_:Object = null;
         var _loc6_:Class = null;
         var _loc37_:SimpleButton = null;
         var _loc40_:* = undefined;
         var _loc44_:int = 0;
         _loc45_ = 0;
         var _loc38_:Object = null;
         var _loc48_:PropBody = null;
         var _loc20_:ItemVo = null;
         _loc28_ = null;
         _loc14_ = null;
         _loc51_ = Number(NaN);
         _loc45_ = 0;
         _loc1_ = null;
         var _loc35_:Object = null;
         var _loc39_:Vector.<UserVOBase> = undefined;
         var _loc17_:UserVOBase = null;
         var _loc42_:int = 0;
         _loc6_ = null;
         _loc37_ = null;
         var _loc26_:TextField = null;
         var _loc15_:TextField = null;
         var _loc41_:int = 0;
         var _loc23_:int = 0;
         var _loc2_:TextField = null;
         var _loc24_:TextField = null;
         var _loc34_:PvpGradeVo = null;
         var _loc43_:* = undefined;
         var _loc27_:Number = Number(NaN);
         var _loc10_:* = undefined;
         var _loc4_:* = undefined;
         var _loc8_:String = null;
         var _loc22_:String = null;
         var _loc32_:RoleIconVo = null;
         var _loc13_:ImageLoader = null;
         var _loc30_:ImageLoader = null;
         var _loc52_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:TextField = null;
         var _loc47_:int = 0;
         var _loc16_:TextFormat = null;
         var _loc33_:* = null;
         _loc26_ = null;
         _loc15_ = null;
         var _loc12_:int = 0;
         _loc41_ = 0;
         var _loc7_:Object = null;
         var _loc50_:PvpSeasonVo = null;
         _loc23_ = 0;
         var _loc19_:int = 0;
         _loc2_ = null;
         _loc24_ = null;
         _loc34_ = null;
         _loc43_ = undefined;
         _loc27_ = Number(NaN);
         _loc10_ = undefined;
         _loc4_ = undefined;
         _loc22_ = null;
         _loc32_ = null;
         _loc13_ = null;
         _loc30_ = null;
         var _loc21_:MovieClip = null;
         _loc6_ = null;
         _loc37_ = null;
         _loc41_ = 0;
         var _loc31_:TextField = null;
         _loc9_ = 0;
         _loc41_ = 0;
         _loc39_ = undefined;
         _loc17_ = null;
         _loc42_ = 0;
         _loc41_ = 0;
         _loc23_ = 0;
         _loc2_ = null;
         _loc24_ = null;
         _loc27_ = Number(NaN);
         _loc8_ = null;
         _loc22_ = null;
         _loc32_ = null;
         _loc13_ = null;
         _loc30_ = null;
         var _loc36_:String = null;
         _loc36_ = null;
         var _loc46_:TextField = null;
         var _loc5_:TextFormat = null;
         super.drawUI();
         _loc29_ = "main";
         if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
         {
            _loc29_ = "team";
         }
         if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isQc && data.win)
         {
            _loc29_ = "qc";
         }
         if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isXzQc && data.win)
         {
            _loc29_ = "qc";
         }
         else if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isPvP)
         {
            _loc29_ = "pvp";
         }
         else if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isPvP2)
         {
            _loc29_ = "pvp2";
            if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).Config.isQc2())
            {
               _loc29_ = "qc";
               if(data.win == false)
               {
                  _loc29_ = "team";
               }
            }
         }
         else if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isPK)
         {
            _loc29_ = "pk";
         }
         else if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isPetPk || BattleLevelParam(GameFrame.battleModelManager.levelInfo).isPetTower)
         {
            _loc29_ = "petpk";
            if(data.win)
            {
               _loc29_ = "pk";
               if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isPetTower)
               {
                  _loc29_ = "petTower";
               }
            }
         }
         else if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isTongTian)
         {
            _loc29_ = "tongtian";
         }
         else if(GameFrame.battleModelManager.levelInfo.Config.isTeacher())
         {
            _loc29_ = "teacher";
         }
         _loc25_ = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         if(_loc25_ && _loc25_.isCard)
         {
            _loc29_ = "card";
         }
         if(_loc25_.isUnionBoss)
         {
            _loc29_ = "unionboss";
         }
         if(_loc25_.isWorldBoss)
         {
            _loc29_ = "worldboss";
         }
         if(_loc25_.isXingDou)
         {
            _loc29_ = "maze";
            if(_loc25_.Config.closeType == 5 && data.win)
            {
               _loc29_ = "maze_5";
            }
         }
         else if(_loc25_.Config.countdownMode > 0)
         {
            _loc29_ = "roleTower";
         }
         else if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isPetLeiTai)
         {
            if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isPetLeiTaiSee)
            {
               _loc29_ = "petLettai";
            }
            else
            {
               _loc29_ = "petpk";
               if(data.win)
               {
                  _loc29_ = "pk";
               }
            }
         }
         else if(_loc25_ && _loc25_.Config.isHalo())
         {
            _loc29_ = "halo";
         }
         else if(_loc25_ && _loc25_.Config.isChapter())
         {
            _loc29_ = "main_chapter";
         }
         else if(_loc25_ && _loc25_.Config.isRelic())
         {
            _loc29_ = "relic";
         }
         else if(_loc25_ && _loc25_.Config.islh())
         {
            _loc29_ = "lh";
            if(data.video)
            {
               _loc29_ = "lh_video";
            }
            if(data.mutilResult != LevelResultParam.QUIT)
            {
               if(data.mutilResult != 4)
               {
                  if(data.mutilResult == LevelResultParam.QUIT)
                  {
                  }
               }
            }
         }
         else if(_loc25_ && _loc25_.isUnionWar)
         {
            _loc29_ = "unionWar";
         }
         SimpleTextLog.getIns().log2("gamover.link=" + _loc29_);
         _loc3_ = _ass.getClass(_loc29_) as Class;
         _mc = new _loc3_();
         addChild(_mc);
         if(_mc.mc_role && _mc.mc_role.mc)
         {
            _mc.mc_role.mc.gotoAndStop(1);
         }
         if(_mc.mc_wybc)
         {
            _mc.mc_wybc.mouseEnabled = _mc.mc_wybc.mouseChildren = false;
         }
         if(_mc.btn_fhdt)
         {
            _mc.btn_fhdt.addEventListener("click",onbtn_fhdtClick);
         }
         if(_mc.btn_fhdt2)
         {
            _mc.btn_fhdt2.addEventListener("click",onbtn_fhdtClick);
         }
         if(_mc.btn_cxtz)
         {
            _mc.btn_cxtz.addEventListener("click",onbtn_cxtzClick);
            if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
            {
               if(!GameFrame.battleModelManager.levelInfo.Config.islh())
               {
                  _mc.btn_cxtz.filters = [Filter.grayFilter];
                  _mc.btn_cxtz.mouseEnabled = false;
               }
            }
         }
         if(_mc.btn_wybq)
         {
            _mc.btn_wybq.addEventListener("click",onbtn_wybqClick);
         }
         if(_mc.mc_btns)
         {
            if(_mc.mc_btns.btn_fhdt)
            {
               _mc.mc_btns.btn_fhdt.addEventListener("click",onbtn_fhdtClick);
            }
            if(_mc.mc_btns.btn_wybq)
            {
               _mc.mc_btns.btn_wybq.addEventListener("click",onbtn_wybqClick);
            }
         }
         if(_mc.btn_bb)
         {
            _mc.btn_bb.addEventListener("click",onbtn_bbClick);
         }
         if(_mc.btn_videoRole)
         {
            if(GameFrame.battleModelManager.levelInfo.Config.videoRole != "-1" && GameFrame.battleModelManager.levelInfo.Config.videoRole != "")
            {
               _mc.btn_videoRole.addEventListener("click",onbtn_ViedeoClick);
            }
            else
            {
               _mc.btn_videoRole.filter = [Filter.grayFilter];
               SimpleButton(_mc.btn_videoRole).enabled = false;
            }
         }
         if(_mc.btn_getReward)
         {
            _mc.btn_getReward.addEventListener("click",onbtn_getRewardClick);
         }
         if(_mc.btn_giveUpReward)
         {
            _mc.btn_giveUpReward.addEventListener("click",onbtn_giveUpRewardClick);
         }
         if(_mc.btn_next)
         {
            _mc.btn_next.addEventListener("click",onbtn_nextClick);
         }
         if(data.win)
         {
            if(GameFrame.battleModelManager.levelInfo.Config.isFu())
            {
               winFu();
            }
            else if(GameFrame.battleModelManager.levelInfo.Config.isLu())
            {
               winLu();
            }
            else if(GameFrame.battleModelManager.levelInfo.Config.isShou())
            {
               winShou();
            }
            else if(_loc25_.isUnionBoss)
            {
               winUnionBoss();
            }
            else if(_loc25_.isWorldBoss)
            {
               winWorldBoss();
            }
            else if(_loc25_.isXingDou)
            {
               winXingDou();
            }
            else if(_loc25_.isPetTower)
            {
               winPetTower();
            }
            else if(_loc25_.isPetLeiTaiSee)
            {
               winPetLeiTai();
            }
            else if(_loc25_.Config.isHalo())
            {
               winHalo();
            }
            else if(_loc25_.Config.isChapter())
            {
               winChapter();
            }
            else if(_loc25_.Config.isRelic())
            {
               endRelic();
            }
            else
            {
               win();
            }
         }
         else if(_loc25_.isPetLeiTaiSee)
         {
            winPetLeiTai();
         }
         else if(_loc25_.Config.isHalo())
         {
            failHalo();
         }
         else if(_loc25_.Config.isRelic())
         {
            endRelic();
         }
         fail();
         if(this.data.pk)
         {
            if(_mc.mc_jjb)
            {
               _loc28_ = _ass.getClass("mc_item") as Class;
               _loc51_ = 0;
               _loc45_ = 0;
               while(_loc45_ < this.data.pk.text.length)
               {
                  _loc1_ = this.data.pk.text[_loc45_];
                  _loc49_ = createTextField(-470,-16,940,"center",_loc1_.fontsize,_loc1_.color,6);
                  _loc49_.autoSize = "center";
                  _loc49_.text = _loc1_.s;
                  _loc49_.filters = [new GlowFilter(0,1,2,2,4)];
                  _loc14_ = new _loc28_();
                  _loc14_.mc_jjb.addChild(_loc49_);
                  _loc14_.stop();
                  _mc.mc_jjb.addChild(_loc14_);
                  _loc14_.y = _loc51_;
                  if(_loc25_.isPvP && _loc45_ == 1)
                  {
                     _loc14_.x = 470 - _loc49_.textWidth / 2 - 80;
                     _loc14_.y = 310;
                     _loc6_ = AssetManager.getIns().getClass(ResourceManager.getIns().getAssetURLByName("qc"),"btn_report");
                     _loc37_ = new _loc6_();
                     this.addChild(_loc37_);
                     _loc37_.x = 940 - _loc37_.width;
                     _loc37_.y = 590 - _loc37_.height * 2;
                     _loc37_.addEventListener("click",onBtnReportClick);
                     _loc49_.mouseEnabled = true;
                  }
                  else
                  {
                     _loc51_ += _loc49_.height;
                  }
                  _loc18_ = _loc49_;
                  setTimeout(_loc14_.play,_loc45_ * 100);
                  _loc45_++;
               }
            }
            if(this.data.pk.items)
            {
               _loc40_ = this.data.pk.items;
               _loc44_ = 470;
               if(_mc.mc_jjb && this.data.pk.hasOwnProperty("itemY"))
               {
                  _mc.mc_jjb.y += this.data.pk.itemY;
               }
               _loc45_ = 0;
               while(_loc45_ < _loc40_.length)
               {
                  _loc38_ = _loc40_[_loc45_];
                  _loc48_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
                  _loc20_ = new ItemVo();
                  _loc20_.setItemIdNum(_loc38_.subType,_loc38_.count);
                  _loc48_.addPropByItemVo(_loc20_);
                  _loc48_.addEventListener("mouseOver",onPropBodyOver);
                  if(_loc45_ == 0)
                  {
                     _loc44_ -= (_loc48_.width * _loc40_.length + (_loc40_.length - 1) * (98 - _loc48_.width)) / 2;
                  }
                  _loc48_.x = _loc44_;
                  _loc48_.y = _loc51_;
                  _loc48_.data = _loc38_;
                  _loc48_.data.ind = _loc45_;
                  _loc44_ += 98;
                  _mc.mc_jjb.addChild(_loc48_);
                  _loc45_++;
               }
            }
         }
         if(this.data.card)
         {
            if(_mc.mc_jjb)
            {
               _loc28_ = _ass.getClass("mc_item") as Class;
               _loc51_ = 0;
               _loc45_ = 0;
               while(_loc45_ < this.data.card.text.length)
               {
                  _loc1_ = this.data.card.text[_loc45_];
                  _loc49_ = createTextField(-470,-16,940,"center",_loc1_.fontsize,_loc1_.color);
                  _loc49_.autoSize = "center";
                  _loc49_.text = _loc1_.s;
                  _loc14_ = new _loc28_();
                  _loc14_.mc_jjb.addChild(_loc49_);
                  _loc14_.stop();
                  _mc.mc_jjb.addChild(_loc14_);
                  _loc14_.y = _loc51_;
                  _loc51_ += _loc49_.height;
                  setTimeout(_loc14_.play,_loc45_ * 100);
                  _loc45_++;
               }
               _mc.mc_btns.y = _mc.mc_jjb.y + _mc.mc_jjb.height;
            }
         }
         else if(this.data.pvp)
         {
            _loc35_ = this.data.data.message.pvpSeason;
            _loc39_ = BattleModelManager.getIns().levelInfo.users.concat();
            _loc42_ = 0;
            while(_loc42_ < _loc39_.length)
            {
               _loc17_ = _loc39_[_loc42_];
               if(_loc17_ && _loc17_.isMe)
               {
                  _loc39_.splice(_loc42_,1);
                  _loc39_.unshift(_loc17_);
                  break;
               }
               _loc42_++;
            }
            _loc6_ = AssetManager.getIns().getClass(ResourceManager.getIns().getAssetURLByName("qc"),"btn_report");
            _loc37_ = new _loc6_();
            this.addChild(_loc37_);
            _loc37_.x = 940 - _loc37_.width - 20;
            _loc37_.y = 590 - _loc37_.height * 2;
            _loc37_.addEventListener("click",onBtnReportClick);
            if(data.data.message.hasOwnProperty("reportId"))
            {
               if(this._mc["txt_videoCode"])
               {
                  _loc26_ = this._mc["txt_videoCode"];
                  _loc15_ = createTextField(_loc26_.x,_loc26_.y,_loc26_.width,"center",16,16750848,6);
                  this._mc["txt_videoCode"].visible = false;
                  this._mc.addChild(_loc15_);
                  this._mc["txt_videoCode"] = _loc15_;
                  this._mc["txt_videoCode"].text = "" + data.data.message.reportId;
               }
               if(this._mc["btn_copyCode"])
               {
                  this._mc["btn_copyCode"].addEventListener("click",onBtnCopyCode);
               }
            }
            else
            {
               if(this._mc["txt_videoCode"])
               {
                  this._mc["txt_videoCode"].visible = false;
               }
               if(this._mc["btn_copyCode"])
               {
                  this._mc["btn_copyCode"].visible = false;
               }
               if(this._mc["mc_video_back"])
               {
                  this._mc["mc_video_back"].visible = false;
               }
            }
            _loc41_ = 0;
            while(_loc41_ < _loc39_.length)
            {
               _loc17_ = _loc39_[_loc41_];
               _loc23_ = 132;
               if(_loc41_ == 1)
               {
                  _loc23_ = 664;
               }
               _loc2_ = TextManager.createTextField(_loc23_,418,145,27,"center",20,16724736);
               _loc23_ = 116;
               _loc2_.text = Unify.getSimpleString(_loc17_.name);
               this.createTxtTipEvent(_loc2_,_loc17_.userId,_loc17_.rid);
               _loc23_ = 118;
               if(_loc41_ == 1)
               {
                  _loc23_ = 653;
               }
               _loc24_ = TextManager.createTextMultiline(_loc23_,447,250,150,18);
               _loc24_.text = "";
               if(_loc41_ == 0)
               {
                  _loc34_ = ItemVoManager.getIns().getConfigVoById(_loc35_.level,"PvpGrade") as PvpGradeVo;
               }
               else
               {
                  _loc34_ = PvpMatchManager.getIns().hisPvpVo.pvpGarde;
               }
               _loc10_ = _loc35_.winMax;
               _loc4_ = _loc35_.score;
               _loc27_ = _loc17_.fightPowerOld;
               _loc8_ = "战力：";
               if(isNaN(_loc17_.fightPowerCorrection) == false)
               {
                  _loc27_ = _loc17_.fightPowerCorrection;
                  _loc8_ += _loc27_;
                  _loc8_ += "(修正)";
               }
               else
               {
                  _loc8_ += _loc27_;
               }
               if(_loc41_ == 0)
               {
                  if(_loc35_.hasOwnProperty("win") == false)
                  {
                     _loc35_.win = 0;
                  }
                  if(_loc35_.hasOwnProperty("fail") == false)
                  {
                     _loc35_.fail = 0;
                  }
                  _loc43_ = _loc35_.win + _loc35_.fail;
                  if(isNaN(_loc43_))
                  {
                     _loc43_ = 0;
                  }
                  if(_loc43_ > 0)
                  {
                     if(_loc35_.hasOwnProperty("win") == false)
                     {
                        _loc43_ = 0;
                     }
                     else
                     {
                        _loc43_ = Math.floor(_loc35_.win / _loc43_ * 100);
                     }
                  }
                  _loc4_ = PvpMatchManager.getIns().myPvpVo.score - int(this.data.data.message.addScore);
               }
               else
               {
                  _loc43_ = PvpMatchManager.getIns().hisPvpVo.winProgress;
                  _loc10_ = PvpMatchManager.getIns().hisPvpVo.winMax;
                  _loc4_ = PvpMatchManager.getIns().hisPvpVo.score;
               }
               _loc24_.appendText(_loc8_ + "\n");
               _loc24_.appendText("胜率：" + _loc43_ + "%\n");
               _loc24_.appendText("连胜：" + _loc10_ + "\n");
               _loc24_.appendText("积分：" + _loc4_ + "\n");
               this.addChild(_loc24_);
               this.addChild(_loc2_);
               _loc32_ = ItemVoManager.getIns().getConfigVoById(Unify.getRoleIdChange(_loc17_.charId),"RoleIcon") as RoleIconVo;
               if(_loc32_)
               {
                  _loc22_ = AssetsURL.getIconUrl("role/" + _loc32_.pvpRole);
                  _loc13_ = new ImageLoader(_loc22_);
                  this.addChild(_loc13_);
                  this.addChild(_loc13_);
                  _loc13_.x = 41;
                  _loc13_.y = 116;
                  if(_loc41_ == 1)
                  {
                     _loc13_.x = 578;
                     _loc13_.scaleX = -1;
                     _loc13_.x += 320;
                  }
               }
               _loc22_ = "hideIcon.png";
               if(_loc34_)
               {
                  _loc22_ = _loc34_.icon;
               }
               _loc22_ = AssetsURL.getIconUrl("pvpMatch/" + _loc22_);
               _loc30_ = new ImageLoader(_loc22_);
               this.addChild(_loc30_);
               _loc30_.x = 47;
               if(_loc41_ == 1)
               {
                  _loc30_.x = 813;
               }
               _loc30_.y = 92;
               if(_loc41_ == 0)
               {
                  if(this._mc["txt_lianSen"])
                  {
                     this._mc["txt_lianSen"].text = "";
                  }
                  _loc52_ = Math.abs(this.data.data.message.addScore);
                  this._mc["txt_n0"].text = "";
                  this._mc["txt_n1"].text = "";
                  this._mc["txt_n0"].x += 30;
                  this._mc["txt_n1"].x += 30;
                  if(this.data.win)
                  {
                     if(_loc52_ > 0)
                     {
                        this._mc["txt_n0"].text = "+" + _loc52_;
                     }
                     this._mc["txt_n1"].text = "-" + Math.abs(PvpMatchManager.getIns().hisPvpVo.pvpGarde.failIntegral);
                     this._mc["mc_up_down0"].gotoAndStop(2);
                     this._mc["mc_up_down1"].gotoAndStop(1);
                     this._mc["txt_sc"].text = "积分+" + this.data.data.message.addScore + "";
                     if(this._mc["txt_lianSen"])
                     {
                        if(PvpMatchManager.getIns().hisPvpVo.winMax > 0)
                        {
                           this._mc["txt_lianSen"].text = "终结对手 " + PvpMatchManager.getIns().hisPvpVo.winMax + " 连胜";
                        }
                     }
                  }
                  else
                  {
                     if(_loc52_ > 0)
                     {
                        this._mc["txt_n0"].text = "-" + _loc52_;
                     }
                     this._mc["txt_n1"].text = "+" + Math.abs(PvpMatchManager.getIns().hisPvpVo.pvpGarde.sucIntegral) + "";
                     this._mc["mc_up_down0"].gotoAndStop(1);
                     this._mc["mc_up_down1"].gotoAndStop(2);
                     this._mc["txt_sc"].text = "积分" + this.data.data.message.addScore + "";
                  }
               }
               _loc41_++;
            }
            if(this._mc["txt_err"])
            {
               this._mc["txt_err"].text = "";
            }
            if(data.data.message.hasOwnProperty("winType"))
            {
               _loc9_ = int(data.data.message.winType);
               if(_loc9_ == 2)
               {
                  if(this._mc["txt_lianSen"])
                  {
                     this._mc["txt_lianSen"].text = "";
                  }
                  if(this._mc["txt_err"])
                  {
                     this._mc["txt_err"].visible = true;
                     this._mc["txt_err"].text = "战斗异常";
                  }
               }
               else if(_loc9_ == 0)
               {
                  if(data.data.message.failProtect > 0)
                  {
                     if(_loc52_ == 0)
                     {
                        _loc11_ = TextManager.createTextMultiline(375,360,210,60,16,16777215);
                        this.addChild(_loc11_);
                        _loc47_ = data.data.message.failProtect - 1;
                        _loc11_.text = Unify.tip(783,_loc47_);
                     }
                     _loc16_ = new TextFormat();
                     _loc16_.align = "center";
                     this._mc["txt_sc"].setTextFormat(_loc16_);
                  }
               }
               Unify.log("winType=" + _loc9_ + ",addScore=" + _loc52_ + ",failProtect=" + data.data.message.failProtect);
            }
         }
         else if(this.data.pvp2)
         {
            try
            {
               _mc.removeChild(_mc.mc_star);
               _mc.removeChild(_mc.mc_openbox);
               if(_mc.mc_props && _mc.contains(_mc.mc_props))
               {
                  _mc.mc_props.gotoAndStop(1);
                  _mc.removeChild(_mc.mc_props);
               }
               if(_mc.btn_bb)
               {
                  _mc.btn_bb.visible = false;
               }
            }
            catch(error:Error)
            {
            }
            if(data.data.message.hasOwnProperty("reportId"))
            {
               if(this._mc["txt_videoCode"])
               {
                  _loc26_ = this._mc["txt_videoCode"];
                  _loc15_ = createTextField(_loc26_.x,_loc26_.y,_loc26_.width,"center",16,16750848,6);
                  this._mc["txt_videoCode"].visible = false;
                  this._mc.addChild(_loc15_);
                  this._mc["txt_videoCode"] = _loc15_;
                  this._mc["txt_videoCode"].text = "" + data.data.message.reportId;
               }
               if(this._mc["btn_copyCode"])
               {
                  this._mc["btn_copyCode"].addEventListener("click",onBtnCopyCode);
               }
            }
            else
            {
               if(this._mc["txt_videoCode"])
               {
                  this._mc["txt_videoCode"].visible = false;
               }
               if(this._mc["btn_copyCode"])
               {
                  this._mc["btn_copyCode"].visible = false;
               }
               if(this._mc["mc_video_back"])
               {
                  this._mc["mc_video_back"].visible = false;
               }
            }
            _loc12_ = 1;
            if(this.data.win == false)
            {
               _loc12_ = 2;
            }
            this._mc["mc_senbai"].gotoAndStop(_loc12_);
            _loc41_ = 0;
            while(_loc41_ < this.data.pvp2.data.length)
            {
               _loc7_ = this.data.pvp2.data[_loc41_];
               if(!_loc7_)
               {
                  this._mc["m" + (_loc41_ + 1)].visible = false;
               }
               else
               {
                  _loc50_ = _loc7_.pvpsvo;
                  _loc17_ = _loc7_.uvo;
                  this._mc["m" + (_loc41_ + 1)].txt_name.text = "";
                  this._mc["m" + (_loc41_ + 1)].txt_des.text = "";
                  _loc23_ = int(this._mc["m" + (_loc41_ + 1)].txt_name.x);
                  _loc19_ = this._mc["m" + (_loc41_ + 1)].txt_name.y - 2;
                  _loc2_ = TextManager.createTextField(_loc23_,_loc19_,145,27,"center",20,16724736);
                  _loc2_.text = _loc7_.name;
                  this.createTxtTipEvent(_loc2_,_loc17_.userId,_loc17_.rid);
                  _loc23_ = int(this._mc["m" + (_loc41_ + 1)].txt_des.x);
                  _loc19_ = this._mc["m" + (_loc41_ + 1)].txt_des.y - 2;
                  _loc24_ = TextManager.createTextMultiline(_loc23_,_loc19_,200,150,16,6233605);
                  _loc19_ = int(this._mc["m" + (_loc41_ + 1)].txt_des.y);
                  _loc24_.text = "";
                  _loc34_ = _loc50_.pvpGarde;
                  _loc10_ = _loc50_.winMax;
                  _loc4_ = _loc50_.score;
                  _loc24_.text = _loc7_.des;
                  this._mc["m" + (_loc41_ + 1)].addChild(_loc24_);
                  this._mc["m" + (_loc41_ + 1)].addChild(_loc2_);
                  this._mc["m" + (_loc41_ + 1)].mc_role.removeChildren();
                  this._mc["m" + (_loc41_ + 1)].mc_paiwei.removeChildren();
                  _loc32_ = ItemVoManager.getIns().getConfigVoById(Unify.getRoleIdChange(_loc17_.charId),"RoleIcon") as RoleIconVo;
                  if(_loc32_)
                  {
                     _loc22_ = AssetsURL.getIconUrl("role/" + _loc32_.pvpRole);
                     _loc13_ = new ImageLoader(_loc22_);
                     this._mc["m" + (_loc41_ + 1)].mc_role.addChild(_loc13_);
                  }
                  _loc22_ = "hideIcon.png";
                  if(_loc34_)
                  {
                     _loc22_ = _loc34_.icon;
                  }
                  _loc22_ = AssetsURL.getIconUrl("pvpMatch/" + _loc22_);
                  _loc30_ = new ImageLoader(_loc22_);
                  this._mc["m" + (_loc41_ + 1)].mc_paiwei.addChild(_loc30_);
                  this._mc["m" + (_loc41_ + 1)].txt_n.text = _loc7_.score;
                  this._mc["m" + (_loc41_ + 1)].mc_up_down.gotoAndStop(_loc7_.updown);
                  if(!Unify.uidIsMySelf(_loc17_.userId))
                  {
                     _loc21_ = this._mc["m" + (_loc41_ + 1)];
                     _loc6_ = AssetManager.getIns().getClass(ResourceManager.getIns().getAssetURLByName("qc"),"btn_report");
                     _loc37_ = new _loc6_();
                     _loc37_.name = _loc17_.name + "," + _loc17_.userId;
                     _loc21_.addChild(_loc37_);
                     _loc37_.x = -20;
                     _loc37_.y = 99;
                     _loc37_.addEventListener("click",onBtnReportClick2);
                  }
               }
               _loc41_++;
            }
            Unify.log("winType=" + data.data.message.winType);
            if(data.data.message.hasOwnProperty("winType"))
            {
               if(data.data.message.winType == 2)
               {
                  _loc41_ = 0;
                  while(_loc41_ < this.data.pvp2.data.length)
                  {
                     this._mc["m" + (_loc41_ + 1)].txt_n.text = "";
                     _loc41_++;
                  }
                  _loc31_ = TextManager.createTextField(406,280,124,40,"center",26,16777215);
                  _loc31_.text = "战斗异常";
                  this._mc.addChild(_loc31_);
                  this._mc["mc_senbai"].visible = false;
               }
               _loc9_ = int(data.data.message.winType);
               this._mc["mc_senbai"].gotoAndStop(_loc9_ == 1 ? 1 : 2);
            }
            if(this.data.pvp2Video)
            {
               _loc41_ = 0;
               while(_loc41_ < this.data.pvp2.data.length)
               {
                  this._mc["m" + (_loc41_ + 1)].txt_n.text = "";
                  _loc41_++;
               }
            }
         }
         else if(this.data.pvpVideo)
         {
            if(this._mc["txt_videoCode"])
            {
               this._mc["txt_videoCode"].visible = false;
            }
            if(this._mc["btn_copyCode"])
            {
               this._mc["btn_copyCode"].visible = false;
            }
            if(this._mc["txt_sc"])
            {
               this._mc["txt_sc"].visible = false;
            }
            if(this._mc["txt_lianSen"])
            {
               this._mc["txt_lianSen"].visible = false;
            }
            if(this._mc["mc_video_back"])
            {
               this._mc["mc_video_back"].visible = false;
            }
            if(this._mc["txt_err"])
            {
               this._mc["txt_err"].visible = false;
            }
            _loc39_ = BattleModelManager.getIns().levelInfo.users.concat();
            _loc42_ = 0;
            while(_loc42_ < _loc39_.length)
            {
               _loc17_ = _loc39_[_loc42_];
               if(_loc17_ && _loc17_.isMe)
               {
                  _loc39_.splice(_loc42_,1);
                  _loc39_.unshift(_loc17_);
                  break;
               }
               _loc42_++;
            }
            _loc41_ = 0;
            while(_loc41_ < _loc39_.length)
            {
               _loc17_ = _loc39_[_loc41_];
               _loc23_ = 132;
               if(_loc41_ == 1)
               {
                  _loc23_ = 664;
               }
               _loc2_ = TextManager.createTextField(_loc23_,418,145,27,"center",20,16724736);
               _loc23_ = 116;
               _loc2_.text = Unify.getSimpleString(_loc17_.name);
               this.createTxtTipEvent(_loc2_,_loc17_.userId,_loc17_.rid);
               _loc23_ = 118;
               if(_loc41_ == 1)
               {
                  _loc23_ = 653;
               }
               _loc24_ = TextManager.createTextMultiline(_loc23_,447,250,150,18);
               _loc24_.text = "";
               _loc27_ = _loc17_.fightPowerOld;
               _loc8_ = "战力：";
               if(isNaN(_loc17_.fightPowerCorrection) == false)
               {
                  _loc27_ = _loc17_.fightPowerCorrection;
                  _loc8_ += _loc27_;
                  _loc8_ += "(修正)";
               }
               else
               {
                  _loc8_ += _loc27_;
               }
               this._mc["mc_up_down0"].visible = false;
               this._mc["mc_up_down1"].visible = false;
               this._mc["txt_n0"].text = "";
               this._mc["txt_n1"].text = "";
               _loc24_.appendText(_loc8_ + "\n");
               this.addChild(_loc24_);
               this.addChild(_loc2_);
               _loc32_ = ItemVoManager.getIns().getConfigVoById(Unify.getRoleIdChange(_loc17_.charId),"RoleIcon") as RoleIconVo;
               if(_loc32_)
               {
                  _loc22_ = AssetsURL.getIconUrl("role/" + _loc32_.pvpRole);
                  _loc13_ = new ImageLoader(_loc22_);
                  this.addChild(_loc13_);
                  this.addChild(_loc13_);
                  _loc13_.x = 41;
                  _loc13_.y = 116;
                  if(_loc41_ == 1)
                  {
                     _loc13_.x = 578;
                     _loc13_.scaleX = -1;
                     _loc13_.x += 320;
                  }
               }
               _loc22_ = "hideIcon.png";
               _loc22_ = AssetsURL.getIconUrl("pvpMatch/" + _loc22_);
               _loc30_ = new ImageLoader(_loc22_);
               this.addChild(_loc30_);
               _loc30_.x = 47;
               if(_loc41_ == 1)
               {
                  _loc30_.x = 813;
               }
               _loc30_.y = 92;
               _loc41_++;
            }
         }
         if(_loc25_ && _loc25_.Config.islh())
         {
            if(this._mc["mc_items"])
            {
               _loc36_ = "挑战分：" + NewBattleHander.getIns().currScore + "";
               if(data.video)
               {
                  _loc36_ = "";
               }
               this._mc["mc_items"]["txt_exp"].text = _loc36_;
            }
         }
         if(_loc25_ && _loc25_.Config.isUnionWar())
         {
            if(this._mc["mc_items"])
            {
               _loc36_ = "";
               if(!data.video)
               {
                  if(data.data.hasOwnProperty("addScore"))
                  {
                     _loc36_ += "获得积分：" + data.data.addScore + "";
                  }
                  if(data.data.hasOwnProperty("addResource"))
                  {
                     _loc36_ += "\n获得" + ModelManager.getIns().getObjectTypeVOById(75).describe + "：" + data.data.addResource + "";
                  }
               }
               _loc46_ = TextManager.createTextField(-150,0,300,150,"center",24,16777062);
               _loc5_ = _loc46_.defaultTextFormat;
               _loc5_.align = "center";
               _loc46_.defaultTextFormat = _loc5_;
               this._mc["mc_items"].addChild(_loc46_);
               _loc46_.text = _loc36_;
            }
         }
      }
      
      private function winHalo() : void
      {
         var _loc20_:int = 0;
         var _loc11_:UserVO = null;
         var _loc13_:MovieClip = null;
         var _loc1_:TeamRoleViewer = null;
         var _loc31_:Array = null;
         var _loc22_:int = 0;
         var _loc17_:int = 0;
         var _loc10_:Object = null;
         var _loc5_:Array = null;
         var _loc27_:int = 0;
         var _loc18_:Array = null;
         var _loc19_:int = 0;
         var _loc6_:Class = null;
         var _loc32_:int = 0;
         var _loc12_:Object = null;
         _loc5_ = null;
         var _loc28_:Array = null;
         var _loc7_:Array = null;
         var _loc16_:int = 0;
         var _loc14_:Object = null;
         var _loc26_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc30_:int = 0;
         var _loc24_:Object = null;
         var _loc29_:int = 0;
         var _loc25_:PropBody = null;
         var _loc15_:ItemVo = null;
         if(_mc.txt_score)
         {
            _mc.txt_score.text = "总分：" + data.data.score;
         }
         var _loc4_:Class = AssetManager.getIns().getClass("mission","team_halo");
         var _loc8_:BattleLevelParam = BattleModelManager.getIns().levelInfo as BattleLevelParam;
         var _loc23_:Number = 0;
         var _loc21_:Number = 251;
         var _loc9_:Sprite = new Sprite();
         this._mc.addChild(_loc9_);
         _loc9_.x = _loc23_;
         _loc9_.y = _loc21_;
         if(_loc8_)
         {
            _loc20_ = 0;
            while(_loc20_ < _loc8_.users.length)
            {
               _loc11_ = UserVO(_loc8_.users[_loc20_]);
               if(_loc11_)
               {
                  _loc13_ = new _loc4_();
                  _loc1_ = new TeamRoleViewer(_loc9_,_loc23_,0,_loc13_,_loc8_);
                  _loc1_.SetUserVo(_loc11_);
                  _loc1_.updateFlag();
                  _loc1_.HideHp();
                  _loc23_ += _loc13_.width + 20;
                  if(_loc11_.haloResult)
                  {
                     _loc1_.UpdateWin(_loc11_.haloResult.win);
                  }
               }
               _loc20_++;
            }
            _loc9_.x = 940 / 2 - _loc9_.width / 2;
         }
         if(data.data.hasOwnProperty("drops") && data.data.drops.length > 0)
         {
            this._mc.mc_t1.visible = false;
            this._mc.btn_fhdt.visible = false;
            _loc31_ = data.data.drops;
            _loc22_ = 0;
            _loc17_ = 0;
            while(_loc17_ < _loc31_.length)
            {
               _loc10_ = _loc31_[_loc17_];
               _loc5_ = String(_loc10_.subType).split(";");
               _loc27_ = 0;
               while(_loc27_ < _loc5_.length)
               {
                  _loc18_ = _loc5_[_loc27_].split(",");
                  _loc22_ += _loc18_.length;
                  _loc27_++;
               }
               _loc17_++;
            }
            _loc19_ = 70 * (_loc22_ - 1);
            _loc19_ = -_loc19_ / 2;
            _loc19_ -= 35;
            _loc6_ = _ass.getClass("unionrewarditemicon") as Class;
            _loc32_ = 0;
            while(_loc32_ < _loc31_.length)
            {
               _loc12_ = _loc31_[_loc32_];
               _loc12_.count += "";
               _loc12_.subType += "";
               _loc5_ = _loc12_.type.split(";");
               _loc28_ = _loc12_.count.split(";");
               _loc7_ = _loc12_.subType.split(";");
               _loc16_ = 0;
               while(_loc16_ < _loc5_.length)
               {
                  _loc14_ = {
                     "count":_loc28_[_loc16_],
                     "subType":_loc7_[_loc16_],
                     "type":_loc5_[_loc16_]
                  };
                  if(_loc14_.subType == "spirit")
                  {
                     _loc14_.id = 101000002;
                  }
                  else if(_loc14_.subType == "unionMoney")
                  {
                     _loc14_.id = 101000003;
                  }
                  else if(_loc14_.subType == "trialStone")
                  {
                     _loc14_.id = 101000020;
                  }
                  else if(_loc14_.subType == "haloMoney")
                  {
                     _loc14_.id = 101000025;
                  }
                  _loc26_ = [_loc14_.id];
                  _loc2_ = [_loc14_.count];
                  _loc3_ = [_loc14_];
                  if(_loc14_.type == "item" || _loc14_.type == "equipment")
                  {
                     _loc26_ = String(_loc14_.subType).split(",");
                     _loc2_ = String(_loc28_[_loc16_]).split(",");
                     _loc3_ = [];
                     _loc30_ = 0;
                     while(_loc30_ < _loc26_.length)
                     {
                        _loc24_ = {};
                        _loc24_.id = Number(_loc26_[_loc30_]);
                        _loc24_.count = int(_loc2_[_loc30_]);
                        _loc24_.type = _loc14_.type;
                        _loc24_.subType = _loc24_.id;
                        _loc3_.push(_loc24_);
                        _loc30_++;
                     }
                  }
                  _loc29_ = 0;
                  while(_loc29_ < _loc3_.length)
                  {
                     _loc25_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
                     _loc15_ = new ItemVo();
                     _loc14_ = _loc3_[_loc29_];
                     _loc15_.setItemIdNum(_loc14_.id,_loc14_.count);
                     _loc25_.addPropByItemVo(_loc15_);
                     _loc25_.addEventListener("mouseOver",onPropBodyOver);
                     this._mc.addChild(_loc25_);
                     _loc25_.x = 940 / 2 + _loc19_ - 140;
                     _loc25_.y = 366;
                     _loc25_.alpha = 0;
                     TweenMax.to(_loc25_,0.4,{
                        "x":940 / 2 + _loc19_,
                        "alpha":1
                     });
                     _loc19_ += 70;
                     _loc29_++;
                  }
                  _loc16_++;
               }
               _loc32_++;
            }
         }
         else
         {
            this._mc.btn_bb.visible = false;
            this._mc.btn_getReward.visible = false;
            this._mc.btn_giveUpReward.visible = false;
            this._mc.mc_t2.visible = false;
            this._mc.mc_rewardbg.visible = false;
         }
      }
      
      private function failHalo() : void
      {
         var _loc9_:int = 0;
         var _loc6_:UserVO = null;
         var _loc7_:MovieClip = null;
         var _loc5_:TeamRoleViewer = null;
         var _loc8_:Class = AssetManager.getIns().getClass("mission","team_halo");
         var _loc3_:BattleLevelParam = BattleModelManager.getIns().levelInfo as BattleLevelParam;
         var _loc2_:Number = 0;
         var _loc1_:Number = 251;
         var _loc4_:Sprite = new Sprite();
         this._mc.addChild(_loc4_);
         _loc4_.x = _loc2_;
         _loc4_.y = _loc1_;
         if(_loc3_)
         {
            _loc9_ = 0;
            while(_loc9_ < _loc3_.users.length)
            {
               _loc6_ = UserVO(_loc3_.users[_loc9_]);
               if(_loc6_)
               {
                  _loc7_ = new _loc8_();
                  _loc5_ = new TeamRoleViewer(_loc4_,_loc2_,0,_loc7_,_loc3_);
                  _loc5_.SetUserVo(_loc6_);
                  _loc5_.updateFlag();
                  _loc5_.HideHp();
                  if(_loc6_.haloResult)
                  {
                     _loc5_.UpdateWin(_loc6_.haloResult.win);
                  }
                  _loc2_ += _loc7_.width + 20;
               }
               _loc9_++;
            }
            _loc4_.x = 940 / 2 - _loc4_.width / 2;
         }
      }
      
      private function winPetLeiTai() : void
      {
         var _loc11_:int = 0;
         var _loc4_:UserVO = null;
         var _loc8_:ResourceVO = null;
         var _loc9_:String = null;
         var _loc2_:IconBase = null;
         _loc11_ = 0;
         var _loc13_:int = 0;
         var _loc14_:MovieClip = null;
         _loc11_ = 0;
         _loc13_ = 0;
         _loc14_ = null;
         var _loc1_:int = 1;
         if(this.data.win == false)
         {
            _loc1_ = 2;
         }
         _mc.mc_win.gotoAndStop(_loc1_);
         var _loc3_:BattleLevelParam = BattleModelManager.getIns().levelInfo as BattleLevelParam;
         trace("winPetLeiTai");
         _mc.txt_name1 = createTxt(_mc.txt_name1,"left");
         _mc.txt_name1.text = _loc3_.Response.data[0].name.substr(0,6);
         _mc.txt_name2 = createTxt(_mc.txt_name2,"left");
         _mc.txt_name2.text = _loc3_.Response.data[1].name.substr(0,6);
         _loc11_ = 0;
         while(_loc11_ < _loc3_.Response.message.playerInfos.length)
         {
            _loc4_ = _loc3_.Response.message.playerInfos[_loc11_];
            _mc["mc_icon1_" + (_loc11_ + 1)].removeChildren();
            _loc8_ = null;
            if(_loc4_ is PetUserVO)
            {
               _loc8_ = PetUserVO(_loc4_).getResourceVo();
               _loc9_ = _loc8_.getIcon1Url();
               _loc2_ = new IconBase(_loc9_);
               _mc["mc_icon1_" + (_loc11_ + 1)].addChild(_loc2_);
            }
            _loc11_++;
         }
         var _loc15_:int = 0;
         var _loc7_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc3_.Response.data[0].pets.length)
         {
            if(_loc3_.Response.data[0].pets[_loc7_])
            {
               _loc15_ += _loc3_.Response.data[0].pets[_loc7_].fightPower;
            }
            _loc7_++;
         }
         var _loc5_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc3_.Response.data[1].pets.length)
         {
            if(_loc3_.Response.data[1].pets[_loc7_])
            {
               _loc5_ += _loc3_.Response.data[1].pets[_loc7_].fightPower;
            }
            _loc7_++;
         }
         var _loc6_:Array = _loc15_.toString().split("");
         var _loc10_:int = -10;
         var _loc12_:Class = _ass.getClass("zlsz") as Class;
         _loc11_ = 0;
         while(_loc11_ < _loc6_.length)
         {
            _loc13_ = int(_loc6_[_loc11_]);
            _loc14_ = new _loc12_();
            _loc14_.gotoAndStop(_loc13_ + 1);
            _loc14_.x = _loc10_;
            _loc14_.y = -13;
            _mc.mc_zl1.addChild(_loc14_);
            _loc10_ += 18;
            _loc11_++;
         }
         _loc6_ = _loc5_.toString().split("");
         _loc10_ = -10;
         _loc11_ = 0;
         while(_loc11_ < _loc6_.length)
         {
            _loc13_ = int(_loc6_[_loc11_]);
            _loc14_ = new _loc12_();
            _loc14_.gotoAndStop(_loc13_ + 1);
            _loc14_.x = _loc10_;
            _loc14_.y = -13;
            _mc.mc_zl2.addChild(_loc14_);
            _loc10_ += 18;
            _loc11_++;
         }
      }
      
      private function winXingDou() : void
      {
         var _loc6_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:PropBody = null;
         var _loc5_:ItemVo = null;
         var _loc9_:int = 0;
         var _loc1_:int = 0;
         var _loc8_:int = data.levelId;
         var _loc7_:LevelConfigVO = MazeDungeonManager.getIns().getLevelByID(_loc8_);
         SimpleTextLog.getIns().log2("l.closeType=",_loc7_.closeType);
         _mc.removeChild(_mc.mc_star);
         _mc.removeChild(_mc.mc_openbox);
         if(_mc.mc_props && _mc.contains(_mc.mc_props))
         {
            _mc.mc_props.gotoAndStop(1);
            _mc.removeChild(_mc.mc_props);
         }
         if(_mc.btn_bb)
         {
            _mc.btn_bb.visible = false;
         }
         if(_loc7_.closeType == 4)
         {
            _loc6_ = data.data.rewardList;
            _loc10_ = 0;
            if(_loc6_)
            {
               _loc11_ = 0;
               while(_loc11_ < _loc6_.length)
               {
                  _loc4_ = _loc6_[_loc11_];
                  _loc2_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
                  _loc5_ = new ItemVo();
                  _loc5_.setItemIdNum(_loc4_.subType,_loc4_.count);
                  _loc2_.addPropByItemVo(_loc5_);
                  _loc2_.addEventListener("mouseOver",onPropBodyOver);
                  _loc2_.x = _loc10_;
                  _loc2_.y = 0;
                  _loc2_.data = _loc4_;
                  _loc2_.data.ind = _loc11_;
                  _loc10_ += 98;
                  _mc.mc_maze.mc.addChild(_loc2_);
                  _mc.mc_maze.mc["propBody" + (_loc11_ + 1)] = _loc2_;
                  _mc.mc_maze.mc["b" + (_loc11_ + 1)].addEventListener("click",onMazePclick);
                  _loc11_++;
               }
            }
         }
         var _loc3_:int = 0;
         if(data.data.hasOwnProperty("consume"))
         {
            _loc9_ = 0;
            while(_loc9_ < data.data.consume.length)
            {
               if(String(data.data.consume[_loc9_].subType) == "101")
               {
                  _loc3_ = int(data.data.consume[_loc9_].count);
                  break;
               }
               _loc9_++;
            }
         }
         _mc.mc_maze.mc.txt_tili.text = "-" + _loc3_;
         _loc3_ = 0;
         if(data.data.hasOwnProperty("give"))
         {
            _loc1_ = 0;
            while(_loc1_ < data.data.give.length)
            {
               if(String(data.data.give[_loc1_].subType) == "100")
               {
                  _loc3_ = int(data.data.give[_loc1_].count);
                  break;
               }
               _loc1_++;
            }
         }
         _mc.mc_maze.mc.txt_coin.text = "" + _loc3_;
      }
      
      private function winChapter() : void
      {
         var _loc6_:Class = null;
         var _loc3_:MovieClip = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc4_:Object = null;
         var _loc1_:PropBody = null;
         var _loc5_:ItemVo = null;
         _mc.addEventListener("enterFrame",onE);
         var _loc12_:Number = 0;
         var _loc8_:int = 20;
         _startmcs = [];
         var _loc9_:int = this.data.levelId;
         dg = DungeonGradeProxy.getConfigById(_loc9_,true);
         if(dg.star_complete > 0)
         {
            _loc6_ = _ass.getClass("scomple") as Class;
            _loc3_ = new _loc6_();
            _loc3_.x = _loc12_;
            _loc3_.s = data.win;
            _mc.mc_star.mc.addChild(_loc3_);
            _loc12_ += _loc3_.width + _loc8_;
            _startmcs.push(_loc3_);
         }
         if(dg.star_time > 0)
         {
            _loc6_ = _ass.getClass("stime") as Class;
            _loc3_ = new _loc6_();
            _loc3_.x = _loc12_;
            _loc3_.s = data.time <= dg.star_time ? true : false;
            _mc.mc_star.mc.addChild(_loc3_);
            _loc12_ += _loc3_.width + _loc8_;
            _startmcs.push(_loc3_);
            ArrayUtils.arrayToNumberMc(String(dg.star_time).split(""),[_loc3_.n0,_loc3_.n1,_loc3_.n2]);
         }
         if(dg.star_hpPercent > 0)
         {
            _loc6_ = _ass.getClass("shp") as Class;
            _loc3_ = new _loc6_();
            _loc3_.x = _loc12_;
            _loc3_.s = data.hpPer >= dg.star_hpPercent ? true : false;
            _mc.mc_star.mc.addChild(_loc3_);
            _loc12_ += _loc3_.width + _loc8_;
            _startmcs.push(_loc3_);
            ArrayUtils.arrayToNumberMc((String(int(dg.star_hpPercent * 100))).split(""),[_loc3_.n0,_loc3_.n1,_loc3_.n2]);
         }
         if(dg.star_hitCombo > 0)
         {
            _loc6_ = _ass.getClass("shit") as Class;
            _loc3_ = new _loc6_();
            _loc3_.x = _loc12_;
            _loc3_.s = data.hitComboMax >= dg.star_hitCombo ? true : false;
            _mc.mc_star.mc.addChild(_loc3_);
            _loc12_ += _loc3_.width + _loc8_;
            _startmcs.push(_loc3_);
            ArrayUtils.arrayToNumberMc(String(dg.star_hitCombo).split(""),[_loc3_.n0,_loc3_.n1,_loc3_.n2]);
         }
         _loc10_ = 0;
         while(_loc10_ < _startmcs.length)
         {
            _startmcs[_loc10_].x -= _loc12_ / 2;
            _loc10_++;
         }
         var _loc7_:Array = this.data.rewardItems as Array;
         var _loc2_:HBox = new HBox();
         _mc.mc_items.addChild(_loc2_);
         _loc11_ = 0;
         while(_loc11_ < _loc7_.length)
         {
            _loc4_ = _loc7_[_loc11_];
            if(_loc4_.subType == "chapterRoleEXP" && _loc4_.type == "coin")
            {
               _mc.mc_items.txt_exp.text = "EXP：" + _loc4_.count;
            }
            else
            {
               _loc1_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
               _loc5_ = new ItemVo();
               _loc5_.setItemIdNum(_loc4_.subType,_loc4_.count);
               _loc1_.addPropByItemVo(_loc5_);
               _loc1_.addEventListener("mouseOver",onPropBodyOver);
               _loc1_.data = _loc4_;
               _loc1_.data.ind = _loc11_;
               _loc1_.y = -30;
               _loc2_.addChild(_loc1_);
            }
            _loc11_++;
         }
         _loc2_.x = -_loc2_.width / 2;
      }
      
      protected function onMazePclick(param1:MouseEvent) : void
      {
         var _loc5_:WarnBar = null;
         if(_hasMazeClick)
         {
            return;
         }
         _hasMazeClick = true;
         var _loc4_:String = param1.currentTarget.name.slice(1);
         var _loc2_:* = _mc.mc_maze.mc["propBody" + _loc4_];
         var _loc3_:Boolean = MazeDungeonManager.getIns().hasMaxLev(_loc2_.data);
         if(_loc3_)
         {
            _loc5_ = CreateComponent.createWarnBar(null,463);
            _loc5_.newAddEventListener("sure",onSureMazeClick);
            _loc5_.cancelFunction = onCancleMazeClick;
            _loc5_.dataObj = _loc2_;
         }
         else
         {
            MazeDungeonManager.getIns().ChooseReward({"index":_loc2_.data.ind},onMazechooseRewardBack);
         }
      }
      
      private function onCancleMazeClick() : void
      {
         _hasMazeClick = false;
      }
      
      private function onSureMazeClick(param1:MoonEvent) : void
      {
         var _loc2_:WarnBar = param1.currentTarget as WarnBar;
         _loc2_.newRemoveEventListener("sure",onSureMazeClick);
         MazeDungeonManager.getIns().ChooseReward({"index":_loc2_.dataObj.data.ind},onMazechooseRewardBack);
      }
      
      private function onMazechooseRewardBack(param1:Object) : void
      {
         param1;
         if(param1.code == 200)
         {
            _mc.mc_maze.filters = [Filter.grayFilter];
            CreateComponent.createAutoWarnBar("领取成功！");
            this.mouseEnabled = this.mouseChildren = false;
            setTimeout(this.onbtn_fhdtClick,1000,null);
         }
         else
         {
            _hasMazeClick = false;
         }
      }
      
      protected function onBtnReportClick(param1:MouseEvent) : void
      {
         var _loc2_:IMediator = null;
         if(ReportPVPView.HasReport == false)
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveMediator("uilayer");
            new ReportPVPView(this.data,_loc2_.getViewComponent() as DisplayObjectContainer);
         }
         else
         {
            CreateComponent.createAutoWarnBar("你已举报过了");
         }
      }
      
      protected function onBtnReportClick2(param1:MouseEvent) : void
      {
         var uivm:IMediator;
         var event:MouseEvent = param1;
         var callBack:* = function(param1:Object):void
         {
            b.visible = false;
         };
         var b:SimpleButton = event.currentTarget as SimpleButton;
         var name:String = b.name;
         var names:Array = name.split(",");
         var data:Object = {"pvp2":{}};
         data.pvp2["other"] = {
            "name":names[0],
            "uid":names[1]
         };
         uivm = ApplicationFacade.getInstance().retrieveMediator("uilayer");
         new ReportPVPView(data,uivm.getViewComponent() as DisplayObjectContainer,0,0,callBack);
      }
      
      protected function onBtnCopyCode(param1:MouseEvent) : void
      {
         System.setClipboard(this._mc["txt_videoCode"].text);
         CreateComponent.createAutoWarnBar("复制成功!");
      }
      
      private function winFu() : void
      {
         var _loc3_:int = 2;
         _loc3_ = data.hpPer + 1;
         _mc.mc_cenhao.gotoAndStop(_loc3_);
         var _loc2_:int = GameFrame.battleModelManager.levelInfo.score;
         var _loc1_:VIPVo = VipModelManager.getIns().vipVo;
         if(_loc1_ && _loc1_.id > 0)
         {
            _loc2_ += Math.ceil(GameFrame.battleModelManager.levelInfo.score * _loc1_.flsIntegral);
         }
         _mc.txt_all.txt_f.txt_f = createTxt(_mc.txt_all.txt_f.txt_f,"left");
         _mc.txt_all.txt_f.txt_f.width = 500;
         var _loc4_:BuffRewardConfigVO = BuffRewardProxy.getConfigById(GameFrame.battleModelManager.levelInfo.Config.id);
         var _loc6_:BuffSceneConfigVo = _loc4_.getBuffSceneConfigVo(_loc2_);
         var _loc5_:Number = 0;
         if(_loc6_)
         {
            _loc5_ = _loc6_.buffEffect;
         }
         _loc5_ *= 100;
         _mc.txt_all.txt_f.txt_f.text = "福星积分" + GameFrame.battleModelManager.levelInfo.score;
         if(_loc1_ && _loc1_.id > 0)
         {
            _mc.txt_all.txt_f.txt_f.text += "     +" + Math.ceil(GameFrame.battleModelManager.levelInfo.score * _loc1_.flsIntegral) + "(VIP" + _loc1_.id + "加成" + _loc1_.flsIntegral * 100 + "%)";
            GameFrame.battleModelManager.levelInfo.addScore(Math.ceil(GameFrame.battleModelManager.levelInfo.score * _loc1_.flsIntegral));
         }
         _mc.txt_all.txt_d.txt_d.text = "掉宝率加成" + _loc5_ + "%";
         _mc.txt_all.txt_combox.txt_combox.text = "最高连击 " + this.data.hitComboMax;
      }
      
      private function winLu() : void
      {
         var _loc3_:int = 2;
         _loc3_ = data.hpPer + 1;
         _mc.mc_cenhao.gotoAndStop(_loc3_);
         var _loc2_:int = GameFrame.battleModelManager.levelInfo.score;
         var _loc1_:VIPVo = VipModelManager.getIns().vipVo;
         if(_loc1_ && _loc1_.id > 0)
         {
            _loc2_ += Math.ceil(GameFrame.battleModelManager.levelInfo.score * _loc1_.flsIntegral);
         }
         _mc.txt_all.txt_f.txt_f = createTxt(_mc.txt_all.txt_f.txt_f,"left");
         _mc.txt_all.txt_f.txt_f.width = 500;
         var _loc4_:BuffRewardConfigVO = BuffRewardProxy.getConfigById(GameFrame.battleModelManager.levelInfo.Config.id);
         var _loc6_:BuffSceneConfigVo = _loc4_.getBuffSceneConfigVo(_loc2_);
         var _loc5_:Number = 0;
         if(_loc6_)
         {
            _loc5_ = _loc6_.buffEffect;
         }
         _loc5_ *= 100;
         _mc.txt_all.txt_f.txt_f.text = "禄星积分" + GameFrame.battleModelManager.levelInfo.score;
         if(_loc1_ && _loc1_.id > 0)
         {
            _mc.txt_all.txt_f.txt_f.text += "     +" + Math.ceil(GameFrame.battleModelManager.levelInfo.score * _loc1_.flsIntegral) + "(VIP" + _loc1_.id + "加成" + _loc1_.flsIntegral * 100 + "%)";
            GameFrame.battleModelManager.levelInfo.addScore(Math.ceil(GameFrame.battleModelManager.levelInfo.score * _loc1_.flsIntegral));
         }
         _mc.txt_all.txt_d.txt_d.text = "灵魂加成" + _loc5_ + "%";
         _mc.txt_all.txt_combox.txt_combox.text = "最高连击 " + this.data.hitComboMax;
      }
      
      private function winShou() : void
      {
         var _loc3_:int = 2;
         _loc3_ = data.hpPer + 1;
         _mc.mc_cenhao.gotoAndStop(_loc3_);
         var _loc2_:int = GameFrame.battleModelManager.levelInfo.score;
         var _loc1_:VIPVo = VipModelManager.getIns().vipVo;
         if(_loc1_ && _loc1_.id > 0)
         {
            _loc2_ += Math.ceil(GameFrame.battleModelManager.levelInfo.score * _loc1_.flsIntegral);
         }
         _mc.txt_all.txt_f.txt_f = createTxt(_mc.txt_all.txt_f.txt_f,"left");
         _mc.txt_all.txt_f.txt_f.width = 500;
         var _loc4_:BuffRewardConfigVO = BuffRewardProxy.getConfigById(GameFrame.battleModelManager.levelInfo.Config.id);
         var _loc6_:BuffSceneConfigVo = _loc4_.getBuffSceneConfigVo(_loc2_);
         var _loc5_:Number = 0;
         if(_loc6_)
         {
            _loc5_ = _loc6_.buffEffect;
         }
         _loc5_ *= 100;
         _mc.txt_all.txt_f.txt_f.text = "寿星积分" + GameFrame.battleModelManager.levelInfo.score;
         if(_loc1_ && _loc1_.id > 0)
         {
            _mc.txt_all.txt_f.txt_f.text += "     +" + Math.ceil(GameFrame.battleModelManager.levelInfo.score * _loc1_.flsIntegral) + "(VIP" + _loc1_.id + "加成" + _loc1_.flsIntegral * 100 + "%)";
            GameFrame.battleModelManager.levelInfo.addScore(Math.ceil(GameFrame.battleModelManager.levelInfo.score * _loc1_.flsIntegral));
         }
         _mc.txt_all.txt_d.txt_d = createTxt(_mc.txt_all.txt_d.txt_d,"left");
         _mc.txt_all.txt_d.txt_d.text = "经验加成" + _loc5_ + "%";
         _mc.txt_all.txt_combox.txt_combox.text = " ";
      }
      
      private function winUnionBoss() : void
      {
         var _loc18_:int;
         var _loc1_:Object;
         var _loc16_:MovieClip;
         var _loc27_:Array;
         var _loc19_:int;
         var _loc15_:int;
         var _loc9_:Object;
         var _loc6_:Array;
         var _loc23_:int;
         var _loc14_:Array;
         var _loc17_:int;
         var _loc7_:Class;
         var _loc28_:int;
         var _loc10_:Object;
         var _loc24_:Array;
         var _loc8_:Array;
         var _loc13_:int;
         var _loc11_:Object;
         var _loc22_:Array;
         var _loc2_:Array;
         var _loc3_:Array;
         var _loc26_:int;
         var _loc20_:Object;
         var _loc25_:int;
         var _loc21_:PropBody;
         var _loc12_:ItemVo;
         var _loc5_:Class;
         var _loc4_:int;
         ensureBossReturnButton("UB_ENTRY");
         setTimeout(function():void
         {
            ensureBossReturnButton("UB_DELAY1");
         },900);
         setTimeout(function():void
         {
            ensureBossReturnButton("UB_DELAY2");
         },2200);
         _loc18_ = 0;
         _loc1_ = null;
         _loc16_ = null;
         _loc27_ = null;
         _loc19_ = 0;
         _loc15_ = 0;
         _loc9_ = null;
         _loc6_ = null;
         _loc23_ = 0;
         _loc14_ = null;
         _loc17_ = 0;
         _loc7_ = null;
         _loc28_ = 0;
         _loc10_ = null;
         _loc6_ = null;
         _loc24_ = null;
         _loc8_ = null;
         _loc13_ = 0;
         _loc11_ = null;
         _loc22_ = null;
         _loc2_ = null;
         _loc3_ = null;
         _loc26_ = 0;
         _loc20_ = null;
         _loc25_ = 0;
         _loc21_ = null;
         _loc12_ = null;
         data.unionBoss;
         _mc.txt_intro = createTxt(_mc.txt_intro,null);
         _mc.txt_intro.text = data.unionBoss.txtIntro;
         _loc5_ = _ass.getClass("unionbossrewarditem") as Class;
         _loc4_ = 218;
         _loc18_ = 0;
         while(_loc18_ < data.unionBoss.rewards.length)
         {
            _loc1_ = data.unionBoss.rewards[_loc18_];
            _loc16_ = new _loc5_();
            if(_loc1_.type == 1)
            {
               _loc16_.mc_item.mc_pm.visible = false;
               _loc16_.mc_item.mc_js.visible = false;
               _loc16_.mc_item.mc_cy.txt.text = _loc1_.text;
            }
            else if(_loc1_.type == 2)
            {
               _loc16_.mc_item.mc_cy.visible = false;
               _loc16_.mc_item.mc_js.visible = false;
               _loc16_.mc_item.mc_pm.txt.text = _loc1_.text;
            }
            else if(_loc1_.type == 3)
            {
               _loc16_.mc_item.mc_pm.visible = false;
               _loc16_.mc_item.mc_cy.visible = false;
            }
            _loc27_ = _loc1_.props;
            _loc19_ = 0;
            _loc15_ = 0;
            while(_loc15_ < _loc27_.length)
            {
               _loc9_ = _loc27_[_loc15_];
               _loc6_ = String(_loc9_.subType).split(";");
               _loc23_ = 0;
               while(_loc23_ < _loc6_.length)
               {
                  _loc14_ = _loc6_[_loc23_].split(",");
                  _loc19_ += _loc14_.length;
                  _loc23_++;
               }
               _loc15_++;
            }
            _loc17_ = 70 * (_loc19_ - 1);
            _loc17_ = -_loc17_ / 2;
            _loc7_ = _ass.getClass("unionrewarditemicon") as Class;
            _loc28_ = 0;
            while(_loc28_ < _loc27_.length)
            {
               _loc10_ = _loc27_[_loc28_];
               _loc10_.count += "";
               _loc10_.subType += "";
               _loc6_ = _loc10_.type.split(";");
               _loc24_ = _loc10_.count.split(";");
               _loc8_ = _loc10_.subType.split(";");
               _loc13_ = 0;
               while(_loc13_ < _loc6_.length)
               {
                  _loc11_ = {
                     "count":_loc24_[_loc13_],
                     "subType":_loc8_[_loc13_],
                     "type":_loc6_[_loc13_]
                  };
                  if(_loc11_.subType == "spirit")
                  {
                     _loc11_.id = 101000002;
                  }
                  else if(_loc11_.subType == "unionMoney")
                  {
                     _loc11_.id = 101000003;
                  }
                  _loc22_ = [_loc11_.id];
                  _loc2_ = [_loc11_.count];
                  _loc3_ = [_loc11_];
                  if(_loc11_.type == "item")
                  {
                     _loc22_ = String(_loc11_.subType).split(",");
                     _loc2_ = String(_loc24_[_loc13_]).split(",");
                     _loc3_ = [];
                     _loc26_ = 0;
                     while(_loc26_ < _loc22_.length)
                     {
                        _loc20_ = {};
                        _loc20_.id = Number(_loc22_[_loc26_]);
                        _loc20_.count = int(_loc2_[_loc26_]);
                        _loc20_.type = _loc11_.type;
                        _loc20_.subType = _loc20_.id;
                        _loc3_.push(_loc20_);
                        _loc26_++;
                     }
                  }
                  _loc25_ = 0;
                  while(_loc25_ < _loc3_.length)
                  {
                     _loc21_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
                     _loc12_ = new ItemVo();
                     _loc11_ = _loc3_[_loc25_];
                     _loc12_.setItemIdNum(_loc11_.id,_loc11_.count);
                     _loc21_.addPropByItemVo(_loc12_);
                     _loc21_.addEventListener("mouseOver",onPropBodyOver);
                     _loc16_.mc_item.addChild(_loc21_);
                     _loc21_.x = 206 + _loc17_;
                     _loc21_.y = 37;
                     _loc17_ += 70;
                     _loc25_++;
                  }
                  _loc13_++;
               }
               _loc28_++;
            }
            _mc.addChild(_loc16_);
            _loc16_.x = 0;
            _loc16_.y = _loc4_;
            _loc4_ += 102;
            _loc18_++;
         }
         _loc4_ += 10;
         TweenMax.to(_mc.btn_fhdt,1,{"y":_loc4_});
         TweenMax.to(_mc.mc_rewardtip,1,{
            "delay":1,
            "y":_loc4_ + 6
         });
         ensureBossReturnButton("UB_END_y" + _loc4_);
      }
      
      private function govRetProbe(s:String) : void
      {
         try
         {
            new URLLoader().load(new URLRequest("__zm5sp/" + s));
         }
         catch(e:Error)
         {
         }
      }
      
      private function ensureBossReturnButton(tag:String) : void
      {
         var tf:TextField;
         var ok:Boolean = false;
         govRetProbe("GOV_RET_" + tag);
         try
         {
            if(_mc.btn_fhdt)
            {
               _mc.btn_fhdt.visible = true;
               _mc.btn_fhdt.alpha = 1;
               _mc.btn_fhdt.mouseEnabled = true;
               _mc.btn_fhdt.mouseChildren = true;
               if(_mc.btn_fhdt.y > 430)
               {
                  TweenMax.killTweensOf(_mc.btn_fhdt);
                  _mc.btn_fhdt.y = 430;
               }
               _mc.btn_fhdt.removeEventListener("click",onbtn_fhdtClick);
               _mc.btn_fhdt.addEventListener("click",onbtn_fhdtClick);
               ok = true;
            }
         }
         catch(e:Error)
         {
            govRetProbe("GOV_RET_ERR_A" + e.errorID + "_" + encodeURIComponent(e.message).slice(0,100));
         }
         try
         {
            if(_mc.btn_fhdt2)
            {
               _mc.btn_fhdt2.visible = true;
               _mc.btn_fhdt2.alpha = 1;
               _mc.btn_fhdt2.mouseEnabled = true;
               _mc.btn_fhdt2.removeEventListener("click",onbtn_fhdtClick);
               _mc.btn_fhdt2.addEventListener("click",onbtn_fhdtClick);
               ok = true;
            }
         }
         catch(e:Error)
         {
            govRetProbe("GOV_RET_ERR_B" + e.errorID + "_" + encodeURIComponent(e.message).slice(0,100));
         }
         try
         {
            if(_mc.mc_btns && _mc.mc_btns.btn_fhdt)
            {
               _mc.mc_btns.btn_fhdt.visible = true;
               _mc.mc_btns.btn_fhdt.alpha = 1;
               _mc.mc_btns.btn_fhdt.mouseEnabled = true;
               _mc.mc_btns.btn_fhdt.removeEventListener("click",onbtn_fhdtClick);
               _mc.mc_btns.btn_fhdt.addEventListener("click",onbtn_fhdtClick);
               ok = true;
            }
         }
         catch(e:Error)
         {
            govRetProbe("GOV_RET_ERR_C" + e.errorID + "_" + encodeURIComponent(e.message).slice(0,100));
         }
         if(!ok)
         {
            try
            {
               if(!_zm5FallbackReturn || !_zm5FallbackReturn.parent)
               {
                  _zm5FallbackReturn = new Sprite();
                  _zm5FallbackReturn.graphics.beginFill(0,0.75);
                  _zm5FallbackReturn.graphics.drawRect(-66,-20,132,40);
                  _zm5FallbackReturn.graphics.endFill();
                  tf = new TextField();
                  tf.text = "返回游戏";
                  tf.textColor = 16777215;
                  tf.width = 132;
                  tf.height = 40;
                  tf.x = -66;
                  tf.y = -14;
                  tf.mouseEnabled = false;
                  _zm5FallbackReturn.addChild(tf);
                  _zm5FallbackReturn.x = 341.5;
                  _zm5FallbackReturn.y = 430;
                  _zm5FallbackReturn.addEventListener("click",onbtn_fhdtClick);
                  _mc.addChild(_zm5FallbackReturn);
               }
               _zm5FallbackReturn.visible = true;
               _zm5FallbackReturn.alpha = 1;
               _zm5FallbackReturn.mouseEnabled = true;
               govRetProbe("GOV_RET_FALLBACK_" + tag);
            }
            catch(e:Error)
            {
               govRetProbe("GOV_RET_ERR_F" + e.errorID + "_" + encodeURIComponent(e.message).slice(0,100));
            }
         }
      }
      
      private function winWorldBoss() : void
      {
         var _loc18_:int;
         var _loc1_:Object;
         var _loc16_:MovieClip;
         var _loc27_:Array;
         var _loc19_:int;
         var _loc15_:int;
         var _loc9_:Object;
         var _loc6_:Array;
         var _loc23_:int;
         var _loc14_:Array;
         var _loc17_:int;
         var _loc7_:Class;
         var _loc28_:int;
         var _loc10_:Object;
         var _loc24_:Array;
         var _loc8_:Array;
         var _loc13_:int;
         var _loc11_:Object;
         var _loc22_:Array;
         var _loc2_:Array;
         var _loc3_:Array;
         var _loc26_:int;
         var _loc20_:Object;
         var _loc25_:int;
         var _loc21_:PropBody;
         var _loc12_:ItemVo;
         var _loc5_:Class;
         var _loc4_:int;
         ensureBossReturnButton("WB_ENTRY");
         setTimeout(function():void
         {
            ensureBossReturnButton("WB_DELAY1");
         },900);
         setTimeout(function():void
         {
            ensureBossReturnButton("WB_DELAY2");
         },2200);
         _loc18_ = 0;
         _loc1_ = null;
         _loc16_ = null;
         _loc27_ = null;
         _loc19_ = 0;
         _loc15_ = 0;
         _loc9_ = null;
         _loc6_ = null;
         _loc23_ = 0;
         _loc14_ = null;
         _loc17_ = 0;
         _loc7_ = null;
         _loc28_ = 0;
         _loc10_ = null;
         _loc6_ = null;
         _loc24_ = null;
         _loc8_ = null;
         _loc13_ = 0;
         _loc11_ = null;
         _loc22_ = null;
         _loc2_ = null;
         _loc3_ = null;
         _loc26_ = 0;
         _loc20_ = null;
         _loc25_ = 0;
         _loc21_ = null;
         _loc12_ = null;
         data.worldBoss;
         _mc.mc_norewardtip.visible = false;
         _mc.mc_rewardtip.visible = false;
         _mc.txt_intro = createTxt(_mc.txt_intro,null);
         _mc.txt_intro.text = data.worldBoss.txtIntro;
         _loc5_ = _ass.getClass("unionbossrewarditem") as Class;
         _loc4_ = 228;
         if(data.worldBoss.rewards.length == 0)
         {
            _mc.mc_norewardtip.visible = true;
         }
         else
         {
            _mc.mc_rewardtip.visible = true;
         }
         _loc18_ = 0;
         while(_loc18_ < data.worldBoss.rewards.length)
         {
            _loc1_ = data.worldBoss.rewards[_loc18_];
            _loc16_ = new _loc5_();
            if(_loc1_.type == 1)
            {
               _loc16_.mc_item.mc_pm.visible = false;
               _loc16_.mc_item.mc_js.visible = false;
               _loc16_.mc_item.mc_cy.txt.text = _loc1_.text;
            }
            else if(_loc1_.type == 2)
            {
               _loc16_.mc_item.mc_cy.visible = false;
               _loc16_.mc_item.mc_js.visible = false;
               _loc16_.mc_item.mc_pm.txt.text = _loc1_.text;
            }
            else if(_loc1_.type == 3)
            {
               _loc16_.mc_item.mc_pm.visible = false;
               _loc16_.mc_item.mc_cy.visible = false;
            }
            _loc27_ = _loc1_.props;
            _loc19_ = 0;
            _loc15_ = 0;
            while(_loc15_ < _loc27_.length)
            {
               _loc9_ = _loc27_[_loc15_];
               _loc6_ = String(_loc9_.subType).split(";");
               _loc23_ = 0;
               while(_loc23_ < _loc6_.length)
               {
                  _loc14_ = _loc6_[_loc23_].split(",");
                  _loc19_ += _loc14_.length;
                  _loc23_++;
               }
               _loc15_++;
            }
            _loc17_ = 70 * (_loc19_ - 1);
            _loc17_ = -_loc17_ / 2;
            _loc7_ = _ass.getClass("unionrewarditemicon") as Class;
            _loc28_ = 0;
            while(_loc28_ < _loc27_.length)
            {
               _loc10_ = _loc27_[_loc28_];
               _loc10_.count += "";
               _loc10_.subType += "";
               _loc6_ = _loc10_.type.split(";");
               _loc24_ = _loc10_.count.split(";");
               _loc8_ = _loc10_.subType.split(";");
               _loc13_ = 0;
               while(_loc13_ < _loc6_.length)
               {
                  _loc11_ = {
                     "count":_loc24_[_loc13_],
                     "subType":_loc8_[_loc13_],
                     "type":_loc6_[_loc13_]
                  };
                  if(_loc11_.subType == "spirit")
                  {
                     _loc11_.id = 101000002;
                  }
                  else if(_loc11_.subType == "unionMoney")
                  {
                     _loc11_.id = 101000003;
                  }
                  _loc22_ = [_loc11_.id];
                  _loc2_ = [_loc11_.count];
                  _loc3_ = [_loc11_];
                  if(_loc11_.type == "item" || _loc11_.type == "formationFlag")
                  {
                     _loc22_ = String(_loc11_.subType).split(",");
                     _loc2_ = String(_loc24_[_loc13_]).split(",");
                     _loc3_ = [];
                     _loc26_ = 0;
                     while(_loc26_ < _loc22_.length)
                     {
                        _loc20_ = {};
                        _loc20_.id = Number(_loc22_[_loc26_]);
                        _loc20_.count = int(_loc2_[_loc26_]);
                        _loc20_.type = _loc11_.type;
                        _loc20_.subType = _loc20_.id;
                        _loc3_.push(_loc20_);
                        _loc26_++;
                     }
                  }
                  _loc25_ = 0;
                  while(_loc25_ < _loc3_.length)
                  {
                     _loc21_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
                     _loc12_ = new ItemVo();
                     _loc11_ = _loc3_[_loc25_];
                     _loc12_.setItemIdNum(_loc11_.id,_loc11_.count);
                     _loc21_.addPropByItemVo(_loc12_);
                     _loc21_.addEventListener("mouseOver",onPropBodyOver);
                     _loc16_.mc_item.addChild(_loc21_);
                     _loc21_.x = 206 + _loc17_;
                     _loc21_.y = 47;
                     _loc17_ += 70;
                     _loc25_++;
                  }
                  _loc13_++;
               }
               _loc28_++;
            }
            _mc.addChild(_loc16_);
            _loc16_.x = 0;
            _loc16_.y = _loc4_;
            _loc4_ += 102;
            _loc18_++;
         }
         _loc4_ += 15;
         TweenMax.to(_mc.mc_rewardtip,1,{"y":_loc4_ + 6});
         TweenMax.to(_mc.mc_norewardtip,1,{"y":_loc4_ + 6});
         _loc4_ += 40;
         TweenMax.to(_mc.btn_fhdt,1,{"y":_loc4_});
         ensureBossReturnButton("WB_END_y" + _loc4_);
      }
      
      private function winPetTower() : void
      {
         var _loc22_:Array = null;
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc1_:Object = null;
         var _loc18_:Array = null;
         var _loc15_:int = 0;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc19_:Class = null;
         var _loc23_:int = 0;
         var _loc2_:Object = null;
         _loc18_ = null;
         var _loc16_:Array = null;
         var _loc20_:Array = null;
         var _loc7_:int = 0;
         var _loc4_:Object = null;
         var _loc14_:Array = null;
         var _loc3_:Array = null;
         var _loc6_:Array = null;
         var _loc21_:int = 0;
         var _loc12_:Object = null;
         var _loc17_:int = 0;
         var _loc13_:PropBody = null;
         var _loc5_:ItemVo = null;
         _mc.removeChild(_mc.mc_star);
         _mc.removeChild(_mc.mc_openbox);
         if(_mc.mc_props && _mc.contains(_mc.mc_props))
         {
            _mc.mc_props.gotoAndStop(1);
            _mc.removeChild(_mc.mc_props);
         }
         if(_mc.mcBtns)
         {
            _mc.mcBtns.mcN.visible = false;
            _mc.mcBtns.mc.visible = true;
            if(PetTowerManager.getIns().currentFightLevelVo && !PetTowerManager.getIns().currentFightLevelVo.isLastStage)
            {
               _mc.mcBtns.mc.visible = false;
               _mc.mcBtns.mcN.visible = true;
               _mc.addEventListener("enterFrame",onPetTowerE);
            }
         }
         if(data.data.hasOwnProperty("give"))
         {
            _loc22_ = data.data.give;
            _loc11_ = 0;
            _loc8_ = 0;
            while(_loc8_ < _loc22_.length)
            {
               _loc1_ = _loc22_[_loc8_];
               _loc18_ = String(_loc1_.subType).split(";");
               _loc15_ = 0;
               while(_loc15_ < _loc18_.length)
               {
                  _loc9_ = _loc18_[_loc15_].split(",");
                  _loc11_ += _loc9_.length;
                  _loc15_++;
               }
               _loc8_++;
            }
            _loc10_ = 70 * (_loc11_ - 1);
            _loc10_ = -_loc10_ / 2;
            _loc10_ -= 35;
            _loc19_ = _ass.getClass("unionrewarditemicon") as Class;
            _loc23_ = 0;
            while(_loc23_ < _loc22_.length)
            {
               _loc2_ = _loc22_[_loc23_];
               _loc2_.count += "";
               _loc2_.subType += "";
               _loc18_ = _loc2_.type.split(";");
               _loc16_ = _loc2_.count.split(";");
               _loc20_ = _loc2_.subType.split(";");
               _loc7_ = 0;
               while(_loc7_ < _loc18_.length)
               {
                  _loc4_ = {
                     "count":_loc16_[_loc7_],
                     "subType":_loc20_[_loc7_],
                     "type":_loc18_[_loc7_]
                  };
                  if(_loc4_.subType == "spirit")
                  {
                     _loc4_.id = 101000002;
                  }
                  else if(_loc4_.subType == "unionMoney")
                  {
                     _loc4_.id = 101000003;
                  }
                  else if(_loc4_.subType == "trialStone")
                  {
                     _loc4_.id = 101000020;
                  }
                  else if(_loc4_.subType == "lingyu")
                  {
                     _loc4_.id = 101000029;
                  }
                  _loc14_ = [_loc4_.id];
                  _loc3_ = [_loc4_.count];
                  _loc6_ = [_loc4_];
                  if(_loc4_.type == "item" || _loc4_.type == "equipment")
                  {
                     _loc14_ = String(_loc4_.subType).split(",");
                     _loc3_ = String(_loc16_[_loc7_]).split(",");
                     _loc6_ = [];
                     _loc21_ = 0;
                     while(_loc21_ < _loc14_.length)
                     {
                        _loc12_ = {};
                        _loc12_.id = Number(_loc14_[_loc21_]);
                        _loc12_.count = int(_loc3_[_loc21_]);
                        _loc12_.type = _loc4_.type;
                        _loc12_.subType = _loc12_.id;
                        _loc6_.push(_loc12_);
                        _loc21_++;
                     }
                  }
                  _loc17_ = 0;
                  while(_loc17_ < _loc6_.length)
                  {
                     _loc13_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
                     _loc5_ = new ItemVo();
                     _loc4_ = _loc6_[_loc17_];
                     _loc5_.setItemIdNum(_loc4_.id,_loc4_.count);
                     _loc13_.addPropByItemVo(_loc5_);
                     _loc13_.addEventListener("mouseOver",onPropBodyOver);
                     this._mc.addChild(_loc13_);
                     _loc13_.x = 940 / 2 + _loc10_ - 140;
                     _loc13_.y = 280;
                     _loc13_.alpha = 0;
                     TweenMax.to(_loc13_,0.4,{
                        "x":940 / 2 + _loc10_,
                        "y":280,
                        "alpha":1
                     });
                     _loc10_ += 70;
                     _loc17_++;
                  }
                  _loc7_++;
               }
               _loc23_++;
            }
         }
      }
      
      protected function onPetTowerE(param1:Event) : void
      {
         if(_mc.currentFrame >= _mc.totalFrames)
         {
            _mc.removeEventListener("enterFrame",onPetTowerE);
            _mc.btn_next.x = _mc.btn_fhdt.x;
            _mc.btn_next.y = _mc.btn_fhdt.y;
            _mc.btn_fhdt.x = 341.5;
            _mc.btn_next.x = 481.5;
            _mc.btn_next.removeEventListener("click",onbtn_nextClick);
            _mc.btn_next.addEventListener("click",onbtn_petTowernextClick);
         }
      }
      
      protected function onPropBodyOver(param1:MouseEvent) : void
      {
         var _loc2_:Object = param1.currentTarget;
         TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"");
      }
      
      private function createTxt(param1:TextField, param2:String) : TextField
      {
         var _loc4_:TextFormat = param1.defaultTextFormat;
         var _loc3_:TextField = new TextField();
         _loc3_.selectable = false;
         _loc3_.mouseEnabled = false;
         if(param2)
         {
            _loc3_.autoSize = param2;
         }
         _loc3_.x = x;
         _loc3_.y = y;
         _loc3_.width = param1.width;
         var _loc5_:TextFormat = new TextFormat();
         _loc3_.embedFonts = true;
         _loc5_.leading = 0;
         _loc5_.font = TextManager.fonts[TextManager.fontName];
         _loc5_.size = _loc4_.size;
         _loc5_.align = _loc4_.align;
         _loc5_.color = _loc4_.color;
         _loc3_.defaultTextFormat = _loc5_;
         if(param1.parent)
         {
            _loc3_.x = param1.x;
            _loc3_.y = param1.y;
            param1.parent.addChild(_loc3_);
            if(param1.parent.contains(param1))
            {
               param1.parent.removeChild(param1);
            }
         }
         return _loc3_;
      }
      
      protected function onbtn_fhdtClick(param1:MouseEvent) : void
      {
         var cfg:LevelConfigVO = null;
         var levp:BattleLevelParam = null;
         var isWb:Boolean = false;
         var rid:int = 0;
         govRetProbe("GOV_CLICK_0");
         try
         {
            if(GameFrame.battleModelManager.levelInfo)
            {
               cfg = GameFrame.battleModelManager.levelInfo.Config;
               levp = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
               isWb = levp && levp.isWorldBoss;
            }
            govRetProbe("GOV_CLICK_1_cfg" + (cfg ? "1" : "0") + "_wb" + (isWb ? "1" : "0"));
         }
         catch(e:Error)
         {
            govRetProbe("GOV_CLICK_ERR_CFG" + e.errorID);
         }
         try
         {
            ApplicationFacade.getInstance().removeMediator("GameOverMediator");
         }
         catch(e:Error)
         {
            govRetProbe("GOV_CLICK_ERR_MED" + e.errorID);
         }
         try
         {
            if(!this.Deleted)
            {
               this.Destroy();
            }
         }
         catch(e:Error)
         {
            govRetProbe("GOV_CLICK_ERR_DESTROY" + e.errorID);
         }
         try
         {
            if(this.parent && this.parent.contains(this))
            {
               this.parent.removeChild(this);
            }
         }
         catch(e:Error)
         {
            govRetProbe("GOV_CLICK_ERR_PARENT" + e.errorID);
         }
         govRetProbe("GOV_CLICK_2_viewgone");
         if(!cfg)
         {
            return;
         }
         rid = cfg.replayBId;
         if(rid < 1)
         {
            rid = cfg.id;
         }
         try
         {
            CommandModelManager.exitBattle();
         }
         catch(e:Error)
         {
            govRetProbe("GOV_CLICK_ERR_EXIT" + e.errorID);
         }
         try
         {
            if(cfg.isPk())
            {
               CommandModelManager.gtoToLastTown(2);
            }
            else if(cfg.isPetPk())
            {
               CommandModelManager.gtoToLastTown(6);
            }
            else if(cfg.isPetTower())
            {
               CommandModelManager.gtoToLastTown(10);
            }
            else if(cfg.isTeamThree())
            {
               CommandModelManager.gtoToLastTown(13);
            }
            else if(cfg.isPvP())
            {
               if(levp && levp.isPvPVideo)
               {
                  CommandModelManager.gtoToLastTown();
               }
               else
               {
                  CommandModelManager.gtoToLastTown(8);
               }
            }
            else if(levp && levp.isCard)
            {
               if(levp.isPreview == false)
               {
                  CommandModelManager.gtoToLastTown(3);
               }
               else if(levp.isPreview == true && levp.isMyCbw == false)
               {
                  CommandModelManager.gtoToLastTown(3);
               }
               else
               {
                  CommandModelManager.gtoToLastTown(4);
               }
            }
            else if(levp && levp.isXingDou)
            {
               CommandModelManager.gtoToLastTown(9);
            }
            else if(cfg.isTongTian())
            {
               CommandModelManager.gtoToLastTown(11);
            }
            else if(cfg.countdownMode > 0)
            {
               CommandModelManager.gtoToLastTown(12);
            }
            else if(cfg.isPetLeiTai())
            {
               CommandModelManager.gtoToLastTown(14);
            }
            else if(cfg.isPetBrawl())
            {
               CommandModelManager.gtoToLastTown(18);
            }
            else if(cfg.isChapter())
            {
               CommandModelManager.gtoToLastTown(15);
            }
            else if(cfg.isRelic())
            {
               CommandModelManager.gtoToLastTown(16);
            }
            else if(cfg.islh())
            {
               CommandModelManager.gtoToLastTown(17);
            }
            else if(cfg.isUnionWar())
            {
               CommandModelManager.gtoToLastTown(19);
            }
            else
            {
               CommandModelManager.gtoToLastTown();
            }
            govRetProbe("GOV_CLICK_3_done");
         }
         catch(e:Error)
         {
            govRetProbe("GOV_CLICK_ERR_TOWN" + e.errorID);
         }
      }
      
      protected function onbtn_cxtzClick(param1:MouseEvent) : void
      {
         var event:MouseEvent;
         var lvo:LevelConfigVO;
         var self:*;
         var proxy:TreeKingProxy;
         if(LocalPetTrialUI.retry())
         {
            return;
         }
         event = param1;
         lvo = GameFrame.battleModelManager.levelInfo.Config;
         if(lvo.isNewSkyTree())
         {
            self = this;
            this.mouseChildren = false;
            proxy = ApplicationFacade.getInstance().retrieveProxy("MidAutumnProxy") as TreeKingProxy;
            if(!proxy)
            {
               proxy = new TreeKingProxy();
               ApplicationFacade.getInstance().registerProxy(proxy);
            }
            proxy.getCountBack(function(param1:*):void
            {
               var vo:DungeonWingHelperVo;
               var cnt:int;
               var ticket:int;
               var itemVo:ItemVo;
               var num:int;
               var str:String;
               var res:* = param1;
               self.mouseChildren = true;
               if(res.code == 200)
               {
                  vo = Unify.vo(1,"DungeonWingHelper");
                  cnt = int(res.cnt || 0);
                  if(cnt < 1)
                  {
                     ticket = 0;
                     itemVo = BagModelManager.getIns().getUseItemVoById(Number(vo.consume_subType));
                     num = itemVo ? itemVo.count : 0;
                     str = "";
                     if(itemVo && num >= Number(vo.consume_count))
                     {
                        str = Unify.tip(925,[int(vo.consume_count),itemVo.configVo.name]);
                        ticket = 0;
                     }
                     else
                     {
                        str = Unify.tip(926,vo.challengeTicket);
                        ticket = 1;
                     }
                     CreateComponent.createWarnBar(str,0,false,false,false).backFunction = (function():*
                     {
                        var callBack:Function;
                        return callBack = function():void
                        {
                           proxy.buyCount({"ticket":ticket},function():void
                           {
                              CommandModelManager.rePlay();
                              ApplicationFacade.getInstance().removeMediator("GameOverMediator");
                              Unify.sendNotification("CLOSE_MODULE",null);
                           },function(param1:Object):void
                           {
                              if(param1.code == 500)
                              {
                                 setTimeout(self.onbtn_fhdtClick,1000,null);
                              }
                           });
                        };
                     })();
                  }
                  else
                  {
                     CommandModelManager.rePlay();
                     ApplicationFacade.getInstance().removeMediator("GameOverMediator");
                     Unify.sendNotification("CLOSE_MODULE",null);
                  }
               }
            });
            return;
         }
         if(this._hasClick)
         {
            Unify.saveLogToSever({
               "uid":UserModelManager.getIns().getCurretPlayerInfo().uid,
               "err":"点了两次再次挑战怎么可能？？"
            });
            return;
         }
         this._hasClick = true;
         CommandModelManager.rePlay();
         ApplicationFacade.getInstance().removeMediator("GameOverMediator");
         Unify.sendNotification("CLOSE_MODULE",null);
      }
      
      protected function onbtn_wybqClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",1,"growth");
      }
      
      protected function onbtn_bbClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_CLICK_BATTLE_BOTTOM_BUTTON",{"name":"btn_bb"});
      }
      
      protected function onbtn_ViedeoClick(param1:MouseEvent) : void
      {
         var _loc2_:String = GameFrame.battleModelManager.levelInfo.Config.videoRole;
         navigateToURL(new URLRequest(_loc2_),"_blank");
      }
      
      protected function onbtn_getRewardClick(param1:MouseEvent) : void
      {
         _mc.btn_getReward.mouseEnabled = false;
         var _loc3_:String = "scene.copyHandler.getHaloReward";
         var _loc2_:RequestVO = new RequestVO(_loc3_,null);
         _loc2_.alwaycallBackFunc = onGetRewardBack;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function onGetRewardBack(param1:*) : Object
      {
         if(LocalDailyFourUI.rewardBack(param1,this.onbtn_fhdtClick))
         {
            return null;
         }
         if(param1.code == 200)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_GIVE_ITEM",param1);
            HaloManager.getIns().initData(param1);
            ApplicationFacade.getInstance().sendNotification("CMD_SHOW_ITEM",param1);
            setTimeout(this.onbtn_fhdtClick,2000,null);
         }
         else
         {
            _mc.btn_getReward.mouseEnabled = true;
         }
         return null;
      }
      
      protected function onbtn_giveUpRewardClick(param1:MouseEvent) : void
      {
         this.onbtn_fhdtClick(null);
      }
      
      protected function onbtn_nextClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(this.nextLevel)
         {
            _loc2_ = this.nextLevel.id;
            CommandModelManager.rePlay(_loc2_);
         }
         ApplicationFacade.getInstance().removeMediator("GameOverMediator");
         Unify.sendNotification("CLOSE_MODULE",null);
      }
      
      protected function onbtn_petTowernextClick(param1:MouseEvent) : void
      {
         if(LocalPetTrialUI.retry())
         {
            return;
         }
         PetTowerManager.getIns().startFightNext();
         ApplicationFacade.getInstance().removeMediator("GameOverMediator");
         Unify.sendNotification("CLOSE_MODULE",null);
      }
      
      override public function Destroy() : void
      {
         var _loc1_:int = 0;
         if(_mc.btn_fhdt)
         {
            _mc.btn_fhdt.removeEventListener("click",onbtn_fhdtClick);
         }
         if(_mc.btn_fhdt2)
         {
            _mc.btn_fhdt2.removeEventListener("click",onbtn_fhdtClick);
         }
         if(_mc.btn_cxtz)
         {
            _mc.btn_cxtz.removeEventListener("click",onbtn_cxtzClick);
         }
         if(_mc.btn_wybq)
         {
            _mc.btn_wybq.removeEventListener("click",onbtn_wybqClick);
         }
         if(_mc.btn_bb)
         {
            _mc.btn_bb.removeEventListener("click",onbtn_bbClick);
         }
         if(_mc.btn_videoRole)
         {
            _mc.btn_videoRole.removeEventListener("click",onbtn_ViedeoClick);
         }
         _loc1_ = 0;
         while(_loc1_ < this._tipEvents.length)
         {
            this._tipEvents[_loc1_].removeAll();
            _loc1_++;
         }
         this._tipEvents.length = 0;
         super.Destroy();
      }
      
      private function win() : void
      {
         var _loc13_:Array = null;
         var _loc10_:PropVo = null;
         var _loc11_:Class = null;
         var _loc8_:MovieClip = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:ResourceVO = null;
         var _loc6_:String = null;
         var _loc1_:IconBase = null;
         var _loc12_:int = data.levelId;
         var _loc3_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc12_);
         SimpleTextLog.getIns().log2("l.closeType=",_loc3_.closeType);
         if(_loc3_.closeType == 3)
         {
            if(_mc.mc_star)
            {
               _mc.removeChild(_mc.mc_star);
            }
            if(_mc.mc_openbox)
            {
               _mc.removeChild(_mc.mc_openbox);
            }
            if(_mc.mc_props && _mc.contains(_mc.mc_props))
            {
               _mc.mc_props.gotoAndStop(1);
               _mc.removeChild(_mc.mc_props);
            }
            if(_mc.btn_bb)
            {
               _mc.btn_bb.visible = false;
            }
            checknext(_loc3_);
            return;
         }
         if(_loc3_.closeType == 2)
         {
            _mc.removeChild(_mc.mc_openbox);
            if(_mc.mc_props && _mc.contains(_mc.mc_props))
            {
               _mc.mc_props.gotoAndStop(1);
               _mc.removeChild(_mc.mc_props);
            }
            if(_mc.btn_bb)
            {
               _mc.btn_bb.visible = false;
            }
         }
         SimpleTextLog.getIns().log("GameFrame.battleModelManager.levelInfo.hasReward",GameFrame.battleModelManager.levelInfo.hasReward);
         if(GameFrame.battleModelManager.levelInfo.hasReward == false && GameFrame.battleModelManager.levelInfo.Config.difficult == 2)
         {
            if(_mc.mc_props && _mc.contains(_mc.mc_props))
            {
               _mc.mc_props.gotoAndStop(1);
               _mc.removeChild(_mc.mc_props);
            }
            if(_mc.mc_openbox && _mc.contains(_mc.mc_openbox))
            {
               _mc.removeChild(_mc.mc_openbox);
            }
         }
         _mc.addEventListener("enterFrame",onE);
         dg = DungeonGradeProxy.getConfigById(_loc12_,true);
         _mc.mc_openbox.mc.txt_ticket.visible = false;
         if(dg.getItemId() > 0)
         {
            _mc.mc_openbox.mc.txt_box.text = dg.getBoxCount().toString();
            _loc13_ = _mc.mc_openbox.mc.txt_ticket2.filters;
            _mc.mc_openbox.mc.txt_ticket2 = createTxt(_mc.mc_openbox.mc.txt_ticket2,"left");
            _mc.mc_openbox.mc.txt_ticket2.filters = _loc13_;
            _loc10_ = ItemVoManager.getIns().getPropVoById(dg.getItemId());
            _mc.mc_openbox.mc.txt_ticket2.text = "本次开宝箱消耗：" + _loc10_.name + "X" + dg.getItemCount().toString();
            if(dg.getItemCount() < 1)
            {
               _mc.mc_openbox.mc.txt_ticket2.visible = false;
            }
         }
         else
         {
            _mc.mc_openbox.mc.txt_ticket2.visible = false;
         }
         var _loc15_:Number = 0;
         var _loc4_:int = 20;
         _startmcs = [];
         if(dg.star_complete > 0)
         {
            _loc11_ = _ass.getClass("scomple") as Class;
            _loc8_ = new _loc11_();
            _loc8_.x = _loc15_;
            _loc8_.s = data.win;
            _mc.mc_star.mc.addChild(_loc8_);
            _loc15_ += _loc8_.width + _loc4_;
            _startmcs.push(_loc8_);
         }
         if(dg.star_time > 0)
         {
            _loc11_ = _ass.getClass("stime") as Class;
            _loc8_ = new _loc11_();
            _loc8_.x = _loc15_;
            _loc8_.s = data.time <= dg.star_time ? true : false;
            _mc.mc_star.mc.addChild(_loc8_);
            _loc15_ += _loc8_.width + _loc4_;
            _startmcs.push(_loc8_);
            ArrayUtils.arrayToNumberMc(String(dg.star_time).split(""),[_loc8_.n0,_loc8_.n1,_loc8_.n2]);
         }
         if(dg.star_hpPercent > 0)
         {
            _loc11_ = _ass.getClass("shp") as Class;
            _loc8_ = new _loc11_();
            _loc8_.x = _loc15_;
            _loc8_.s = data.hpPer >= dg.star_hpPercent ? true : false;
            _mc.mc_star.mc.addChild(_loc8_);
            _loc15_ += _loc8_.width + _loc4_;
            _startmcs.push(_loc8_);
            ArrayUtils.arrayToNumberMc((String(int(dg.star_hpPercent * 100))).split(""),[_loc8_.n0,_loc8_.n1,_loc8_.n2]);
         }
         if(dg.star_hitCombo > 0)
         {
            _loc11_ = _ass.getClass("shit") as Class;
            _loc8_ = new _loc11_();
            _loc8_.x = _loc15_;
            _loc8_.s = data.hitComboMax >= dg.star_hitCombo ? true : false;
            _mc.mc_star.mc.addChild(_loc8_);
            _loc15_ += _loc8_.width + _loc4_;
            _startmcs.push(_loc8_);
            ArrayUtils.arrayToNumberMc(String(dg.star_hitCombo).split(""),[_loc8_.n0,_loc8_.n1,_loc8_.n2]);
         }
         _loc5_ = 0;
         while(_loc5_ < _startmcs.length)
         {
            _startmcs[_loc5_].x -= _loc15_ / 2;
            _loc5_++;
         }
         var _loc14_:Object = this.data.rewardItems;
         if(_loc14_)
         {
            _loc14_ = ArrayUtils.randArray(_loc14_ as Array);
            _loc7_ = 0;
            while(_loc7_ < _loc14_.length)
            {
               _loc9_ = ItemVoManager.getIns().getPropVoById(_loc14_[_loc7_]).resourceId;
               _loc2_ = ResourceManager.getIns().getResourceByID(_loc9_);
               _loc6_ = AssetsURL.getIconUrl(_loc2_.icon2);
               _loc1_ = new IconBase(_loc6_);
               _mc.mc_props.mc["a" + (_loc7_ + 1)].addChild(_loc1_);
               _icons.push(_loc1_);
               _loc7_++;
            }
         }
         if(_mc.mc_props && _mc.contains(_mc.mc_props))
         {
            _mc.mc_props.gotoAndStop(_mc.mc_props.totalFrames);
            _propsBtns.length = 0;
            ooo();
         }
         checknext(_loc3_);
      }
      
      private function checknext(param1:LevelConfigVO) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:LevelConfigVO = null;
         var _loc6_:HBox = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         if(param1.nextId > 0)
         {
            _loc4_ = LevelModelManager.getIns().getLevelByID(param1.nextId);
            if(_loc4_)
            {
               _loc3_ = UserModelManager.getIns().getCanEnterLevel(_loc4_,false,false);
               if(_loc3_)
               {
               }
               this.nextLevel = _loc4_;
            }
         }
         if(_mc.btn_next)
         {
            _mc.btn_next.visible = _loc3_;
         }
         if(_mc.hold_btns)
         {
            _loc6_ = new HBox(_mc.hold_btns);
            _loc2_ = 0;
            if(_mc.btn_bb && _mc.btn_bb.visible)
            {
               _loc2_++;
            }
            _loc2_++;
            _loc2_++;
            if(_mc.btn_next && _mc.btn_next.visible)
            {
               _loc2_++;
            }
            _loc5_ = int(CommonConfig.gameWinIconSpace[_loc2_] || 30);
            _loc6_.spacing = _loc5_;
            if(_mc.btn_bb && _mc.btn_bb.visible)
            {
               _loc6_.addChild(_mc.hold_btns.btn_bb);
            }
            else
            {
               _mc.hold_btns.btn_bb.visible = false;
            }
            _loc6_.addChild(_mc.hold_btns.btn_cxtz);
            _loc6_.addChild(_mc.hold_btns.btn_fhdt);
            if(_mc.btn_next && _mc.btn_next.visible)
            {
               _loc6_.addChild(_mc.hold_btns.btn_next);
            }
            else
            {
               _mc.hold_btns.btn_next.visible = false;
            }
            _loc6_.x = -_loc6_.width / 2;
            _mc.addFrameScript(_mc.totalFrames - 1,onMcAtLastFrame);
            _mc.hold_btns.mouseEnabled = _mc.hold_btns.mouseChildren = false;
         }
      }
      
      private function onMcAtLastFrame() : void
      {
         _mc.stop();
         if(_mc.btn_bb)
         {
            align("btn_bb");
            align("btn_cxtz");
            align("btn_fhdt");
            align("btn_next");
            _mc.hold_btns.visible = false;
         }
      }
      
      private function align(param1:String) : void
      {
         var _loc2_:Point = null;
         if(_mc[param1])
         {
            _loc2_ = _mc.hold_btns[param1].localToGlobal(new Point());
            _loc2_ = _mc.globalToLocal(_loc2_);
            _mc[param1].x = _loc2_.x;
            _mc[param1].y = _loc2_.y;
         }
      }
      
      private function endRelic() : void
      {
         var _loc6_:* = null;
         var _loc3_:* = null;
         var _loc9_:int = 0;
         var _loc4_:Object = null;
         var _loc1_:PropBody = null;
         var _loc5_:ItemVo = null;
         var _loc10_:Number = 0;
         var _loc8_:int = 20;
         _startmcs = [];
         var _loc7_:Array = this.data.rewardItems as Array;
         var _loc2_:HBox = new HBox();
         _loc2_.spacing = 30;
         _mc.mc_items.addChild(_loc2_);
         _loc9_ = 0;
         while(_loc9_ < _loc7_.length)
         {
            _loc4_ = _loc7_[_loc9_];
            if(_loc4_.subType == "chapterRoleEXP" && _loc4_.type == "coin")
            {
               _mc.mc_items.txt_exp.text = "EXP：" + _loc4_.count;
            }
            else
            {
               _loc1_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
               _loc5_ = new ItemVo();
               _loc5_.setItemIdNum(_loc4_.subType,_loc4_.count);
               _loc1_.addPropByItemVo(_loc5_);
               _loc1_.addEventListener("mouseOver",onPropBodyOver);
               _loc1_.data = _loc4_;
               _loc1_.data.ind = _loc9_;
               _loc1_.y = -30;
               _loc2_.addChild(_loc1_);
            }
            _loc9_++;
         }
         _loc2_.x = -_loc2_.width / 2;
      }
      
      private function ooo() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:Button = null;
         _mc.mc_props.stop();
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            _loc2_ = _mc.mc_props["b" + _loc3_];
            _loc1_ = new Button(onc1,_mc.mc_props,_loc2_.x,_loc2_.y,"");
            _loc2_.x = _loc2_.y = 0;
            _loc1_.SetSkinMc(_loc2_);
            freezeBoxMc(_loc2_);
            _loc1_.data = _loc3_;
            _propsBtns.push(_loc1_);
            _loc3_++;
         }
      }
      
      private function freezeBoxMc(param1:MovieClip) : void
      {
         var _loc2_:int = 0;
         var _loc3_:DisplayObjectContainer = null;
         if(param1 == null)
         {
            return;
         }
         param1.stop();
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            if(param1.getChildAt(_loc2_) is MovieClip)
            {
               _loc3_ = param1.getChildAt(_loc2_) as DisplayObjectContainer;
               if(_loc3_ != null)
               {
                  freezeBoxMc(_loc3_ as MovieClip);
               }
            }
            _loc2_++;
         }
      }
      
      private function onc1(param1:Button) : void
      {
         var _loc3_:Boolean = false;
         var _loc8_:* = null;
         var _loc7_:int = 0;
         var _loc5_:* = null;
         var _loc4_:PropVo = null;
         var _loc6_:int = 0;
         var _loc2_:Boolean = false;
         if(dg.getItemCount() > 0)
         {
            _loc4_ = ItemVoManager.getIns().getPropVoById(dg.getItemId());
            _loc6_ = BagModelManager.getIns().getUseItemNumById(dg.getItemId());
            Debug.Log("背包中道具数量=",_loc6_);
            _loc2_ = _loc6_ >= dg.getItemCount();
            if(!_loc2_)
            {
               CreateComponent.createAutoWarnBar("道具数量不足!");
               return;
            }
            this.open(param1);
            return;
         }
         open(param1);
      }
      
      private function open(param1:Button) : void
      {
         param1.SetEnabled(false);
         _b = param1;
         _mc.mc_props.mouseEnabled = _mc.mc_props.mouseChildren = false;
         sendServer();
      }
      
      private function onWarn(param1:MoonEvent) : void
      {
         var _loc3_:WarnBar = param1.currentTarget as WarnBar;
         var _loc2_:Array = _loc3_.data;
         if(param1.type == "sure")
         {
            open(_loc2_[0]);
         }
      }
      
      private function sendServer() : void
      {
         this.mouseChildren = this.mouseEnabled = false;
         ApplicationFacade.getInstance().sendNotification("CMD_TURN_CARD",{"back":onRespons});
      }
      
      private function onRespons(param1:Object) : void
      {
         var _loc9_:Number = Number(NaN);
         var _loc5_:int = 0;
         var _loc3_:ResourceVO = null;
         var _loc10_:String = null;
         var _loc2_:IconBase = null;
         var _loc6_:Point = null;
         var _loc4_:Sprite = null;
         var _loc7_:PropVo = null;
         var _loc11_:int = 0;
         var _loc8_:Button = null;
         if(Deleted)
         {
            return;
         }
         this.mouseEnabled = this.mouseChildren = true;
         _mc.mc_props.mouseEnabled = _mc.mc_props.mouseChildren = true;
         if(param1.code == 200)
         {
            _loc9_ = Number(param1.give[0].subType);
            _loc5_ = ItemVoManager.getIns().getPropVoById(_loc9_).resourceId;
            _loc3_ = ResourceManager.getIns().getResourceByID(_loc5_);
            _loc10_ = AssetsURL.getIconUrl(_loc3_.icon2);
            _loc2_ = new IconBase(_loc10_);
            _loc6_ = _b.localToGlobal(new Point());
            _loc4_ = new Sprite();
            _loc4_.x = _loc6_.x;
            _loc4_.y = _loc6_.y;
            _loc4_.addChild(_loc2_);
            _loc2_.addTip(_loc9_,_loc4_);
            _mc.addChild(_loc4_);
            dg.open();
            if(dg.getItemId() > 0)
            {
               _mc.mc_openbox.mc.txt_box.text = dg.getBoxCount().toString();
               _loc7_ = ItemVoManager.getIns().getPropVoById(dg.getItemId());
               _mc.mc_openbox.mc.txt_ticket2.text = "本次开宝箱消耗：" + _loc7_.name + "X" + dg.getItemCount().toString();
               if(dg.getItemCount() < 1)
               {
                  _mc.mc_openbox.mc.txt_ticket2.visible = false;
                  _loc11_ = 0;
                  while(_loc11_ < _propsBtns.length)
                  {
                     _loc8_ = _propsBtns[_loc11_];
                     if(_loc8_ && _loc8_.enabled == true)
                     {
                        _loc8_.mouseChildren = _loc8_.mouseEnabled = false;
                        _loc8_.filters = [Filter.grayFilter];
                     }
                     _loc11_++;
                  }
               }
               else
               {
                  _mc.mc_openbox.mc.txt_ticket2.visible = true;
               }
            }
         }
         else
         {
            _b.SetEnabled(true);
         }
      }
      
      protected function onE(param1:Event) : void
      {
         var _loc2_:MovieClip = null;
         if(_mc == null || _mc.mc_star == null)
         {
            if(_mc != null)
            {
               _mc.removeEventListener("enterFrame",onE);
            }
            return;
         }
         if(_mc.mc_star.currentFrame >= 13 && !_sc)
         {
            if(_startmcs != null && _startmcs.length > 0)
            {
               _loc2_ = _startmcs.shift();
               if(_loc2_ != null)
               {
                  _sc = add(_loc2_.sa,_loc2_.s);
               }
            }
         }
         else if(_mc.mc_star.currentFrame >= 18 && !_sh)
         {
            if(_startmcs != null && _startmcs.length > 0)
            {
               _loc2_ = _startmcs.shift();
               if(_loc2_ != null)
               {
                  _sh = add(_loc2_.sa,_loc2_.s);
               }
            }
         }
         else if(_mc.mc_star.currentFrame >= 23)
         {
            if(!_st && _startmcs != null && _startmcs.length > 0)
            {
               _loc2_ = _startmcs.shift();
               if(_loc2_ != null)
               {
                  _st = add(_loc2_.sa,_loc2_.s);
               }
            }
            _mc.removeEventListener("enterFrame",onE);
         }
         if(_startmcs != null && _startmcs.length == 0)
         {
            _mc.removeEventListener("enterFrame",onE);
         }
      }
      
      private function add(param1:*, param2:int) : MovieClip
      {
         var _loc3_:Class = _ass.getClass("star_d") as Class;
         if(param2 == 0)
         {
            _loc3_ = _ass.getClass("star_n") as Class;
         }
         var _loc4_:MovieClip = new _loc3_();
         param1.addChild(_loc4_);
         return _loc4_;
      }
      
      private function fail() : void
      {
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6, param8:Boolean = false) : TextField
      {
         var _loc9_:TextField = new TextField();
         _loc9_.selectable = false;
         _loc9_.mouseEnabled = false;
         _loc9_.x = param1;
         _loc9_.y = param2;
         _loc9_.width = param3;
         var _loc10_:TextFormat = new TextFormat();
         _loc9_.embedFonts = true;
         _loc10_.leading = param7;
         _loc10_.font = TextManager.fonts[TextManager.fontName];
         _loc10_.size = param5;
         _loc10_.align = param4;
         _loc10_.color = param6;
         _loc10_.underline = param8;
         _loc9_.defaultTextFormat = _loc10_;
         return _loc9_;
      }
      
      private function createTxtTipEvent(param1:TextField, param2:*, param3:*) : void
      {
         var txtName:TextField = param1;
         var uid:* = param2;
         var rid:* = param3;
         var txtTip:TipEvent = new TipEvent(this);
         txtTip.addRectEvent(uid + rid,TipEvent.getRect(txtName),0,"单击查看个人资料");
         txtTip.addClickEvent(uid + rid,function():void
         {
            MenuManager.getIns().lookPersonMenu(txtName);
            MenuManager.getIns().backFunction = (function():*
            {
               var callBack:Function;
               return callBack = function(param1:Object):void
               {
                  if(param1 == 0)
                  {
                     Unify.sendNotification("CMD_PERSON_SHOW",{
                        "uid":uid,
                        "rid":rid,
                        "index":0
                     },"person");
                  }
                  else if(param1 == 1)
                  {
                     Unify.sendNotification("CMD_PERSON_SHOW",{
                        "uid":uid,
                        "rid":rid,
                        "index":0
                     },"personalShow");
                  }
               };
            })();
            TipsManager.getIns().removeTips();
         },1);
         this._tipEvents.push(txtTip);
      }
      
      protected function createMenu(param1:TextField, param2:*, param3:*) : void
      {
      }
   }
}

