package viewers.container
{
   import localfix.LocalDailyUI;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.model.MonsterBirthVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SceneConfigVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.ZSort;
   import com.ywxgame.models.manager.ScreenManManager;
   import com.ywxgame.models.manager.SocialManager;
   import com.ywxgame.models.manager.TaskManager;
   import flash.utils.Dictionary;
   import flash.utils.setTimeout;
   import models.EquipmentParam;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.proxys.NewBattleHander;
   import models.vo.PetUserVO;
   import models.vo.TownParam;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import org.moon.TextManager;
   import prefabs.HorseTown;
   import prefabs.Npc;
   import prefabs.PetTown;
   import prefabs.RoleTown;
   import prefabs.controls.ManInTownControl;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.roles.YJ;
   import viewers.component.RequestQcTip;
   
   public class TownBattleMap extends BattleMapBase
   {
      
      public static const TOTAL:int = 15;
      
      private var _preList:Array = [];
      
      private var _list:Array = [];
      
      private var _hided:Boolean = false;
      
      private var _otherPlayers:Array = [];
      
      private var _otherPets:Array = [];
      
      private var scale:Number = 0.765;
      
      private var _otherPlayerDatas:Array = [];
      
      private var _isShowPet:Boolean = true;
      
      private var showManSetting:Array;
      
      private var mans:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var _needSendMoveing:Boolean;
      
      private var _time:Number = 0;
      
      private var _horseList:Array = [];
      
      private var _lastManTotal:uint;
      
      public function TownBattleMap(param1:Object)
      {
         super(param1);
         _needSendMoveing = SocialManager.getIns().showPlayer;
         var _loc2_:SceneConfigVO = LevelModelManager.getIns().getSceneConfigVo(this.levInfo.sceneId);
         if(_loc2_.isAlwaysMultiplayer)
         {
            _needSendMoveing = true;
         }
      }
      
      public function get isShowMan() : Boolean
      {
         return ModelManager.getIns().isTownCityShowOtherPlayer;
      }
      
      public function get isShowPet() : Boolean
      {
         return ScreenManManager.getIns().isShowPet;
      }
      
      override protected function createPlayer(param1:UserVOBase, param2:int, param3:Number = 0, param4:Number = 200, param5:int = 1) : GameObject
      {
         if(param1.isNotJoinBattle || this.Deleted)
         {
            return null;
         }
         var _loc6_:Boolean = param1.userId == UserModelManager.getIns().getCurretPlayerInfo().uid;
         var _loc7_:GameObject = ManCreateManager.getIns().Create(param1,param3,param4,1,param1.charId,2,1,"player",31,RoleTown,false,"player" + param2,200 + param2,null,{"needSendMoving":_needSendMoveing});
         _loc7_.campId = 1;
         if(_loc6_)
         {
            _players.push(_loc7_);
         }
         _loc7_.addTags("player");
         if(param2 == 1)
         {
            _loc7_.addTags("player1");
         }
         else if(param2 == 2)
         {
            _loc7_.addTags("player2");
         }
         _loc7_.addTags("man");
         BattleModelManager.getIns().addEntity(_loc7_,_loc7_.campId);
         _loc7_.name = param1.userId + "_" + param1.ps;
         return _loc7_;
      }
      
      override public function createPet(param1:PetUserVO, param2:Number, param3:Number, param4:UserVO, param5:int) : void
      {
         if(_levParame.Config.closePet)
         {
            return;
         }
         param1.playerUserVo = param4;
         var _loc6_:int = ModelManager.getManResVO(param1.charId).resourceType;
         var _loc7_:GameObject = ManCreateManager.getIns().Create(param1,param2,param3,param5,param1.charId,2,1,"pet",_loc6_,PetTown,true,"pet" + param1.ps,199);
         _loc7_.addTags("pet");
         _loc7_.addTags("man");
         _loc7_.name = "pet" + param1.userId + "_" + param4.ps;
         _loc7_.mouseEnabled = _loc7_.mouseChildren = false;
         ApplicationFacade.getInstance().sendNotification("nfAddNewPet",param1);
         if(param4.isMe == false)
         {
            _otherPets.push(_loc7_);
         }
      }
      
      override protected function createDog(param1:UserVO, param2:Number, param3:Number, param4:int, param5:GameObject, param6:int) : void
      {
      }
      
      override protected function onCreateMonster(param1:Object) : void
      {
         var _loc9_:MonsterBirthVO = param1.m;
         var _loc8_:int = int(param1.mId);
         var _loc6_:ObjectVO = new ObjectVO();
         var _loc3_:Dictionary = new Dictionary();
         _loc6_.properties = _loc3_;
         _loc6_.x = _loc9_.x;
         _loc6_.y = _loc9_.y;
         _loc6_.width = _loc9_.width;
         _loc6_.height = _loc9_.height;
         _loc6_.name = "monster";
         _loc6_.type = "ObjectVo";
         _loc6_.createAtInit = true;
         _loc6_.rotation = 0;
         _loc3_.active = true;
         _loc3_.body = true;
         _loc3_.bodyType = "dy";
         _loc3_.bres = _loc8_;
         _loc3_.manId = _loc8_;
         _loc3_["direction"] = _loc9_.direction;
         _loc3_.tag = "monster";
         _loc3_["collisionGroup"] = 128;
         _loc3_["sensorGroup"] = 128;
         _loc3_["allowRotation"] = false;
         _loc3_["campId"] = 2;
         _loc3_["mouseEnabled"] = true;
         if(_loc9_.properties.hasOwnProperty("mouseEnabled"))
         {
            _loc3_["mouseEnabled"] = _loc9_.properties["mouseEnabled"];
         }
         _loc6_.properties = _loc3_;
         if(_loc9_.show_passStage > 0)
         {
         }
         if(_loc9_.show_passStage > 0 && LevelModelManager.getIns().getRecordById(_loc9_.show_passStage).passNum < 1)
         {
            _loc6_.properties["active"] = false;
         }
         if(_loc9_.show_passTask > 0 && TaskManager.getIns().taskIsCompleteById(_loc9_.show_passTask) == false)
         {
            _loc6_.properties["active"] = false;
         }
         if(_loc9_.show_level > 0)
         {
         }
         if(_loc9_.show_level > 0 && UserModelManager.getIns().playerUserVo1.level < _loc9_.show_level)
         {
            _loc6_.properties["active"] = false;
         }
         if(GameData.isDebug)
         {
            _loc6_.properties["active"] = true;
         }
         var _loc11_:int = 11;
         var _loc7_:ResourceVO = ModelManager.getNpcResVO(_loc8_);
         _loc11_ = _loc7_.resourceType;
         var _loc4_:RoleConfigVO = ManModelManager.getIns().getNPCById(_loc8_);
         var _loc5_:UserVO = UserVO.buildFormConfigVo(_loc4_);
         var _loc2_:int = 10;
         if(_loc9_.properties.hasOwnProperty("zSort"))
         {
            _loc2_ = int(_loc9_.properties.zSort);
         }
         var _loc10_:GameObject = ManCreateManager.getIns().Create(_loc5_,_loc6_.x,_loc6_.y,_loc9_.direction,_loc8_,128,_loc9_.campId,"monster",_loc11_,Npc,true,_loc4_.name,ZSort.getZ() + _loc2_,null,_loc6_);
         if(_loc10_.objectVo)
         {
            _loc10_.objectVo.properties["show_passStage"] = _loc9_.show_passStage;
            _loc10_.objectVo.properties["show_level"] = _loc9_.show_level;
            _loc10_.objectVo.properties["show_passTask"] = _loc9_.show_passTask;
         }
         _loc10_.scaleX = _loc10_.scaleY = scale;
         _loc9_.addMonster(_loc10_);
         mans.push(_loc10_);
      }
      
      public function onPlayerAdd(param1:Object) : void
      {
         var _loc13_:int = 0;
         var _loc14_:Boolean = false;
         var _loc22_:int = 0;
         var _loc7_:Object = null;
         var _loc17_:int = 0;
         var _loc2_:Boolean = false;
         var _loc12_:int = 0;
         var _loc21_:Object = null;
         var _loc18_:String = null;
         var _loc20_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:SceneConfigVO = null;
         var _loc19_:int = 0;
         var _loc4_:UserVO = null;
         var _loc16_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc15_:GameObject = null;
         var _loc3_:PetUserVO = null;
         var _loc9_:Object = null;
         if(!_needSendMoveing)
         {
            return;
         }
         _loc13_ = 0;
         while(_loc13_ < param1.length)
         {
            _loc14_ = false;
            _loc22_ = 0;
            while(_loc22_ < _list.length)
            {
               if(_list[_loc22_].uid == param1[_loc13_].uid)
               {
                  _loc14_ = true;
               }
               _loc22_++;
            }
            if(!_loc14_)
            {
               _list.push(param1[_loc13_]);
            }
            _loc13_++;
         }
         if(!started)
         {
            _preList.push(param1);
            return;
         }
         SimpleTextLog.getIns().log("onPlayerAdd=",param1.length);
         _loc17_ = 0;
         for(; _loc17_ < param1.length; _loc17_++)
         {
            if(_otherPlayers.length >= getShowNum())
            {
               break;
            }
            _loc7_ = param1[_loc17_];
            _loc2_ = false;
            _loc12_ = 0;
            while(_loc12_ < _otherPlayerDatas.length)
            {
               if(_otherPlayerDatas[_loc12_].uid == _loc7_.uid)
               {
                  _loc2_ = true;
                  break;
               }
               _loc12_++;
            }
            if(!_loc2_)
            {
               _loc21_ = _loc7_.userData;
               _loc18_ = null;
               if(_loc21_.hasOwnProperty("leagueId"))
               {
                  _loc18_ = _loc21_.leagueId;
               }
               _loc20_ = ScreenManManager.getIns().checkSameUnion(_loc18_) ? 1 : 0;
               if(showManSetting[0] == 0 && _loc20_ == 1)
               {
                  _loc20_ = 0;
               }
               _loc8_ = 0;
               _loc5_ = 0;
               if(_loc7_.friends)
               {
                  if(_loc7_.friends.hasOwnProperty(UserModelManager.getIns().playerUserVo1.userId))
                  {
                     _loc5_ = int(_loc7_.friends[UserModelManager.getIns().playerUserVo1.userId]);
                  }
               }
               if(showManSetting[2] == 0 && _loc5_ == 1)
               {
                  _loc5_ = 0;
               }
               _loc10_ = 1;
               if(showManSetting[3] == 0 && _loc20_ == 0)
               {
                  _loc10_ = 0;
               }
               _loc6_ = LevelModelManager.getIns().getSceneConfigVo(this.levInfo.sceneId);
               if(_loc6_.isAlwaysMultiplayer == false)
               {
                  if(_loc20_ == 0 && _loc8_ == 0 && _loc5_ == 0 && _loc10_ == 0)
                  {
                     continue;
                  }
               }
               _loc19_ = _loc20_ << 1 | _loc8_ << 2 | _loc5_ << 3 | _loc10_ << 4;
               _loc4_ = UserModelManager.getIns().BuildUserVoByObject(_loc7_.userData,1,_loc7_.uid,"role",1,_loc7_.userData.name);
               _loc4_.ps = 0;
               _loc4_.townData = _loc7_;
               _loc4_.isFriend = _loc5_;
               _loc16_ = Number(_loc7_.pos.x);
               _loc11_ = Number(_loc7_.pos.y);
               _loc15_ = ManCreateManager.getIns().Create(_loc4_,_loc16_,_loc11_,1,_loc4_.charId,2,1,"player",31,RoleTown,false,"player1",200,null,{"needSendMoving":_needSendMoveing});
               _loc15_.addTags("player");
               _loc15_.addTags("man");
               _loc15_.name = _loc4_.userId + "_0";
               BattleModelManager.getIns().addEntity(_loc15_,_loc15_.campId);
               _otherPlayers.push(_loc15_);
               _otherPlayerDatas.push(_loc7_);
               if(_loc4_.equipments.pet != null)
               {
                  _loc7_.userData.equipments.pet.charId = _loc7_.userData.equipments.pet.id;
                  _loc3_ = UserModelManager.getIns().BuildUserVoByObject(_loc7_.userData.equipments.pet,1,_loc4_.userId,"pet",1,"pet") as PetUserVO;
                  if(_loc7_.userData.petBadge)
                  {
                     _loc3_.petBadge = _loc7_.userData.petBadge.curBadge;
                  }
                  if(_loc3_)
                  {
                     createPet(_loc3_,_loc16_,_loc11_,_loc4_ as UserVO,1);
                  }
               }
               if(isShowMan == false)
               {
                  _loc15_.visible = false;
               }
               if(_loc7_.horseId > 0)
               {
                  _loc9_ = {
                     "horseId":_loc7_.horseId,
                     "uid":_loc7_.uid,
                     "mapId":_loc7_.mapId
                  };
                  if(_loc3_)
                  {
                     _loc9_.facadeId = _loc3_.facadeId;
                     _loc9_.showFace = _loc3_.showFace;
                  }
                  this.onRideHorse(_loc9_);
               }
            }
         }
      }
      
      public function onRideHorse(param1:Object) : void
      {
         SimpleTextLog.getIns().log(JSON.stringify(param1));
         _horseList.push(param1);
      }
      
      override protected function start() : void
      {
         var _loc2_:SceneConfigVO = null;
         var _loc3_:int = 0;
         super.start();
         ModelManager.getIns().clearRelationData();
         if(!showManSetting)
         {
            showManSetting = ScreenManManager.getIns().getLayer().concat();
            _loc2_ = LevelModelManager.getIns().getSceneConfigVo(this.levInfo.sceneId);
            if(_loc2_.outside == 0)
            {
               showManSetting[3] = 0;
            }
            else if(_loc2_.outside == 1)
            {
               _loc3_ = 0;
               while(_loc3_ < showManSetting.length)
               {
                  showManSetting[_loc3_] = 1;
                  _loc3_++;
               }
            }
         }
         var _loc4_:int = 0;
         while(_preList.length > 0)
         {
            onPlayerAdd(_preList.shift());
         }
         ApplicationFacade.getInstance().sendNotification("OPEN_TOOL_MAIN");
         var _loc1_:TownParam = UserModelManager.getIns().getLastEnterTown();
         if(_loc1_ && _loc1_.onOpenNextAc > 0)
         {
            if(_loc1_.onOpenNextAc == 1)
            {
               if(!LocalDailyUI.interceptModule("nineTower"))
               {
                  ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"nineTower");
               }
            }
            else if(_loc1_.onOpenNextAc == 5)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"tenYama");
            }
            else if(_loc1_.onOpenNextAc == 7)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE","nianShou","activityAlone");
            }
            else if(_loc1_.onOpenNextAc == 2)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"arena");
            }
            else if(_loc1_.onOpenNextAc == 6)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"arenaPet");
            }
            else if(_loc1_.onOpenNextAc == 10)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"petTower");
            }
            else if(_loc1_.onOpenNextAc == 3)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"cardFightRank");
            }
            else if(_loc1_.onOpenNextAc == 4)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"cardHouse");
            }
            else if(_loc1_.onOpenNextAc == 8)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"pvpMatch");
            }
            else if(_loc1_.onOpenNextAc == 9)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"starMaze");
            }
            else if(_loc1_.onOpenNextAc == 11)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"tongtianRiver");
            }
            else if(_loc1_.onOpenNextAc == 12)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"demonTower");
            }
            else if(_loc1_.onOpenNextAc == 14)
            {
               ApplicationFacade.getInstance().sendNotification("SHOW_PET_WORLD");
            }
            else if(_loc1_.onOpenNextAc == 15)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"chapterRole");
            }
            else if(_loc1_.onOpenNextAc == 16)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",null,"relicTreasure");
            }
            else if(_loc1_.onOpenNextAc == 17)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE",NewBattleHander.getIns().getType(),"cyclicTrial");
            }
            else if(_loc1_.onOpenNextAc == 18)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE","match","petWar");
            }
            else if(_loc1_.onOpenNextAc == 19)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_CREATE_MODULE","map","unionWar");
            }
         }
         setTimeout(ttt,3000);
      }
      
      private function ttt() : void
      {
         ApplicationFacade.getInstance().sendNotification("UPDATE_TASK_NAVIGATE");
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:GameObject = null;
         var _loc4_:int = 0;
         super.advanceTime(param1);
         var _loc3_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("man");
         if(this._lastManTotal == _loc3_.length)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(_loc2_.tags.indexOf("player") > -1)
            {
               _loc2_.zSort = 200 + int(_loc2_.Position.y);
            }
            else if(_loc2_.tags.indexOf("pet") > -1)
            {
               _loc2_.zSort = 199 + int(_loc2_.Position.y);
            }
            _loc4_++;
         }
         GameObject.Sort();
         _time += param1;
         if(_time > 1)
         {
            _time -= 1;
            this.do1();
         }
      }
      
      private function do1() : void
      {
         var _loc1_:String = null;
         var _loc10_:int = 0;
         var _loc2_:GameObject = null;
         var _loc9_:ManEntity = null;
         var _loc8_:ManInTownControl = null;
         var _loc5_:GameObject = null;
         var _loc4_:PetUserVO = null;
         var _loc11_:PetUserVO = null;
         var _loc3_:PetUserVO = null;
         if(this._horseList.length == 0)
         {
            return;
         }
         var _loc7_:Object = this._horseList[0];
         var _loc6_:int = int(_loc7_.mapId);
         if(this._levParame.Config.id == _loc6_)
         {
            _loc1_ = _loc7_.uid;
            _loc10_ = int(_loc7_.horseId);
            _loc2_ = GameObject.FindGameObjectByName(_loc1_ + "_0");
            if(_loc2_)
            {
               _loc9_ = _loc2_.getComponent(ManEntity) as ManEntity;
               if(!_loc9_)
               {
                  this._horseList.shift();
                  return;
               }
               if(_loc10_ > 0)
               {
                  _loc8_ = _loc2_.getComponent(ManInTownControl) as ManInTownControl;
                  if(_loc8_)
                  {
                     _loc5_ = GameObject.FindGameObjectByName("pet" + _loc1_ + "_0");
                     if(_loc5_)
                     {
                        _loc4_ = _loc5_.userVo as PetUserVO;
                        _loc11_ = _loc4_.horseUserVo;
                        if(!_loc11_)
                        {
                           _loc11_ = new PetUserVO();
                           _loc4_.horseUserVo = _loc11_;
                           _loc11_.petUserVo = _loc4_;
                        }
                        _loc11_.charId = _loc10_;
                        _loc11_.clearTakeSkill();
                        _loc11_.configVo = ManModelManager.getIns().getManById(_loc10_,false);
                        _loc11_.userId = Number(_loc1_);
                        _loc11_.playerUserVo = _loc9_.userVo as UserVO;
                        _loc11_.facadeId = _loc4_.facadeId;
                        _loc11_.showFace = _loc4_.showFace;
                        _loc11_.sex = _loc4_.sex;
                        _loc8_.enterHorse(Number(_loc1_),_loc10_,_loc4_,null);
                        this._horseList.shift();
                     }
                  }
               }
               else
               {
                  if(_loc2_.tags.indexOf("horse") > -1)
                  {
                     _loc3_ = _loc9_.userVo as PetUserVO;
                     this.exitHorse(_loc3_.petUserVo,_loc2_.Position.x,_loc2_.Position.y,true);
                     _loc2_.Destroy();
                  }
                  this._horseList.shift();
               }
            }
         }
      }
      
      public function onPlayerMove(param1:Object) : void
      {
         var _loc3_:CharEntity = null;
         var _loc2_:GameObject = GameObject.FindGameObjectByName(param1.uid + "_0");
         if(_loc2_)
         {
            _loc3_ = _loc2_.getComponent(CharEntity) as CharEntity;
            if(_loc3_)
            {
               _loc3_.GotoPosition(Vector2D.weak(param1.pos.x,param1.pos.y),true);
            }
         }
      }
      
      public function onPlayerLeave(param1:Object, param2:Boolean = true) : void
      {
         var _loc12_:int = 0;
         var _loc7_:Object = null;
         var _loc5_:* = 0;
         var _loc11_:int = 0;
         var _loc10_:int = 0;
         var _loc9_:Vector.<GameObject> = undefined;
         var _loc3_:GameObject = null;
         var _loc4_:CharEntity = null;
         var _loc8_:Array = [];
         if(param1.hasOwnProperty("length"))
         {
            _loc8_ = _loc8_.concat(param1);
         }
         else
         {
            _loc8_.push(param1);
         }
         _loc12_ = 0;
         while(_loc12_ < _loc8_.length)
         {
            _loc7_ = _loc8_[_loc12_];
            _loc5_ = -1;
            if(param2)
            {
               _loc11_ = 0;
               while(_loc11_ < _list.length)
               {
                  if(_list[_loc11_].uid == _loc7_.uid)
                  {
                     _list.splice(_loc11_,1);
                     break;
                  }
                  _loc11_++;
               }
            }
            _loc5_ = -1;
            _loc10_ = 0;
            while(_loc10_ < _otherPlayerDatas.length)
            {
               if(_otherPlayerDatas[_loc10_].uid == _loc7_.uid)
               {
                  _loc5_ = _loc10_;
                  break;
               }
               _loc10_++;
            }
            if(_loc5_ > -1)
            {
               _otherPlayerDatas.splice(_loc5_,1);
            }
            _loc3_ = GameObject.FindGameObjectByName(_loc7_.uid + "_0");
            if(_loc3_)
            {
               _loc4_ = _loc3_.getComponent(CharEntity) as CharEntity;
               if(_loc4_)
               {
                  _loc9_ = GameObject.FindGameObjectsWithTag("pet");
                  for each(var _loc6_:GameObject in _loc9_)
                  {
                     if(_loc6_ && PetUserVO(_loc6_.userVo).playerUserVo == _loc4_.userVo)
                     {
                        _loc5_ = _otherPets.indexOf(_loc6_);
                        if(_loc5_ > -1)
                        {
                           _otherPets.splice(_loc5_,1);
                        }
                        BattleModelManager.getIns().removeEntity(_loc6_);
                        _loc6_.Destroy();
                     }
                  }
               }
               _loc5_ = _otherPlayers.indexOf(_loc3_);
               if(_loc5_ > -1)
               {
                  _otherPlayers.splice(_loc5_,1);
               }
               BattleModelManager.getIns().removeEntity(_loc3_);
               _loc3_.Destroy();
            }
            _loc12_++;
         }
      }
      
      override public function Destroy() : void
      {
         if(!Deleted)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{"op":3});
         }
         clearRequestQcTip();
         super.Destroy();
      }
      
      public function Show() : void
      {
         var _loc3_:ManEntity = null;
         for each(var _loc1_:GameObject in _otherPlayers)
         {
            _loc1_.visible = true;
         }
         if(isShowPet)
         {
            for each(var _loc2_:GameObject in _otherPets)
            {
               _loc2_.visible = true;
               _loc3_ = _loc2_.getComponent(ManEntity) as ManEntity;
               _loc3_.removePetelf();
               _loc3_.createPetelf();
            }
         }
      }
      
      public function Hide() : void
      {
         var _loc3_:ManEntity = null;
         for each(var _loc1_:GameObject in _otherPlayers)
         {
            _loc1_.visible = false;
         }
         for each(var _loc2_:GameObject in _otherPets)
         {
            _loc2_.visible = false;
            _loc3_ = _loc2_.getComponent(ManEntity) as ManEntity;
            _loc3_.removePetelf();
         }
      }
      
      override protected function preLoadGameOverAsset() : void
      {
         super.preLoadGameOverAsset();
         camera.advanceTime(0);
      }
      
      public function OnPetReName() : void
      {
         var _loc5_:Vector.<GameObject> = undefined;
         var _loc4_:ManEntity = null;
         var _loc2_:PetUserVO = null;
         var _loc1_:* = 0;
         _loc5_ = GameObject.FindGameObjectsWithTag("pet");
         for each(var _loc3_:GameObject in _loc5_)
         {
            if(_loc3_)
            {
               _loc4_ = _loc3_.getComponent(ManEntity) as ManEntity;
               _loc2_ = _loc4_.userVo as PetUserVO;
               if(_loc2_)
               {
                  if(_loc2_.playerUserVo == UserModelManager.getIns().playerUserVo1 || _loc2_.playerUserVo == UserModelManager.getIns().playerUserVo2)
                  {
                     _loc1_ = 16776960;
                     _loc4_.ShowName(_loc1_,TextManager.fonts[TextManager.fontName],-120,_loc2_.name);
                     _loc4_.UpdatePetBadgePositon();
                  }
               }
            }
         }
      }
      
      public function addRequestQcTip(param1:String) : void
      {
         if(GameFrame.stage)
         {
            GameFrame.stage.addChild(new RequestQcTip(param1));
         }
      }
      
      public function getRequestQcTip(param1:String) : RequestQcTip
      {
         var _loc2_:RequestQcTip = null;
         var _loc3_:int = 0;
         while(_loc3_ < GameFrame.stage.numChildren)
         {
            _loc2_ = GameFrame.stage.getChildAt(_loc3_) as RequestQcTip;
            if(_loc2_ && _loc2_.fname == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function clearRequestQcTip() : void
      {
         var _loc1_:RequestQcTip = null;
         var _loc2_:int = GameFrame.stage.numChildren - 1;
         while(_loc2_ > -1)
         {
            _loc1_ = GameFrame.stage.getChildAt(_loc2_) as RequestQcTip;
            if(_loc1_)
            {
               _loc1_.dispose();
            }
            _loc2_--;
         }
      }
      
      private function getShowNum() : int
      {
         var _loc1_:int = ScreenManManager.getIns().showNum;
         if(_loc1_ < 1)
         {
            _loc1_ = 15;
         }
         return _loc1_;
      }
      
      public function updateShowManRule() : void
      {
         var _loc10_:GameObject = null;
         var _loc7_:ManEntity = null;
         var _loc3_:UserVO = null;
         var _loc16_:Object = null;
         var _loc12_:String = null;
         var _loc2_:Boolean = false;
         var _loc15_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc13_:Vector.<GameObject> = undefined;
         var _loc9_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:SceneConfigVO = LevelModelManager.getIns().getSceneConfigVo(this.levInfo.sceneId);
         if(_loc5_.outside == 0)
         {
            showManSetting[0] = ScreenManManager.getIns().getLayer()[0];
            showManSetting[2] = ScreenManManager.getIns().getLayer()[2];
         }
         var _loc11_:int = _otherPlayers.length - 1;
         while(_loc11_ >= 0)
         {
            _loc10_ = _otherPlayers[_loc11_];
            _loc7_ = _loc10_.getComponent(ManEntity) as ManEntity;
            if(_loc7_)
            {
               _loc3_ = _loc7_.userVo as UserVO;
               _loc16_ = _loc3_.townData;
               _loc12_ = null;
               if(_loc16_.hasOwnProperty("leagueId"))
               {
                  _loc12_ = _loc16_.leagueId;
               }
               _loc2_ = false;
               _loc15_ = ScreenManManager.getIns().checkSameUnion(_loc12_) ? 1 : 0;
               if(this.showManSetting[0] == 0 && _loc15_ == 1)
               {
                  _loc2_ = true;
               }
               _loc6_ = 1;
               _loc4_ = _loc3_.isFriend ? 1 : 0;
               if(this.showManSetting[2] == 0 && _loc4_ == 1)
               {
                  _loc2_ = true;
               }
               _loc8_ = 1;
               if(this.showManSetting[3] == 0 && _loc15_ == 0)
               {
                  _loc2_ = true;
               }
               if(_loc2_)
               {
                  onPlayerLeave(_loc3_.townData,false);
               }
            }
            _loc11_--;
         }
         _loc11_ = _otherPlayers.length - getShowNum();
         if(_loc11_ > 0)
         {
            while(_loc11_ > 0)
            {
               _loc10_ = _otherPlayers[_loc11_];
               _loc7_ = _loc10_.getComponent(ManEntity) as ManEntity;
               if(_loc7_)
               {
                  _loc3_ = _loc7_.userVo as UserVO;
                  onPlayerLeave(_loc3_.townData,false);
               }
               _loc11_--;
            }
         }
         if(isShowMan)
         {
            _loc13_ = GameObject.FindGameObjectsWithTag("fairy");
            for each(var _loc14_:GameObject in _otherPets)
            {
               _loc14_.visible = isShowPet;
               _loc7_ = _loc14_.getComponent(ManEntity) as ManEntity;
               if(_loc7_)
               {
                  if(!isShowPet)
                  {
                     _loc7_.removePetelf();
                  }
                  else
                  {
                     _loc7_.removePetelf();
                     _loc7_.createPetelf();
                  }
               }
            }
         }
         _loc9_ = 0;
         while(_loc9_ < _list.length)
         {
            onPlayerAdd([_list[_loc9_]]);
            _loc9_++;
         }
      }
      
      override protected function loadMap() : void
      {
         super.loadMap();
         advanceTime(0);
      }
      
      public function onUpdateTask() : void
      {
         var _loc3_:int = 0;
         var _loc1_:ObjectVO = null;
         var _loc2_:Boolean = false;
         _loc3_ = 0;
         while(_loc3_ < mans.length)
         {
            _loc1_ = mans[_loc3_].objectVo;
            if(_loc1_ && _loc1_.properties && _loc1_.properties["active"] == false)
            {
               if(mans[_loc3_].active == false)
               {
                  _loc2_ = true;
                  if(_loc1_.properties["show_passTask"] > 0)
                  {
                     if(!TaskManager.getIns().taskIsCompleteById(_loc1_.properties.show_passTask))
                     {
                        _loc2_ = false;
                     }
                  }
                  if(_loc1_.properties["show_passStage"] > 0)
                  {
                     if(LevelModelManager.getIns().getRecordById(_loc1_.properties["show_passStage"]).passNum < 1)
                     {
                        _loc2_ = false;
                     }
                  }
                  if(_loc1_.properties["show_level"] > 0)
                  {
                     if(UserModelManager.getIns().playerUserVo1.level < _loc1_.properties["show_level"])
                     {
                        _loc2_ = false;
                     }
                  }
                  if(_loc2_)
                  {
                     mans[_loc3_].active = true;
                  }
               }
            }
            _loc3_++;
         }
      }
      
      override public function createHorse(param1:PetUserVO, param2:Vector2D, param3:Object, param4:Number, param5:Number, param6:PetUserVO, param7:int = 1) : void
      {
         var _loc8_:int = 0;
         if(param1)
         {
            param6 = param1.horseUserVo;
            param6.Id = param1.playerUserVo.Id;
            param6.endurance = param6.enduranceMax;
            param6.playerUserVo = param1.playerUserVo;
            param6.ps = param1.ps;
            param6.updateKey();
            param6.delKey2();
            if(param1.playerUserVo.keyBoard2)
            {
               param6.setkey2();
            }
            param6.copyPropertyFrom(param1,true);
         }
         var _loc9_:GameObject = GameObject.FindGameObjectByName("pet" + param4 + "_" + param1.playerUserVo.ps);
         if(_loc9_)
         {
            _loc8_ = _otherPets.indexOf(_loc9_);
            if(_loc8_ > -1)
            {
               _otherPets.splice(_loc8_,1);
            }
            _loc9_.Destroy();
         }
         var _loc10_:int = ModelManager.getManResVO(param6.charId).resourceType;
         var _loc11_:GameObject = ManCreateManager.getIns().Create(param6,param2.x,param2.y,1,param6.charId,2,1,"horse",_loc10_,HorseTown,true,"horse" + param6.ps,ZSort.getManStartZ() + 9000,null,{
            "needSendMoving":_needSendMoveing,
            "texture":param3
         });
         GameFrame.battleModelManager.getPlayerByUserId;
         _loc11_.addTags("man");
         _loc11_.addTags("player");
         _loc11_.addTags("horse");
         ApplicationFacade.getInstance().sendNotification("NF_REMOVE_ROLE_SKILL",param6.playerUserVo);
         _loc11_.buffTagetType = "2";
         ApplicationFacade.getInstance().sendNotification("nfChangeToHorse",param6);
         ApplicationFacade.getInstance().sendNotification("NF_ADD_ROLE_SKILL",param6);
         _loc11_.name = param4 + "_" + param1.playerUserVo.ps;
         if(UserModelManager.getIns().getCurretPlayerInfo().uid == param4)
         {
            _loc11_.mouseEnabled = _loc11_.mouseChildren = false;
            addPlayer(_loc11_);
            if(param6)
            {
               param6.isMe = true;
            }
            if(param1.playerUserVo.ps == 1)
            {
               _loc11_.addTags("player1");
            }
            else if(param1.playerUserVo.ps == 2)
            {
               _loc11_.addTags("player2");
            }
         }
      }
      
      override public function exitHorse(param1:PetUserVO, param2:Number, param3:Number, param4:Boolean) : void
      {
         var _loc5_:YJ = null;
         ApplicationFacade.getInstance().sendNotification("nfRemovePet",param1.horseUserVo);
         if(param4)
         {
            createPet(param1,param2,param3,param1.playerUserVo,1);
         }
         var _loc7_:GameObject = createPlayer(param1.playerUserVo,param1.playerUserVo.ps,param2,param3);
         param1.endurance = param1.enduranceMax;
         var _loc6_:ManEntity = _loc7_.getComponent(ManEntity) as ManEntity;
         if(_loc6_)
         {
            _loc6_.checkPlatform();
         }
         if(param1.playerUserVo.charId == 2024 || param1.playerUserVo.charId == 2094)
         {
            _loc5_ = _loc6_ as YJ;
            if(_loc5_)
            {
               _loc5_.ReTakeDog();
            }
         }
      }
      
      override protected function createMagicWeaponSkill(param1:ItemVo, param2:UserVO) : void
      {
      }
      
      override protected function onAddPet(param1:EquipmentParam) : void
      {
         super.onAddPet(param1);
      }
      
      override protected function onRestPet(param1:EquipmentParam) : void
      {
         var _loc4_:GameObject = null;
         var _loc3_:Number = NaN;
         var _loc2_:int = 0;
         super.onRestPet(param1);
         if(param1.petUserVo.playerUserVo)
         {
            _loc4_ = GameObject.FindGameObjectByName(param1.petUserVo.playerUserVo.userId + "_" + param1.petUserVo.playerUserVo.ps);
            if(_loc4_)
            {
               _loc3_ = _loc4_.Position.x;
               _loc2_ = _loc4_.Position.y;
               if(_loc4_.tags.indexOf("horse") > -1)
               {
                  ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
                     "op":7,
                     "param":{"horseId":0}
                  });
                  _loc4_.Destroy();
                  this.exitHorse(param1.petUserVo,_loc3_,_loc2_,false);
               }
            }
         }
      }
      
      override protected function createMoYuan(param1:UserVO, param2:Number, param3:Number, param4:int, param5:GameObject, param6:int) : void
      {
      }
      
      public function onRemoveP(param1:UserVO) : void
      {
         var _loc4_:int = 0;
         _loc4_ = 0;
         if(false)
         {
            return;
         }
         var _loc3_:int = int(_levParame.users.length);
         var _loc2_:Boolean = false;
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            param1 = _levParame.users[_loc4_] as UserVO;
            if(param1 && param1.isNotJoinBattle && _levParame.isP2)
            {
               _loc2_ = true;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            param1 = _levParame.users[_loc4_] as UserVO;
            if(param1)
            {
               param1.delKey2();
               if(_loc2_ && param1.isNotJoinBattle == false)
               {
                  param1.setkey2();
               }
            }
            _loc4_++;
         }
      }
      
      override protected function resetPosx(param1:Number) : Number
      {
         if(ModelManager.getIns().lastTownPostion.length != 0)
         {
            param1 = Math.min(ModelManager.getIns().lastTownPostion.x,this._levParame.Config.width - 60);
         }
         return super.resetPosx(param1);
      }
      
      override protected function resetPosy(param1:Number) : Number
      {
         if(ModelManager.getIns().lastTownPostion.length != 0)
         {
            param1 = ModelManager.getIns().lastTownPostion.y;
         }
         return super.resetPosy(param1);
      }
   }
}

