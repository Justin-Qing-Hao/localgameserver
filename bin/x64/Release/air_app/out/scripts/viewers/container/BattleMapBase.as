package viewers.container
{
   import com.bit101.components.CheckBox;
   import com.bit101.components.ComboBox;
   import com.bit101.components.HSlider;
   import com.bit101.components.Label;
   import com.bit101.components.NumericStepper;
   import com.bit101.components.PushButton;
   import com.bit101.components.Window;
   import com.greensock.TweenMax;
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.core.IScene;
   import com.wdcgame.engine.display.BitmapMovieClip;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.McClip;
   import com.wdcgame.engine.display.MovieClipAni;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.controls.TriggerMonsterControl;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.Map;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.managers.TriggerMonsterVO;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.MonsterBirthVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.drops.DropParamBase;
   import com.wdcgame.engine.model.proxy.MonsterRoleProxy;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.ui.Camera2;
   import com.wdcgame.engine.ui.FrameHandler;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.frame.IObject;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.net.FrameVO;
   import com.wdcgame.net.PlayVideServerFrame;
   import com.wdcgame.net.SimulateServerFrame;
   import com.wdcgame.prefabs.CameraTrigger;
   import com.wdcgame.prefabs.Cartoon;
   import com.wdcgame.prefabs.ChangeScreenRange;
   import com.wdcgame.prefabs.Dead;
   import com.wdcgame.prefabs.GoNextScreenTrigger;
   import com.wdcgame.prefabs.GoToNextScreen;
   import com.wdcgame.prefabs.Ground;
   import com.wdcgame.prefabs.Image;
   import com.wdcgame.prefabs.KeyTrigger;
   import com.wdcgame.prefabs.LoopBg;
   import com.wdcgame.prefabs.OnOffGround;
   import com.wdcgame.prefabs.OnOffGround2;
   import com.wdcgame.prefabs.OnOffGround3;
   import com.wdcgame.prefabs.Platform;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.prefabs.Transfer;
   import com.wdcgame.prefabs.Trigger;
   import com.wdcgame.tile.TMXTileMap;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ObjectLayerVO;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.tile.utils.TMXResource;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Stats;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.ZSort;
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.DTManager;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.HaloManager;
   import com.ywxgame.models.manager.MCardManager;
   import com.ywxgame.models.manager.MagicweaponManager;
   import com.ywxgame.models.manager.PwcManager;
   import com.ywxgame.models.vo.BuffServerVo;
   import controllers.battle.pk.PlayPvpVideoCmd;
   import controllers.battle.qc.QCOnServerFrame;
   import controllers.battle.union.HandUnionBossInfoCmd;
   import controllers.battle.union.HandWorldBossInfoCmd;
   import edit.SkillEdit;
   import flash.display.DisplayObject;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.system.System;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.getDefinitionByName;
   import flash.utils.getTimer;
   import flash.utils.setInterval;
   import flash.utils.setTimeout;
   import localfix.LocalDailyFourUI;
   import localfix.StageTrace;
   import models.EquipmentParam;
   import models.GameData;
   import models.ShortKey;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.PetBrawlManager;
   import models.managers.PetModelManamger;
   import models.managers.TowerModelManager;
   import models.managers.UserModelManager;
   import models.net.CopyHandlerURL;
   import models.net.SocketTeamProxy;
   import models.proxys.NewBattleHander;
   import models.vo.BattleLevelParam;
   import models.vo.BuffSceneConfigVo;
   import models.vo.DungeonTowerConfigVO;
   import models.vo.GateWayParam;
   import models.vo.LevelResultParam;
   import models.vo.MazeUserVO;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.fairy.FairyVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponEffectVo;
   import models.vo.module.MazePropConfigVO;
   import models.vo.module.PetBadgeVo;
   import models.vo.module.WeaponSpiritVo;
   import models.vo.players.ItemVo;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import nape.phys.Material;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.IMediator;
   import prefabs.ActiveItemTrigger;
   import prefabs.BattleAttackItem;
   import prefabs.BattleDialog;
   import prefabs.BattleItem;
   import prefabs.BattleItemDropAttack;
   import prefabs.BattleItemMan;
   import prefabs.BgMusic;
   import prefabs.BlackManRange;
   import prefabs.BossDialogue;
   import prefabs.BuffBuy;
   import prefabs.BuffItem;
   import prefabs.BuffTrigger;
   import prefabs.ChangeGroundItem;
   import prefabs.DamageControlItem;
   import prefabs.DelTimeBuffTrigger;
   import prefabs.DeleteItemTrigger;
   import prefabs.DialogTrigger;
   import prefabs.Drop;
   import prefabs.DropDown;
   import prefabs.Fairy;
   import prefabs.Gateway;
   import prefabs.Horse;
   import prefabs.MagicWeapon;
   import prefabs.ManRank;
   import prefabs.Medge;
   import prefabs.Monster1;
   import prefabs.MonsterTransing;
   import prefabs.MouseTrigger;
   import prefabs.Pet;
   import prefabs.RangeTrigger;
   import prefabs.Role;
   import prefabs.RoleIdle;
   import prefabs.RoleShou;
   import prefabs.Rope;
   import prefabs.Sand;
   import prefabs.SetFloorTrigger;
   import prefabs.Statue;
   import prefabs.Stay16_3a;
   import prefabs.StayShiRenHua;
   import prefabs.StayTrigger;
   import prefabs.TimeBuffTrigger;
   import prefabs.TipPrefab;
   import prefabs.TriggerMapBarrierAlpha;
   import prefabs.Water;
   import prefabs.WeaponSpirit;
   import prefabs.WeatherTrigger;
   import prefabs.Wind;
   import prefabs.controls.DamageControl;
   import prefabs.scripts.ActiveTriggerEntity;
   import prefabs.scripts.AddStageEffectEntity;
   import prefabs.scripts.CartoonPlayer;
   import prefabs.scripts.CatchPetCheckInEntity;
   import prefabs.scripts.CheckMonsterBirthDeadEntity;
   import prefabs.scripts.CheckMonsterDeadEntity;
   import prefabs.scripts.ClearMonsterAfterBossDeadEntity;
   import prefabs.scripts.Column20Entity;
   import prefabs.scripts.CountDownProgress;
   import prefabs.scripts.DestoryAfterBossDeadEntity;
   import prefabs.scripts.DestoryByOthersDeletedEntity;
   import prefabs.scripts.DialogLev27_1;
   import prefabs.scripts.FUbattle;
   import prefabs.scripts.FuHitProgress;
   import prefabs.scripts.FuProgress;
   import prefabs.scripts.HaloGame1ControlEntity;
   import prefabs.scripts.HaloGame2ControlEntity;
   import prefabs.scripts.HaloGameEatBeansControlEntity;
   import prefabs.scripts.HowToPlay;
   import prefabs.scripts.Keytrigger0_2Entity;
   import prefabs.scripts.Keytrigger21_2bEntity;
   import prefabs.scripts.Keytrigger21_3Entity;
   import prefabs.scripts.Keytrigger22_2Entity;
   import prefabs.scripts.Keytrigger24_3Entity;
   import prefabs.scripts.Keytrigger2_2aEntity;
   import prefabs.scripts.Keytrigger_20_3aEntity;
   import prefabs.scripts.Keytrigger_team107Entity;
   import prefabs.scripts.Keytrigger_team108Entity;
   import prefabs.scripts.Keytriggerhalo_1Entity;
   import prefabs.scripts.Lev12_2CheckOpenHideGateEntity;
   import prefabs.scripts.Lev12_2CollLightEntity;
   import prefabs.scripts.Lev12_2LightEntity;
   import prefabs.scripts.Lev12_2_aTriggerEntity;
   import prefabs.scripts.Lev13_2CheckOpenBoat;
   import prefabs.scripts.Lev17_1tmanEntity;
   import prefabs.scripts.Lev17_3shengzi;
   import prefabs.scripts.Lev20_2CollTenTiaoEntity;
   import prefabs.scripts.Lev20_2TenTiaoEntity;
   import prefabs.scripts.Lev20_4Comic1Player;
   import prefabs.scripts.Lev20_4ComicEndPlayer;
   import prefabs.scripts.Lev21_2Entity;
   import prefabs.scripts.Lev22_2Entity;
   import prefabs.scripts.Lev22_2ddbEntity;
   import prefabs.scripts.Lev23_3BattleItemEntity;
   import prefabs.scripts.Lev24_1ItemEntity;
   import prefabs.scripts.Lev25AutoHitBattleItemEntity;
   import prefabs.scripts.LevMagic9_2Entity;
   import prefabs.scripts.Level8_2Door;
   import prefabs.scripts.LingLongChiguo;
   import prefabs.scripts.LuDeer;
   import prefabs.scripts.Lv12_11Entity;
   import prefabs.scripts.Magic4Door;
   import prefabs.scripts.MagicWeaponEntity;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MoveEntity;
   import prefabs.scripts.MoveToEntity;
   import prefabs.scripts.MovieClipDelay;
   import prefabs.scripts.PlayMapMovieClip;
   import prefabs.scripts.PlayMovie;
   import prefabs.scripts.QcProgress;
   import prefabs.scripts.RandomItemPosEntity;
   import prefabs.scripts.RandomPosEntity;
   import prefabs.scripts.RandomSummonMonsterEntity;
   import prefabs.scripts.RandomTileEntity;
   import prefabs.scripts.RoleTownEntity;
   import prefabs.scripts.SSSLGateWayOpenCheckEntity;
   import prefabs.scripts.SendCommandEntity;
   import prefabs.scripts.ShenShou08Progress;
   import prefabs.scripts.ShenShou12Progress;
   import prefabs.scripts.Shoubattle;
   import prefabs.scripts.ShowAfterMonsterBirthEntity;
   import prefabs.scripts.TimeProgress;
   import prefabs.scripts.TrapEntity;
   import prefabs.scripts.TriggerLev13_2aEntity;
   import prefabs.scripts.TriggerLev13_aEntity;
   import prefabs.scripts.TriggerLev16_2aEntity;
   import prefabs.scripts.TriggerLev16_3aEntity;
   import prefabs.scripts.TriggerLev16_3aWaterEntity;
   import prefabs.scripts.TriggerLev22_2DoorEntity;
   import prefabs.scripts.TriggerLevHard3Entity;
   import prefabs.scripts.TriggerOnlyEntity;
   import prefabs.scripts.TriggerPvp08Entity;
   import prefabs.scripts.WaveProgress;
   import prefabs.scripts.YJDogEntity;
   import prefabs.scripts.roles.JTian;
   import prefabs.scripts.roles.Ts;
   import prefabs.scripts.roles.Wk;
   import prefabs.scripts.roles.YJ;
   import prefabs.scripts.roles.Yy;
   import prefabs.scripts.roles.yys.YyDogEntity;
   import viewers.component.IconBase;
   import viewers.container.layers.BattleTopLayer;
   import viewers.container.layers.BattleTopLayerMediator;
   import viewers.entitys.enemys.E120601;
   import viewers.entitys.enemys.E121001;
   import viewers.entitys.enemys.E700806;
   import viewers.entitys.enemys.E70701;
   import viewers.entitys.enemys.E71001;
   import viewers.entitys.enemys.E71101;
   import viewers.entitys.enemys.E800101;
   import viewers.entitys.enemys.E800702;
   import xingdou.MazeDungeonManager;
   import xingdou.MazePropVO;
   
   public class BattleMapBase extends Sprite implements IScene, IAnimatable, IObject, IBattle
   {
      
      private static const sendKeyNew:Boolean = false;
      
      public static var Ins:BattleMapBase;
      
      public static var ShowViewRectangle:Boolean;
      
      private static const openNew:Boolean = false;
      
      public static var KKK:int;
      
      Rope;
      Water;
      BattleDialog;
      E800101;
      E70701;
      E71001;
      E71101;
      Magic4Door;
      Level8_2Door;
      BuffBuy;
      E800702;
      DamageControlItem;
      Wind;
      BuffItem;
      SSSLGateWayOpenCheckEntity;
      RoleIdle;
      Lv12_11Entity;
      MovieClipDelay;
      Lev12_2CollLightEntity;
      Lev12_2LightEntity;
      Lev12_2CheckOpenHideGateEntity;
      Lev12_2_aTriggerEntity;
      E121001;
      E120601;
      SendCommandEntity;
      TriggerLev13_aEntity;
      RangeTrigger;
      TriggerLev13_2aEntity;
      Lev13_2CheckOpenBoat;
      RandomPosEntity;
      TriggerOnlyEntity;
      Sand;
      ManRank;
      TipPrefab;
      TriggerLev16_2aEntity;
      TriggerLev16_3aEntity;
      TriggerLev16_3aWaterEntity;
      E700806;
      LevMagic9_2Entity;
      Lev17_1tmanEntity;
      ChangeGroundItem;
      LingLongChiguo;
      Lev20_2TenTiaoEntity;
      Lev20_2CollTenTiaoEntity;
      Lev20_4Comic1Player;
      Lev20_4ComicEndPlayer;
      Lev21_2Entity;
      Lev22_2ddbEntity;
      Lev22_2Entity;
      Lev23_3BattleItemEntity;
      Lev24_1ItemEntity;
      RandomItemPosEntity;
      TriggerLev22_2DoorEntity;
      Lev25AutoHitBattleItemEntity;
      
      protected var _levParame:BattleLevelParam;
      
      private var _mapswfAssetItem:AssetItem;
      
      private var _maptmxAssetItem:AssetItem;
      
      private var _upKeys:Array = [];
      
      private var _downKeys:Array = [];
      
      private var _map:TMXTileMap;
      
      private var _scene:BScene = new BScene();
      
      private var _started:Boolean;
      
      private var _deleted:Boolean;
      
      private var _debugWin:Window;
      
      private var _playerBirthObjectVo:ObjectVO;
      
      private var _playerBirthObjectVos:Vector.<ObjectVO> = new Vector.<ObjectVO>();
      
      protected var camera:Camera2;
      
      protected var _players:Vector.<GameObject> = new Vector.<GameObject>();
      
      protected var _aiPlayer:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var ls:Label;
      
      private var _roleRightWall:RigidBody;
      
      private var _roleLeftWall:RigidBody;
      
      private var _screenWalls:Object = {};
      
      private var _leftWall:GameObject;
      
      private var _isAsseReady:Boolean;
      
      private var deactive_tip:DisplayObject;
      
      private var _camHSlider:HSlider;
      
      private var __pet:PetUserVO;
      
      private var __itemVO:ItemVo;
      
      private var _haste:Boolean;
      
      private var __lastt:int;
      
      private var _nowTime:Number = 0;
      
      private var _meUserVo:UserVOBase;
      
      private var _meCampId:int = 0;
      
      private var _isKeyReady:Boolean;
      
      private var _isover:Boolean;
      
      private var _takePetSideTip:Array = [];
      
      private var kk1:* = 0;
      
      private var _unionBossPlayerlist:Array = [];
      
      private var _unionBossOtherPlayers:Array = [];
      
      private var _unionBossIisShowMan:Boolean = false;
      
      private var _isGameOver:Boolean;
      
      private var daojishiMc:McClip;
      
      private var daojishiMcAdd:Boolean;
      
      private var _unionBossPlayerAddArr:Array = [];
      
      private var _unionBossTime:Number = 0;
      
      private var _maxtPingTime:Number = 0;
      
      private var _minPingTime:Number = 0;
      
      private var isNew:Boolean = false;
      
      private var _cameraTargets:Array;
      
      private var _isTeacher1:Boolean;
      
      private var _interWaitRe:uint;
      
      private var _pressKeys:Array = [];
      
      private var _debugButton:PushButton;
      
      private var _currSkillEdit:SkillEdit;
      
      private var _advanceByFrame:Boolean;
      
      private var _short:ShortKey;
      
      private var _status:Stats;
      
      private var bg_black:Shape;
      
      private var _w:int = 0;
      
      private var _f:int = 0;
      
      private var _testReplay:uint;
      
      private var _offPets:Array = [];
      
      private var lastOnTime:Number;
      
      private var lastOffTime:Number;
      
      public function BattleMapBase(param1:Object)
      {
         if(!Nape.Clear())
         {
         }
         this._levParame = param1 as BattleLevelParam;
         bg_black = new Shape();
         bg_black.graphics.beginFill(0);
         bg_black.graphics.drawRect(0,0,_levParame.Config.width,_levParame.Config.height);
         bg_black.graphics.endFill();
         addChild(bg_black);
         Ins = this;
         __lastt = getTimer();
         super();
         TipsManager.getIns().removeTips();
         CreateComponent.closeAutoWarnBar();
         addEventListener("addedToStage",onAddStage);
         SimpleTextLog.getIns().clear();
      }
      
      public function get roleLeftWallPos() : Vector2D
      {
         if(_roleLeftWall)
         {
            return _roleLeftWall.position;
         }
         return null;
      }
      
      public function get roleRightWallPos() : Vector2D
      {
         if(_roleRightWall)
         {
            return _roleRightWall.position;
         }
         return null;
      }
      
      public function get playerBirthObjectVo() : ObjectVO
      {
         return _playerBirthObjectVo;
      }
      
      public function get isKeyReady() : Boolean
      {
         return _isKeyReady;
      }
      
      public function get map() : TMXTileMap
      {
         return _map;
      }
      
      public function get started() : Boolean
      {
         return _started;
      }
      
      public function get levInfo() : LevelConfigVO
      {
         return _levParame.Config;
      }
      
      public function RemoveEntity(param1:Object) : void
      {
      }
      
      public function OnActivate(param1:Boolean) : void
      {
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(!BattleModelManager.openBattlemap)
         {
            return;
         }
         if(camera)
         {
            camera.advanceTime(param1);
         }
         doInAdvanceTime(param1);
         if(this._levParame.isUnionBoss)
         {
            if(!HandUnionBossInfoCmd.bossChar && HandUnionBossInfoCmd.getCountDownOpenTime() <= 0)
            {
               this.onUnionBossChangeHp(HandUnionBossInfoCmd.BattleResponse.Boss.hp);
            }
         }
      }
      
      private function doInAdvanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:SocketTeamProxy = null;
         if(_map)
         {
            _map.UpdateFrontLayerOpacity(null,BattleModelManager.getIns().entitys);
         }
         BattleModelManager.getIns().advanceTime(param1);
         if(camera && camera.lockedBack)
         {
            updateWall();
         }
         updateMap();
         _nowTime += param1;
         if(_nowTime >= 10)
         {
            _nowTime -= 10;
            if(_levParame.isMultiplayer)
            {
               if(!_levParame.isPvPRobot)
               {
                  _loc3_ = 0;
                  while(_loc3_ < _levParame.users.length)
                  {
                     if(_levParame.users[_loc3_] && _levParame.users[_loc3_].isMe)
                     {
                        _meUserVo = _levParame.users[_loc3_];
                        _loc2_ = ApplicationFacade.getInstance().retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
                        if(_loc2_)
                        {
                           _loc2_.request(CopyHandlerURL.get_ping(),{"time":new Date().time},onPingBack);
                        }
                     }
                     _loc3_++;
                  }
               }
            }
         }
      }
      
      private function onPingBack(param1:Object) : void
      {
         var _loc2_:Number = NaN;
         if(param1.hasOwnProperty("time"))
         {
            _loc2_ = new Date().time - param1.time;
            this._maxtPingTime = Math.max(_loc2_,this._minPingTime);
            this._minPingTime = Math.min(_loc2_,this._maxtPingTime);
            ApplicationFacade.getInstance().sendNotification("qcSendKey",{
               "keyCode":84,
               "down":1,
               "objs":[{
                  "ping":true,
                  "pingTime":_loc2_,
                  "teamPs":_meUserVo.teamPs
               }]
            });
         }
      }
      
      private function updateMap() : void
      {
         if(!_map)
         {
            return;
         }
         _map.UpdatePos(this.x,this.y,camera.scale);
      }
      
      private function onAddStage(param1:Event) : void
      {
         var tm:IMediator;
         var skills:Array;
         var tmap:TMXTileMap;
         var postfix:String;
         var murl:String;
         var ass:AssetItem;
         var tmxXml:XML;
         var i:int;
         var objs:Vector.<ObjectVO>;
         var j:int;
         var obj:ObjectVO;
         var b1:*;
         var e:Event = param1;
         removeEventListener("addedToStage",onAddStage);
         stage.addEventListener("enterFrame",onEnter);
         tm = ApplicationFacade.getInstance().retrieveMediator("TownViewerMediator");
         if(tm)
         {
            tm.getViewComponent().Display.visible = false;
         }
         tmap;
      }
      
      protected function skilllLoadComplete(param1:Event) : void
      {
      }
      
      private function createDebug() : void
      {
         var op:Boolean;
      }
      
      private function createDebug2() : void
      {
      }
      
      private function onchangeYF(param1:Event) : void
      {
         var _loc2_:NumericStepper = param1.currentTarget as NumericStepper;
         SimulateServerFrame.getIns().SetFrameRate(_loc2_.value);
      }
      
      private function onchangeMZ(param1:MouseEvent) : void
      {
         var _loc5_:CharEntity = null;
         var _loc4_:UserVO = null;
         var _loc3_:Boolean = false;
         var _loc6_:PetUserVO = null;
         var _loc8_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < _players.length)
         {
            if(_players[_loc8_])
            {
               _loc5_ = _players[_loc8_].getComponent(CharEntity) as CharEntity;
               _loc4_ = _loc5_.userVo as UserVO;
               _loc4_.updateHP(-_loc4_.hp / 2,false,"");
            }
            _loc8_++;
         }
         var _loc7_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("pet");
         for each(var _loc2_:GameObject in _loc7_)
         {
            if(!_loc2_.isDie)
            {
               _loc6_ = _loc2_.userVo as PetUserVO;
               if(_loc6_)
               {
                  _loc6_.updateHP(-_loc6_.allhpMax / 2,false,"");
               }
            }
         }
         stage.focus = null;
      }
      
      private function onchangeWQ(param1:MouseEvent) : void
      {
         var _loc2_:CharEntity = null;
         var _loc3_:GameObject = BattleModelManager.getIns().getEntityByCharId(130701);
         if(_loc3_)
         {
            _loc2_ = _loc3_.getComponent(CharEntity) as CharEntity;
         }
         if(_loc2_)
         {
            _loc2_.userVo.updateHP(-_loc2_.userVo.hp / 2,false,"");
         }
      }
      
      private function onchangePe1(param1:MouseEvent) : void
      {
         var _loc5_:int = 0;
         var _loc4_:UserVO = null;
         var _loc2_:GameObject = null;
         var _loc3_:CharEntity = null;
         _loc5_ = 0;
         while(_loc5_ < this._levParame.users.length)
         {
            _loc4_ = UserVO(this._levParame.users[_loc5_]);
            _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(_loc4_);
            if(_loc2_)
            {
               _loc3_ = _loc2_.getComponent(CharEntity) as CharEntity;
               if(_loc3_)
               {
                  _loc3_.userVo.atk += 100000;
                  _loc3_.userVo.hp += 100000;
                  _loc3_.userVo.reHP += 100000;
                  _loc3_.userVo.reMP += 100000;
                  _loc3_.userVo.phyDef += 100000;
               }
            }
            _loc5_++;
         }
      }
      
      private function onchangePe2(param1:MouseEvent) : void
      {
         var _loc2_:int = 2101;
         CommandModelManager.exitBattle();
         CommandModelManager.goToTown(11,100);
      }
      
      private function onchangePe3(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_PLAY_PVP_VIDEO");
      }
      
      private function onchangePe4(param1:MouseEvent) : void
      {
      }
      
      private function onFpsCLick(param1:Event) : void
      {
         var _loc2_:NumericStepper = param1.currentTarget as NumericStepper;
         GameFrame.stage.frameRate = _loc2_.value;
      }
      
      private function onTestZSclick(param1:MouseEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:ManEntity = null;
         var _loc4_:Vector.<GameObject> = GameFrame.battleModelManager.getCamp2();
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc5_];
            _loc3_ = _loc2_.getComponent(ManEntity) as ManEntity;
            if(_loc2_.tags.indexOf("man") > -1 && _loc3_ && _loc3_.gameObject.includeScreen == true)
            {
               _loc3_.userVo.SetHp(0);
            }
            _loc5_++;
         }
         this.stage.focus = null;
      }
      
      private function onTestFrameCLick(param1:Event) : void
      {
         var _loc2_:NumericStepper = param1.currentTarget as NumericStepper;
         BattleModelManager.testFrame = _loc2_.value;
      }
      
      protected function onSk1Selc(param1:Event) : void
      {
         var _loc4_:ResourceVO = null;
         var _loc5_:ComboBox = param1.currentTarget as ComboBox;
         var _loc2_:int = int(_loc5_.selectedItem.id);
         UserModelManager.getIns().playerUserVo1.setTakeSkill(_loc2_,-1,"skill1");
         var _loc3_:SkillConfigVO = UserModelManager.getIns().playerUserVo1.getSkillConfigByID(_loc2_);
         if(_loc3_.resourceId > 0)
         {
            _loc4_ = ResourceManager.getIns().getResourceByID(_loc3_.resourceId);
            AssetManager.getIns().loadAsset(_loc4_.getManBattleURL(),"bytes",ons1complete);
         }
      }
      
      private function ons1complete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc2_.url,_loc2_.data,11,null);
      }
      
      private function ont4(param1:MouseEvent) : void
      {
         if(CheckBox(param1.currentTarget).selected)
         {
            Nape.Ins.createDebug(this);
         }
         else
         {
            Nape.Ins.removeDebug();
         }
      }
      
      private function onCameraZoom(param1:Event) : void
      {
         var _loc2_:Number = _camHSlider.value;
         _loc2_ = MathUtils.decimal(_loc2_,2);
         ls.text = _loc2_.toString();
         camera.ZoomTo(_loc2_);
      }
      
      private function onLookAtClick(param1:MouseEvent) : void
      {
         if(camera.locked == false)
         {
            camera.LookAt(new Vector2D(1000,600));
         }
         else
         {
            camera.LookAt(null);
         }
      }
      
      private function onLookAtClick2(param1:MouseEvent) : void
      {
         var _loc2_:Number = 1;
         _camHSlider.value = 1;
         onCameraZoom(null);
      }
      
      private function onLookAtClick3(param1:MouseEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:Vector2D = null;
         var _loc4_:Vector.<UserVOBase> = this._levParame.users;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(_loc4_[_loc5_]);
            if(_loc2_ && _loc5_ == 0)
            {
               this.camera.SetNocal(true);
               _loc3_ = _loc2_.Position.clone();
               this.camera.LookAt(_loc3_,1,100000);
            }
            _loc5_++;
         }
      }
      
      private function onNextScreenClick(param1:MouseEvent) : void
      {
         GotoNextScreen();
         stage.focus = null;
      }
      
      private function onBackClick(param1:MouseEvent = null) : void
      {
         if(this.levInfo.isTownCity == false)
         {
            CommandModelManager.finishBattle(new LevelResultParam(false,0,0,0,0,0,0,0,0,0,0,null));
         }
         trace("KKK1=" + KKK,(System.freeMemory / 1024 / 1024).toFixed(2),(System.privateMemory / 1024 / 1024).toFixed(2),(System.totalMemory / 1024 / 1024).toFixed(2));
         CommandModelManager.exitBattle();
      }
      
      private function test2() : void
      {
         KKK = KKK + 1;
         trace("KKK2=" + KKK,(System.freeMemory / 1024 / 1024).toFixed(2),(System.privateMemory / 1024 / 1024).toFixed(2),(System.totalMemory / 1024 / 1024).toFixed(2));
         CommandModelManager.goToBattle(KKK,1,false,1,null);
      }
      
      private function onReplayClick(param1:MouseEvent) : void
      {
         BattleModelManager.getIns().removeMapResource();
         CommandModelManager.finishBattle(new LevelResultParam(false,0,0,0,0,0,0,0,0,0,0,null));
         CommandModelManager.rePlay();
      }
      
      private function onPauseClick(param1:MouseEvent) : void
      {
         if(GameFrame.current.isPaused)
         {
            CommandModelManager.resume();
            PushButton(param1.currentTarget).label = "暂停";
         }
         else
         {
            CommandModelManager.pause();
            PushButton(param1.currentTarget).label = "继续";
         }
      }
      
      private function init() : void
      {
         SimpleTextLog.getIns().log2("getTimer()init1=" + getTimer());
         if(GameFrame.current.isPaused)
         {
            CommandModelManager.resume();
         }
         new Nape(this,0,CommonConfig.gravity);
         GameFrame.setScene(_scene);
         _scene.OnActivate(GameFrame.activated);
         ManCreateManager.getIns().addEventListeners("createMonster",onCreateMonster);
         ManCreateManager.getIns().addEventListeners("monsterDead",onMonsterDead);
         GameFrame.stage.addEventListener("keyDown",onKeyDown);
         GameFrame.stage.addEventListener("keyUp",onKeyUp);
         SimpleTextLog.getIns().log2("getTimer()init2=" + getTimer());
         start();
         DamageControl._tempDamage = 0;
         GameFrame.stage.addEventListener("deactivate",onDeactivate);
         SimpleTextLog.getIns().log2("getTimer()init3=" + getTimer());
      }
      
      public function onDeactivate(param1:Event) : void
      {
         var _loc2_:int = 0;
         if(_downKeys.length != _upKeys.length)
         {
            _loc2_ = 0;
            while(_loc2_ < _downKeys.length)
            {
               GameFrame.stage.dispatchEvent(new KeyboardEvent("keyUp",true,false,0,_downKeys[_loc2_]));
               _loc2_++;
            }
         }
         _downKeys.length = _upKeys.length = 0;
      }
      
      public function onPlayBySever() : void
      {
         this._advanceByFrame = true;
      }
      
      public function onAllLoadComplete() : void
      {
         StageTrace.phase("scene.onAllLoadComplete");
         var _loc3_:UserVOBase = null;
         var _loc1_:* = null;
         var _loc2_:UserVOBase = null;
         var _loc4_:int = 0;
         SimpleTextLog.getIns().log("onAllLoadComplete_1QCOnServerFrame.FRAMES.length=" + QCOnServerFrame.FRAMES.length,getTimer());
         if(_levParame.isMultiplayer == false)
         {
            QCOnServerFrame.FRAMES.length = 0;
         }
         var _loc5_:Vector.<UserVOBase> = _levParame.users;
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc3_ = _loc5_[_loc4_];
            if(_loc3_)
            {
               _loc3_.reSetNowTime();
               if(_loc3_.isMe)
               {
                  _loc2_ = _loc3_;
               }
            }
            _loc4_++;
         }
         GameFrame.time = 0;
         GameFrame.millisecond = 0;
         if(isNew == false)
         {
            init();
         }
         ApplicationFacade.getInstance().sendNotification("NF_BATTLE_READY_COMPLETE");
         if(_levParame.isMultiplayer)
         {
            ApplicationFacade.getInstance().sendNotification("IS_SHOW_BUFF",false);
            ApplicationFacade.getInstance().sendNotification("qcSendKey",{
               "keyCode":84,
               "down":1,
               "objs":[{
                  "ready":true,
                  "uid":_loc2_.Id,
                  "teamPs":_loc2_.teamPs
               }]
            });
         }
         SimpleTextLog.getIns().log2("onAllLoadComplete_2QCOnServerFrame.FRAMES.length=" + QCOnServerFrame.FRAMES.length,getTimer());
         if(daojishiMc && daojishiMcAdd == false)
         {
            while(QCOnServerFrame.FRAMES.length > 0)
            {
               QCOnServerFrame.FRAMES.shift();
            }
            GameFrame.juggler.add(daojishiMc);
            daojishiMcAdd = true;
         }
      }
      
      private function ondjsComplete() : void
      {
         var _loc3_:ManEntity = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc1_:RequestVO = null;
         _isKeyReady = true;
         if(_levParame.isPK || _levParame.isPetPk || _levParame.isPvPRobot || _levParame.isPetTower || _levParame.isTongTian || _levParame.Config.countdownMode == 3 || _levParame.isPetLeiTai || _levParame.isPetBrawl)
         {
            _loc5_ = 0;
            while(_loc5_ < _players.length)
            {
               _loc3_ = _players[_loc5_].getComponent(ManEntity) as ManEntity;
               if(_loc3_)
               {
                  _loc3_.CanAI = true;
               }
               _loc5_++;
            }
            _loc4_ = 0;
            while(_loc4_ < _aiPlayer.length)
            {
               _loc3_ = _aiPlayer[_loc4_].getComponent(ManEntity) as ManEntity;
               if(_loc3_)
               {
                  _loc3_.CanAI = true;
               }
               _loc4_++;
            }
            if(_levParame.isPetBrawl)
            {
               PetBrawlManager.getIns().startFight(_players);
            }
         }
         if(this._levParame.enterSendServer)
         {
            if(_levParame.isPK || _levParame.isPetPk)
            {
               _loc2_ = this._levParame.enterSendServer.route;
               _loc1_ = new RequestVO(_loc2_,null);
               _loc1_.param = this._levParame.enterSendServer.param;
               _loc1_.callBackFunc = onBeginPKBack;
               ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc1_);
            }
         }
      }
      
      protected function onBeginPKBack(param1:Object) : void
      {
         EveryWeekSetting.getIns().initData(param1);
         ApplicationFacade.getInstance().sendNotification("CMD_CONSUME_ITEM",param1);
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc3_:UserVOBase = null;
         var _loc2_:* = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         if(!_isKeyReady)
         {
            return;
         }
         SimpleTextLog.getIns().log("KD=" + param1.keyCode);
         var _loc5_:Vector.<UserVOBase> = _levParame.users;
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc3_ = _loc5_[_loc4_];
            if(_loc3_ && _loc3_.isMe)
            {
               ApplicationFacade.getInstance().sendNotification("qcSendKey",{
                  "keyCode":param1.keyCode,
                  "down":1,
                  "uid":_loc3_.Id
               });
               if(_downKeys.indexOf(param1.keyCode) == -1 && (param1.keyCode == 68 || param1.keyCode == 65 || param1.keyCode == 37 || 39))
               {
                  _downKeys.push(param1.keyCode);
               }
            }
            _loc4_++;
         }
      }
      
      private function onKeyUp(param1:KeyboardEvent) : void
      {
         var _loc3_:int = 0;
         var _loc5_:UserVOBase = null;
         var _loc2_:* = null;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         if(!_isKeyReady)
         {
            return;
         }
         SimpleTextLog.getIns().log("KU=" + param1.keyCode);
         var _loc7_:Vector.<UserVOBase> = _levParame.users;
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc5_ = _loc7_[_loc6_];
            if(_loc5_ && _loc5_.isMe)
            {
               ApplicationFacade.getInstance().sendNotification("qcSendKey",{
                  "keyCode":param1.keyCode,
                  "down":0,
                  "uid":_loc5_.Id
               });
               if(this._upKeys.indexOf(param1.keyCode) == -1 && (param1.keyCode == 68 || param1.keyCode == 65 || param1.keyCode == 37 || 39))
               {
                  _upKeys.push(param1.keyCode);
               }
               _loc4_ = this._downKeys.indexOf(param1.keyCode);
               if(_loc4_ != -1)
               {
                  if(this._upKeys[_loc4_] == this._downKeys[_loc4_])
                  {
                     this._downKeys.splice(_loc4_,1);
                     this._upKeys.splice(_loc4_,1);
                  }
               }
            }
            _loc6_++;
         }
      }
      
      protected function start() : void
      {
         var _loc1_:String = ".tmx";
         var _loc2_:String = AssetsURL.getMapURL(levInfo.mapURL + _loc1_);
         if(!AssetManager.getIns().getAsset(_loc2_))
         {
            AssetManager.getIns().loadAsset(_loc2_,"bytes",onpl1);
            return;
         }
         if(_started)
         {
            return;
         }
         _levParame.isLoadingAsset = false;
         SimulateServerFrame.getIns();
         SimulateServerFrame.getIns().SetFrameRate(0);
         if(this._levParame.isPvPVideo || this._levParame.isVideo)
         {
            PlayVideServerFrame.getIns();
         }
         GameFrame.current.otherAdvanceObject = FrameHandler.getIns();
         _started = true;
         SimpleTextLog.getIns().log2("getTimer()loadmap1=" + getTimer());
         loadMap();
         if(GameData.uid == 100 && GameData.isDevelopLocal)
         {
         }
         GameFrame.current.removeEnterFrame();
         GameFrame.juggler.add(this);
         createDebug();
         EventManager.emit("battle_start");
         createSceneBuff();
         this.createMazeBattleItem();
         this.createMazeBattleBuff();
      }
      
      private function onpl1(... rest) : void
      {
         var _loc2_:String = AssetsURL.getMapURL((levInfo.swfURL || levInfo.mapURL) + ".swf");
         AssetManager.getIns().loadAsset(_loc2_,"swf",onpl2);
      }
      
      private function onpl2(... rest) : void
      {
         start();
      }
      
      private function __ttt() : void
      {
         var _loc1_:LevelResultParam = new LevelResultParam(true,0,1,1,1,1,50060,0,0,0,0,null);
         ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",_loc1_);
      }
      
      private function createMazeBattleItem() : void
      {
         var _loc14_:Vector.<MazePropVO> = undefined;
         var _loc3_:MazePropVO = null;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc10_:UserVO = null;
         var _loc1_:GameObject = null;
         var _loc4_:ManEntity = null;
         var _loc2_:Object = null;
         var _loc8_:int = 0;
         var _loc11_:Object = null;
         var _loc9_:Number = NaN;
         var _loc13_:Number = NaN;
         if(this._levParame.isXingDou)
         {
            _loc14_ = MazeDungeonManager.getIns().GetStateProp();
            _loc7_ = 0;
            while(_loc7_ < _loc14_.length)
            {
               _loc3_ = _loc14_[_loc7_];
               _loc3_.UpdateProperty();
               _loc7_++;
            }
            _loc5_ = 0;
            while(_loc5_ < _levParame.users.length)
            {
               _loc10_ = _levParame.users[_loc5_] as UserVO;
               if(_loc10_)
               {
                  _loc10_.SetHp(_loc10_.allhpMax);
                  _loc10_.SetMp(_loc10_.allmpMax);
                  _loc1_ = BattleModelManager.getIns().getEntityByUserVo(_loc10_);
                  if(_loc1_)
                  {
                     _loc4_ = _loc1_.getComponent(ManEntity) as ManEntity;
                     _loc2_ = {};
                     _loc8_ = 0;
                     for(; _loc8_ < _loc14_.length; _loc8_++)
                     {
                        _loc3_ = _loc14_[_loc8_];
                        if(MazePropConfigVO(_loc3_.config).career > 0)
                        {
                           if(MazePropConfigVO(_loc3_.config).career != MazeDungeonManager.getIns().GetCareer(_loc10_.charId))
                           {
                              continue;
                           }
                        }
                        ApplicationFacade.getInstance().sendNotification("nfAddMazeState",{
                           "prop":_loc3_,
                           "userVo":_loc10_
                        });
                        for(var _loc6_:String in _loc3_.property)
                        {
                           _loc11_ = _loc3_.property[_loc6_];
                           _loc9_ = Number(_loc11_.value);
                           if(_loc11_.percent == true)
                           {
                              if(_loc2_.hasOwnProperty(_loc6_) == false)
                              {
                                 _loc2_[_loc6_] = 0;
                              }
                              var _loc15_:String = _loc6_;
                              var _loc16_:Number = _loc2_[_loc15_] + _loc9_;
                              _loc2_[_loc15_] = _loc16_;
                              _loc9_ = 0;
                           }
                           _loc10_.UpdatePropertyByFixed(_loc9_,_loc6_);
                        }
                     }
                     for(var _loc12_:String in _loc2_)
                     {
                        _loc9_ = Number(_loc2_[_loc12_]);
                        _loc13_ = 1;
                        try
                        {
                           _loc13_ = Number(_loc10_["all" + _loc12_]);
                        }
                        catch(error:Error)
                        {
                        }
                        _loc9_ *= _loc13_;
                        _loc10_.UpdatePropertyByFixed(_loc9_,_loc12_);
                     }
                  }
               }
               _loc5_++;
            }
         }
      }
      
      private function createMazeBattleBuff() : void
      {
         var _loc4_:int = 0;
         var _loc8_:Number = NaN;
         var _loc9_:UserVO = null;
         var _loc10_:Vector.<BuffConfigVO> = undefined;
         var _loc1_:GameObject = null;
         var _loc3_:ManEntity = null;
         var _loc15_:YJDogEntity = null;
         var _loc13_:Vector.<GameObject> = undefined;
         var _loc16_:int = 0;
         var _loc5_:GameObject = null;
         var _loc7_:int = 0;
         var _loc14_:BuffConfigVO = null;
         _loc14_ = null;
         var _loc11_:Vector.<GameObject> = undefined;
         var _loc12_:int = 0;
         var _loc2_:GameObject = null;
         var _loc6_:YyDogEntity = null;
         _loc14_ = null;
         if(this._levParame.isXingDou)
         {
            if(!SimpleTextLog.Close)
            {
               SimpleTextLog.getIns().log2("createMazeBattleBuff==================");
            }
            _loc4_ = 0;
            while(_loc4_ < _levParame.users.length)
            {
               _loc9_ = _levParame.users[_loc4_] as UserVO;
               _loc10_ = MazeDungeonManager.getIns().GetBattleBuffs(_loc9_.charId,"appear",-1);
               _loc1_ = BattleModelManager.getIns().getEntityByUserVo(_loc9_);
               if(_loc1_)
               {
                  _loc3_ = _loc1_.getComponent(ManEntity) as ManEntity;
                  if(_loc9_.charId == 2024 || _loc9_.charId == 2094)
                  {
                     _loc13_ = GameObject.FindGameObjectsWithTag("dog");
                     _loc16_ = 0;
                     while(_loc16_ < _loc13_.length)
                     {
                        _loc5_ = _loc13_[_loc16_];
                        _loc15_ = _loc5_.getComponent(YJDogEntity) as YJDogEntity;
                        if(_loc15_ && _loc15_.userVo.parent == _loc9_)
                        {
                           break;
                        }
                        _loc16_++;
                     }
                  }
                  _loc7_ = 0;
                  _loc7_ = 0;
                  while(_loc7_ < _loc10_.length)
                  {
                     _loc8_ = _loc10_[_loc7_].id;
                     _loc14_ = BuffManager.getIns().getBuffConfigById(_loc8_);
                     if(_loc14_.releaseBySkill <= 0)
                     {
                        BuffManager.getIns().createBuffs(_loc8_,_loc3_,_loc3_);
                     }
                     _loc7_++;
                  }
                  if(_loc15_)
                  {
                     _loc10_ = MazeDungeonManager.getIns().GetBattleBuffs(_loc9_.charId,"appear",_loc15_.userVo.charId);
                     _loc7_ = 0;
                     while(_loc7_ < _loc10_.length)
                     {
                        _loc8_ = _loc10_[_loc7_].id;
                        _loc14_ = BuffManager.getIns().getBuffConfigById(_loc8_);
                        if(_loc14_.releaseBySkill <= 0)
                        {
                           BuffManager.getIns().createBuffs(_loc8_,_loc15_,_loc15_);
                        }
                        _loc7_++;
                     }
                  }
                  ApplicationFacade.getInstance().sendNotification("CMD_ON_DAMAGE_XingDou",{
                     "att":_loc3_,
                     "hur":_loc3_
                  },"birth");
                  if(_loc3_ is Yy)
                  {
                     _loc11_ = GameObject.FindGameObjectsWithTag("fox");
                     _loc12_ = 0;
                     while(_loc12_ < _loc11_.length)
                     {
                        _loc2_ = _loc11_[_loc12_];
                        _loc6_ = _loc2_.getComponent(YyDogEntity) as YyDogEntity;
                        if(_loc6_ && _loc6_.userVo.parent == _loc9_)
                        {
                           _loc10_ = MazeDungeonManager.getIns().GetBattleBuffs(_loc9_.charId,"appear",_loc6_.userVo.charId);
                           _loc7_ = 0;
                           while(_loc7_ < _loc10_.length)
                           {
                              _loc8_ = _loc10_[_loc7_].id;
                              _loc14_ = BuffManager.getIns().getBuffConfigById(_loc8_);
                              if(_loc14_.releaseBySkill <= 0)
                              {
                                 BuffManager.getIns().createBuffs(_loc8_,_loc6_,_loc6_);
                              }
                              _loc7_++;
                           }
                        }
                        _loc12_++;
                     }
                  }
               }
               _loc4_++;
            }
         }
      }
      
      private function createMazeBattleBuffByRevive() : void
      {
         var _loc7_:int = 0;
         var _loc4_:UserVO = null;
         var _loc3_:Vector.<BuffConfigVO> = undefined;
         var _loc2_:GameObject = null;
         var _loc6_:ManEntity = null;
         var _loc8_:int = 0;
         var _loc1_:Number = NaN;
         var _loc5_:BuffConfigVO = null;
         if(this._levParame.isXingDou)
         {
            _loc7_ = 0;
            while(_loc7_ < _levParame.users.length)
            {
               _loc4_ = _levParame.users[_loc7_] as UserVO;
               _loc3_ = MazeDungeonManager.getIns().GetBattleBuffs(_loc4_.charId,"revive",-1);
               _loc2_ = BattleModelManager.getIns().getEntityByUserVo(_loc4_);
               if(_loc2_)
               {
                  _loc6_ = _loc2_.getComponent(ManEntity) as ManEntity;
                  _loc8_ = 0;
                  _loc8_ = 0;
                  while(_loc8_ < _loc3_.length)
                  {
                     _loc1_ = _loc3_[_loc8_].id;
                     _loc5_ = _loc3_[_loc8_];
                     if(_loc5_.releaseBySkill <= 0)
                     {
                        BuffManager.getIns().createBuffs(_loc1_,_loc6_,_loc6_);
                     }
                     _loc8_++;
                  }
               }
               _loc7_++;
            }
         }
      }
      
      public function CreateSceneBuff(param1:GameObject) : void
      {
         var _loc8_:Array = null;
         var _loc11_:int = 0;
         var _loc3_:BuffServerVo = null;
         var _loc5_:ManEntity = null;
         var _loc10_:BuffSceneConfigVo = null;
         var _loc2_:Number = NaN;
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         var _loc6_:BuffConfigVO = null;
         var _loc9_:Number = NaN;
         if(_levParame.isMultiplayer == false)
         {
            _loc8_ = BuffSceneManager.getIns().buffServerVos;
            if(_levParame.Config.enableSceneBuff)
            {
               _loc11_ = 0;
               while(_loc11_ < _loc8_.length)
               {
                  _loc3_ = _loc8_[_loc11_];
                  _loc5_ = param1.getComponent(ManEntity) as ManEntity;
                  _loc10_ = ItemVoManager.getIns().getConfigVoById(_loc3_.buffId,"BuffScene") as BuffSceneConfigVo;
                  _loc2_ = _loc10_.buffId;
                  if(_loc10_.dungeonId && _loc10_.dungeonId.length > 0)
                  {
                     _loc4_ = [];
                     _loc7_ = 0;
                     while(_loc7_ < _loc10_.dungeonId.length)
                     {
                        if(_loc10_.dungeonId[_loc7_] > 0)
                        {
                           _loc4_.push(_loc10_.dungeonId[_loc7_]);
                        }
                        _loc7_++;
                     }
                     if(_loc4_.length > 0 && _loc4_.indexOf(this.levInfo.id) < 0)
                     {
                        _loc2_ = 0;
                     }
                  }
                  SimpleTextLog.getIns().log2("CreateSceneBuff",_loc2_);
                  if(_loc2_ > 0)
                  {
                     _loc6_ = BuffManager.getIns().getBuffConfigById(_loc2_);
                     if(!(_loc6_ && _loc6_.effectScene && !_levParame.Config.isTown))
                     {
                        _loc9_ = _loc3_.totalTime;
                        if(_loc3_.totalTime == -1)
                        {
                           _loc9_ = 2147483647;
                        }
                        BuffManager.getIns().createBuffs(_loc2_,_loc5_,_loc5_,null,{
                           "nowTime":_loc3_.nowTime,
                           "resourceId":_loc10_.resourceId,
                           "id":_loc10_.id,
                           "totalTime":_loc9_
                        });
                     }
                  }
                  _loc11_++;
               }
            }
         }
      }
      
      private function createSceneBuff() : void
      {
         var _loc1_:Array = BuffSceneManager.getIns().buffServerVos;
         ApplicationFacade.getInstance().sendNotification("CMD_ADD_SCENE_BUFF_IN_BATTLE",_loc1_);
      }
      
      protected function onEnter(param1:Event) : void
      {
         var _loc2_:FrameVO = null;
         _loc2_ = null;
         var _loc3_:int = 0;
         if(!_isAsseReady)
         {
            if(ManResourceManager.getIns().isAllReady && SkillProxy.getSkillParamIsAllReady())
            {
               SimpleTextLog.getIns().log2("isallready2=",getTimer());
               _isAsseReady = true;
               if(_levParame.isMultiplayer)
               {
                  while(QCOnServerFrame.FRAMES.length > 0)
                  {
                     _loc2_ = QCOnServerFrame.FRAMES.shift();
                     if(_loc2_)
                     {
                        onReceiveServerFrame(_loc2_);
                     }
                  }
                  if(_levParame.isPvPRobot || _levParame.isPvPVideo || _levParame.isVideo || _levParame.isLh)
                  {
                     onAllLoadComplete();
                  }
                  else
                  {
                     SimpleTextLog.getIns().log2("QCOnServerFrame.FRAMES.length=" + QCOnServerFrame.FRAMES.length);
                     sendToServerReady();
                  }
                  return;
               }
               onAllLoadComplete();
            }
            else
            {
               checkBuildPer();
            }
            return;
         }
         if(QCOnServerFrame.FRAMES.length > 0)
         {
            _loc2_ = QCOnServerFrame.FRAMES.shift();
            if(_loc2_)
            {
               onReceiveServerFrame(_loc2_);
               if(QCOnServerFrame.BU_Frame == false)
               {
               }
               _loc3_ = 0;
               if(QCOnServerFrame.FRAMES.length > 90)
               {
                  _loc3_ = 8;
               }
               else if(QCOnServerFrame.FRAMES.length > 30)
               {
                  _loc3_ = 4;
               }
               if(QCOnServerFrame.FRAMES.length > 4)
               {
                  _loc3_ = 2;
               }
               while(_loc3_ > 0)
               {
                  _loc3_--;
                  _loc2_ = QCOnServerFrame.FRAMES.shift();
                  if(_loc2_)
                  {
                     onReceiveServerFrame(_loc2_);
                  }
               }
            }
            if(QCOnServerFrame.FRAMES.length > 4)
            {
            }
            if(SimulateServerFrame.getIns().frameRate != 0)
            {
               _loc2_ = QCOnServerFrame.FRAMES.shift();
               if(_loc2_)
               {
                  onReceiveServerFrame(_loc2_);
               }
               while(_loc2_ != null)
               {
                  _loc2_ = QCOnServerFrame.FRAMES.shift();
                  if(_loc2_)
                  {
                     onReceiveServerFrame(_loc2_);
                  }
               }
            }
         }
      }
      
      private function sendToServerReady() : void
      {
         var _loc1_:SocketTeamProxy = ApplicationFacade.getInstance().retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
         if(_loc1_)
         {
            _loc1_.request(CopyHandlerURL.get_loadComplete(),null,null);
         }
         SimpleTextLog.getIns().log2(CopyHandlerURL.get_loadComplete());
      }
      
      private function checkBuildPer() : void
      {
         var _loc1_:Array = ManResourceManager.getIns().getReadyPerArr();
         if(this.levInfo.isPvP() == false)
         {
            ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",{
               "msg":"关卡初始化中...",
               "per":_loc1_[0] / _loc1_[1]
            });
         }
      }
      
      protected function loadMap() : void
      {
         var _loc2_:Class = null;
         SimpleTextLog.getIns().log2("getTimer()1=" + getTimer());
         var _loc3_:String = AssetsURL.getMapURL((levInfo.swfURL || levInfo.mapURL) + ".swf");
         _mapswfAssetItem = AssetManager.getIns().getAsset(_loc3_);
         var _loc1_:String = ".tmx";
         _loc3_ = AssetsURL.getMapURL(levInfo.mapURL + _loc1_);
         _maptmxAssetItem = AssetManager.getIns().getAsset(_loc3_);
         createMap();
         this.updateMap();
         _isKeyReady = true;
         GameFrame.current.Play();
         while(true)
         {
            §§push(ManCreateManager.getIns());
            if(this.levInfo.id >= 1)
            {
               if(this.levInfo.id <= 80)
               {
                  if(!this._levParame.isCard)
                  {
                     §§push(false);
                     break;
                  }
               }
               else if(this.levInfo.id >= 40010)
               {
                  if(this.levInfo.id <= 40270)
                  {
                     §§push(false);
                     break;
                  }
               }
            }
            §§push(true);
            break;
         }
         §§pop().StartCreate(§§pop());
         if(this._levParame.isWorldBoss)
         {
            this.onWorldBossChangeHp(HandWorldBossInfoCmd.BattleResponse.Boss.hp);
         }
         if(_levParame.isQc || _levParame.isXzQc || _levParame.isPK || _levParame.isPetPk || _levParame.isPetTower || _levParame.isPvP || _levParame.isTongTian || _levParame.Config.countdownMode == 3 || _levParame.isPvP2 || _levParame.isPetLeiTai || _levParame.isPetBrawl)
         {
            if(_levParame.isPetPk)
            {
               _loc2_ = AssetManager.getIns().getClass("petpk","djs");
            }
            else if(_levParame.isPetTower)
            {
               _loc2_ = AssetManager.getIns().getClass("petpk","djs");
            }
            else if(_levParame.isPetLeiTai || _levParame.isPetBrawl)
            {
               _loc2_ = AssetManager.getIns().getClass("petpk","djs");
            }
            else if(_levParame.isPvP)
            {
               _loc2_ = AssetManager.getIns().getClass("qc","djs9");
            }
            else if(_levParame.isPvP2)
            {
               _loc2_ = AssetManager.getIns().getClass("qc","djs9");
            }
            else if(_levParame.isQc || _levParame.isXzQc)
            {
               _loc2_ = AssetManager.getIns().getClass("qc","djs9");
            }
            else
            {
               _loc2_ = AssetManager.getIns().getClass("qc","djs");
            }
            daojishiMc = new McClip(_loc2_);
            daojishiMc.GotoAndStop(1);
            daojishiMc.loop = 0;
            this.stage.addChild(daojishiMc.display);
            daojishiMc.display.x = 940 / 2;
            daojishiMc.display.y = 590 / 2;
            _isKeyReady = false;
         }
         ApplicationFacade.getInstance().removeMediator("LoadingBattleProgressMediator");
         _short = new ShortKey();
      }
      
      private function createMap() : void
      {
         var _loc23_:int = 0;
         var _loc19_:ScreenRangeConfigVO = null;
         var _loc48_:Shape = null;
         var _loc39_:int = 0;
         var _loc6_:TMXLayer = null;
         var _loc43_:int = 0;
         var _loc31_:ObjectVO = null;
         var _loc36_:Class = null;
         var _loc35_:String = null;
         var _loc49_:* = undefined;
         var _loc5_:GameObject = null;
         var _loc4_:TMXLayer = null;
         var _loc27_:Object = null;
         var _loc24_:int = 0;
         var _loc14_:ObjectVO = null;
         var _loc18_:DungeonTowerConfigVO = null;
         var _loc16_:PrefabBasic = null;
         var _loc1_:CountDownProgress = null;
         _loc14_ = null;
         _loc16_ = null;
         _loc1_ = null;
         var _loc40_:int = 0;
         var _loc13_:Object = null;
         var _loc22_:int = 0;
         var _loc8_:MonsterBirthVO = null;
         var _loc3_:Vector2D = null;
         var _loc15_:UserVO = null;
         var _loc41_:Number = NaN;
         var _loc28_:Number = NaN;
         _loc5_ = null;
         _loc23_ = 0;
         _loc23_ = 0;
         var _loc2_:Point = null;
         _loc2_ = null;
         var _loc50_:ObjectVO = null;
         _loc50_ = null;
         var _loc51_:int = 0;
         var _loc17_:PetUserVO = null;
         var _loc34_:Point = null;
         var _loc12_:Array = null;
         var _loc45_:int = 0;
         _loc23_ = 0;
         var _loc42_:RigidBody = null;
         var _loc44_:RigidBody = null;
         var _loc20_:int = 0;
         var _loc37_:int = int(_levParame.users.length);
         _loc23_ = 0;
         while(_loc23_ < _loc37_)
         {
            _loc15_ = _levParame.users[_loc23_] as UserVO;
            if(_levParame.Config.isHalo())
            {
               if(_loc15_ && _loc15_.isMe)
               {
                  _levParame.nowScreen = LocalDailyFourUI.seatNumber(_loc23_ + 1);
               }
               if(_loc15_)
               {
                  _loc15_.nowScreen = LocalDailyFourUI.seatNumber(_loc23_ + 1);
               }
            }
            _loc23_++;
         }
         var _loc46_:String = ".tmx";
         if(GameData.isRelease)
         {
         }
         var _loc32_:String = AssetsURL.getMapURL(levInfo.mapURL + _loc46_);
         var _loc29_:String = AssetsURL.getMapURL((levInfo.swfURL || levInfo.mapURL) + ".swf");
         _map = new TMXTileMap();
         _map.standAlone = true;
         var _loc26_:AssetItem = AssetManager.getIns().getAsset(_loc32_);
         var _loc9_:XML = new XML(_loc26_.data);
         var _loc21_:TMXResource = new TMXResource(_loc9_);
         _loc26_ = AssetManager.getIns().getAsset(_loc29_);
         _loc21_.AddResBySwf(_loc26_.loaderInfo);
         _map.setTmxResource(_loc21_);
         _map.DrawLayer();
         getCreateManData();
         addChild(_map.layer1);
         addChild(_map.layer2);
         addChild(_map.layer3);
         addChild(_scene);
         addChild(_map.layer4);
         _map.layer4.mouseEnabled = false;
         _scene.mouseEnabled = false;
         var _loc47_:Array = [];
         _loc39_ = 0;
         while(_loc39_ < _map.layers.length)
         {
            _loc6_ = _map.layers[_loc39_];
            if(_loc6_.name != "walkable1")
            {
               _loc6_.mouseEnabled = _loc6_.mouseChildren = false;
            }
            if(_loc6_.name == "ground" || _loc6_.name == "floor" || _loc6_.name == "REdge" || _loc6_.name == "wall" || _loc6_.name == "medge")
            {
               Nape.Ins.shapeFactory.createByTmxLayer(_loc6_.layerVo as ObjectLayerVO,1);
            }
            else if(_loc6_.name == "prefabs")
            {
               _loc43_ = 0;
               while(_loc43_ < ObjectLayerVO(_loc6_.layerVo).objects.length)
               {
                  Gateway;
                  BattleItem;
                  BattleAttackItem;
                  Trigger;
                  Platform;
                  Dead;
                  DropDown;
                  GoNextScreenTrigger;
                  CameraTrigger;
                  GoToNextScreen;
                  Ground;
                  BgMusic;
                  _loc31_ = ObjectLayerVO(_loc6_.layerVo).objects[_loc43_];
                  Image;
                  KeyTrigger;
                  Keytrigger0_2Entity;
                  Keytrigger2_2aEntity;
                  HowToPlay;
                  PlayMovie;
                  Cartoon;
                  CartoonPlayer;
                  CatchPetCheckInEntity;
                  DestoryAfterBossDeadEntity;
                  BattleItemDropAttack;
                  ChangeScreenRange;
                  Drop;
                  DestoryByOthersDeletedEntity;
                  TriggerMapBarrierAlpha;
                  BuffTrigger;
                  FUbattle;
                  Shoubattle;
                  FuProgress;
                  TimeBuffTrigger;
                  TimeProgress;
                  Transfer;
                  OnOffGround;
                  OnOffGround2;
                  OnOffGround3;
                  FuHitProgress;
                  DelTimeBuffTrigger;
                  WeatherTrigger;
                  TriggerLevHard3Entity;
                  QcProgress;
                  CountDownProgress;
                  WaveProgress;
                  MouseTrigger;
                  Column20Entity;
                  ClearMonsterAfterBossDeadEntity;
                  ActiveTriggerEntity;
                  MoveToEntity;
                  BattleItemMan;
                  BlackManRange;
                  CheckMonsterBirthDeadEntity;
                  MoveEntity;
                  PlayMapMovieClip;
                  LuDeer;
                  DialogTrigger;
                  Medge;
                  StayTrigger;
                  Stay16_3a;
                  ShenShou08Progress;
                  TrapEntity;
                  ShowAfterMonsterBirthEntity;
                  Keytriggerhalo_1Entity;
                  HaloGame1ControlEntity;
                  HaloGame2ControlEntity;
                  Lev17_3shengzi;
                  HaloGameEatBeansControlEntity;
                  ActiveItemTrigger;
                  ShenShou12Progress;
                  CheckMonsterDeadEntity;
                  Keytrigger_team107Entity;
                  DeleteItemTrigger;
                  SetFloorTrigger;
                  Keytrigger_team108Entity;
                  StayShiRenHua;
                  Keytrigger21_2bEntity;
                  Keytrigger21_3Entity;
                  Statue;
                  AddStageEffectEntity;
                  Keytrigger22_2Entity;
                  Keytrigger24_3Entity;
                  TriggerPvp08Entity;
                  Keytrigger_20_3aEntity;
                  RandomSummonMonsterEntity;
                  RandomTileEntity;
                  LoopBg;
                  DialogLev27_1;
                  BossDialogue;
                  if(_loc31_.createAtInit != false)
                  {
                     if(_loc31_.type == "birth")
                     {
                        _playerBirthObjectVo = _loc31_;
                     }
                     else if(_loc31_.type == "birth1")
                     {
                        _playerBirthObjectVos[0] = _loc31_;
                     }
                     else if(_loc31_.type == "birth2")
                     {
                        _playerBirthObjectVos[1] = _loc31_;
                     }
                     else if(_loc31_.type == "birth3")
                     {
                        _playerBirthObjectVos[2] = _loc31_;
                     }
                     else if(_loc31_.type == "birth4")
                     {
                        _playerBirthObjectVos[3] = _loc31_;
                     }
                     else
                     {
                        if(_levParame.Config.isPetBrawl() && _loc31_.type == "RoleIdle")
                        {
                           _loc31_.properties.userVo = _levParame.masters.shift();
                        }
                        _loc35_ = _loc31_.properties.prefabs;
                        if(_loc35_ == null)
                        {
                           _loc35_ = _loc31_.type;
                        }
                        if(_loc35_)
                        {
                           try
                           {
                              _loc36_ = getDefinitionByName("prefabs." + _loc35_) as Class;
                           }
                           catch(error:Error)
                           {
                              _loc36_ = getDefinitionByName("com.wdcgame.prefabs." + _loc35_) as Class;
                           }
                        }
                        else
                        {
                           _loc36_ = getDefinitionByName("com.wdcgame.prefabs.PrefabBasic") as Class;
                        }
                        _loc49_ = new _loc36_(_loc31_);
                        _loc5_ = _loc49_.gameObject;
                        if(_loc31_.layer)
                        {
                           _loc4_ = _map.GetLayerByName(_loc31_.layer);
                           if(_loc4_)
                           {
                              _loc4_.addChild(_loc5_);
                           }
                           else
                           {
                              _loc47_.push({
                                 "layer":_loc31_.layer,
                                 "ga":_loc5_
                              });
                           }
                        }
                     }
                  }
                  _loc43_++;
               }
            }
            else if(_loc6_.name == "triggers")
            {
               _loc27_ = [{
                  "id":1,
                  "mid":900101
               },{
                  "id":2,
                  "mid":10101
               },{
                  "id":8,
                  "mid":10201
               },{
                  "id":9,
                  "mid":10201
               }];
               _loc27_ = this._levParame.getCardMonsterData();
               if(this._levParame && this._levParame.isUnionWar)
               {
                  UnionWarManager.getIns().reBuildMonsterBirth(ObjectLayerVO(_loc6_.layerVo).objects);
               }
               else if(this._levParame && this._levParame.Config && this._levParame.Config.difficult == 1)
               {
                  ManCreateManager.getIns().buildActivityMonster(ObjectLayerVO(_loc6_.layerVo).objects);
               }
               ManCreateManager.getIns().buildBirthFromObjectVo(ObjectLayerVO(_loc6_.layerVo).objects,_loc27_);
               ManCreateManager.getIns().buildTriggerFromObjectVo(ObjectLayerVO(_loc6_.layerVo).objects,_loc27_);
            }
            else if(_loc6_.name == "screenStart")
            {
               GameFrame.battleModelManager.buildScreenStart(ObjectLayerVO(_loc6_.layerVo).objects);
               if(_loc6_.visible)
               {
                  _loc48_ = new Shape();
                  _loc24_ = 0;
                  while(_loc24_ < _levParame.Config.screenStart.length)
                  {
                     _loc19_ = _levParame.Config.screenStart[_loc24_];
                     _loc48_.graphics.beginFill(0,0.3);
                     _loc48_.graphics.drawRect(_loc19_.x,_loc19_.y,_loc19_.width,_loc19_.height);
                     _loc24_++;
                  }
                  this.addChild(_loc48_);
               }
            }
            else if(_loc6_.name == "revivePoint")
            {
               GameFrame.battleModelManager.buildRevivePoint(ObjectLayerVO(_loc6_.layerVo).objects);
            }
            _loc39_++;
         }
         if(this._levParame.Config.countdown > 0)
         {
            _loc14_ = new ObjectVO();
            _loc14_.name = "countdown";
            _loc14_.properties = new Dictionary();
            _loc14_.properties.active = true;
            _loc14_.properties.script = "prefabs.scripts.CountDownProgress";
            _loc14_.properties.totalTime = this._levParame.Config.countdown;
            _loc18_ = TowerModelManager.getIns().currDungeonTowerConfig;
            if(_loc18_ && this._levParame.Config.isRoleTower())
            {
               _loc14_.properties.totalTime = _loc18_.countdown;
            }
            CountDownProgress;
            _loc16_ = new PrefabBasic(_loc14_);
            _loc16_.objectVo = _loc14_;
            _loc1_ = _loc16_.gameObject.getComponent(CountDownProgress) as CountDownProgress;
            if(_loc1_)
            {
               _loc1_.InitType(1);
            }
         }
         if(this._levParame.Config.isTeamThree())
         {
            _loc14_ = new ObjectVO();
            _loc14_.name = "countdown";
            _loc14_.properties = new Dictionary();
            _loc14_.properties.active = true;
            _loc14_.properties.script = "prefabs.scripts.CountDownProgress";
            _loc14_.properties.totalTime = -1;
            CountDownProgress;
            _loc16_ = new PrefabBasic(_loc14_);
            _loc16_.objectVo = _loc14_;
            _loc1_ = _loc16_.gameObject.getComponent(CountDownProgress) as CountDownProgress;
            if(_loc1_)
            {
               _loc1_.InitType(3);
            }
         }
         _loc40_ = 0;
         while(_loc40_ < _loc47_.length)
         {
            _loc13_ = _loc47_[_loc40_];
            if(_loc13_.layer == "UIBattleLayer")
            {
               ApplicationFacade.getInstance().retrieveMediator("UIBattleLayerMediator").getViewComponent().addChild(_loc13_.ga);
            }
            _loc40_++;
         }
         var _loc33_:Vector.<Point> = new Vector.<Point>();
         if(this._levParame.isPetTower || this._levParame.Config.isPetBrawl())
         {
            _loc22_ = 1;
            while(_loc22_ <= 3)
            {
               _loc8_ = ManCreateManager.getIns().getMonsterBirthVo(_loc22_);
               if(_loc8_)
               {
                  _loc33_.push(new Point(_loc8_.x,_loc8_.y));
               }
               else
               {
                  _loc33_.push(_loc33_[_loc33_.length - 1]);
               }
               _loc22_++;
            }
         }
         if(this._levParame.isPetLeiTai)
         {
            MathUtils.RandSeed = this._levParame.Response.message.randomSeed;
            if(!this._levParame.isPetLeiTaiSee)
            {
               SimulateServerFrame.getIns().SetFrameRate(10);
            }
         }
         else if(this._levParame.isPetBrawl)
         {
         }
         if(this._levParame.Config.isPetForest())
         {
            try
            {
               _loc3_ = UserModelManager.getIns().getPetForestPos();
               if(_loc3_)
               {
                  _playerBirthObjectVo.x = _loc3_.x;
                  _playerBirthObjectVo.y = _loc3_.y;
                  _playerBirthObjectVo.width = 1;
                  _playerBirthObjectVo.height = 1;
               }
            }
            catch(error:Error)
            {
            }
         }
         ApplicationFacade.getInstance().sendNotification("nfLoadingAssetscomplete");
         if(!_playerBirthObjectVo)
         {
            _playerBirthObjectVo = _playerBirthObjectVos[0];
         }
         _loc41_ = _playerBirthObjectVo.getCenter().x;
         _loc28_ = _playerBirthObjectVo.getCenter().y;
         var _loc10_:Number = 100;
         var _loc11_:Number = 640;
         var _loc30_:int = 1;
         if(_playerBirthObjectVo.properties.hasOwnProperty("direction"))
         {
            _loc30_ = int(_playerBirthObjectVo.properties.direction);
         }
         if(_levParame.isPvP2)
         {
            if(_loc37_ < _playerBirthObjectVos.length)
            {
               if(_loc37_ == 2)
               {
                  _playerBirthObjectVos.splice(1,1);
               }
               else if(_loc37_ == 3)
               {
               }
            }
         }
         if(_levParame.Config.isTeacher() && _loc37_ < 2)
         {
            this._isTeacher1 = true;
         }
         var _loc25_:Boolean = false;
         _loc23_ = 0;
         while(_loc23_ < _loc37_)
         {
            _loc15_ = _levParame.users[_loc23_] as UserVO;
            if(_loc15_ && _loc15_.isNotJoinBattle && _levParame.isP2)
            {
               _loc25_ = true;
            }
            _loc23_++;
         }
         if(_levParame.Config.isPk() && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc25_ = true;
         }
         if(!_loc25_ && _levParame.Config.countdownMode > 0)
         {
            _loc25_ = true;
         }
         if(_levParame.isXingDou && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc25_ = true;
         }
         if(_levParame.isTongTian && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc25_ = true;
         }
         if(false)
         {
            _loc25_ = false;
         }
         _loc23_ = 0;
         while(_loc23_ < _loc37_)
         {
            _loc15_ = _levParame.users[_loc23_] as UserVO;
            if(_loc15_)
            {
               _loc15_.delKey2();
               if(_loc25_ || (_levParame.isMultiplayer || _levParame.isUnionBoss || _levParame.isWorldBoss) && _loc15_.is2p)
               {
                  _loc15_.setkey2();
               }
               SimpleTextLog.getIns().log("uvo=" + _loc15_.name);
               if(_loc15_ === UserModelManager.getIns().playerUserVo1 || _loc15_ == UserModelManager.getIns().playerUserVo2)
               {
                  _loc15_.haloId = HaloManager.getIns().getBody();
                  _loc15_.haloFacadeId = HaloManager.getIns().getMyHaloFacade(_loc15_.haloId);
               }
            }
            else
            {
               SimpleTextLog.getIns().log("uvo= null");
            }
            if(_levParame.isPetPk || _levParame.isPetLeiTai)
            {
               if(_loc15_.isMe)
               {
                  _loc30_ = 1;
                  _loc41_ = _loc10_;
               }
               else
               {
                  _loc30_ = -1;
                  _loc41_ = _loc11_;
               }
               this.createPkPet(_loc15_ as PetUserVO,_loc41_ + _loc23_ * 0,_loc28_ + _loc23_ * 0,_loc30_);
               if(_loc30_ == 1)
               {
                  _loc10_ += 100;
               }
               else
               {
                  _loc11_ += 100;
               }
            }
            else if(_levParame.isPetTower)
            {
               _loc2_ = _loc33_[_loc15_.teamPs];
               _loc41_ = _loc2_.x;
               _loc28_ = _loc2_.y;
               if(_loc15_.isMe)
               {
                  _loc30_ = 1;
                  _loc41_ = _loc2_.x - this._levParame.Config.width / 2;
               }
               else
               {
                  _loc30_ = -1;
               }
               if(_loc15_ is PetUserVO)
               {
                  this.createPkPet(_loc15_ as PetUserVO,_loc41_,_loc28_,_loc30_);
               }
               else
               {
                  this.createPetTowerMonster(_loc15_,_loc41_,_loc28_,_loc30_);
               }
            }
            else if(_levParame.Config.isPetBrawl())
            {
               _loc2_ = _loc33_[_loc15_.teamPs];
               _loc41_ = _loc2_.x;
               _loc28_ = _loc2_.y;
               if(_loc15_.isMe)
               {
                  _loc30_ = 1;
                  _loc41_ = _loc2_.x - this._levParame.Config.width / 2;
               }
               else
               {
                  _loc30_ = -1;
               }
               if(_loc15_ is PetUserVO)
               {
                  this.createPkPet(_loc15_ as PetUserVO,_loc41_,_loc28_,_loc30_);
               }
               else
               {
                  this.createPetTowerMonster(_loc15_,_loc41_,_loc28_,_loc30_);
               }
            }
            else if(_levParame.Config.isHetiBattle())
            {
               this.createHetiPet(_loc15_ as PetUserVO,_loc41_,_loc28_,_loc30_);
            }
            else
            {
               if(_levParame.isTongTian)
               {
                  if(_loc15_.isMe)
                  {
                     _loc41_ = _playerBirthObjectVo.getCenter().x;
                     _loc30_ = 1;
                  }
                  else
                  {
                     _loc41_ = Number(_playerBirthObjectVo.properties.otherPlayerX);
                     _loc30_ = -1;
                     if(_loc23_ > 1)
                     {
                        _loc41_ += 100;
                     }
                  }
               }
               else if(_levParame.Config.countdownMode == 3)
               {
                  if(_loc15_.isMe)
                  {
                     _loc41_ = _playerBirthObjectVo.getCenter().x;
                     _loc30_ = 1;
                  }
                  else
                  {
                     _loc41_ = Number(_playerBirthObjectVo.properties.otherPlayerX);
                     _loc30_ = -1;
                  }
               }
               else if(_levParame.Config.isPvP2() || _levParame.Config.isQc2())
               {
                  _loc50_ = _playerBirthObjectVos.shift();
                  _loc41_ = _loc50_.getCenter().x;
                  _loc28_ = _loc50_.getCenter().y;
                  if(_loc23_ >= _loc37_ / 2)
                  {
                     _loc30_ = -1;
                  }
               }
               else if(_levParame.Config.isHalo() && _levParame.isMultiplayer | LocalDailyFourUI.isLocal())
               {
                  _loc50_ = _playerBirthObjectVos[LocalDailyFourUI.birthIndex(_loc23_)];
                  _loc41_ = _loc50_.getCenter().x;
                  _loc28_ = _loc50_.getCenter().y;
                  if(_loc15_ && _loc23_ > 0)
                  {
                     _loc15_.noTakeYyDog = true;
                  }
               }
               if(_loc15_)
               {
                  _loc51_ = _loc23_ + 1;
                  if(_levParame.isMultiplayer)
                  {
                     _loc51_ = 1;
                  }
                  _loc41_ = resetPosx(_loc41_);
                  _loc28_ = resetPosy(_loc28_);
                  _loc5_ = createPlayer(_loc15_,_loc51_,_loc41_ + _loc23_ * 0,_loc28_ + _loc23_ * 0,_loc30_);
                  if(_loc5_)
                  {
                     if(_levParame.isMultiplayer == false)
                     {
                        if(_levParame.isTongTian)
                        {
                           if(_loc15_.isMe)
                           {
                              _loc17_ = ModelManager.getPetUserVos(_loc15_.ps);
                              if(_loc17_)
                              {
                                 _loc17_.campId = _loc15_.campId;
                                 _loc17_.hpMax *= CommonConfig.petpkHpMaxQualificationIndex;
                                 _loc17_.hp = _loc17_.hpMax;
                                 _loc17_.isPetPk = true;
                                 _loc17_.ps = 1;
                                 _loc15_.currentPet = _loc17_;
                                 _loc17_.isPk = true;
                                 _loc17_.petBadge = PwcManager.getIns().curBadge;
                                 createPet(_loc17_,_loc41_,_loc28_,_loc15_ as UserVO,1);
                              }
                           }
                           else if(_loc15_.currentPet)
                           {
                              _loc15_.currentPet.hpMax *= CommonConfig.petpkHpMaxQualificationIndex;
                              _loc15_.currentPet.hp = _loc15_.currentPet.hpMax;
                              _loc15_.currentPet.isPetPk = true;
                              _loc15_.currentPet.isPk = true;
                              this.createPet(_loc15_.currentPet as PetUserVO,_loc41_,_loc28_,_loc15_,-1);
                           }
                        }
                        else
                        {
                           _loc17_ = PetModelManamger.getIns().getMyFight(_loc15_.ps);
                           if(_loc17_)
                           {
                              _loc17_.campId = _loc15_.campId;
                              _loc17_.petBadge = PwcManager.getIns().curBadge;
                              createPet(_loc17_,_loc41_,_loc28_,_loc15_ as UserVO,1);
                           }
                        }
                     }
                     else if(_levParame.Config.isHalo())
                     {
                        if(!_loc15_.isMe)
                        {
                           _loc15_.noSkin = true;
                           _loc5_.noSkin = true;
                           _loc5_.visible = false;
                        }
                     }
                     createMagicWeapon(_loc5_,_loc15_ as UserVO,_loc41_ + _loc5_.DirectionX * -130,_loc28_);
                     _loc34_ = getFairyPosOffset(_loc15_);
                     createFairy(_loc5_,_loc15_ as UserVO,_loc41_ + _loc5_.DirectionX * _loc34_.x,_loc28_ + _loc34_.y);
                     _loc34_ = getWeaponSpiritPosOffset(_loc15_);
                     createWeaponSpirit(_loc5_,_loc15_ as UserVO,_loc41_ + _loc5_.DirectionX * _loc34_.x,_loc28_ + _loc34_.y);
                     if((_levParame.isQc || _levParame.isXzQc || _levParame.isPvP) && _levParame.users.length == 2)
                     {
                        _loc41_ = 850;
                        _loc41_ = Number(_playerBirthObjectVo.properties.otherPlayerX);
                        _loc30_ = -1;
                     }
                     if(_levParame.isPK && _levParame.users.length == 2)
                     {
                        _loc41_ = 800;
                        _loc30_ = -1;
                     }
                     createDog(_loc15_,_loc41_ - _loc30_ * 50,_loc28_,_loc30_,_loc5_,_loc23_);
                     createMoYuan(_loc15_,_loc41_,_loc28_,_loc30_,_loc5_,_loc23_);
                  }
               }
            }
            _loc23_++;
         }
         _loc19_ = _levParame.Config.screenStart[0];
         camera = new Camera2(this,new Rectangle(0,0,GameData.STAGE_WIDTH,GameData.STAGE_HEIGHT),new Rectangle(_loc19_.x,_loc19_.y,_loc19_.width,_loc19_.height),_levParame);
         camera.follows(_players);
         camera.advanceTime(0.03);
         if(_playerBirthObjectVo && _playerBirthObjectVo.properties.hasOwnProperty("lookAt"))
         {
            if(this._levParame.Config.isPvP2() || this._levParame.Config.isQc2())
            {
               _loc12_ = _playerBirthObjectVo.properties.lookAt1.split(";");
               _loc45_ = int(_levParame.users.length);
               _loc23_ = 0;
               while(_loc23_ < _loc45_)
               {
                  if(_levParame.users[_loc23_])
                  {
                     if(_levParame.users[_loc23_].isMe)
                     {
                        if(_loc23_ < Math.ceil(_loc45_ / 2))
                        {
                           _loc12_ = _playerBirthObjectVo.properties.lookAt2.split(";");
                        }
                        break;
                     }
                  }
                  _loc23_++;
               }
            }
            else
            {
               _loc12_ = _playerBirthObjectVo.properties.lookAt.split(";");
            }
            this.camera.LookAt(new Vector2D(int(_loc12_[0]),int(_loc12_[1])),0.2,_playerBirthObjectVo.properties.stayTime);
         }
         var _loc38_:Boolean = false;
         if(_levParame.isQc == false && _levParame.isXzQc == false && _levParame.isUnionBoss == false && _levParame.isWorldBoss == false && _levParame.isPvP == false && _levParame.isPvP2 == false && _levParame.Config.isTeacher() == false && _levParame.isTongTian == false && _levParame.Config.countdownMode != 3)
         {
            _loc38_ = true;
         }
         if(GameFrame.battleModelManager.isPersonalView())
         {
            _loc38_ = false;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isTeamThree() || GameFrame.battleModelManager.levelInfo.Config.isSingleThree())
         {
         }
         if(_loc38_)
         {
            createTwoWall();
         }
         else
         {
            _loc42_ = createRoleWall(5);
            _loc44_ = createRoleWall(_levParame.Config.width - 5);
            _loc42_.collisionMask = _loc44_.collisionMask = 2 | CollisionGroup.SKILL_ROLE | 0x80 | 0x100000;
         }
         if(Nape.Ins.hasDebug)
         {
            Nape.Ins.createDebug(this);
         }
         var _loc7_:Boolean = true;
         if(_levParame.Config.isHalo())
         {
            _loc7_ = false;
         }
         if(_loc7_)
         {
            createScreenWall();
         }
         preLoadGameOverAsset();
         if(_levParame.isUnionBoss)
         {
            onUnionBossPlayerAdd(HandUnionBossInfoCmd._users);
         }
         else if(_levParame.isWorldBoss)
         {
            onUnionBossPlayerAdd(HandWorldBossInfoCmd._users);
         }
         if(_levParame.Config.isHalo())
         {
            _loc20_ = 0;
            while(_loc20_ < _loc37_)
            {
               _loc15_ = _levParame.users[_loc20_] as UserVO;
               if(_loc15_)
               {
                  if(_loc15_.isMe)
                  {
                     SwitchToScreen(LocalDailyFourUI.seatNumber(_loc20_ + 1));
                  }
               }
               _loc20_++;
            }
            this.map.checkDel(_levParame.nowScreen);
         }
      }
      
      private function getFairyPosOffset(param1:UserVO) : Point
      {
         var _loc2_:FairyVo = null;
         var _loc3_:ItemVo = param1.equipments.fairy;
         if(_loc3_)
         {
            _loc2_ = ModelManager.getFairyConfigVO(_loc3_.id,_loc3_.step);
            if(_loc2_)
            {
               return new Point(_loc2_.followOffset[0],_loc2_.followOffset[1]);
            }
         }
         return new Point(-100,-100);
      }
      
      private function getWeaponSpiritPosOffset(param1:UserVO) : Point
      {
         var _loc2_:WeaponSpiritVo = null;
         var _loc3_:ItemVo = param1.equipments.weaponSpirit;
         if(_loc3_)
         {
            _loc2_ = ModelManager.getWeaponSpiritConfigVO(_loc3_.id,_loc3_.step);
            if(_loc2_)
            {
               if(!_loc2_.followOffset)
               {
                  _loc2_.followOffset = [-80,-100];
               }
               return new Point(_loc2_.followOffset[0],_loc2_.followOffset[1]);
            }
         }
         return new Point(-100,-100);
      }
      
      protected function createDog(param1:UserVO, param2:Number, param3:Number, param4:int, param5:GameObject, param6:int) : void
      {
         var _loc9_:UserVO = null;
         var _loc7_:GameObject = null;
         var _loc8_:YJDogEntity = null;
         if(param1.configVo.id == 2024 || param1.configVo.id == 2094)
         {
            _loc9_ = UserVO.buildFormConfigVo(ManModelManager.getIns().getManById(2034,true));
            _loc9_.parent = param1;
            _loc9_.CloneUvoAllProperty(param1);
            _loc9_.configVo.isHatredZero = true;
            _loc9_.parent = param1;
            _loc9_.canAddHp = false;
            _loc7_ = ManCreateManager.getIns().Create(_loc9_,param2,param3,param4,2034,param1.campId == 1 ? 2 : 1048576,param1.campId,"monster",31,Monster1,false,"dog" + (param6 + 1),ZSort.getManStartZ() + 10000 - 2);
            _loc7_.addTags("man");
            _loc9_.addXpUservo = param1;
            _loc9_.addXiXueUservo = param1;
            _loc9_.isPk = param1.isPk;
            _loc9_.isQc = param1.isQc;
            _loc9_.isPvP = param1.isPvP;
            _loc9_.isPvP2 = param1.isPvP2;
            _loc7_.addTags("dog");
            _loc7_.parentGameObject = param5;
            _loc8_ = _loc7_.getComponent(YJDogEntity) as YJDogEntity;
            _loc8_.changeResouce(param1.getYJDogOtherMid());
            param5.childrensGameObject.push(_loc7_);
         }
      }
      
      protected function createMoYuan(param1:UserVO, param2:Number, param3:Number, param4:int, param5:GameObject, param6:int) : void
      {
         var _loc10_:UserVO = null;
         var _loc9_:GameObject = null;
         if(param1.configVo.id == 2081)
         {
            _loc10_ = UserVO.buildFormConfigVo(ManModelManager.getIns().getManById(2051,true));
            _loc10_.parent = param1;
            _loc10_.CloneUvoAllProperty(param1);
            _loc10_.configVo.isHatredZero = true;
            _loc10_.parent = param1;
            _loc10_.canAddHp = false;
            _loc9_ = ManCreateManager.getIns().Create(_loc10_,param2,param3,param4,2051,param1.campId == 1 ? 2 : 1048576,param1.campId,"monster",12,Monster1,false,"moyuan" + (param6 + 1),ZSort.getManStartZ() + 10000 - 2);
            _loc9_.addTags("man");
            _loc10_.addXpUservo = param1;
            _loc10_.addXiXueUservo = param1;
            _loc9_.parentGameObject = param5;
            param5.childrensGameObject.push(_loc9_);
            _loc9_.visible = false;
            for each(var _loc8_:SkillConfigVO in _loc10_.configVo.skills)
            {
               for each(var _loc7_:SkillConfigVO in param1.configVo.skills)
               {
                  if(_loc7_.actionName == "skill10" && ActionState.isSkillKey(_loc8_.actionName))
                  {
                     _loc8_.setLevel(_loc7_.level);
                  }
               }
               SimpleTextLog.getIns().log2("跟随魔猿技能" + _loc8_.name,_loc8_.level);
               if(_loc8_.level == 0)
               {
                  _loc8_.level = 1;
               }
            }
            SimpleTextLog.getIns().log2("跟随魔猿.allhit=" + _loc10_.allhit,"跟随魔猿.allatk=" + _loc10_.allatk,"跟随魔猿.allcritical=" + _loc10_.allcritical,"跟随魔猿.alldodge=" + _loc10_.alldodge,"跟随魔猿.allguardian=" + _loc10_.allguardian,"跟随魔猿.allhpMax=" + _loc10_.allhpMax,"跟随魔猿.alllucky=" + _loc10_.alllucky,"跟随魔猿.allmpMax=" + _loc10_.allmpMax,"跟随魔猿.allphyDef=" + _loc10_.allphyDef,"跟随魔猿.allreHP=" + _loc10_.allreHP,"跟随魔猿.allreMP=" + _loc10_.allreMP,"跟随魔猿.alltoughness=" + _loc10_.alltoughness);
         }
      }
      
      protected function preLoadGameOverAsset() : void
      {
      }
      
      private function createScreenWall() : void
      {
         var _loc3_:GameObject = null;
         var _loc1_:Vector2D = null;
         var _loc4_:int = 0;
         var _loc2_:ScreenRangeConfigVO = null;
         _leftWall = createWall(Vector2D.weak(0,_levParame.Config.height / 2),null);
         _loc4_ = 0;
         while(_loc4_ < _levParame.Config.screenStart.length)
         {
            _loc2_ = _levParame.Config.screenStart[_loc4_];
            _loc1_ = Vector2D.zero;
            _loc1_.x = _loc2_.x + _loc2_.width;
            _loc1_.y = _loc2_.y + _loc2_.height / 2;
            if(_loc2_.wallDirOnInit == -1)
            {
               _loc1_.x = _loc2_.x;
            }
            _loc3_ = createWall(_loc1_,_loc2_);
            _screenWalls[_loc2_.screen] = _loc3_;
            _loc4_++;
         }
      }
      
      private function createWall(param1:Vector2D, param2:ScreenRangeConfigVO = null) : GameObject
      {
         var _loc4_:GameObject = new GameObject();
         _loc4_.addTags("wall");
         var _loc3_:RigidBody = new RigidBody("kc",param1);
         if(param2)
         {
            _loc3_.addBoxCollider(0,0,10,param2.height);
         }
         else
         {
            _loc3_.addBoxCollider(0,0,10,_levParame.Config.height);
         }
         _loc3_.body.isBullet = true;
         _loc3_.collisionGroup = 1024;
         _loc3_.sensorGroup = 1024;
         var _loc5_:Material = new Material(0,0,0,1,0);
         _loc3_.material = _loc5_;
         _loc4_.addComponent(_loc3_);
         _loc4_.Awake();
         return _loc4_;
      }
      
      private function createTwoWall() : void
      {
         _roleRightWall = createRoleWall(0);
         _roleLeftWall = createRoleWall(GameData.STAGE_WIDTH);
      }
      
      private function createRoleWall(param1:int) : RigidBody
      {
         var _loc3_:GameObject = new GameObject();
         var _loc2_:RigidBody = new RigidBody("kc",Vector2D.weak(param1,_levParame.Config.height / 2));
         _loc2_.addBoxCollider(0,0,20,_levParame.Config.height);
         _loc2_.collisionGroup = 16384;
         _loc2_.collisionMask = 2 | CollisionGroup.SKILL_ROLE | 0x80;
         _loc2_.sensorGroup = 16384;
         _loc2_.body.isBullet = true;
         var _loc4_:Material = new Material(0,0,0,1,0);
         _loc2_.material = _loc4_;
         _loc3_.addTags("edgeRole");
         _loc3_.addComponent(_loc2_);
         _loc3_.Awake();
         SimpleTextLog.getIns().log2("createRoleWall_levParame.Config" + _levParame.Config.name,_levParame.Config.width,_levParame.Config.height);
         return _loc2_;
      }
      
      private function updateWall() : void
      {
         var _loc2_:Vector2D = null;
         var _loc3_:int = 0;
         var _loc1_:Ts = null;
         if(_roleRightWall && _roleRightWall.deleted == false)
         {
            _loc2_ = _roleRightWall.position;
            _loc2_.x = -camera.realTX / camera.scale;
            _roleRightWall.position = _loc2_;
         }
         if(_roleLeftWall && _roleLeftWall.deleted == false)
         {
            _loc2_ = _roleLeftWall.position;
            _loc2_.x = (-camera.viewPort.x + camera.viewPort.width) / camera.scale;
            _roleLeftWall.position = _loc2_;
         }
         if(_leftWall)
         {
            if(camera.minx / camera.scale >= camera.realMinx)
            {
               if(_loc2_)
               {
                  _loc2_.x = camera.realMinx;
                  if(_leftWall.Position.x != _loc2_.x)
                  {
                     _loc3_ = 0;
                     while(_loc3_ < _players.length)
                     {
                        _loc1_ = _players[_loc3_].getComponent(Ts) as Ts;
                        if(_loc1_)
                        {
                           _loc1_.OnNextScreen();
                        }
                        _loc3_++;
                     }
                  }
                  _leftWall.setPosition(_loc2_);
               }
            }
         }
      }
      
      protected function createPlayer(param1:UserVOBase, param2:int, param3:Number = 0, param4:Number = 200, param5:int = 1) : GameObject
      {
         param2 = LocalDailyFourUI.playerNumber(param1,param2);
         var _loc9_:GameObject = null;
         _loc9_ = null;
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         SimpleTextLog.getIns().log("createPlayer",param3,param4);
         if(!param1 || param1.isNotJoinBattle)
         {
            return null;
         }
         var _loc6_:int = ModelManager.getManResVO(param1.charId).resourceType;
         if(this._levParame.Config.isShou())
         {
            _loc9_ = ManCreateManager.getIns().Create(param1,param3,param4,param5,param1.charId,param1.campId == 1 ? 2 : 1048576,param1.campId,"player",_loc6_,RoleShou,false,"player" + param2,ZSort.getManStartZ() + 10000);
         }
         else
         {
            _loc9_ = ManCreateManager.getIns().Create(param1,param3,param4,param5,param1.charId,param1.campId == 1 ? 2 : 1048576,param1.campId,"player",_loc6_,Role,false,"player" + param2,ZSort.getManStartZ() + 10000);
         }
         if(param2 == 1)
         {
            _loc9_.addTags("player1");
         }
         else if(param2 == 2)
         {
            _loc9_.addTags("player2");
         }
         if(!(GameData.isDebug && GameData.uid == 100))
         {
            _loc9_.mouseEnabled = _loc9_.mouseChildren = false;
         }
         _loc9_.addTags("man");
         _loc10_ = 0;
         while(_loc10_ < _players.length)
         {
            if(_players[_loc10_].isDie)
            {
               _players.splice(_loc10_,1);
               break;
            }
            _loc10_++;
         }
         if(_levParame.isQc || _levParame.isXzQc)
         {
            if(param1.isMe)
            {
               addPlayer(_loc9_);
            }
         }
         else if(_levParame.isPvP)
         {
            if(param1.isMe)
            {
               addPlayer(_loc9_);
            }
            else
            {
               _aiPlayer.push(_loc9_);
            }
         }
         else if(_levParame.isPvP2)
         {
            if(param1.isMe)
            {
               addPlayer(_loc9_);
            }
         }
         else if(_levParame.isTongTian)
         {
            if(param1.isMe)
            {
               addPlayer(_loc9_);
            }
            else
            {
               _aiPlayer.push(_loc9_);
            }
         }
         else if(_levParame.Config.countdownMode == 3)
         {
            if(param1.isMe)
            {
               addPlayer(_loc9_);
            }
            else
            {
               _aiPlayer.push(_loc9_);
               _loc9_.tag = "monster";
            }
         }
         else if(_levParame.Config.isTeacher() || GameFrame.battleModelManager.isPersonalView())
         {
            if(param1.isMe)
            {
               if(!_cameraTargets)
               {
               }
               this._players.length = 0;
               addPlayer(_loc9_);
               if(this.camera)
               {
                  this.camera.follows(this._players);
               }
            }
         }
         else
         {
            addPlayer(_loc9_);
         }
         SimpleTextLog.getIns().log3("_players : " + _players.length);
         _loc9_.buffTagetType = "1";
         if(this._levParame.Config.battleBuffs && this._levParame.Config.battleBuffs.length > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < this._levParame.Config.battleBuffs.length)
            {
               _loc8_ = int(this._levParame.Config.battleBuffs[_loc7_]);
               BuffManager.getIns().createBuffs(_loc8_,_loc9_,_loc9_.getComponent(ManEntity) as ManEntity);
               _loc7_++;
            }
         }
         return _loc9_;
      }
      
      private function createMagicWeapon(param1:GameObject, param2:UserVO, param3:int, param4:int) : void
      {
         if(_levParame.Config.closeMagicWeapon)
         {
            return;
         }
         var _loc5_:ItemVo = param2.equipments.amulet;
         if(_loc5_)
         {
            __itemVO = _loc5_;
            new MagicWeapon(_loc5_,param2,param1,param3,param4,param1.campId,_levParame);
            this.createMagicWeaponSkill(_loc5_,param2);
         }
      }
      
      protected function createMagicWeaponSkill(param1:ItemVo, param2:UserVO) : void
      {
         var _loc9_:Object = null;
         var _loc7_:MazePropVO = null;
         var _loc8_:Vector.<GameObject> = undefined;
         var _loc3_:GameObject = null;
         var _loc5_:MagicWeaponEntity = null;
         if(!param1)
         {
            return;
         }
         if(_levParame.Config.closeMagicWeapon)
         {
            return;
         }
         var _loc4_:MagicweaponEffectVo = MagicweaponManager.getIns().getPassivityEffect(param1);
         var _loc6_:Object = ItemVoManager.getIns().getConfigJsonByName("MagicweaponEffect");
         SimpleTextLog.getIns().log2("createMagicWeaponSkill",param2.name);
         if(_loc4_)
         {
            SimpleTextLog.getIns().log2("skkkk----",_loc4_.name,_loc6_);
         }
         if(_loc6_ && _loc4_ && _loc4_.triggerWay == 0)
         {
            _loc9_ = _loc6_[_loc4_.id];
            if(_loc9_)
            {
               _loc7_ = new MazePropVO();
               _loc7_.type = "mazeProp";
               _loc7_.useCount = 0;
               _loc7_.totalCount = 0;
               _loc7_.amount = 1;
               _loc7_.config = _loc4_;
               _loc7_.totalCount = 0;
               MagicweaponManager.getIns().createMazeBattleItem(_loc7_,param2);
               MagicweaponManager.getIns().createMazeBattleBuff(_loc7_,param2);
            }
         }
         else if(_loc6_ && _loc4_ && _loc4_.triggerWay == 3)
         {
            _loc8_ = GameObject.FindGameObjectsWithTag("magicWeapon");
            for each(_loc3_ in _loc8_)
            {
               if(_loc3_.name == "MagicWeapon_" + param2.userId + "_" + param2.ps)
               {
                  _loc5_ = _loc3_.getComponent(MagicWeaponEntity) as MagicWeaponEntity;
                  if(_loc5_)
                  {
                     _loc5_.resetTriggerCout();
                  }
                  break;
               }
            }
         }
      }
      
      public function onUpdateMagicWeaponSkill() : void
      {
         var _loc1_:UserVO = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this._levParame.users.length)
         {
            _loc1_ = UserVO(this._levParame.users[_loc2_]);
            MagicweaponManager.getIns().removeMagicSkill("magicWeaponSkill" + _loc1_.userId + "_" + _loc1_.ps);
            createMagicWeaponSkill(_loc1_.equipments.amulet,_loc1_);
            _loc2_++;
         }
      }
      
      private function createFairy(param1:GameObject, param2:UserVO, param3:int, param4:int) : void
      {
         if(_levParame.isMultiplayer)
         {
            return;
         }
         if(_levParame.Config.closeFairy)
         {
            return;
         }
         if(_levParame.getCloseFairy())
         {
            return;
         }
         var _loc5_:ItemVo = param2.equipments.fairy;
         if(_loc5_)
         {
            new Fairy(_loc5_,param2,param1,param3,param4,param1.campId,_levParame);
         }
      }
      
      private function createWeaponSpirit(param1:GameObject, param2:UserVO, param3:int, param4:int) : void
      {
         if(_levParame.isMultiplayer)
         {
            return;
         }
         if(_levParame.Config.closeWeaponSpirit)
         {
            return;
         }
         if(param2.showWeaponSpirit != 1)
         {
            return;
         }
         var _loc5_:ItemVo = param2.equipments.weaponSpirit;
         if(_loc5_)
         {
            new WeaponSpirit(_loc5_,param2,param1,param3,param4,param1.campId,_levParame);
         }
      }
      
      public function createPet(param1:PetUserVO, param2:Number, param3:Number, param4:UserVO, param5:int) : void
      {
         var _loc14_:Array = null;
         var _loc6_:Array = null;
         var _loc9_:PetBadgeVo = null;
         var _loc12_:Object = null;
         var _loc13_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc10_:int = 0;
         if(_levParame.Config.closePet)
         {
            return;
         }
         SimpleTextLog.getIns().log2("PwcManager.getIns().curBadge=",PwcManager.getIns().curBadge);
         if(_levParame.Config.canTakePetBadge)
         {
            if(int(PwcManager.getIns().curBadge) > 0)
            {
               _loc9_ = Unify.vo(PwcManager.getIns().curBadge,"PetBadge");
               _loc14_ = _loc9_.buffIds.split(";") || [];
               SimpleTextLog.getIns().log2("PwcManager.getIns().buffids=",_loc14_);
               _loc12_ = PwcManager.getIns().getBadgeById(PwcManager.getIns().curBadge);
               if(_loc12_)
               {
                  _loc13_ = Number(_loc12_.expiredTime);
                  _loc11_ = _loc13_ - GameData.serverTime;
                  _loc11_ = _loc11_ / 1000;
                  if(_loc11_ < 0)
                  {
                     _loc11_ = 1;
                  }
                  _loc6_ = [];
                  _loc10_ = 0;
                  while(_loc10_ < _loc14_.length)
                  {
                     _loc6_.push(_loc11_);
                     _loc10_++;
                  }
               }
            }
         }
         __pet = param1;
         var _loc7_:int = ModelManager.getManResVO(param1.charId).resourceType;
         var _loc8_:GameObject = ManCreateManager.getIns().Create(param1,param2,param3,param5,param1.charId,param1.campId == 1 ? 2 : 1048576,param1.campId,"pet",_loc7_,Pet,true,"pet" + param1.ps,ZSort.getManStartZ() + 9000,null,{
            "buffIds":_loc14_,
            "totalTimes":_loc6_
         });
         _loc8_.addTags("pet");
         _loc8_.addTags("man");
         _loc8_.name = PetModelManamger.getIns().createName(param1.userId,param1.ps);
         param1.playerUserVo = param4;
         _loc8_.mouseEnabled = _loc8_.mouseChildren = false;
         ApplicationFacade.getInstance().sendNotification("nfAddNewPet",param1);
         _loc8_.buffTagetType = "2";
         if(_levParame.isTongTian)
         {
            _aiPlayer.push(_loc8_);
         }
      }
      
      public function createPkPet(param1:PetUserVO, param2:Number, param3:Number, param4:int) : void
      {
         var _loc5_:int = ModelManager.getManResVO(param1.charId).resourceType;
         param1.buffTagetType = "2";
         var _loc6_:GameObject = ManCreateManager.getIns().Create(param1,param2,param3,param4,param1.charId,param1.campId == 1 ? 2 : 1048576,param1.campId,"pet",_loc5_,Pet,true,"pet" + param1.ps,ZSort.getManStartZ() + 9000);
         _loc6_.addTags("pet");
         _loc6_.addTags("man");
         _loc6_.name = PetModelManamger.getIns().createName(param1.userId,param1.ps);
         param1.playerUserVo = null;
         _loc6_.mouseEnabled = _loc6_.mouseChildren = false;
         _players.push(_loc6_);
         _loc6_.buffTagetType = "2";
      }
      
      public function createPetTowerMonster(param1:UserVO, param2:Number, param3:Number, param4:int) : void
      {
         var _loc5_:int = ModelManager.getManResVO(param1.charId).resourceType;
         var _loc7_:GameObject = ManCreateManager.getIns().Create(param1,param2,param3,param4,param1.charId,param1.campId == 1 ? 2 : 1048576,param1.campId,"pet",_loc5_,Pet,true,"pet" + param1.ps,ZSort.getManStartZ() + 9000);
         _loc7_.addTags("pet");
         _loc7_.addTags("man");
         _loc7_.name = PetModelManamger.getIns().createName(param1.userId,param1.ps);
         _loc7_.mouseEnabled = _loc7_.mouseChildren = false;
         _players.push(_loc7_);
         _loc7_.buffTagetType = "2";
         var _loc6_:ManEntity = _loc7_.getComponent(ManEntity) as ManEntity;
         if(_loc6_)
         {
            _loc6_.createPetelf();
         }
      }
      
      public function createHetiPet(param1:PetUserVO, param2:int, param3:int, param4:int = 1) : void
      {
         var _loc14_:Array = null;
         var _loc5_:Array = null;
         var _loc10_:PetBadgeVo = null;
         var _loc13_:Object = null;
         var _loc15_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc11_:int = 0;
         var _loc9_:UserVO = param1.playerUserVo;
         param1.updateKey();
         if(param1.keyBoard)
         {
            param1.keyBoard.setKey(-1,"HORSE");
            param1.keyBoard.setKey(-1,"HORSE");
         }
         if(param1.keyBoard2)
         {
            param1.keyBoard2.setKey(-1,"HORSE");
            param1.keyBoard2.setKey(-1,"HORSE");
         }
         if(_levParame.Config.canTakePetBadge)
         {
            if(int(PwcManager.getIns().curBadge) > 0)
            {
               _loc10_ = Unify.vo(PwcManager.getIns().curBadge,"PetBadge");
               _loc14_ = _loc10_.buffIds.split(";") || [];
               SimpleTextLog.getIns().log2("PwcManager.getIns().buffids=",_loc14_);
               _loc13_ = PwcManager.getIns().getBadgeById(PwcManager.getIns().curBadge);
               if(_loc13_)
               {
                  _loc15_ = Number(_loc13_.expiredTime);
                  _loc12_ = _loc15_ - GameData.serverTime;
                  _loc12_ = _loc12_ / 1000;
                  if(_loc12_ < 0)
                  {
                     _loc12_ = 1;
                  }
                  _loc5_ = [];
                  _loc11_ = 0;
                  while(_loc11_ < _loc14_.length)
                  {
                     _loc5_.push(_loc12_);
                     _loc11_++;
                  }
               }
            }
         }
         if(param4 == 0)
         {
            param4 = 1;
         }
         var _loc6_:int = ModelManager.getManResVO(param1.charId).resourceType;
         var _loc8_:GameObject = ManCreateManager.getIns().Create(param1,param2,param3,param4,param1.charId,2,1,"horse",_loc6_,Horse,true,"horse" + param1.ps,ZSort.getManStartZ() + 9000,null,{
            "manDispTexture":null,
            "buffIds":_loc14_,
            "totalTimes":_loc5_
         });
         _loc8_.mouseEnabled = _loc8_.mouseChildren = false;
         _loc8_.addTags("man");
         _loc8_.addTags("heti");
         _loc8_.buffTagetType = "6";
         ApplicationFacade.getInstance().sendNotification("nfChangeToHorse",param1);
         addPlayer(_loc8_);
         var _loc7_:ManEntity = _loc8_.getComponent(ManEntity) as ManEntity;
         if(_loc7_)
         {
            _loc7_.checkPlatform();
         }
      }
      
      public function createHorse(param1:PetUserVO, param2:Vector2D, param3:Object, param4:Number, param5:Number, param6:PetUserVO, param7:int = 1) : void
      {
         var _loc13_:int = 0;
         var _loc23_:Array = null;
         var _loc9_:Array = null;
         var _loc17_:PetBadgeVo = null;
         var _loc20_:Object = null;
         var _loc22_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc15_:int = 0;
         var _loc19_:Vector.<GameObject> = undefined;
         _loc15_ = 0;
         var _loc12_:GameObject = null;
         var _loc21_:YJDogEntity = null;
         var _loc8_:ManEntity = null;
         var _loc24_:PetUserVO = param1.horseUserVo;
         _loc24_.Id = param1.playerUserVo.Id;
         var _loc16_:UserVO = param1.playerUserVo;
         if(_levParame && _levParame.isMultiplayer)
         {
            _loc13_ = 0;
            while(_loc13_ < _levParame.users.length)
            {
               if(_levParame.users[_loc13_].isMe && _levParame.users[_loc13_].userId == param1.playerUserVo.userId)
               {
                  _loc24_.Id = _levParame.users[_loc13_].Id;
                  _loc16_ = UserVO(_levParame.users[_loc13_]);
               }
               _loc13_++;
            }
         }
         _loc24_.endurance = _loc24_.enduranceMax;
         _loc24_.playerUserVo = _loc16_;
         _loc24_.ps = param1.ps;
         _loc24_.calHitcomboxAddUserVo = _loc16_;
         _loc24_.updateKey();
         _loc24_.delKey2();
         if(_loc16_.keyBoard2)
         {
            _loc24_.setkey2();
         }
         _loc24_.copyPropertyFrom(param1,true);
         _loc24_.petBadge = PwcManager.getIns().curBadge;
         _loc24_.showFace = param1.showFace;
         if(_levParame.Config.canTakePetBadge)
         {
            if(int(PwcManager.getIns().curBadge) > 0)
            {
               _loc17_ = Unify.vo(PwcManager.getIns().curBadge,"PetBadge");
               _loc23_ = _loc17_.buffIds.split(";") || [];
               SimpleTextLog.getIns().log2("PwcManager.getIns().buffids=",_loc23_);
               _loc20_ = PwcManager.getIns().getBadgeById(PwcManager.getIns().curBadge);
               if(_loc20_)
               {
                  _loc22_ = Number(_loc20_.expiredTime);
                  _loc18_ = _loc22_ - GameData.serverTime;
                  _loc18_ = _loc18_ / 1000;
                  if(_loc18_ < 0)
                  {
                     _loc18_ = 1;
                  }
                  _loc9_ = [];
                  _loc15_ = 0;
                  while(_loc15_ < _loc23_.length)
                  {
                     _loc9_.push(_loc18_);
                     _loc15_++;
                  }
               }
            }
         }
         if(param7 == 0)
         {
            param7 = 1;
         }
         var _loc10_:int = ModelManager.getManResVO(_loc24_.charId).resourceType;
         var _loc14_:GameObject = ManCreateManager.getIns().Create(_loc24_,param2.x,param2.y,param7,_loc24_.charId,2,1,"horse",_loc10_,Horse,true,"horse" + _loc24_.ps,ZSort.getManStartZ() + 9000,null,{
            "manDispTexture":param3,
            "buffIds":_loc23_,
            "totalTimes":_loc9_
         });
         _loc14_.mouseEnabled = _loc14_.mouseChildren = false;
         _loc14_.addTags("man");
         if(param1.isHeti())
         {
            _loc14_.addTags("heti");
         }
         ApplicationFacade.getInstance().sendNotification("NF_REMOVE_ROLE_SKILL",_loc16_);
         _loc14_.buffTagetType = "6";
         ApplicationFacade.getInstance().sendNotification("nfChangeToHorse",_loc24_);
         ApplicationFacade.getInstance().sendNotification("NF_ADD_ROLE_SKILL",_loc24_);
         addPlayer(_loc14_);
         if(_loc16_.charId == 2024 || _loc16_.charId == 2094)
         {
            _loc19_ = GameObject.FindGameObjectsWithTag("dog");
            _loc15_ = 0;
            while(_loc15_ < _loc19_.length)
            {
               _loc12_ = _loc19_[_loc15_];
               _loc21_ = _loc12_.getComponent(YJDogEntity) as YJDogEntity;
               if(_loc21_ && _loc21_.userVo.parent == _loc16_)
               {
                  _loc8_ = _loc14_.getComponent(ManEntity) as ManEntity;
                  _loc12_.parentGameObject = _loc14_;
                  _loc21_.ReSetPar(_loc8_);
                  break;
               }
               _loc15_++;
            }
         }
         var _loc11_:ManEntity = _loc14_.getComponent(ManEntity) as ManEntity;
         if(_loc11_)
         {
            _loc11_.checkPlatform();
         }
      }
      
      public function createTransing(param1:Number, param2:UserVO, param3:Vector2D, param4:int, param5:UserVO, param6:TakeSkillParam) : void
      {
         var _loc19_:RoleConfigVO = null;
         var _loc16_:int = 0;
         var _loc7_:Object = null;
         var _loc12_:Array = null;
         var _loc18_:SkillParam = null;
         var _loc17_:Class = Class(MonsterTransing);
         var _loc8_:Boolean = param1 > 0 && ManModelManager.getIns().getManById(param1).aiId > 0;
         var _loc11_:int = 11;
         if(param1 > 0)
         {
            _loc11_ = ModelManager.getManResVO(param1).resourceType;
         }
         else
         {
            _loc11_ = 31;
         }
         var _loc10_:int = 2;
         var _loc15_:int = param2.campId;
         if(param1 > 0)
         {
            param5 = new UserVO();
            _loc19_ = ManModelManager.getIns().getManById(param1,true);
            param5 = UserVO.buildFormConfigVo(_loc19_);
            _loc16_ = MCardManager.getIns().getBossLevel(param1);
            if(_loc16_ < 1)
            {
               _loc16_ = 1;
            }
            param5.level = _loc16_;
            param5.CloneUvoAllPropertyByTrans(param2);
            GameFrame.battleModelManager.addUseBossCardCnt(1);
         }
         else
         {
            _loc17_ = Class(Role);
         }
         if(param1 < 1)
         {
            param1 = param5.charId;
            _loc7_ = MonsterRoleProxy.getConfigObjectById(0);
            _loc12_ = _loc7_.cardTime.split(";");
            _loc18_ = new SkillParam();
            _loc18_.summonSurvivalTime = _loc12_[0];
            param5.enduranceMax = _loc18_.summonSurvivalTime;
            param5.endurance = param5.enduranceMax;
            param5.clearTakeItem();
         }
         param5.ps = param2.ps;
         param5.Id = param2.Id;
         param5.userId = param2.userId;
         param5.playerUserVo = param2;
         param5.updateKey();
         param5.isMonsterTransforming = true;
         param5.delKey2();
         if(param2.keyBoard2)
         {
            param5.setkey2();
         }
         param5.endurance = param5.enduranceMax;
         param5.calHitcomboxAddUserVo = param2;
         param5.isMe = true;
         param5.transformingTakeSkill = param6;
         param3.y -= 2;
         var _loc14_:GameObject = ManCreateManager.getIns().Create(param5,param3.x,param3.y,param4,param1,_loc10_,_loc15_,"player",_loc11_,_loc17_,false,"player_" + param2.ps,ZSort.getManStartZ() + 10000,null,null,null);
         var _loc9_:CharEntity = _loc14_.getComponent(CharEntity) as CharEntity;
         if(_loc9_ && _loc18_)
         {
            _loc9_.setSummon(_loc18_);
         }
         _loc14_.addTags("man");
         _loc14_.mouseEnabled = _loc14_.mouseChildren = false;
         BattleModelManager.getIns().addEntity(_loc14_,_loc14_.campId);
         ApplicationFacade.getInstance().sendNotification("NF_REMOVE_ROLE_SKILL",param2);
         ApplicationFacade.getInstance().sendNotification("NF_TRANSING_TO_MONSTER",param5);
         ApplicationFacade.getInstance().sendNotification("NF_ADD_ROLE_SKILL",param5);
         addPlayer(_loc14_);
         CreateSceneBuff(_loc14_);
         if(param1 > 0)
         {
            _loc14_.buffTagetType = "7";
         }
         else
         {
            _loc14_.buffTagetType = "1";
         }
         var _loc13_:ManEntity = _loc14_.getComponent(ManEntity) as ManEntity;
         if(_loc13_)
         {
            _loc13_.checkPlatform();
         }
         GameFrame.battleModelManager.levelInfo.addTransingMonster(param5);
         createDog(param5,param3.x - param4 * 50,param3.y,param4,_loc14_,param5.ps);
         createMoYuan(param5,param3.x,param3.y,param4,_loc14_,param5.ps);
      }
      
      public function exitMonster(param1:UserVO, param2:int, param3:int) : void
      {
         var _loc4_:YJ = null;
         var _loc8_:UserVOBase = param1.playerUserVo;
         ApplicationFacade.getInstance().sendNotification("NF_REMOVE_ROLE_SKILL",param1);
         ApplicationFacade.getInstance().sendNotification("NF_ADD_ROLE_SKILL",_loc8_);
         ApplicationFacade.getInstance().sendNotification("NF_TRANSING_TO_MONSTER",_loc8_);
         var _loc7_:GameObject = createPlayer(_loc8_,_loc8_.ps,param2,param3);
         CreateSceneBuff(_loc7_);
         var _loc6_:ManEntity = _loc7_.getComponent(ManEntity) as ManEntity;
         if(_loc6_)
         {
            _loc6_.checkPlatform();
            if(_loc6_)
            {
               BuffManager.getIns().createBuffs(1001201,_loc6_,_loc6_);
            }
         }
         if(_loc8_.charId == 2024 || _loc8_.charId == 2094)
         {
            _loc4_ = _loc6_ as YJ;
            if(_loc4_)
            {
               _loc4_.ReTakeDog();
            }
         }
         else if(_loc8_.charId == 2081)
         {
            this.createMoYuan(_loc8_ as UserVO,param2,param3,1,_loc7_,0);
         }
         var _loc5_:ItemVo = UserVO(_loc8_).equipments.amulet;
         if(_loc5_)
         {
            this.createMagicWeaponSkill(_loc5_,UserVO(_loc8_));
         }
      }
      
      protected function addPlayer(param1:GameObject) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _players.length)
         {
            if(_players[_loc2_].isDie)
            {
               _players.splice(_loc2_,1);
            }
            _loc2_++;
         }
         _players.push(param1);
      }
      
      public function exitHorse(param1:PetUserVO, param2:Number, param3:Number, param4:Boolean) : void
      {
         var _loc8_:int = 0;
         var _loc5_:YJ = null;
         ApplicationFacade.getInstance().sendNotification("nfRemovePet",param1.horseUserVo);
         ApplicationFacade.getInstance().sendNotification("NF_REMOVE_ROLE_SKILL",param1.horseUserVo);
         param1.copyPropertyFrom(param1.horseUserVo,false);
         if(param4)
         {
            param1.petBadge = PwcManager.getIns().curBadge;
            createPet(param1,param2,param3,param1.playerUserVo,1);
         }
         var _loc9_:UserVO = param1.playerUserVo;
         if(_levParame && _levParame.isMultiplayer)
         {
            _loc8_ = 0;
            while(_loc8_ < _levParame.users.length)
            {
               if(_levParame.users[_loc8_].isMe && _levParame.users[_loc8_].userId == _loc9_.userId)
               {
                  _loc9_ = UserVO(_levParame.users[_loc8_]);
               }
               _loc8_++;
            }
         }
         var _loc10_:GameObject = createPlayer(_loc9_,_loc9_.ps,param2,param3);
         param1.endurance = 0;
         ApplicationFacade.getInstance().sendNotification("NF_ADD_ROLE_SKILL",param1.playerUserVo);
         CreateSceneBuff(_loc10_);
         var _loc7_:ManEntity = _loc10_.getComponent(ManEntity) as ManEntity;
         if(_loc7_)
         {
            _loc7_.checkPlatform();
         }
         if(param1.playerUserVo.charId == 2024 || param1.playerUserVo.charId == 2094)
         {
            _loc5_ = _loc7_ as YJ;
            if(_loc5_)
            {
               _loc5_.ReTakeDog();
            }
         }
         else if(_loc9_.charId == 2081)
         {
            this.createMoYuan(_loc9_ as UserVO,param2,param3,1,_loc10_,0);
         }
         var _loc6_:ItemVo = param1.playerUserVo.equipments.amulet;
         if(_loc6_)
         {
            this.createMagicWeaponSkill(_loc6_,param1.playerUserVo);
         }
      }
      
      public function JoinBattle(param1:UserVO, param2:int, param3:int) : void
      {
         var _loc4_:PetUserVO = null;
         if(this.Deleted)
         {
            return;
         }
         var _loc6_:GameObject = createPlayer(param1,param1.ps,param2,param3);
         if(_levParame.isMultiplayer == false)
         {
            _loc4_ = PetModelManamger.getIns().getMyFight(param1.ps);
            if(_loc4_)
            {
               _loc4_.campId = param1.campId;
               _loc4_.petBadge = PwcManager.getIns().curBadge;
               createPet(_loc4_,param2,param3,param1 as UserVO,1);
            }
         }
         createMagicWeapon(_loc6_,param1 as UserVO,param2 + _loc6_.DirectionX * -130,param3);
         var _loc5_:Point = getFairyPosOffset(param1);
         createFairy(_loc6_,param1 as UserVO,param2 + _loc6_.DirectionX * _loc5_.x,param3 + _loc5_.y);
         _loc5_ = getWeaponSpiritPosOffset(param1);
         createWeaponSpirit(_loc6_,param1 as UserVO,param2 + _loc6_.DirectionX * _loc5_.x,param3 + _loc5_.y);
         createDog(param1,param2 - 50,param3,1,_loc6_,param1.ps);
         createMoYuan(param1,param2,param3,1,_loc6_,param1.ps);
      }
      
      public function Reveie(param1:UserVO) : void
      {
         var _loc2_:Vector.<CharEntity> = undefined;
         var _loc4_:ManEntity = null;
         if(this._levParame.isXingDou)
         {
            param1 = MazeDungeonManager.getIns().Revive(param1);
         }
         if(this.levInfo.id == 1300117)
         {
            _loc2_ = GameFrame.battleModelManager.getEntitysByCharId(961103);
            if(_loc2_.length > 0)
            {
               param1.x = 3600;
               param1.y = 680;
            }
            else
            {
               param1.x = 600;
               param1.y = 680;
            }
         }
         param1.backWingCurrCd();
         var _loc5_:GameObject = createPlayer(param1,param1.ps,param1.x,param1.y);
         if(_loc5_)
         {
            _loc4_ = _loc5_.getComponent(ManEntity) as ManEntity;
            if(_loc4_)
            {
               BuffManager.getIns().createBuffs(1000301,_loc4_,_loc4_);
            }
            if(_loc4_ is YJ)
            {
               if(param1 is MazeUserVO)
               {
                  createDog(param1,param1.x,param1.y,1,_loc5_,param1.ps);
               }
               else
               {
                  YJ(_loc4_).ReTakeDog();
               }
            }
            if(_loc4_ is Wk)
            {
               createMoYuan(param1,param1.x,param1.y,1,_loc5_,0);
            }
         }
         if(_levParame.isMultiplayer == false)
         {
         }
         var _loc3_:ItemVo = param1.equipments.amulet;
         if(_loc3_)
         {
            this.createMagicWeaponSkill(_loc3_,param1);
         }
         this.createMazeBattleItem();
         this.createMazeBattleBuff();
         this.createMazeBattleBuffByRevive();
      }
      
      public function AfterReveie() : void
      {
         createSceneBuff();
      }
      
      private function getCreateManData() : void
      {
      }
      
      protected function onCreateMonster(param1:Object) : void
      {
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:MonsterBirthVO = param1.m;
         var _loc6_:int = int(param1.mId);
         var _loc3_:Boolean = this._levParame.Config.countdownMode > 0;
         var _loc5_:Boolean = this._levParame.Config.isTeamThree() || this._levParame.Config.isSingleThree();
         if(_loc3_ || _loc5_)
         {
            if(this._levParame.isWin)
            {
               if(_loc6_ != 8998 && _loc6_ != 8992)
               {
                  return;
               }
               _loc9_ = _loc7_.x;
               this.toCreateMonster(param1);
               _loc2_ = DTManager.getIns().addCnt;
               if(_loc3_)
               {
                  if(TowerModelManager.getIns().currInd != 5)
                  {
                     _loc2_ = 0;
                  }
               }
               SimpleTextLog.getIns().log2("额外次数=" + _loc2_,this._levParame.Config.name);
               if(_loc2_ > 0)
               {
                  param1.mId = 8992;
                  _loc4_ = [-100,100,-200,200];
                  _loc8_ = 0;
                  while(_loc8_ < _loc2_)
                  {
                     _loc7_.x = _loc9_ + _loc4_[_loc8_];
                     this.toCreateMonster(param1);
                     _loc8_++;
                  }
               }
               return;
            }
         }
         this.toCreateMonster(param1);
      }
      
      protected function toCreateMonster(param1:Object) : void
      {
         var _loc5_:ManEntity = null;
         var _loc11_:Array = null;
         var _loc16_:GameObject = null;
         var _loc7_:TMXLayer = null;
         if(this.Deleted)
         {
            return;
         }
         var _loc8_:MonsterBirthVO = param1.m;
         var _loc15_:int = int(param1.mId);
         var _loc14_:ObjectVO = new ObjectVO();
         var _loc3_:Dictionary = new Dictionary();
         _loc14_.properties = _loc3_;
         _loc14_.x = _loc8_.x;
         _loc14_.y = _loc8_.y;
         _loc14_.width = _loc8_.width;
         _loc14_.height = _loc8_.height;
         _loc14_.name = "monster" + _loc8_.name;
         _loc14_.type = "ObjectVo";
         _loc14_.createAtInit = true;
         _loc14_.rotation = 0;
         _loc3_.active = true;
         _loc3_.body = true;
         _loc3_.bodyType = "dy";
         _loc3_.bres = _loc15_;
         _loc3_.manId = _loc15_;
         _loc3_["direction"] = _loc8_.direction;
         _loc3_.tag = "monster";
         _loc3_["collisionGroup"] = 128;
         _loc3_["sensorGroup"] = 128;
         _loc3_["allowRotation"] = false;
         _loc3_["campId"] = 2;
         _loc3_["noZsort"] = _loc8_.noZsort;
         _loc3_["loadAllAsset"] = 1;
         _loc3_["screen"] = _loc8_.properties.screen;
         if(_loc8_.properties.hasOwnProperty("hideNoScreen"))
         {
            _loc3_["hideNoScreen"] = _loc8_.properties.hideNoScreen;
         }
         _loc3_["isLhBoss"] = _loc8_.properties.isLhBoss;
         _loc3_["monster"] = _loc8_.properties.monster;
         _loc14_.properties = _loc3_;
         var _loc12_:int = _loc8_.fixedDirection;
         var _loc17_:int = 11;
         var _loc6_:ResourceVO = ModelManager.getManResVO(_loc15_);
         _loc17_ = _loc6_.resourceType;
         var _loc4_:ManConfigVO = ManModelManager.getIns().getManById(_loc15_);
         var _loc2_:String = _loc4_.name;
         if(_loc8_.properties.hasOwnProperty("useName"))
         {
            _loc2_ = _loc8_.name;
         }
         var _loc13_:int = 0;
         if(_loc8_.properties.hasOwnProperty("zSort"))
         {
            _loc13_ = int(_loc8_.properties.zSort);
         }
         var _loc9_:GameObject = ManCreateManager.getIns().Create(null,_loc14_.x,_loc14_.y,_loc8_.direction,_loc15_,128,_loc8_.campId,"monster",_loc17_,Monster1,true,_loc2_,ZSort.getManStartZ() + 100 + _loc13_,null,null,_loc12_,_loc8_.isUnionBoss,_loc8_.enabledCheckPlatform,_loc8_.isWorldBoss,_loc14_);
         if(_loc4_.isHatredZero == false)
         {
            _loc9_.addTags("man");
         }
         _loc8_.addMonster(_loc9_);
         if(GameData.isDebug == false && GameData.uid != 100)
         {
            _loc9_.mouseEnabled = _loc9_.mouseChildren = false;
         }
         _loc9_.monsterBirthVo = _loc8_;
         if(_loc8_.isNpc)
         {
            _loc5_ = _loc9_.getComponent(ManEntity) as ManEntity;
            if(_loc5_)
            {
               _loc5_.userVo.type = "npc";
            }
         }
         _loc9_.buffTagetType = "3";
         if(_loc4_.boss == 1 || _loc8_.isBoos)
         {
            _loc9_.buffTagetType = "4";
         }
         if(_loc8_.includeScreen == false)
         {
            _loc9_.includeScreen = false;
         }
         SimpleTextLog.getIns().log2("m.id",_loc15_,_loc14_.x);
         var _loc10_:int = 0;
         if(_loc8_.properties.hasOwnProperty("onCreateToDeleteOtherObjs"))
         {
            _loc11_ = _loc8_.properties.onCreateToDeleteOtherObjs.split(";");
            _loc10_ = 0;
            while(_loc10_ < _loc11_.length)
            {
               _loc16_ = GameObject.FindGameObjectByName(_loc11_[_loc10_]);
               if(_loc16_)
               {
                  _loc16_.Destroy();
               }
               _loc10_++;
            }
         }
         if(_loc8_.properties.hasOwnProperty("layer"))
         {
            _loc7_ = _map.GetLayerByName(_loc8_.properties.layer);
            if(_loc7_)
            {
               _loc7_.addChild(_loc9_);
            }
         }
         SimpleTextLog.getIns().log2("toCreateMonster=" + _loc15_);
         if(BattleModelManager._testReplay)
         {
            this._testReplay = setTimeout(this.onReplayClick,2000,null);
         }
      }
      
      protected function onMonsterDead(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         if(this.Deleted)
         {
            return;
         }
         if(this._levParame.Config.isHalo())
         {
            return;
         }
         _loc2_ = ManCreateManager.getIns().getScreenAllMonsterDead(_levParame.nowScreen);
         if(_loc2_ < _levParame.Config.screenStart.length)
         {
            if(_loc2_)
            {
               GotoNextScreen();
            }
         }
      }
      
      public function get Deleted() : Boolean
      {
         return _deleted;
      }
      
      public function set Deleted(param1:Boolean) : void
      {
         _deleted = param1;
      }
      
      public function Destroy() : void
      {
         var _loc3_:Object = null;
         var _loc5_:int = 0;
         var _loc2_:UserVO = null;
         var _loc4_:ItemVo = null;
         if(Deleted)
         {
            return;
         }
         var _loc1_:IMediator = ApplicationFacade.getInstance().retrieveMediator("TownViewerMediator");
         if(_loc1_)
         {
            _loc1_.getViewComponent().Display.visible = true;
         }
         clearInterval(this._interWaitRe);
         Deleted = true;
         if(_map)
         {
            _map.destroy();
         }
         _map = null;
         Map.getIns().Clear();
         if(_debugWin)
         {
            _debugWin.removeChildren();
            _loc3_ = ApplicationFacade.getInstance().retrieveMediator("topLayer").getViewComponent();
            _loc3_.graphics.clear();
            _debugWin = null;
         }
         if(_debugButton)
         {
            _debugButton.parent.removeChild(_debugButton);
            _debugButton = null;
         }
         if(_currSkillEdit)
         {
            if(_currSkillEdit.parent && _currSkillEdit.parent.contains(_currSkillEdit))
            {
               _currSkillEdit.parent.removeChild(_currSkillEdit);
            }
            _currSkillEdit = null;
         }
         if(_status)
         {
            _status.parent.removeChild(_status);
            _status = null;
         }
         if(stage)
         {
            stage.removeEventListener("enterFrame",onEnter);
         }
         GameFrame.stage.removeEventListener("deactivate",onDeactivate);
         if(_levParame)
         {
            _loc5_ = 0;
            while(_loc5_ < _levParame.users.length)
            {
               _loc2_ = _levParame.users[_loc5_] as UserVO;
               if(!(!_loc2_ || !_loc2_.equipments))
               {
                  _loc4_ = _loc2_.equipments.amulet;
                  if(_loc4_)
                  {
                     _loc4_.cd = 0;
                  }
                  _loc2_.clearTransBossCD();
               }
               _loc5_++;
            }
         }
         if(GameFrame.scene)
         {
            GameFrame.scene.Deleted = true;
         }
         GameFrame.stage.removeEventListener("keyDown",onKeyDown);
         GameFrame.stage.removeEventListener("keyUp",onKeyUp);
         FrameHandler.getIns().clear();
         GameObject.Clear();
         GameFrame.current.Clear();
         GameFrame.current.start();
         ManCreateManager.getIns().removeEventListener("createMonster",onCreateMonster);
         ManCreateManager.getIns().removeEventListener("monsterDead",onMonsterDead);
         GameFrame.current.Play();
         SimulateServerFrame.destroyIns();
         PlayVideServerFrame.destroyIns();
         if(bg_black)
         {
            bg_black.graphics.clear();
         }
         bg_black = null;
         this.removeChildren();
         if(_short)
         {
            _short.Destroy();
            _short = null;
         }
         if(parent && parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         if(_players && _players.length > 0)
         {
            _players.length = 0;
         }
         if(_unionBossOtherPlayers && _unionBossOtherPlayers.length > 0)
         {
            _unionBossOtherPlayers.length = 0;
         }
         if(_unionBossOtherPlayers)
         {
            _unionBossOtherPlayers.length = 0;
         }
      }
      
      public function Summon(param1:SkillParam, param2:GameObject) : void
      {
      }
      
      public function Summon2(param1:SkillParam, param2:Vector2D, param3:int, param4:int) : void
      {
      }
      
      public function GotoNextScreen(param1:Number = 0.2) : void
      {
         var _loc11_:int = 0;
         var _loc2_:Ts = null;
         var _loc6_:ScreenRangeConfigVO = null;
         var _loc17_:GameObject = null;
         var _loc5_:String = null;
         var _loc3_:Class = null;
         var _loc13_:MovieClipAni = null;
         var _loc8_:IMediator = null;
         var _loc15_:Vector2D = null;
         var _loc7_:String = null;
         var _loc4_:Array = null;
         var _loc10_:int = 0;
         var _loc14_:Array = null;
         var _loc9_:TMXLayer = null;
         _loc11_ = 0;
         var _loc12_:JTian = null;
         var _loc16_:Boolean = true;
         if(_levParame.Config.isHalo())
         {
            _loc16_ = false;
         }
         if(_levParame.nowScreen < _levParame.Config.screenStart.length)
         {
            camera.gotoNextScreen(param1);
            _loc11_ = 0;
            while(_loc11_ < _players.length)
            {
               _loc2_ = _players[_loc11_].getComponent(Ts) as Ts;
               if(_loc2_)
               {
                  _loc2_.OnNextScreen();
               }
               _loc11_++;
            }
            _loc6_ = _levParame.Config.screenStart[_levParame.nowScreen - 1];
            _loc17_ = _screenWalls[_levParame.nowScreen];
            if(_loc17_)
            {
               _loc17_.Destroy();
            }
            _levParame.nowScreen++;
            _loc6_ = _levParame.Config.screenStart[_levParame.nowScreen - 1];
            if(_loc6_.showTip)
            {
               _loc5_ = _loc6_.tipLink;
               _loc3_ = AssetManager.getIns().getClass("mission",_loc5_);
               if(_loc3_)
               {
                  _loc13_ = new MovieClipAni(_loc3_);
                  _loc13_.display.x = 940 / 2;
                  _loc13_.display.y = 590 / 2;
                  _loc8_ = ApplicationFacade.getInstance().retrieveMediator("UIBattleTopLayer");
                  _loc8_.getViewComponent().addChild(_loc13_.display);
               }
            }
            if(_loc6_.wallDirOnIn == 1 && _loc16_)
            {
               _loc15_ = Vector2D.zero;
               _loc15_.x = _loc6_.x + _loc6_.width;
               _loc15_.y = _loc6_.y + _loc6_.height / 2;
               _loc17_ = createWall(_loc15_,_loc6_);
               _screenWalls[_loc6_.screen] = _loc17_;
            }
            if(_loc6_.objectVo && _loc6_.objectVo.properties.hasOwnProperty("moveBgs"))
            {
               _loc7_ = _loc6_.objectVo.properties.moveBgs;
               _loc4_ = _loc7_.split("|");
               _loc10_ = 0;
               while(_loc10_ < _loc4_.length)
               {
                  _loc14_ = _loc4_[_loc10_].split(",");
                  _loc4_[_loc10_] = _loc14_;
                  _loc9_ = this.map.GetLayerByName(_loc14_[0]);
                  _loc9_.MoveInsideBy(_loc14_[1],_loc14_[2],_loc14_[3]);
                  _loc10_++;
               }
            }
            _loc11_ = 0;
            while(_loc11_ < _players.length)
            {
               _loc12_ = _players[_loc11_].getComponent(JTian) as JTian;
               if(_loc12_)
               {
                  _loc12_.OnNextScreen();
               }
               _loc11_++;
            }
            if(!_levParame.Config.isHalo())
            {
               EventManager.emit("evt_nextScreen",_loc6_);
            }
         }
      }
      
      public function SwitchToScreen(param1:int) : void
      {
         var _loc6_:ScreenRangeConfigVO = null;
         var _loc4_:Vector2D = null;
         var _loc10_:GameObject = null;
         var _loc5_:String = null;
         var _loc2_:Array = null;
         var _loc9_:int = 0;
         var _loc3_:Array = null;
         var _loc8_:TMXLayer = null;
         var _loc7_:Boolean = true;
         if(_levParame.Config.isHalo())
         {
            _loc7_ = false;
         }
         while(_levParame.nowScreen < param1)
         {
            camera.gotoNextScreen(1);
            _loc6_ = _levParame.Config.screenStart[_levParame.nowScreen - 1];
            if(_loc6_.wallDirOnIn == 1 && _loc7_)
            {
               _loc4_ = Vector2D.zero;
               _loc4_.x = _loc6_.x + _loc6_.width;
               _loc4_.y = _loc6_.y + _loc6_.height / 2;
               _loc10_ = createWall(_loc4_,_loc6_);
               _screenWalls[_loc6_.screen] = _loc10_;
               if(_loc6_.objectVo && _loc6_.objectVo.properties.hasOwnProperty("moveBgs"))
               {
                  _loc5_ = _loc6_.objectVo.properties.moveBgs;
                  _loc2_ = _loc5_.split("|");
                  _loc9_ = 0;
                  while(_loc9_ < _loc2_.length)
                  {
                     _loc3_ = _loc2_[_loc9_].split(",");
                     _loc2_[_loc9_] = _loc3_;
                     _loc8_ = this.map.GetLayerByName(_loc3_[0]);
                     _loc8_.MoveInsideBy(_loc3_[1],_loc3_[2],_loc3_[3]);
                     _loc9_++;
                  }
               }
            }
         }
      }
      
      private function removeDaoJiShi() : void
      {
         if(daojishiMc)
         {
            daojishiMc.Destroy();
            daojishiMc = null;
         }
      }
      
      public function onReceiveServerFrame(param1:FrameVO) : void
      {
         var _loc27_:int = 0;
         var _loc5_:Object = null;
         var _loc20_:Vector.<UserVOBase> = undefined;
         var _loc15_:UserVOBase = null;
         var _loc4_:UserVOBase = null;
         var _loc18_:int = 0;
         var _loc21_:int = 0;
         var _loc13_:Array = null;
         var _loc29_:Vector.<GameObject> = undefined;
         var _loc12_:GameObject = null;
         var _loc17_:ManEntity = null;
         var _loc25_:int = 0;
         var _loc33_:int = 0;
         var _loc22_:UserVO = null;
         var _loc35_:int = 0;
         var _loc34_:Object = null;
         var _loc32_:int = 0;
         var _loc30_:int = 0;
         _loc30_ = 0;
         _loc30_ = 0;
         var _loc28_:int = 0;
         _loc28_ = 0;
         _loc33_ = 0;
         _loc12_ = null;
         _loc12_ = null;
         _loc33_ = 0;
         _loc33_ = 0;
         _loc33_ = 0;
         var _loc16_:Vector.<ManEntity> = undefined;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc26_:int = 0;
         var _loc14_:int = 0;
         var _loc9_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc10_:Array = null;
         _loc20_ = undefined;
         _loc18_ = 0;
         _loc27_ = 0;
         _loc27_ = 0;
         var _loc31_:Number = NaN;
         var _loc23_:Number = NaN;
         _loc33_ = 0;
         if(param1 && param1.rand)
         {
            GameFrame.battleModelManager.createRandom(NaN);
         }
         if(daojishiMc)
         {
            if(daojishiMc.currentFrame > 150)
            {
               this.camera.InitX(-1);
               this.camera.LookAt(null);
            }
            if(daojishiMc.isComplete)
            {
               removeDaoJiShi();
               ondjsComplete();
            }
         }
         if(_isover)
         {
            removeDaoJiShi();
            return;
         }
         for(var _loc2_:String in param1.keys)
         {
            _loc20_ = _levParame.users;
            _loc18_ = 0;
            while(_loc18_ < _loc20_.length)
            {
               _loc15_ = _loc20_[_loc18_];
               if(_loc15_ && _loc15_.Id == Number(_loc2_))
               {
                  _loc21_ = 0;
                  while(_loc21_ < _loc15_.childrens.length)
                  {
                     _loc4_ = _loc15_.childrens[_loc21_];
                     _loc13_ = param1.keys[_loc2_];
                     if(!_loc5_)
                     {
                        _loc5_ = {};
                     }
                     _loc5_[_loc4_.Id] = _loc13_;
                     _loc21_++;
                  }
               }
               _loc18_++;
            }
         }
         if(_loc5_)
         {
            for(var _loc19_:String in _loc5_)
            {
               param1.keys[_loc19_] = _loc5_[_loc19_];
            }
         }
         FrameHandler.getIns().add(param1);
         var _loc8_:Boolean = false;
         if(param1.exitPs.length > 0 && !_isGameOver)
         {
            _loc25_ = _levParame.users.length - 1;
            _loc33_ = 0;
            while(_loc33_ < _levParame.users.length)
            {
               if(_levParame.users[_loc33_])
               {
                  if(param1.exitPs.indexOf(_levParame.users[_loc33_].teamPs) > -1)
                  {
                     _levParame.users[_loc33_].isDie = true;
                     _levParame.users[_loc33_].exit = true;
                     _levParame.users[_loc33_].dead = true;
                     if(_levParame.Config.isTeacher())
                     {
                        if(BattleLevelParam(_levParame).isTeacher(_levParame.users[_loc33_].userId))
                        {
                           _loc8_ = true;
                        }
                        else
                        {
                           _loc25_--;
                        }
                        if(_loc25_ == 1)
                        {
                           _loc8_ = true;
                        }
                     }
                  }
               }
               _loc33_++;
            }
            if(_loc25_ <= 0)
            {
               _loc8_ = true;
            }
            _loc29_ = GameObject.FindGameObjectsWithTag("player");
            for each(_loc12_ in _loc29_)
            {
               _loc17_ = _loc12_.getComponent(ManEntity) as ManEntity;
               if(_loc17_ && param1.exitPs.indexOf(_loc17_.userVo.teamPs) > -1)
               {
                  SimpleTextLog.getIns().log(_loc17_.userVo.name + "离开了");
                  _loc12_.Destroy();
               }
            }
         }
         if(this._isTeacher1)
         {
            _loc8_ = true;
         }
         if(param1.objs)
         {
            _loc35_ = 0;
            while(_loc35_ < param1.objs.length)
            {
               param1.objs;
               _loc34_ = param1.objs[_loc35_];
               if(_loc34_.hasOwnProperty("revive"))
               {
                  ApplicationFacade.getInstance().sendNotification("CMD_TEAM_REVIVE_PLAYER",_loc34_);
               }
               else if(_loc34_.hasOwnProperty("useItem"))
               {
                  _loc32_ = 0;
                  while(_loc32_ < GameFrame.battleModelManager.levelInfo.users.length)
                  {
                     _loc22_ = GameFrame.battleModelManager.levelInfo.users[_loc32_] as UserVO;
                     if(_loc22_ && _loc22_.teamPs == _loc34_.teamPs)
                     {
                        _loc12_ = GameFrame.battleModelManager.getEntityByUserVo(_loc22_);
                        if(_loc12_)
                        {
                           _loc17_ = _loc12_.getComponent(ManEntity) as ManEntity;
                           if(_loc17_)
                           {
                              _loc17_.UseItem(_loc34_);
                           }
                        }
                     }
                     _loc32_++;
                  }
               }
               else if(_loc34_.hasOwnProperty("ping"))
               {
                  _loc30_ = 0;
                  while(_loc30_ < GameFrame.battleModelManager.levelInfo.users.length)
                  {
                     _loc22_ = GameFrame.battleModelManager.levelInfo.users[_loc30_] as UserVO;
                     if(_loc22_ && _loc22_.teamPs == _loc34_.teamPs)
                     {
                        _loc22_.pingTime = _loc34_.pingTime;
                        if(this._levParame.isPvPRobot)
                        {
                           _loc22_ = GameFrame.battleModelManager.levelInfo.users[1] as UserVO;
                           _loc22_.pingTime = _loc34_.pingTime;
                        }
                     }
                     _loc30_++;
                  }
               }
               else if(_loc34_.hasOwnProperty("dead"))
               {
                  _loc30_ = 0;
                  while(_loc30_ < GameFrame.battleModelManager.levelInfo.users.length)
                  {
                     _loc22_ = GameFrame.battleModelManager.levelInfo.users[_loc30_] as UserVO;
                     if(_loc22_ && _loc22_.teamPs == _loc34_.teamPs)
                     {
                        _loc22_.dead = true;
                     }
                     _loc30_++;
                  }
               }
               else if(_loc34_.hasOwnProperty("ready"))
               {
                  _loc30_ = 0;
                  while(_loc30_ < GameFrame.battleModelManager.levelInfo.users.length)
                  {
                     _loc22_ = GameFrame.battleModelManager.levelInfo.users[_loc30_] as UserVO;
                     if(_loc22_ && _loc22_.teamPs == _loc34_.teamPs)
                     {
                        _loc22_.ready = true;
                     }
                     _loc30_++;
                  }
               }
               else
               {
                  _loc34_ = DropParamBase.BuildFromObject(_loc34_);
                  ApplicationFacade.getInstance().sendNotification("cmdDropItem",_loc34_);
               }
               _loc35_++;
            }
         }
         if(_isGameOver)
         {
            if(daojishiMc)
            {
               daojishiMc.Destroy();
               daojishiMc = null;
            }
            return;
         }
         QCOnServerFrame.lastCurrFrame++;
         GameFrame.current.Manual();
         QCOnServerFrame.cliCurrFrame++;
         if(_meCampId == 0)
         {
            _loc28_ = 0;
            while(_loc28_ < _levParame.users.length)
            {
               if(_levParame.users[_loc28_] && _levParame.users[_loc28_].isMe)
               {
                  _meCampId = _levParame.users[_loc28_].campId;
                  break;
               }
               _loc28_++;
            }
            if((_levParame.isPvP2 || _levParame.Config.isTeacher() || _levParame.Config.personalView) && !_cameraTargets)
            {
               _cameraTargets = [];
               _loc28_ = 0;
               while(_loc28_ < _levParame.users.length)
               {
                  if(_levParame.users[_loc28_] && _levParame.users[_loc28_].campId == _meCampId)
                  {
                     if(_levParame.users[_loc28_].isMe)
                     {
                        _cameraTargets.unshift(_levParame.users[_loc28_]);
                        SimpleTextLog.getIns().log("_cameraTargets",_levParame.users[_loc28_].name);
                     }
                     else
                     {
                        _cameraTargets.push(_levParame.users[_loc28_]);
                     }
                  }
                  _loc28_++;
               }
            }
         }
         var _loc3_:Boolean = true;
         if(!_levParame.users || this.Deleted)
         {
            SimpleTextLog.getIns().log("a");
            return;
         }
         _loc33_ = 0;
         while(_loc33_ < _levParame.users.length)
         {
            if(_levParame.users[_loc33_] && _levParame.users[_loc33_].campId == _meCampId && _levParame.users[_loc33_].dead == false)
            {
               _loc3_ = false;
               break;
            }
            _loc33_++;
         }
         if(_levParame.isPvP2 && _cameraTargets && _cameraTargets.length > 1)
         {
            if(_cameraTargets[0].isDie || _cameraTargets[0].dead)
            {
               _cameraTargets.shift();
               _loc12_ = GameFrame.battleModelManager.getEntityByUserVo(_cameraTargets[0]);
               if(_loc12_)
               {
                  this._players.push(_loc12_);
                  this.camera.follows(this._players);
               }
            }
         }
         if((_levParame.Config.isTeacher() || GameFrame.battleModelManager.isPersonalView()) && _cameraTargets && _cameraTargets.length > 1)
         {
            if(_cameraTargets[0].isDie || _cameraTargets[0].dead)
            {
               _loc12_ = GameFrame.battleModelManager.getEntityByUserVo(_cameraTargets[1]);
               if(_loc12_)
               {
                  this._players.length = 0;
                  this._players.push(_loc12_);
                  this.camera.follows(this._players);
               }
            }
         }
         if(this.getNeedCheck())
         {
            _loc3_ = true;
            _loc33_ = 0;
            while(_loc33_ < _levParame.users.length)
            {
               if(_levParame.users[_loc33_] && _levParame.users[_loc33_].campId == _meCampId && _levParame.users[_loc33_].isDie == false)
               {
                  _loc3_ = false;
                  break;
               }
               _loc33_++;
            }
         }
         if(_loc3_)
         {
            if(!(_levParame.isPvP || _levParame.isQc || _levParame.isXzQc || _levParame.isPvP2))
            {
               if(_levParame.isMultiplayer)
               {
                  if(_levParame.isShowStageClear)
                  {
                     _loc3_ = false;
                  }
               }
            }
         }
         if(_levParame.isLh && _levParame.isVideo)
         {
            if(param1.currentFrame == PlayPvpVideoCmd.lastFrame)
            {
               NewBattleHander.getIns().playVideoComplete();
               return;
            }
         }
         if(_levParame.isUnionWar && _levParame.isVideo)
         {
            if(param1.currentFrame == PlayPvpVideoCmd.lastFrame)
            {
               UnionWarManager.getIns().playVideoComplete();
               return;
            }
         }
         if(_loc3_)
         {
            if(_levParame.isPvP || _levParame.isQc || _levParame.isXzQc || _levParame.isPvP2)
            {
               _isGameOver = true;
               SimpleTextLog.getIns().log2("alld");
               this.sendPing();
            }
            _isover = true;
            CommandModelManager.missionCompleteFail("alld");
            BattleModelManager.getIns().advanceTime(GameFrame.PerTime);
            return;
         }
         var _loc24_:Boolean = false;
         var _loc36_:Boolean = false;
         if(_levParame.isQc || _levParame.isXzQc || _levParame.isPetPk || _levParame.isPvP || _levParame.isPvP2 || _levParame.isPetTower || _levParame.isTongTian || _levParame.isPetLeiTai || _levParame.isPetBrawl)
         {
            _loc24_ = true;
         }
         _loc33_ = 0;
         while(_loc33_ < _levParame.users.length)
         {
            if(_levParame.users[_loc33_] && _levParame.users[_loc33_].campId != _meCampId && _levParame.users[_loc33_].dead == false)
            {
               _loc24_ = false;
               break;
            }
            _loc33_++;
         }
         if(_levParame.isQc || _levParame.isXzQc || _levParame.isPK || _levParame.isPvP || _levParame.isPvP2 || _levParame.isTongTian)
         {
            _loc24_ = true;
            _loc33_ = 0;
            while(_loc33_ < _levParame.users.length)
            {
               if(_levParame.users[_loc33_] && _levParame.users[_loc33_].campId != _meCampId && _levParame.users[_loc33_].isDie == false)
               {
                  _loc24_ = false;
               }
               if(_levParame.users[_loc33_] && _levParame.users[_loc33_].campId != _meCampId && _levParame.users[_loc33_].exit)
               {
                  _loc36_ = true;
               }
               _loc33_++;
            }
            if(_loc24_)
            {
               BattleModelManager.getIns().advanceTime(GameFrame.PerTime);
            }
         }
         if(_levParame.isPetBrawl)
         {
            if(_loc3_ == false && _loc24_ == false && QCOnServerFrame.cliCurrFrame == this._levParame.otherData.kuanBao.frame)
            {
               _loc16_ = new Vector.<ManEntity>();
               _loc6_ = 0;
               while(_loc6_ < _players.length)
               {
                  _loc17_ = _players[_loc6_].getComponent(ManEntity) as ManEntity;
                  if(_loc17_)
                  {
                     _loc16_.push(_loc17_);
                  }
                  _loc6_++;
               }
               _loc7_ = 0;
               while(_loc7_ < _aiPlayer.length)
               {
                  _loc17_ = _aiPlayer[_loc7_].getComponent(ManEntity) as ManEntity;
                  if(_loc17_)
                  {
                     _loc16_.push(_loc17_);
                  }
                  _loc7_++;
               }
               _loc26_ = 0;
               while(_loc26_ < _loc16_.length)
               {
                  _loc14_ = 0;
                  while(_loc14_ < this._levParame.otherData.kuanBao.buffs.length)
                  {
                     BuffManager.getIns().createBuffs(this._levParame.otherData.kuanBao.buffs[_loc14_],_loc16_[_loc26_],_loc16_[_loc26_]);
                     _loc14_++;
                  }
                  _loc26_++;
               }
               PetBrawlManager.getIns().showKuanBao();
            }
            if(_loc3_ == false && _loc24_ == false && QCOnServerFrame.cliCurrFrame == (this._levParame.totalTime + 3) * 30)
            {
               BattleModelManager.getIns().levelInfo.addTime(-1);
               ApplicationFacade.getInstance().sendNotification("NF_UPDATE_TIME");
               _loc9_ = 0;
               _loc11_ = 0;
               _loc10_ = [];
               _loc20_ = GameFrame.battleModelManager.levelInfo.users;
               _loc18_ = 0;
               while(_loc18_ < _loc20_.length)
               {
                  if(!(!_loc20_[_loc18_] || _loc20_[_loc18_].isNotJoinBattle))
                  {
                     _loc10_[_loc18_] = _loc20_[_loc18_].hp / _loc20_[_loc18_].allhpMax;
                     if(_levParame.isPetBrawlSee)
                     {
                        if(_loc20_[_loc18_].rid == _levParame.otherData.playerList[0])
                        {
                           _loc9_ = Number(_loc10_[_loc18_]);
                        }
                        else
                        {
                           _loc11_ = Number(_loc10_[_loc18_]);
                        }
                     }
                     else if(_loc20_[_loc18_].isPetBrawlMe)
                     {
                        _loc9_ = Number(_loc10_[_loc18_]);
                     }
                     else
                     {
                        _loc11_ = Number(_loc10_[_loc18_]);
                     }
                  }
                  _loc18_++;
               }
               _loc9_ *= 1000;
               _loc11_ *= 1000;
               GameFrame.battleModelManager.levelInfo.isOver = true;
               if(_loc9_ == _loc11_)
               {
                  PetBrawlManager.getIns().fightEnd(0,_loc10_);
               }
               else if(_loc9_ > _loc11_)
               {
                  PetBrawlManager.getIns().fightEnd(1,_loc10_);
                  GameFrame.battleModelManager.levelInfo.isOver = true;
               }
               else
               {
                  PetBrawlManager.getIns().fightEnd(2,_loc10_);
               }
               return;
            }
         }
         if((_levParame.isQc || _levParame.isXzQc || _levParame.isTongTian) && QCOnServerFrame.cliCurrFrame > 5670)
         {
            if(_loc3_ == false && _loc24_ == false)
            {
               _isGameOver = true;
               this.sendPing();
               CommandModelManager.missionCompleteFail("时间到");
            }
         }
         else if(_levParame.isPvP && QCOnServerFrame.cliCurrFrame > 5670)
         {
            if(_loc3_ == false && _loc24_ == false)
            {
               _isGameOver = true;
               this.sendPing();
               CommandModelManager.missionCompleteFail("时间到");
               if(_levParame.isPvP2)
               {
                  _loc27_ = 0;
                  while(_loc27_ < _levParame.users.length)
                  {
                     if(_levParame.users[_loc27_])
                     {
                        SimpleTextLog.getIns().log2(_levParame.users[_loc27_].name + "_totalHurtDamage=" + _levParame.users[_loc27_].totalHurtDamage);
                     }
                     _loc27_++;
                  }
               }
            }
         }
         else if(_levParame.isPvP2 && QCOnServerFrame.cliCurrFrame > 7470)
         {
            if(_loc3_ == false && _loc24_ == false)
            {
               _isGameOver = true;
               this.sendPing();
               CommandModelManager.missionCompleteFail("时间到");
               if(_levParame.isPvP2)
               {
                  _loc27_ = 0;
                  while(_loc27_ < _levParame.users.length)
                  {
                     if(_levParame.users[_loc27_])
                     {
                        SimpleTextLog.getIns().log2(_levParame.users[_loc27_].name + "_totalHurtDamage=" + _levParame.users[_loc27_].totalHurtDamage);
                     }
                     _loc27_++;
                  }
               }
            }
         }
         else if(_levParame.isPK && QCOnServerFrame.cliCurrFrame > 5460)
         {
            if(_loc3_ == false && _loc24_ == false)
            {
               _isGameOver = true;
               CommandModelManager.missionCompleteFail("时间到");
               CommandModelManager.pause();
            }
            else if(_loc3_ == false && _loc24_ == true)
            {
               _isGameOver = true;
               SimpleTextLog.getIns().log2("otherD");
               this.sendPing();
               removeDaoJiShi();
               ApplicationFacade.getInstance().sendNotification("cmdStageClear",{"otherExit":_loc36_},"otherD");
            }
         }
         else if(_levParame.isPetPk && QCOnServerFrame.cliCurrFrame > 5460)
         {
            if(_loc3_ == false && _loc24_ == false)
            {
               _isGameOver = true;
               CommandModelManager.missionCompleteFail("时间到");
               CommandModelManager.pause();
            }
         }
         else if(_levParame.isPetLeiTai && QCOnServerFrame.cliCurrFrame > 5460)
         {
            if(_loc3_ == false && _loc24_ == false)
            {
               _isGameOver = true;
               _loc31_ = 0;
               _loc23_ = 0;
               _loc33_ = 0;
               while(_loc33_ < _levParame.users.length)
               {
                  if(_levParame.users[_loc33_] && _levParame.users[_loc33_].dead == false)
                  {
                     if(_levParame.users[_loc33_].campId == _meCampId)
                     {
                        _loc31_ += _levParame.users[_loc33_].hp / _levParame.users[_loc33_].allhpMax;
                     }
                     else
                     {
                        _loc23_ += _levParame.users[_loc33_].hp / _levParame.users[_loc33_].allhpMax;
                     }
                  }
                  _loc33_++;
               }
               SimpleTextLog.getIns().log("结束","左hperme=" + _loc31_,"右hperother=" + _loc23_);
               if(_loc31_ < _loc23_)
               {
                  CommandModelManager.missionCompleteFail("时间到");
               }
               else
               {
                  toSuccess();
               }
               CommandModelManager.pause();
            }
         }
         else if(_levParame.isPetTower && _levParame.time <= 0)
         {
            if(_loc3_ == false && _loc24_ == false)
            {
               _isGameOver = true;
               CommandModelManager.missionCompleteFail("时间到");
               CommandModelManager.pause();
            }
         }
         else if(_levParame.isTongTian && _levParame.time <= 0)
         {
            if(_loc3_ == false && _loc24_ == false)
            {
               _isGameOver = true;
               CommandModelManager.missionCompleteFail("时间到");
               CommandModelManager.pause();
            }
         }
         else if(_levParame.Config.isTeacher())
         {
            if(_loc8_ && GameFrame.battleModelManager.levelInfo.isWin == false)
            {
               _isGameOver = true;
               CommandModelManager.missionCompleteFail("时间到");
               CommandModelManager.pause();
            }
         }
         else if(_levParame.isLh && _levParame.time <= 0)
         {
            if(_levParame.isVideo)
            {
               NewBattleHander.getIns().playVideoComplete();
               return;
            }
            if(_loc3_ == false && _loc24_ == false)
            {
               _isGameOver = true;
               CommandModelManager.missionCompleteFail("时间到");
               CommandModelManager.pause();
            }
         }
         else if(_levParame.isUnionWar && _levParame.time <= 0)
         {
            if(_levParame.isVideo)
            {
               UnionWarManager.getIns().playVideoComplete();
               return;
            }
            _isGameOver = true;
            UnionWarManager.getIns().end();
         }
         else if(_loc24_)
         {
            if(_levParame.isPvP || _levParame.isPvP2 || _levParame.isQc || _levParame.isXzQc || _levParame.isPK || _levParame.isTongTian)
            {
               _isGameOver = true;
               SimpleTextLog.getIns().log2("otherD");
               this.sendPing();
            }
            removeDaoJiShi();
            ApplicationFacade.getInstance().sendNotification("cmdStageClear",{"otherExit":_loc36_},"otherD");
         }
         if(_levParame.isUnionBoss)
         {
            _unionBossTime += 0.0333;
            if(_unionBossPlayerAddArr.length > 0)
            {
               if(_unionBossTime >= 10)
               {
                  _unionBossTime -= 10;
                  this.createunionplayer([_unionBossPlayerAddArr.shift()]);
               }
            }
         }
         else if(_levParame.isWorldBoss)
         {
            _unionBossTime += 0.0333;
            if(_unionBossPlayerAddArr.length > 0)
            {
               if(_unionBossTime >= 10)
               {
                  _unionBossTime = 0;
                  this.createunionplayer([_unionBossPlayerAddArr.shift()]);
               }
            }
         }
      }
      
      private function sendPing() : void
      {
         if(_levParame.isQc || _levParame.isXzQc || _levParame.isPvP)
         {
            if(_levParame.isPvPVideo || _levParame.isPK)
            {
               return;
            }
            Unify.saveLogToSever({
               "uid":GameData.uid,
               "type":"ping_pk",
               "maxPing":this._maxtPingTime,
               "minPing":this._minPingTime
            });
         }
      }
      
      public function showSlowEff() : void
      {
         var _loc6_:int = 0;
         if(_levParame && _levParame.Config.isTeacher())
         {
            this._isGameOver = true;
         }
         if(_levParame && _levParame.Config.isPetLeiTai())
         {
            this._isGameOver = true;
            GameFrame.current.Pause();
         }
         if(_levParame && _levParame.Config.isPetBrawl())
         {
            this._isGameOver = true;
            GameFrame.current.Pause();
         }
         var _loc5_:ColorTransform = new ColorTransform();
         _loc5_.color = 0;
         _loc6_ = 0;
         while(_loc6_ < _map.layers.length)
         {
            _map.layers[_loc6_].transform.colorTransform = _loc5_;
            _loc6_++;
         }
         _loc5_ = new ColorTransform();
         _loc5_.color = 16777215;
         _scene.transform.colorTransform = _loc5_;
         var _loc3_:Class = AssetManager.getIns().getClass("mission","zs");
         var _loc2_:MovieClipAni = new MovieClipAni(_loc3_,false,onzsComplete);
         var _loc1_:BattleTopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("UIBattleTopLayer") as BattleTopLayerMediator;
         var _loc4_:BattleTopLayer = _loc1_.getViewComponent() as BattleTopLayer;
         _loc4_.addChild(_loc2_.display);
         _loc2_.display.x = 940 / 2;
         _loc2_.display.y = 590 / 2;
      }
      
      public function ShowBlackScene(param1:*, param2:Number) : void
      {
         TweenMax.to(_scene,0.6,{"colorTransform":{
            "tint":param1,
            "tintAmount":param2
         }});
      }
      
      public function ClearBlackScene() : void
      {
         TweenMax.to(_scene,0.6,{"colorTransform":{
            "tint":0,
            "tintAmount":0
         }});
      }
      
      private function onzsComplete() : void
      {
         var i:int;
         var _self:*;
         var bparam:BattleLevelParam;
         var j:int;
         var clone:UserVO;
         var so:Object;
         var ps:int;
         if(Deleted)
         {
            return;
         }
         clearSlowEff();
         if(_levParame.isMultiplayer)
         {
            if(_levParame.isQc || _levParame.isXzQc || _levParame.isPvP || _levParame.isPvP2)
            {
               toSuccess();
            }
            else if(_levParame.Config.isTeacher())
            {
               toSuccess();
            }
            else
            {
               i = 0;
               while(i < _levParame.users.length)
               {
                  if(_levParame.users[i] && _levParame.users[i].isMe && _levParame.users[i].isDie)
                  {
                     if(_levParame.isReviving)
                     {
                        _self = this;
                        this._interWaitRe = setInterval(function():void
                        {
                           var _loc1_:int = 0;
                           if(_levParame.isReviving == false)
                           {
                              SimpleTextLog.getIns().log("_interWaitRe");
                              _loc1_ = 0;
                              while(_loc1_ < _levParame.users.length)
                              {
                                 if(_levParame.users[_loc1_])
                                 {
                                    if(_levParame.users[_loc1_].isMe && _levParame.users[_loc1_].isDie)
                                    {
                                       toSuccess();
                                       break;
                                    }
                                 }
                                 _loc1_++;
                              }
                              clearInterval(_self._interWaitRe);
                           }
                        },100);
                     }
                     else
                     {
                        toSuccess();
                     }
                     break;
                  }
                  i = i + 1;
               }
            }
         }
         else if(_levParame.isPK)
         {
            toSuccess();
         }
         else if(_levParame.isTongTian)
         {
            toSuccess();
         }
         else if(_levParame.Config.isTeacher())
         {
            toSuccess();
         }
         else if(_levParame.isPetPk)
         {
            bparam = this._levParame;
            bparam.livePetNum = [];
            j = 0;
            while(j < bparam.users.length)
            {
               clone = UserVO(bparam.users[j]);
               if(clone)
               {
                  so = clone.cloneToObject();
                  delete so.configVo;
                  delete so.keyboard;
                  ps = clone.isMe ? 0 : 1;
                  BattleModelManager.getIns().addPetPkLog(ps,"end_" + clone.Id + "_" + clone.userId,so);
                  if(clone.isMe && clone.isDie == false)
                  {
                     _levParame.livePetNum.push(clone.entityId);
                  }
               }
               j = j + 1;
            }
            BattleModelManager.getIns().savePetPkLog();
            toSuccess();
         }
         else if(_levParame.isPetTower)
         {
            toSuccess();
         }
         else if(_levParame.isPetLeiTai)
         {
            toSuccess();
         }
      }
      
      private function toSuccess() : void
      {
         var _loc1_:BattleLevelParam = null;
         if(GameFrame.battleModelManager.levelInfo)
         {
            if(GameFrame.battleModelManager.levelInfo.hasenterGateWay)
            {
               return;
            }
            GameFrame.battleModelManager.levelInfo.hasenterGateWay = true;
         }
         var _loc4_:int = 1;
         var _loc5_:int = 0;
         var _loc3_:Boolean = true;
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc1_ = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
            if(_loc1_.isPetLeiTai && _loc1_.isPetLeiTaiSee == false)
            {
               _loc3_ = false;
            }
         }
         var _loc2_:GateWayParam = new GateWayParam(_loc4_,_loc5_,null,_loc3_);
         ApplicationFacade.getInstance().sendNotification("CMDenterGateway",_loc2_);
      }
      
      public function clearSlowEff() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ColorTransform = new ColorTransform();
         _loc2_ = 0;
         while(_loc2_ < _map.layers.length)
         {
            _map.layers[_loc2_].transform.colorTransform = _loc1_;
            _loc2_++;
         }
         _loc1_ = new ColorTransform();
         _scene.transform.colorTransform = _loc1_;
      }
      
      public function GotoNexScreenByTrigger(param1:Object) : void
      {
         var _loc2_:int = int(param1.properties.toScreen);
         while(this._levParame.nowScreen < _loc2_)
         {
            GotoNextScreen();
         }
      }
      
      public function updateEquipment(param1:Object) : void
      {
         var _loc2_:GameObject = null;
         var _loc8_:ManEntity = null;
         var _loc19_:Vector.<GameObject> = undefined;
         var _loc5_:UserVO = null;
         var _loc6_:PetUserVO = null;
         var _loc3_:Boolean = false;
         var _loc13_:GameObject = null;
         var _loc10_:ResourceVO = null;
         var _loc7_:String = null;
         _loc10_ = null;
         var _loc20_:Point = null;
         _loc20_ = null;
         var _loc12_:PetBadgeVo = null;
         var _loc21_:Array = null;
         var _loc15_:Object = null;
         var _loc9_:String = null;
         var _loc16_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc4_:Array = null;
         var _loc11_:int = 0;
         var _loc18_:int = 0;
         _loc6_ = null;
         _loc3_ = false;
         var _loc17_:EquipmentParam = param1 as EquipmentParam;
         if(_loc17_.type == 1 || _loc17_.type == 4 || _loc17_.type == 6 || _loc17_.type == 10 || _loc17_.type == 12)
         {
            _loc2_ = GameFrame.battleModelManager.getPlayerByUserId(_loc17_.userId,_loc17_.pNum);
            if(_loc2_)
            {
               _loc8_ = _loc2_.getComponent(ManEntity) as ManEntity;
            }
         }
         else if(_loc17_.type == 2)
         {
            Debug.Log("ep.petUserVo.isTake=" + _loc17_.petUserVo.isTake,_loc17_.petUserVo.charId);
            _loc19_ = GameObject.FindGameObjectsWithTag("pet");
            if(_loc17_.petUserVo.isTake == false)
            {
               ApplicationFacade.getInstance().sendNotification("nfRemovePet",_loc17_.petUserVo);
               for each(_loc2_ in _loc19_)
               {
                  if(!_loc2_.isDie)
                  {
                     _loc3_ = false;
                     _loc6_ = _loc2_.userVo as PetUserVO;
                     if(_loc6_)
                     {
                        if(_loc6_ == _loc17_.petUserVo)
                        {
                           _loc3_ = true;
                        }
                        else if(_loc6_.horseUserVo && _loc6_.horseUserVo == _loc17_.petUserVo)
                        {
                           _loc3_ = true;
                        }
                        else if(_loc6_.petUserVo && _loc6_.petUserVo == _loc17_.petUserVo)
                        {
                           _loc3_ = true;
                           exitHorse(_loc6_.petUserVo,_loc2_.Position.x,_loc2_.Position.y,false);
                        }
                        else if(_loc6_.petUserVo && _loc6_.petUserVo == _loc17_.petUserVo.petUserVo)
                        {
                           _loc3_ = true;
                           exitHorse(_loc6_.petUserVo,_loc2_.Position.x,_loc2_.Position.y,false);
                        }
                        if(_loc3_)
                        {
                           _loc2_.Destroy();
                        }
                     }
                     _loc8_ = null;
                  }
               }
               this.onRestPet(_loc17_);
            }
            else
            {
               _loc13_ = GameFrame.battleModelManager.getPlayerByUserId(_loc17_.userId,_loc17_.pNum);
               if(_loc13_)
               {
                  if(_loc17_.pNum == 1)
                  {
                     _loc17_.petUserVo.ps = 1;
                  }
                  else if(_loc17_.pNum == 2)
                  {
                     _loc17_.petUserVo.ps = 2;
                  }
                  if(_loc17_.petUserVo.petUserVo)
                  {
                     _loc17_.petUserVo.petUserVo.campId = 1;
                     _loc17_.petUserVo.petBadge = PwcManager.getIns().curBadge;
                     createPet(_loc17_.petUserVo.petUserVo,_loc13_.Position.x,_loc13_.Position.y,_loc17_.pNum == 1 ? UserModelManager.getIns().playerUserVo1 : UserModelManager.getIns().playerUserVo2,1);
                  }
                  else
                  {
                     _loc17_.petUserVo.campId = 1;
                     _loc17_.petUserVo.petBadge = PwcManager.getIns().curBadge;
                     createPet(_loc17_.petUserVo,_loc13_.Position.x,_loc13_.Position.y,_loc17_.pNum == 1 ? UserModelManager.getIns().playerUserVo1 : UserModelManager.getIns().playerUserVo2,1);
                  }
                  this.onAddPet(_loc17_);
               }
            }
         }
         else if(_loc17_.type == 3)
         {
            if(_loc17_.isTake == false)
            {
               _loc19_ = GameObject.FindGameObjectsWithTag("magicWeapon");
               for each(_loc2_ in _loc19_)
               {
                  if(_loc2_.name == "MagicWeapon_" + _loc17_.userId + "_" + _loc17_.pNum)
                  {
                     MagicweaponManager.getIns().removeMagicSkill("magicWeaponSkill" + _loc17_.userId + "_" + _loc17_.pNum);
                     _loc2_.Destroy();
                     break;
                  }
               }
            }
            else if(_loc17_.isTake)
            {
               _loc19_ = GameObject.FindGameObjectsWithTag("player");
               for each(_loc2_ in _loc19_)
               {
                  _loc8_ = _loc2_.getComponent(ManEntity) as ManEntity;
                  if(_loc8_)
                  {
                     _loc5_ = _loc8_.userVo as UserVO;
                     if(_loc5_.userId == _loc17_.userId && _loc5_.ps == _loc17_.pNum)
                     {
                        if(_loc5_ is PetUserVO)
                        {
                           _loc5_ = PetUserVO(_loc5_).playerUserVo;
                        }
                        if(_loc5_.isMonsterTransforming)
                        {
                           _loc5_ = _loc5_.playerUserVo;
                        }
                        createMagicWeapon(_loc2_,_loc5_,_loc2_.Position.x + _loc2_.DirectionX * -130,_loc2_.Position.y);
                        _loc8_ = null;
                        break;
                     }
                  }
               }
            }
         }
         else if(_loc17_.type == 5)
         {
            _loc2_ = GameFrame.battleModelManager.getPlayerByUserId(_loc17_.userId,_loc17_.pNum);
            if(_loc2_)
            {
               _loc8_ = _loc2_.getComponent(ManEntity) as ManEntity;
               if(_loc8_)
               {
                  if(_loc17_.isTake == false)
                  {
                     _loc8_.showManTitle(null);
                     _loc10_ = ResourceManager.getIns().getResourceByID(_loc17_.resourceId);
                     if(_loc10_)
                     {
                        _loc7_ = _loc10_.getIcon1Url();
                        _loc8_.showManTitle(_loc7_);
                     }
                  }
                  else
                  {
                     _loc10_ = ResourceManager.getIns().getResourceByID(_loc17_.resourceId);
                     _loc7_ = _loc10_.getIcon1Url();
                     _loc8_.showManTitle(_loc7_);
                  }
               }
            }
         }
         else if(_loc17_.type == 7)
         {
            if(_loc17_.isTake == false)
            {
               _loc19_ = GameObject.FindGameObjectsWithTag("fairy");
               for each(_loc2_ in _loc19_)
               {
                  if(_loc2_.name == "fairy_" + _loc17_.userId + "_" + _loc17_.pNum)
                  {
                     _loc2_.Destroy();
                     break;
                  }
               }
            }
            else if(_loc17_.isTake)
            {
               _loc19_ = GameObject.FindGameObjectsWithTag("player");
               for each(_loc2_ in _loc19_)
               {
                  _loc8_ = _loc2_.getComponent(ManEntity) as ManEntity;
                  if(_loc8_)
                  {
                     _loc5_ = _loc8_.userVo as UserVO;
                     if(_loc5_.userId == _loc17_.userId && _loc5_.ps == _loc17_.pNum)
                     {
                        if(_loc5_ is PetUserVO)
                        {
                           _loc5_ = PetUserVO(_loc5_).playerUserVo;
                        }
                        _loc20_ = getFairyPosOffset(_loc5_);
                        createFairy(_loc2_,_loc5_,_loc2_.Position.x + _loc2_.DirectionX * _loc20_.x,_loc2_.Position.y + _loc20_.y);
                        _loc8_ = null;
                        break;
                     }
                  }
               }
            }
         }
         else if(_loc17_.type == 13 || _loc17_.type == 14)
         {
            if(_loc17_.isTake == false)
            {
               _loc19_ = GameObject.FindGameObjectsWithTag("weaponSpirit");
               for each(_loc2_ in _loc19_)
               {
                  if(_loc2_.name == "weaponSpirit_" + _loc17_.userId + "_" + _loc17_.pNum)
                  {
                     _loc2_.Destroy();
                     break;
                  }
               }
            }
            else if(_loc17_.isTake)
            {
               _loc19_ = GameObject.FindGameObjectsWithTag("player");
               for each(_loc2_ in _loc19_)
               {
                  _loc8_ = _loc2_.getComponent(ManEntity) as ManEntity;
                  if(_loc8_)
                  {
                     _loc5_ = _loc8_.userVo as UserVO;
                     if(_loc5_.userId == _loc17_.userId && _loc5_.ps == _loc17_.pNum)
                     {
                        if(_loc5_ is PetUserVO)
                        {
                           _loc5_ = PetUserVO(_loc5_).playerUserVo;
                        }
                        _loc20_ = getWeaponSpiritPosOffset(_loc5_);
                        createWeaponSpirit(_loc2_,_loc5_,_loc2_.Position.x + _loc2_.DirectionX * _loc20_.x,_loc2_.Position.y + _loc20_.y);
                        _loc8_ = null;
                        break;
                     }
                  }
               }
            }
         }
         else if(_loc17_.type == 8)
         {
            if(_loc17_.isTake == false)
            {
               _loc19_ = GameObject.FindGameObjectsWithTag("pet");
               for each(_loc2_ in _loc19_)
               {
                  _loc8_ = _loc2_.getComponent(ManEntity) as ManEntity;
                  if(_loc8_ && _loc8_.userVo.userId == _loc17_.userId)
                  {
                     if(_loc8_ && _loc8_.petBadgeBuffids)
                     {
                        BuffManager.getIns().removeEntityBuffByBuffId(_loc8_,_loc8_.petBadgeBuffids);
                        PetUserVO(_loc8_.userVo).petBadge = _loc17_.pbadgeId;
                     }
                     if(_loc8_ is RoleTownEntity)
                     {
                        _loc8_.RemoveBadge();
                     }
                  }
               }
            }
            else if(_loc17_.isTake)
            {
               _loc19_ = GameObject.FindGameObjectsWithTag("pet");
               for each(_loc2_ in _loc19_)
               {
                  _loc8_ = _loc2_.getComponent(ManEntity) as ManEntity;
                  if(_loc8_ && PetUserVO(_loc8_.userVo).userId == _loc17_.userId)
                  {
                     PetUserVO(_loc8_.userVo).petBadge = _loc17_.pbadgeId;
                     if(_loc17_.pbadgeId > 0)
                     {
                        _loc12_ = Unify.vo(_loc17_.pbadgeId,"PetBadge");
                        _loc21_ = _loc12_.buffIds.split(";") || [];
                        _loc15_ = PwcManager.getIns().getBadgeById(_loc17_.pbadgeId);
                        if(_levParame.Config.isTown)
                        {
                           if(_loc8_ is RoleTownEntity)
                           {
                              _loc9_ = AssetsURL.getIconUrl(_loc12_.icon);
                              _loc8_.ShowPetBadge(new IconBase(_loc9_,_loc8_.UpdatePetBadgePositon,null,false),-120);
                           }
                        }
                        else if(_loc15_)
                        {
                           _loc16_ = Number(_loc15_.expiredTime);
                           _loc14_ = _loc16_ - GameData.serverTime;
                           _loc14_ = _loc14_ / 1000;
                           if(_loc14_ < 0)
                           {
                              _loc14_ = 1;
                           }
                           _loc4_ = [];
                           _loc11_ = 0;
                           while(_loc11_ < _loc21_.length)
                           {
                              _loc4_.push(_loc14_);
                              _loc11_++;
                           }
                           _loc18_ = 0;
                           while(_loc18_ < _loc21_.length)
                           {
                              BuffManager.getIns().createBuffs(_loc21_[_loc18_],_loc8_,_loc8_,null,{"totalTime":_loc4_[_loc11_]});
                              _loc18_++;
                           }
                           _loc8_.petBadgeBuffids = _loc21_;
                        }
                     }
                  }
               }
            }
            EventManager.emit("update pet");
         }
         else if(_loc17_.type == 9)
         {
            _loc2_ = GameFrame.battleModelManager.getPlayerByUserId(_loc17_.userId,_loc17_.pNum);
            if(_loc2_)
            {
               _loc8_ = _loc2_.getComponent(ManEntity) as ManEntity;
               if(_loc8_)
               {
                  _loc8_.showHalo(_loc17_.haloId);
               }
            }
         }
         else if(_loc17_.type == 11)
         {
            SimpleTextLog.getIns().log2("ep.petUserVo.isTake=" + _loc17_.petUserVo.isTake,_loc17_.petUserVo.charId);
            _loc19_ = GameObject.FindGameObjectsWithTag("pet");
            for each(_loc2_ in _loc19_)
            {
               if(!_loc2_.isDie)
               {
                  _loc3_ = false;
                  _loc6_ = _loc2_.userVo as PetUserVO;
                  if(_loc6_)
                  {
                     if(_loc6_.entityId == _loc17_.petUserVo.entityId)
                     {
                        _loc3_ = true;
                        _loc8_ = _loc2_.getComponent(ManEntity) as ManEntity;
                        if(_loc8_)
                        {
                           if(_loc17_.isTake)
                           {
                              _loc8_.createPetelf();
                           }
                           else
                           {
                              _loc8_.removePetelf();
                           }
                        }
                     }
                  }
               }
            }
         }
         if(_loc8_)
         {
            _loc8_.ChangeEquipment(_loc17_);
         }
      }
      
      public function updateEquipmentWardRobe(param1:Object) : void
      {
         var _loc2_:GameObject = null;
         var _loc3_:ManEntity = null;
         var _loc4_:EquipmentParam = new EquipmentParam();
         _loc4_.ChangeFashionSuit(param1.userId,param1.pNum,false);
         _loc2_ = GameFrame.battleModelManager.getPlayerByUserId(_loc4_.userId,_loc4_.pNum);
         if(_loc2_)
         {
            _loc3_ = _loc2_.getComponent(ManEntity) as ManEntity;
            if(_loc3_)
            {
               _loc3_.ChangeEquipment(_loc4_);
            }
         }
      }
      
      protected function onAddPet(param1:EquipmentParam) : void
      {
      }
      
      protected function onRestPet(param1:EquipmentParam) : void
      {
         EventManager.emit("update pet");
      }
      
      public function onUnionBossPlayerAdd(param1:Object) : void
      {
         if(!_unionBossPlayerlist)
         {
            _unionBossPlayerlist = [];
         }
         if(!_unionBossOtherPlayers)
         {
            _unionBossOtherPlayers = [];
         }
         if(!started)
         {
            return;
         }
         _unionBossPlayerAddArr = _unionBossPlayerAddArr.concat(param1);
      }
      
      private function createunionplayer(param1:Object) : void
      {
         var _loc4_:Object = null;
         var _loc9_:int = 0;
         var _loc5_:Object = null;
         var _loc3_:UserVO = null;
         var _loc8_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc2_:int = 0;
         var _loc7_:GameObject = null;
         _loc9_ = 0;
         while(_loc9_ < param1.length)
         {
            if(_unionBossOtherPlayers.length >= 8)
            {
               break;
            }
            _loc4_ = param1[_loc9_];
            _loc4_.uid = Number(_loc4_.uid);
            _loc4_.pos = {
               "x":100 + Math.random() * 700,
               "y":400
            };
            if(!(_unionBossPlayerlist.indexOf(Number(_loc4_.uid)) > -1 || Number(_loc4_.uid) == UserModelManager.getIns().getCurretPlayerInfo().uid))
            {
               if(_loc4_.userdata.charId == 2011 || _loc4_.userdata.charId == 2021 || _loc4_.userdata.charId == 2081 || _loc4_.userdata.charId == 2091)
               {
                  _loc4_.userdata.charId = 2001;
               }
               if(_loc4_.userdata.charId == 2012 || _loc4_.userdata.charId == 2022 || _loc4_.userdata.charId == 2082 || _loc4_.userdata.charId == 2092)
               {
                  _loc4_.userdata.charId = 2002;
               }
               if(_loc4_.userdata.charId == 2013 || _loc4_.userdata.charId == 2023 || _loc4_.userdata.charId == 2083 || _loc4_.userdata.charId == 2093)
               {
                  _loc4_.userdata.charId = 2003;
               }
               if(_loc4_.userdata.charId == 2014 || _loc4_.userdata.charId == 2024 || _loc4_.userdata.charId == 2084 || _loc4_.userdata.charId == 2094)
               {
                  _loc4_.userdata.charId = 2004;
               }
               if(_loc4_.userdata.charId == 2015 || _loc4_.userdata.charId == 2025 || _loc4_.userdata.charId == 2085 || _loc4_.userdata.charId == 2095)
               {
                  _loc4_.userdata.charId = 2005;
               }
               if(_loc4_.userdata.charId == 2016 || _loc4_.userdata.charId == 2026 || _loc4_.userdata.charId == 2086 || _loc4_.userdata.charId == 2096)
               {
                  _loc4_.userdata.charId = 2006;
               }
               if(_loc4_.userdata.charId == 2017 || _loc4_.userdata.charId == 2027 || _loc4_.userdata.charId == 2087 || _loc4_.userdata.charId == 2097)
               {
                  _loc4_.userdata.charId = 2007;
               }
               if(_loc4_.userdata.charId == 2018 || _loc4_.userdata.charId == 2028 || _loc4_.userdata.charId == 2088 || _loc4_.userdata.charId == 2098)
               {
                  _loc4_.userdata.charId = 2008;
               }
               if(!(this._levParame.unionCharIds && this._levParame.unionCharIds.indexOf(_loc4_.userdata.charId) < 0))
               {
                  _loc5_ = _loc4_.userdata;
                  _unionBossPlayerlist.push(Number(_loc4_.uid));
                  _loc3_ = UserModelManager.getIns().BuildUserVoByObject(_loc4_.userdata,1,_loc4_.uid,"role",1,_loc4_.userdata.name,false,true);
                  _loc3_.isRobot = true;
                  _loc3_.isUnionBossFriend = true;
                  _loc3_.isFriend = 1;
                  _loc8_ = Number(_loc4_.pos.x);
                  _loc6_ = Number(_loc4_.pos.y);
                  _loc2_ = ZSort.getManStartZ() + 200;
                  if(this._levParame.isWorldBoss)
                  {
                     _loc2_ = ZSort.getManStartZ() + 9000;
                  }
                  _loc7_ = ManCreateManager.getIns().Create(_loc3_,_loc8_,_loc6_,1,_loc3_.charId,2,1,"player",31,Role,false,"player1",_loc2_);
                  _loc7_.addTags("player");
                  _loc7_.addTags("man");
                  _loc7_.name = String(_loc4_.uid);
                  BattleModelManager.getIns().addEntity(_loc7_,_loc7_.campId);
                  _unionBossOtherPlayers.push(_loc7_);
                  if(_unionBossIisShowMan == false)
                  {
                     _loc7_.visible = false;
                     _loc7_.active = false;
                     GameFrame.juggler.remove(_loc7_);
                  }
               }
            }
            _loc9_++;
         }
      }
      
      public function onUnionBossPlayerEixt(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:GameObject = null;
         if(!_unionBossPlayerlist)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < _unionBossPlayerlist.length)
         {
            if(_unionBossPlayerlist[_loc4_] == param1)
            {
               _unionBossPlayerlist.splice(_loc4_,1);
               _loc2_ = 0;
               while(_loc2_ < _unionBossOtherPlayers.length)
               {
                  _loc3_ = _unionBossOtherPlayers[_loc2_];
                  if(_loc3_ && _loc3_.name == String(param1))
                  {
                     _loc3_.Destroy();
                     _unionBossOtherPlayers.splice(_loc2_,1);
                     break;
                  }
                  _loc2_++;
               }
            }
            _loc4_++;
         }
      }
      
      public function ShowUnionBossOtherPlayer(param1:Boolean) : void
      {
         var _loc3_:CharEntity = null;
         for each(var _loc2_:GameObject in _unionBossOtherPlayers)
         {
            if(_loc2_)
            {
               _loc2_.visible = param1;
               _loc2_.active = param1;
               if(param1)
               {
                  GameFrame.juggler.add(_loc2_);
               }
               else
               {
                  GameFrame.juggler.remove(_loc2_);
               }
               _loc3_ = _loc2_.getComponent(CharEntity) as CharEntity;
               if(_loc3_)
               {
                  _loc3_.CanAI = param1;
               }
            }
         }
         _unionBossIisShowMan = param1;
      }
      
      private function getNeedCheck() : Boolean
      {
         return _levParame.isPK || _levParame.isPvP || _levParame.isPvP2 || _levParame.isQc || _levParame.isXzQc || _levParame.isTongTian;
      }
      
      public function onPlayerUpgrade(param1:UserVO) : void
      {
         var _loc2_:CharEntity = null;
         var _loc3_:BitmapMovieClip = null;
         var _loc4_:GameObject = GameFrame.battleModelManager.getEntityByUserVo(param1);
         if(_loc4_)
         {
            _loc2_ = _loc4_.getComponent(CharEntity) as CharEntity;
            if(_loc2_)
            {
               _loc3_ = GameFrame.battleModelManager.getLevelUpgrade();
               if(_loc3_)
               {
                  _loc2_.Display.addChild(_loc3_);
               }
            }
         }
      }
      
      public function SummonMaster(param1:SkillParam, param2:UserVOBase, param3:GameObject) : void
      {
      }
      
      public function onWorldBossChangeHp(param1:Number) : void
      {
         var _loc3_:GameObject = null;
         var _loc2_:TriggerMonsterControl = null;
         if(param1 > 0)
         {
            _loc3_ = GameObject.FindGameObjectByName("第一屏怪物触发器");
            if(_loc3_)
            {
               _loc2_ = _loc3_.getComponent(TriggerMonsterControl) as TriggerMonsterControl;
               if(_loc2_)
               {
                  _loc2_.TriggerIn(null);
               }
            }
         }
      }
      
      public function onUnionBossChangeHp(param1:Number) : void
      {
         var _loc5_:GameObject = null;
         var _loc2_:TriggerMonsterControl = null;
         var _loc3_:TriggerMonsterVO = null;
         var _loc4_:MonsterBirthVO = null;
         if(param1 > 0)
         {
            _loc5_ = GameObject.FindGameObjectByName("第一屏怪物触发器");
            if(_loc5_)
            {
               _loc2_ = _loc5_.getComponent(TriggerMonsterControl) as TriggerMonsterControl;
               _loc3_ = _loc2_.gameObject.data as TriggerMonsterVO;
               _loc4_ = ManCreateManager.getIns().getMonsterBirthVo(_loc3_.points[0]);
               _loc4_.mIds = [HandUnionBossInfoCmd.BattleResponse.Boss.bossId];
               _loc4_.mArr = [HandUnionBossInfoCmd.BattleResponse.Boss.bossId];
               if(_loc2_)
               {
                  _loc2_.TriggerIn(null);
               }
            }
         }
      }
      
      public function rePlay(param1:int) : void
      {
         var _loc5_:GameObject = null;
         var _loc25_:int = 0;
         var _loc8_:MonsterBirthVO = null;
         var _loc15_:UserVO = null;
         var _loc22_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc21_:int = 0;
         var _loc18_:Number = NaN;
         var _loc23_:int = 0;
         var _loc11_:PetConfigVO = null;
         var _loc16_:PetUserVO = null;
         var _loc13_:UserVO = null;
         _loc21_ = 0;
         var _loc14_:Object = null;
         var _loc27_:int = 0;
         var _loc26_:int = 0;
         var _loc2_:Point = null;
         _loc2_ = null;
         var _loc19_:ManEntity = null;
         _loc23_ = 0;
         GameFrame.battleModelManager.levelInfo.reTime();
         if(param1 == 1)
         {
            _w = _w + 1;
         }
         else
         {
            _f = _f + 1;
         }
         _debugWin.title = _w + ":" + _f;
         while(_players.length > 0)
         {
            _loc5_ = _players.shift();
            _loc5_.Destroy();
         }
         var _loc10_:Vector.<Point> = new Vector.<Point>();
         if(this._levParame.isPetTower || this._levParame.Config.isPetBrawl())
         {
            _loc25_ = 1;
            while(_loc25_ <= 3)
            {
               _loc8_ = ManCreateManager.getIns().getMonsterBirthVo(_loc25_);
               if(_loc8_)
               {
                  _loc10_.push(new Point(_loc8_.x,_loc8_.y));
                  _loc25_++;
               }
            }
         }
         var _loc20_:int = int(_levParame.users.length);
         if(!_playerBirthObjectVo)
         {
            _playerBirthObjectVo = _playerBirthObjectVos[0];
         }
         _loc22_ = _playerBirthObjectVo.getCenter().x;
         _loc4_ = _playerBirthObjectVo.getCenter().y;
         var _loc9_:Number = 100;
         var _loc12_:Number = 640;
         var _loc7_:int = 1;
         if(_playerBirthObjectVo.properties.hasOwnProperty("direction"))
         {
            _loc7_ = int(_playerBirthObjectVo.properties.direction);
         }
         GameFrame.battleModelManager.levelInfo.isOver = false;
         BattleModelManager.getIns().init();
         var _loc3_:BattleLevelParam = this._levParame;
         var _loc6_:Object = _loc3_.Response;
         _loc6_.message.playerInfos = [];
         var _loc24_:Vector.<PetUserVO> = ModelManager.getPetPKUserVos();
         _loc21_ = _loc24_.length - 1;
         while(_loc21_ >= 0)
         {
            _loc6_.message.playerInfos.push(_loc24_[_loc21_]);
            _loc21_--;
         }
         var _loc17_:* = _loc6_.pets.length;
         _loc23_ = 0;
         while(_loc23_ < _loc17_)
         {
            _loc18_ = Number(_loc6_.pets[_loc23_].id);
            _loc11_ = ItemVoManager.getIns().getConfigVoById(_loc18_) as PetConfigVO;
            if(_loc11_.type == 2)
            {
               _loc11_ = ItemVoManager.getIns().getConfigVoById(_loc11_.switchId) as PetConfigVO;
               _loc18_ = _loc11_.id;
            }
            _loc6_.pets[_loc23_].id = _loc6_.pets[_loc23_].charId = _loc18_;
            _loc16_ = UserModelManager.getIns().BuildUserVoByObject(_loc6_.pets[_loc23_],2,0,"pet",1,"pet",false,false,false,{"resistRatio":0.45}) as PetUserVO;
            _loc16_.userId = _loc6_.playerId;
            _loc6_.message.playerInfos.push(_loc16_);
            _loc23_++;
         }
         _loc21_ = 0;
         while(_loc21_ < _loc3_.Response.message.playerInfos.length)
         {
            _loc13_ = _loc3_.Response.message.playerInfos[_loc21_];
            if(_loc13_)
            {
               _loc13_.Id = _loc3_.users[_loc21_].Id;
               _loc13_.teamPs = _loc21_;
               _loc13_.hpMax *= CommonConfig.petpkHpMaxQualificationIndex;
               _loc13_.hp = _loc13_.hpMax;
               _loc13_.isPk = true;
               _loc13_.isPetPk = true;
               _loc13_.isMultiple = true;
               if(_loc13_.userId == 0 || isNaN(_loc13_.userId))
               {
                  _loc13_.userId = UserModelManager.getIns().getCurretPlayerInfo().uid;
               }
               _loc14_ = _loc13_.cloneToObject();
               delete _loc14_.configVo;
               delete _loc14_.keyboard;
               _loc27_ = _loc13_.isMe ? 0 : 1;
               _loc3_.users[_loc21_] = _loc13_;
            }
            _loc21_++;
         }
         _loc20_ = int(_levParame.users.length);
         _loc26_ = 0;
         while(_loc26_ < _loc20_)
         {
            _loc15_ = _levParame.users[_loc26_] as UserVO;
            if(_loc15_)
            {
               _loc15_.delKey2();
               _loc15_.isDie = false;
               _loc15_.onStart();
               _loc15_.Init();
            }
            else
            {
               SimpleTextLog.getIns().log("uvo= null");
            }
            if(_levParame.isPetPk || _levParame.isPetLeiTai)
            {
               if(_loc15_.isMe)
               {
                  _loc7_ = 1;
                  _loc22_ = _loc9_;
               }
               else
               {
                  _loc7_ = -1;
                  _loc22_ = _loc12_;
               }
               this.createPkPet(_loc15_ as PetUserVO,_loc22_ + _loc26_ * 0,_loc4_ + _loc26_ * 0,_loc7_);
               if(_loc7_ == 1)
               {
                  _loc9_ += 100;
               }
               else
               {
                  _loc12_ += 100;
               }
            }
            else if(_levParame.isPetPk || _levParame.isPetBrawl)
            {
               _loc2_ = _loc10_[_loc15_.teamPs];
               _loc22_ = _loc2_.x;
               _loc4_ = _loc2_.y;
               if(_loc15_.isMe)
               {
                  _loc7_ = 1;
                  _loc22_ = _loc9_;
               }
               else
               {
                  _loc7_ = -1;
                  _loc22_ = _loc12_;
               }
               this.createPkPet(_loc15_ as PetUserVO,_loc22_ + _loc26_ * 0,_loc4_ + _loc26_ * 0,_loc7_);
               if(_loc7_ == 1)
               {
                  _loc9_ += 100;
               }
               else
               {
                  _loc12_ += 100;
               }
            }
            else if(_levParame.isPetTower)
            {
               _loc2_ = _loc10_[_loc15_.teamPs];
               _loc22_ = _loc2_.x;
               _loc4_ = _loc2_.y;
               if(_loc15_.isMe)
               {
                  _loc7_ = 1;
                  _loc22_ = _loc2_.x - this._levParame.Config.width / 2;
               }
               else
               {
                  _loc7_ = -1;
               }
               if(_loc15_ is PetUserVO)
               {
                  this.createPkPet(_loc15_ as PetUserVO,_loc22_,_loc4_,_loc7_);
               }
               else
               {
                  this.createPetTowerMonster(_loc15_,_loc22_,_loc4_,_loc7_);
               }
            }
            _loc26_++;
         }
         _loc23_ = 0;
         while(_loc23_ < this._players.length)
         {
            _loc19_ = _players[_loc23_].getComponent(ManEntity) as ManEntity;
            if(_loc19_)
            {
               _loc19_.CanAI = true;
            }
            _loc23_++;
         }
      }
      
      public function addChildGameObject(param1:GameObject) : GameObject
      {
         return null;
      }
      
      public function setPetOnOff(param1:UserVO) : void
      {
         var _loc12_:int = 0;
         var _loc9_:Boolean = false;
         var _loc5_:PetUserVO = null;
         var _loc6_:int = 0;
         _loc12_ = 0;
         var _loc4_:PetUserVO = null;
         var _loc2_:GameObject = null;
         var _loc8_:* = null;
         var _loc7_:Vector.<GameObject> = undefined;
         _loc12_ = 0;
         var _loc3_:EquipmentParam = null;
         _loc3_ = null;
         if(levInfo.closePet)
         {
            return;
         }
         if(_levParame.isMultiplayer)
         {
            return;
         }
         if(levInfo.isTongTian())
         {
            return;
         }
         this._takePetSideTip.push(param1);
         var _loc10_:int = 0;
         _loc12_ = 0;
         while(_loc12_ < this._levParame.users.length)
         {
            if(this._levParame.users[_loc12_])
            {
               if(!this._levParame.users[_loc12_].isDie)
               {
                  if(this._levParame.users[_loc12_].isMe)
                  {
                     if(!this._levParame.users[_loc12_].isNotJoinBattle)
                     {
                        _loc10_++;
                     }
                  }
               }
            }
            _loc12_++;
         }
         var _loc11_:int = 1;
         if(this._takePetSideTip.length >= _loc10_)
         {
            this._takePetSideTip.length = _loc10_;
            this._offPets.length = 0;
            _loc9_ = false;
            _loc6_ = 0;
            _loc12_ = 0;
            while(_loc12_ < this._takePetSideTip.length)
            {
               param1 = this._takePetSideTip[_loc12_];
               if(param1)
               {
                  _loc5_ = PetModelManamger.getIns().getMyFight(param1.ps);
                  if(_loc5_)
                  {
                     _loc6_++;
                  }
               }
               _loc12_++;
            }
            if(_loc10_ == 2 && this._takePetSideTip.length == 2)
            {
               if(this._takePetSideTip[0].ps == this._takePetSideTip[1].ps)
               {
                  _loc6_ = 0;
                  this._takePetSideTip.length = 0;
               }
            }
            if(_loc6_ == 0)
            {
               return;
            }
            if(this.lastOffTime != 0 && GameFrame.time - this.lastOffTime < _loc11_)
            {
               CreateComponent.createAutoWarnBar("宠物快捷出战冷却中");
               _takePetSideTip.length = 0;
               return;
            }
            if(this.lastOnTime != 0 && GameFrame.time - this.lastOnTime < _loc11_)
            {
               CreateComponent.createAutoWarnBar("宠物快捷休息冷却中");
               _takePetSideTip.length = 0;
               return;
            }
            _loc7_ = GameObject.FindGameObjectsWithTag("pet");
            for each(_loc2_ in _loc7_)
            {
               if(!_loc2_.isDie)
               {
                  _loc4_ = _loc2_.userVo as PetUserVO;
                  if(_loc4_ && _loc4_.playerUserVo && !_loc4_.playerUserVo.isDie)
                  {
                     _loc9_ = true;
                  }
               }
            }
            _loc12_ = 0;
            while(_loc12_ < this._takePetSideTip.length)
            {
               param1 = this._takePetSideTip[_loc12_];
               if(param1)
               {
                  _loc5_ = PetModelManamger.getIns().getMyFight(param1.ps);
                  if(_loc9_)
                  {
                     if(_loc5_)
                     {
                        _loc3_ = new EquipmentParam();
                        _loc3_.ChangePet(param1.userId,param1.ps,_loc5_,false);
                        updateEquipment(_loc3_);
                        this._offPets.push(_loc5_);
                        lastOffTime = GameFrame.time;
                     }
                  }
                  else
                  {
                     if(_loc5_ && _loc5_.isDie == false)
                     {
                        _loc3_ = new EquipmentParam();
                        _loc3_.ChangePet(param1.userId,param1.ps,_loc5_,true);
                        updateEquipment(_loc3_);
                     }
                     lastOnTime = GameFrame.time;
                  }
               }
               _loc12_++;
            }
            _takePetSideTip.length = 0;
         }
      }
      
      protected function resetPosx(param1:Number) : Number
      {
         return param1;
      }
      
      protected function resetPosy(param1:Number) : Number
      {
         return param1;
      }
      
      public function refreshWeaponSpirit(param1:Object) : void
      {
         var _loc3_:EquipmentParam = null;
         var _loc2_:UserVO = param1.userVo;
         if(_loc2_)
         {
            if(_loc2_.equipments.weaponSpirit)
            {
               _loc3_ = new EquipmentParam();
               _loc3_.ChangeWeaponSpirit(_loc2_.userId,_loc2_.ps,null,false);
               this.updateEquipment(_loc3_);
               _loc3_.ChangeWeaponSpirit(_loc2_.userId,_loc2_.ps,_loc2_.equipments.weaponSpirit,true);
               this.updateEquipment(_loc3_);
            }
         }
      }
   }
}

