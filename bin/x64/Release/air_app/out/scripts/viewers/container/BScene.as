package viewers.container
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.core.IScene;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.Image;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.MonsterBirthVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.TargetPosition;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.engine.ui.Input;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.EID;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.ZSort;
   import com.ywxgame.models.manager.EventManager;
   import dragonBones.Armature;
   import dragonBones.factories.BaseFactory;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.constants.ResistType;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.UserVO;
   import prefabs.Monster1;
   import prefabs.Role;
   import prefabs.scripts.FairyEntity;
   import prefabs.scripts.ManEntity;
   import xingdou.MazeDungeonManager;
   
   public class BScene extends Sprite implements IScene
   {
      
      private var _Deleted:Boolean;
      
      private var deactive_tip:DisplayObject;
      
      private var _childrens:Vector.<GameObject> = new Vector.<GameObject>();
      
      public function BScene()
      {
         super();
      }
      
      public function get childrens() : Vector.<GameObject>
      {
         return _childrens;
      }
      
      public function addChildGameObject(param1:GameObject) : GameObject
      {
         _childrens.push(param1);
         addChild(param1);
         return null;
      }
      
      public function RemoveEntity(param1:Object) : void
      {
      }
      
      public function OnActivate(param1:Boolean) : void
      {
         var _loc4_:Boolean = false;
         var _loc3_:Vector.<Texture> = undefined;
         var _loc2_:Boolean = false;
         if(Deleted)
         {
            return;
         }
         var _loc5_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         if(param1 == false)
         {
            Input.Clear();
            if(_loc5_)
            {
               _loc4_ = _loc5_.isMultiplayer == false && _loc5_.isPK == false && _loc5_.isQc == false && _loc5_.isXzQc == false && _loc5_.isPvP == false;
               _loc4_ = _loc4_ && !_loc5_.isPetBrawl;
               if(_loc4_)
               {
                  if(!GameFrame.current.isPaused)
                  {
                     CommandModelManager.pause2();
                  }
               }
            }
         }
         if(param1 == false)
         {
            if(!deactive_tip)
            {
               _loc3_ = ModelManager.getMission2Textures("deactive_tip");
               if(_loc3_)
               {
                  deactive_tip = new Image(_loc3_[0]);
                  deactive_tip.x = 940 / 2 - deactive_tip.width / 2;
                  deactive_tip.y = 590 / 2 - deactive_tip.height / 2;
               }
            }
            if(deactive_tip)
            {
               GameFrame.stage.addChild(deactive_tip);
            }
            EventManager.emit("evt_deactive_tip",{"v":true});
         }
         else
         {
            if(deactive_tip && deactive_tip.parent && deactive_tip.parent.contains(deactive_tip))
            {
               deactive_tip.parent.removeChild(deactive_tip);
            }
            if(_loc5_)
            {
               _loc2_ = _loc5_.isMultiplayer == false && _loc5_.isPK == false && _loc5_.isQc == false && _loc5_.isXzQc == false && _loc5_.isPvP == false;
               _loc2_ &&= !_loc5_.isPetBrawl;
               if(_loc2_)
               {
                  CommandModelManager.resume2();
               }
            }
            EventManager.emit("evt_deactive_tip",{"v":false});
         }
      }
      
      public function Summon(param1:SkillParam, param2:GameObject) : void
      {
         var _loc22_:CharEntity = null;
         var _loc66_:int = 0;
         var _loc12_:GameObject = null;
         var _loc14_:int = 0;
         var _loc57_:int = 0;
         var _loc61_:GameObject = null;
         var _loc54_:ManEntity = null;
         var _loc43_:* = undefined;
         var _loc27_:GameObject = null;
         var _loc4_:Vector.<GameObject> = undefined;
         var _loc55_:int = 0;
         _loc4_ = undefined;
         _loc55_ = 0;
         var _loc63_:Point = null;
         var _loc62_:Rectangle = null;
         var _loc58_:int = 0;
         _loc4_ = undefined;
         _loc63_ = null;
         _loc62_ = null;
         var _loc44_:int = 0;
         _loc63_ = null;
         _loc62_ = null;
         _loc63_ = null;
         _loc62_ = null;
         var _loc26_:Vector2D = null;
         var _loc25_:CharEntity = null;
         _loc58_ = 0;
         var _loc33_:GameObject = null;
         var _loc10_:GameObject = null;
         var _loc17_:UserVO = null;
         var _loc21_:UserVO = null;
         var _loc3_:int = 0;
         var _loc28_:SkillConfigVO = null;
         var _loc56_:Object = null;
         var _loc9_:TakeSkillParam = null;
         var _loc35_:Number = NaN;
         var _loc53_:SkillConfigVO = null;
         _loc53_ = null;
         var _loc46_:Boolean = false;
         var _loc64_:SkillConfigVO = null;
         var _loc59_:int = 0;
         var _loc11_:int = 0;
         var _loc19_:TakeSkillParam = null;
         _loc9_ = null;
         _loc53_ = null;
         var _loc20_:String = null;
         var _loc47_:BaseFactory = null;
         var _loc39_:Armature = null;
         var _loc37_:ManResourceVO = null;
         var _loc50_:int = 0;
         var _loc52_:int = 0;
         var _loc42_:Class = null;
         var _loc16_:Boolean = false;
         var _loc34_:int = 0;
         _loc52_ = 0;
         var _loc38_:int = 0;
         var _loc6_:int = 0;
         var _loc60_:Number = NaN;
         var _loc29_:int = 0;
         var _loc8_:int = 0;
         var _loc13_:Vector.<BuffConfigVO> = undefined;
         var _loc5_:CharEntity = null;
         var _loc30_:int = 0;
         var _loc48_:int = 0;
         var _loc41_:MonsterBirthVO = null;
         if(param1.summonMonster == 111)
         {
            this.SummonMe(param1,param2);
            return;
         }
         if(param1.skillConfig && param1.skillConfig.id == 1101070 && param1.type == 9 && param2)
         {
            _loc22_ = param2.getComponent(CharEntity) as CharEntity;
            if(_loc22_.userVo.isPvP2)
            {
               param1.summonExistCount = CommonConfig.PVP2WKsummonExistCount;
            }
            else if(_loc22_.userVo.isPvP || _loc22_.userVo.isQc || _loc22_.userVo.isPvP)
            {
               param1.summonExistCount = CommonConfig.PVPWKsummonExistCount;
            }
         }
         if(param1.summonExistCount > 0)
         {
            _loc66_ = 0;
            _loc14_ = -1;
            _loc57_ = 0;
            while(_loc57_ < param2.childrensGameObject.length)
            {
               _loc61_ = param2.childrensGameObject[_loc57_];
               _loc54_ = _loc61_.getComponent(ManEntity) as ManEntity;
               _loc43_ = [param1.summonMonster];
               if(param1.summonMonster == 2042 || param1.summonMonster == 2043)
               {
                  _loc43_ = [2042,2043];
               }
               else if(param1.summonMonster == 2052 || param1.summonMonster == 2053)
               {
                  _loc43_ = [2052,2053];
               }
               if(_loc54_ && _loc43_.indexOf(_loc54_.userVo.configVo.id) > -1)
               {
                  if(!_loc12_)
                  {
                     _loc14_ = _loc57_;
                     _loc12_ = _loc61_;
                  }
                  _loc66_++;
               }
               _loc57_++;
            }
            if(_loc66_ >= param1.summonExistCount)
            {
               if(_loc12_)
               {
                  _loc12_.Destroy();
               }
               param2.childrensGameObject.splice(_loc14_,1);
            }
         }
         var _loc51_:CharEntity = CharEntity(param2.getComponent(CharEntity));
         var _loc7_:Vector2D = param2.Position.clone();
         var _loc36_:Number = _loc7_.x;
         var _loc18_:Number = _loc7_.y;
         if(param1.summonCoordType == 1)
         {
            _loc36_ += param1.summonCoord.x;
            _loc18_ += param1.summonCoord.y;
         }
         else if(param1.summonCoordType == 24)
         {
            _loc36_ += param1.summonCoord.x;
            _loc18_ = param1.summonCoord.y;
         }
         else if(param1.summonCoordType == 2)
         {
            _loc36_ = param1.summonCoord.x + param2.screenRangeConfigVo.x;
            _loc18_ = param1.summonCoord.y + param2.screenRangeConfigVo.y;
         }
         else if(param1.summonCoordType == 3)
         {
            _loc36_ = param1.summonCoord.x + param1.summonCoord.width * GameFrame.battleModelManager.getRandom("skill.summonCoordType") + param2.screenRangeConfigVo.x;
            _loc18_ = param1.summonCoord.y + param1.summonCoord.height * GameFrame.battleModelManager.getRandom("skill.summonCoordType") + param2.screenRangeConfigVo.y;
         }
         else if(param1.summonCoordType == 4 || param1.summonCoordType == 8)
         {
            _loc36_ = param1.summonCoord.x;
            _loc18_ = param1.summonCoord.y;
         }
         else if(param1.summonCoordType == 5)
         {
            _loc4_ = BattleModelManager.getIns().getManNoMeCamp(param2.campId,_loc51_.hasNoHideEffect());
            _loc55_ = 0;
            while(_loc55_ < _loc4_.length)
            {
               _loc27_ = _loc4_[_loc55_];
               if(!_loc27_.lockedBySummon)
               {
                  break;
               }
               _loc27_ = null;
               _loc55_++;
            }
            if(_loc27_)
            {
               _loc36_ = _loc27_.Position.x;
               _loc18_ = _loc27_.Position.y;
               _loc27_.lockedBySummon = true;
            }
         }
         else if(param1.summonCoordType == 16)
         {
            _loc4_ = BattleModelManager.getIns().getManNoMeCamp(param2.campId,_loc51_.hasNoHideEffect());
            _loc55_ = 0;
            while(_loc55_ < _loc4_.length)
            {
               _loc27_ = _loc4_[_loc55_];
               if(_loc27_)
               {
                  if(_loc27_.lockedBySummon)
                  {
                     _loc27_ = null;
                  }
                  else
                  {
                     _loc63_ = new Point(0,0);
                     _loc63_ = _loc27_.localToGlobal(_loc63_);
                     _loc62_ = new Rectangle(0,0,940,600);
                     if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                     {
                        break;
                     }
                     if(_loc62_.containsPoint(_loc63_))
                     {
                        break;
                     }
                     _loc27_ = null;
                  }
               }
               _loc55_++;
            }
            if(_loc27_)
            {
               _loc36_ = _loc27_.Position.x;
               _loc18_ = _loc27_.Position.y;
               _loc27_.lockedBySummon = true;
            }
         }
         else if(param1.summonCoordType == 15)
         {
            _loc27_ = BattleModelManager.getIns().getManInNearView(param2.Position,param2.campId,false,_loc51_.hasNoHideEffect());
            if(_loc27_)
            {
               _loc36_ = _loc27_.Position.x;
               _loc18_ = _loc27_.Position.y;
               _loc27_.lockedBySummon = true;
            }
         }
         else if(param1.summonCoordType == 152)
         {
            _loc27_ = BattleModelManager.getIns().getManInNearView(param2.Position,param2.campId,false,_loc51_.hasNoHideEffect(),null,[2061]);
            if(_loc27_)
            {
               _loc36_ = _loc27_.Position.x;
               _loc18_ = _loc27_.Position.y;
               _loc27_.lockedBySummon = true;
            }
         }
         else if(param1.summonCoordType == 31)
         {
            _loc27_ = BattleModelManager.getIns().getManInNearView(param2.Position,param2.campId == 1 ? 2 : 1,false,_loc51_.hasNoHideEffect());
            if(_loc27_)
            {
               _loc36_ = _loc27_.Position.x;
               _loc18_ = _loc27_.Position.y;
               _loc27_.lockedBySummon = true;
            }
         }
         else if(param1.summonCoordType == 151)
         {
            _loc27_ = BattleModelManager.getIns().getManInNearView(param2.Position,param2.campId,true,_loc51_.hasNoHideEffect());
            if(_loc27_)
            {
               _loc36_ = _loc27_.Position.x;
               _loc18_ = _loc27_.Position.y;
               _loc27_.lockedBySummon = true;
            }
         }
         else if(param1.summonCoordType == 17)
         {
            _loc18_ = param1.summonCoord.y;
            if(GameFrame.battleModelManager.levelInfo)
            {
               _loc58_ = 0;
               while(_loc58_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc17_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc58_]);
                  if(_loc17_ && _loc17_.isDie == false && _loc17_.isNotJoinBattle == false)
                  {
                     _loc27_ = GameFrame.battleModelManager.getEntityByUserVo(_loc17_);
                     break;
                  }
                  _loc58_++;
               }
            }
            if(!_loc27_)
            {
               _loc27_ = UserModelManager.getIns().getPlayerHorses();
            }
            if(_loc27_)
            {
               _loc36_ = _loc27_.Position.x;
               _loc36_ = _loc36_ + param1.summonCoord.x;
            }
         }
         else if(param1.summonCoordType == 26 || param1.summonCoordType == 261 || param1.summonCoordType == 262)
         {
            _loc4_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(param2.gameObject);
            _loc55_ = 0;
            while(_loc55_ < _loc4_.length)
            {
               _loc27_ = _loc4_[_loc55_];
               if(_loc27_)
               {
                  _loc63_ = new Point(0,0);
                  _loc63_ = _loc27_.localToGlobal(_loc63_);
                  _loc62_ = new Rectangle(0,0,940,590);
                  if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                  {
                     break;
                  }
                  if(GameFrame.battleModelManager.levelInfo.Config.shareScreen == false)
                  {
                     break;
                  }
                  if(_loc62_.containsPoint(_loc63_))
                  {
                     break;
                  }
                  _loc27_ = null;
               }
               _loc55_++;
            }
            if(param1.summonCoordType == 261)
            {
               _loc18_ = param1.summonCoord.y;
            }
            if(param1.summonCoordType == 262)
            {
               _loc36_ = param1.summonCoord.x;
            }
            if(_loc27_)
            {
               _loc36_ = _loc27_.Position.x;
               _loc18_ = _loc27_.Position.y;
               if(param1.summonCoordType == 261)
               {
                  _loc18_ = param1.summonCoord.y;
               }
               else if(param1.summonCoordType == 26)
               {
                  _loc36_ += param1.summonCoord.x;
                  _loc18_ += param1.summonCoord.y;
               }
               else if(param1.summonCoordType == 262)
               {
                  _loc36_ = param1.summonCoord.x;
               }
            }
         }
         else if(param1.summonCoordType == 21)
         {
            if(!param1.lastHurtGameObject && param1.parent && param1.parent.lastHurtGameObject)
            {
               param1.lastHurtGameObject = param1.parent.lastHurtGameObject;
            }
            if(param1.lastHurtGameObject)
            {
               _loc36_ = param1.lastHurtGameObject.Position.x;
               _loc18_ = param1.lastHurtGameObject.Position.y;
            }
            if(param1.summonMonster == 2061 || param1.summonMonster == 1700602 || param1.summonMonster == 1700605)
            {
               if(param1.lastHurtGameObject && param1.lastHurtGameObject.screenRangeConfigVo)
               {
                  if(_loc36_ <= param1.lastHurtGameObject.screenRangeConfigVo.x + 40)
                  {
                     _loc36_ = param1.lastHurtGameObject.screenRangeConfigVo.x + 40;
                  }
                  else if(_loc36_ >= param1.lastHurtGameObject.screenRangeConfigVo.x + param1.lastHurtGameObject.screenRangeConfigVo.width - 40)
                  {
                     _loc36_ = param1.lastHurtGameObject.screenRangeConfigVo.x + param1.lastHurtGameObject.screenRangeConfigVo.width - 40;
                  }
                  if(_loc18_ <= param1.lastHurtGameObject.screenRangeConfigVo.y + 40)
                  {
                     _loc18_ = param1.lastHurtGameObject.screenRangeConfigVo.y + 40;
                  }
                  else if(_loc18_ >= param1.lastHurtGameObject.screenRangeConfigVo.y + param1.lastHurtGameObject.screenRangeConfigVo.height - 40)
                  {
                     _loc18_ = param1.lastHurtGameObject.screenRangeConfigVo.y + param1.lastHurtGameObject.screenRangeConfigVo.height - 40;
                  }
               }
            }
         }
         else if(param1.summonCoordType == 25)
         {
            _loc36_ = param1.summonCoord.x + param2.screenRangeConfigVo.x;
            _loc18_ = param1.summonCoord.y + param2.screenRangeConfigVo.y;
            _loc36_ += GameFrame.battleModelManager.getRandom("a") * param1.summonCoord.width;
            _loc18_ += GameFrame.battleModelManager.getRandom("a") * param1.summonCoord.height;
         }
         else if(param1.summonCoordType == 28)
         {
            _loc36_ = param1.summonCoord.x + param1.x;
            _loc18_ = param1.summonCoord.y + param1.y;
         }
         else if(param1.summonCoordType == 30)
         {
            _loc36_ = param1.x;
            _loc18_ = param1.y;
         }
         else if(param1.summonCoordType == 9)
         {
            _loc4_ = GameFrame.battleModelManager.getManNoMeCamp(param2.campId,_loc51_.hasNoHideEffect());
            _loc44_ = 0;
            _loc44_ = BattleModelManager.getIns().getRandom("selectenemyposfixedy") * _loc4_.length;
            _loc55_ = 0;
            while(_loc55_ < _loc4_.length)
            {
               if(_loc55_ == _loc44_)
               {
                  _loc27_ = _loc4_[_loc55_];
                  break;
               }
               _loc55_++;
            }
            if(_loc27_)
            {
               _loc36_ = _loc27_.Position.x;
               _loc18_ = param1.y;
            }
            if(param2 && param2.screenRangeConfigVo)
            {
               if(_loc36_ <= param2.screenRangeConfigVo.x + 100)
               {
                  _loc36_ = param2.screenRangeConfigVo.x + 100;
               }
               else if(_loc36_ >= param2.screenRangeConfigVo.x + param2.screenRangeConfigVo.width - 100)
               {
                  _loc36_ = param2.screenRangeConfigVo.x + param2.screenRangeConfigVo.width - 100;
               }
               if(_loc18_ <= param2.screenRangeConfigVo.y + 100)
               {
                  _loc18_ = param2.screenRangeConfigVo.y + 100;
               }
               else if(_loc18_ >= param2.screenRangeConfigVo.y + param2.screenRangeConfigVo.height - 100)
               {
                  _loc18_ = param2.screenRangeConfigVo.y + param2.screenRangeConfigVo.height - 100;
               }
            }
         }
         else if(param1.summonCoordType == 263)
         {
            _loc4_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(param2);
            _loc55_ = 0;
            while(_loc55_ < _loc4_.length)
            {
               _loc27_ = _loc4_[_loc55_];
               if(_loc27_)
               {
                  _loc63_ = new Point(_loc27_.Position.x,_loc27_.Position.y);
                  _loc62_ = new Rectangle(param2.screenRangeConfigVo.x,param2.screenRangeConfigVo.y,param2.screenRangeConfigVo.width,param2.screenRangeConfigVo.height);
                  if(_loc62_.containsPoint(_loc63_))
                  {
                     break;
                  }
                  _loc27_ = null;
               }
               _loc55_++;
            }
            if(_loc27_)
            {
               _loc36_ = _loc27_.Position.x;
               _loc18_ = param1.y;
            }
         }
         else if(param1.summonCoordType == 266)
         {
            _loc4_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(param2);
            _loc55_ = 0;
            while(_loc55_ < _loc4_.length)
            {
               _loc27_ = _loc4_[_loc55_];
               if(_loc27_)
               {
                  _loc63_ = new Point(_loc27_.Position.x,_loc27_.Position.y);
                  _loc62_ = new Rectangle(param2.screenRangeConfigVo.x,param2.screenRangeConfigVo.y,param2.screenRangeConfigVo.width,param2.screenRangeConfigVo.height);
                  if(_loc62_.containsPoint(_loc63_))
                  {
                     break;
                  }
                  _loc27_ = null;
               }
               _loc55_++;
            }
            if(_loc27_)
            {
               _loc36_ = param2.screenRangeConfigVo.x + param1.x;
               _loc18_ = _loc27_.Position.y;
            }
         }
         else
         {
            _loc26_ = TargetPosition.getPos(param1.summonCoordType,param1,param2);
            if(_loc26_)
            {
               _loc36_ = _loc26_.x;
               _loc18_ = _loc26_.y;
               _loc26_.dispose();
            }
         }
         if(_loc27_)
         {
            _loc25_ = _loc27_.getComponent(CharEntity) as CharEntity;
            if(_loc25_ && _loc25_.isHide)
            {
               _loc36_ = _loc7_.x;
               _loc18_ = _loc7_.y;
            }
         }
         _loc58_ = 0;
         var _loc49_:int = param2.DirectionX;
         if(param1.scaleX != 1)
         {
            if(param1.scaleX == 0)
            {
               _loc49_ = GameFrame.battleModelManager.getRandom("skill.scaleX") > 0.5 ? 1 : -1;
            }
            else if(param1.scaleX == -1)
            {
               _loc49_ = -_loc49_;
            }
            else if(param1.scaleX == 11)
            {
               _loc49_ = 1;
            }
            else if(param1.scaleX == -11)
            {
               _loc49_ = -1;
            }
         }
         if(param1.summonScaleXFaceMid != 0)
         {
            _loc33_ = GameFrame.battleModelManager.getEntityByCharId(param1.summonScaleXFaceMid);
            if(_loc33_)
            {
               _loc49_ = -_loc33_.DirectionX;
            }
         }
         var _loc65_:int = param1.summonMonster;
         var _loc24_:Boolean = false;
         var _loc23_:int = param2.campId;
         if(param1.campId == -11)
         {
            if(_loc23_ == 1)
            {
               _loc23_ = 2;
            }
            else
            {
               _loc23_ = 2;
               if(_loc23_)
               {
                  _loc23_ = 1;
               }
            }
         }
         else if(param1.campId == 3)
         {
            _loc23_ = 3;
         }
         if(_loc65_ == 2001 || _loc65_ == 2021 || _loc65_ == 2031 || _loc65_ == 2041 || _loc65_ == 700112 || _loc65_ == 700114 || _loc65_ == 1700102 || _loc65_ == 1700105)
         {
            _loc24_ = true;
            _loc17_ = _loc51_.userVo as UserVO;
            _loc21_ = new UserVO();
            _loc21_.buildFromUVO(_loc17_);
            _loc21_.buildFromUVOResist(_loc17_);
            _loc21_.userId = _loc17_.userId;
            if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isXingDou)
            {
               _loc21_.reHP = _loc17_.allreHP;
               _loc21_.reMP = _loc17_.allreMP;
               _loc21_.dodge = _loc17_.alldodge;
               _loc21_.toughness = _loc17_.alltoughness;
               _loc21_.guardian = _loc17_.allguardian;
            }
            _loc21_.showFashion = _loc17_.showFashion;
            _loc21_.configVo = ManModelManager.getIns().getManById(_loc65_,true);
            _loc21_.name += "---" + EID.getId();
            if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.Config.islh())
            {
               _loc21_.name = "";
            }
            _loc21_.isQc = _loc17_.isQc;
            _loc21_.isPk = _loc17_.isPk;
            _loc21_.isPvP = _loc17_.isPvP;
            _loc21_.type = "role";
            if(!param1.pUserVo && _loc51_ && _loc51_.userVo)
            {
               param1.pUserVo = _loc51_.userVo as UserVO;
            }
            _loc28_ = _loc21_.configVo.skills["appear"];
            if(_loc28_)
            {
               _loc28_.level = 1;
               _loc21_.setTakeSkill(_loc28_.id,-1,"appear");
            }
            _loc28_ = _loc21_.configVo.skills["dead"];
            if(_loc28_)
            {
               _loc28_.level = 1;
               _loc21_.setTakeSkill(_loc28_.id,-1,"dead");
            }
            if(_loc65_ == 2001 || _loc65_ == 2021 || _loc65_ == 2031)
            {
               _loc21_.equipments = _loc17_.equipments;
            }
            SimpleTextLog.getIns().log3("bscene",_loc21_.name,_loc21_.hp,_loc21_.mp,_loc21_.allhpMax,_loc21_.allmpMax);
            if(_loc65_ == 2041 || _loc65_ == 1700105 || _loc65_ == 1700102)
            {
               _loc28_ = _loc21_.configVo.skills["attack1"];
               if(_loc28_)
               {
                  _loc28_.level = 1;
                  _loc21_.setTakeSkill(_loc28_.id,-1,"attack1");
               }
               _loc28_ = _loc21_.configVo.skills["jumpAttack"];
               if(_loc28_)
               {
                  _loc28_.level = 1;
                  _loc21_.setTakeSkill(_loc28_.id,-1,"jumpAttack");
               }
               _loc28_ = _loc21_.configVo.skills["runAttack"];
               if(_loc28_)
               {
                  _loc28_.level = 1;
                  _loc21_.setTakeSkill(_loc28_.id,-1,"runAttack");
               }
               _loc56_ = {};
               _loc9_ = _loc17_.getTakeSkillByAc("Item1");
               _loc35_ = -1;
               if(_loc9_)
               {
                  _loc35_ = _loc9_.itemId;
               }
               _loc21_.setTakeSkill(-1,_loc35_,"Item1");
               if(_loc9_)
               {
                  _loc56_[_loc9_.acname] = _loc9_.master;
               }
               if(_loc9_ && _loc9_.isItem())
               {
                  _loc53_ = _loc21_.getSkillConfigByPropID(_loc9_.itemId);
                  if(_loc53_ && _loc17_.getSkillConfigByPropID(_loc9_.itemId))
                  {
                     _loc53_.curCd = _loc17_.getSkillConfigByPropID(_loc9_.itemId).curCd;
                  }
               }
               _loc9_ = _loc17_.getTakeSkillByAc("Item2");
               _loc35_ = -1;
               if(_loc9_)
               {
                  _loc35_ = _loc9_.itemId;
               }
               _loc21_.setTakeSkill(-1,_loc35_,"Item2");
               if(_loc9_)
               {
                  _loc56_[_loc9_.acname] = _loc9_.master;
               }
               if(_loc9_ && _loc9_.isItem())
               {
                  _loc53_ = _loc21_.getSkillConfigByPropID(_loc9_.itemId);
                  if(_loc53_ && _loc17_.getSkillConfigByPropID(_loc9_.itemId))
                  {
                     _loc53_.curCd = _loc17_.getSkillConfigByPropID(_loc9_.itemId).curCd;
                  }
               }
               _loc9_ = _loc17_.getTakeSkillByAc(ActionState.SkillPassive);
               if(_loc9_)
               {
                  _loc21_.setTakeSkill(_loc9_.skid,-1,ActionState.SkillPassive);
               }
               _loc46_ = true;
               if(_loc65_ == 1700102 || _loc65_ == 1700105)
               {
                  _loc46_ = false;
               }
               for each(_loc28_ in _loc21_.configVo.skills)
               {
                  if(_loc17_.isRobot == false && _loc46_)
                  {
                     for each(var _loc40_:TakeSkillParam in _loc17_.takeSkills)
                     {
                        _loc3_ = _loc40_.skid;
                        if(_loc3_ >= 0)
                        {
                           _loc64_ = _loc17_.getSkillConfigByID(_loc3_);
                           _loc59_ = _loc17_.getSkillConfigByID(_loc3_).level;
                           _loc11_ = _loc17_.getSkillConfigByID(_loc3_).buffLevel;
                           if(_loc3_ > 0)
                           {
                              if(_loc28_.corrSkillid2Summ == _loc3_)
                              {
                                 _loc3_ = _loc28_.id;
                                 _loc28_.level = _loc59_;
                                 _loc28_.buffLevel = _loc11_;
                                 if(_loc28_.subs.length > 0)
                                 {
                                    _loc58_ = 0;
                                    while(_loc58_ < _loc28_.subs.length)
                                    {
                                       _loc28_.subs[_loc58_].level = _loc28_.level;
                                       _loc28_.subs[_loc58_].buffLevel = _loc28_.buffLevel;
                                       _loc58_++;
                                    }
                                 }
                                 _loc21_.setTakeSkill(_loc3_,-1,_loc40_.acname);
                                 if(_loc64_.showInUsing && _loc28_.showInUsing)
                                 {
                                    _loc28_.inUsing = _loc64_.inUsing;
                                 }
                                 break;
                              }
                           }
                        }
                     }
                  }
                  else
                  {
                     _loc28_.level = Math.ceil(_loc17_.level / 5);
                     _loc21_.setTakeSkill(_loc28_.id,-1,_loc28_.actionName);
                  }
               }
               _loc17_.savePrev();
               _loc17_.configVo = _loc21_.configVo;
               _loc17_.clearTakeSkill();
               for each(var _loc31_:TakeSkillParam in _loc21_.takeSkills)
               {
                  _loc17_.setTakeSkill(_loc31_.skid,_loc31_.itemId,_loc31_.acname);
                  _loc19_ = _loc17_.getTakeSkillByAc(_loc31_.acname);
                  _loc9_ = _loc31_;
                  if(_loc9_ && _loc9_.isItem())
                  {
                     if(_loc56_[_loc9_.acname])
                     {
                        _loc9_.setMaster(_loc56_[_loc9_.acname]);
                     }
                     if(_loc19_)
                     {
                        if(_loc56_[_loc19_.acname])
                        {
                           _loc19_.setMaster(_loc56_[_loc19_.acname]);
                        }
                     }
                     _loc53_ = _loc17_.getSkillConfigByPropID(_loc9_.itemId);
                     if(_loc53_ && _loc21_.getSkillConfigByPropID(_loc9_.itemId))
                     {
                        _loc53_.curCd = _loc21_.getSkillConfigByPropID(_loc9_.itemId).curCd;
                     }
                  }
               }
               _loc20_ = ModelManager.getManResVO(_loc65_).getManNormalURL();
               _loc47_ = ManResourceManager.getIns().getResourceByURL(_loc20_).dragonFactory;
               _loc39_ = _loc47_.buildArmature("res");
               _loc37_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManResVO(_loc21_.configVo.id).getManBattleURL());
               _loc51_.Transforming(_loc39_,_loc37_,15,_loc21_);
               return;
            }
            _loc50_ = int(_loc17_.configVo.skills["skill7"].getRealLevel());
            if(_loc50_ < 1)
            {
               _loc50_ = 1;
            }
            for each(var _loc45_:TakeSkillParam in _loc17_.takeSkills)
            {
               _loc3_ = _loc45_.skid;
               if(_loc3_ > 0)
               {
                  for each(var _loc32_:SkillConfigVO in _loc21_.configVo.skills)
                  {
                     if(_loc32_.corrSkillid2Summ == _loc3_)
                     {
                        _loc32_.setLevel(_loc50_);
                        _loc32_.curCd = _loc17_.getSkillConfigByID(_loc3_).curCd;
                        _loc3_ = _loc32_.id;
                        break;
                     }
                     if(_loc32_.id == _loc3_)
                     {
                        _loc32_.setLevel(_loc50_);
                        _loc32_.curCd = _loc17_.getSkillConfigByID(_loc3_).curCd;
                        _loc3_ = _loc32_.id;
                     }
                  }
               }
               if(_loc45_.acname != ActionState.SkillPassive)
               {
                  _loc21_.setTakeSkill(_loc3_,-1,_loc45_.acname);
               }
            }
            _loc28_ = _loc21_.configVo.skills["appear"];
            if(_loc28_)
            {
               _loc28_.level = _loc50_;
            }
            _loc21_.addXpUservo = _loc17_;
            _loc21_.addXpUservoRatio = 0.467;
            _loc21_.charId = _loc65_;
            _loc17_.AddChildren(_loc21_);
            _loc52_ = 2;
            if(_loc23_ == 2)
            {
               _loc52_ = 1048576;
            }
            _loc10_ = ManCreateManager.getIns().Create(_loc21_,_loc36_,_loc18_,_loc49_,_loc21_.charId,_loc52_,_loc23_,"player0",31,Role,false,"player0",ZSort.getManStartZ() + 10000 - 2,param1);
            _loc10_.addTags("man");
         }
         else
         {
            _loc42_ = Class(Monster1);
            _loc16_ = ManModelManager.getIns().getManById(_loc65_).aiId > 0;
            _loc34_ = ModelManager.getManResVO(_loc65_).resourceType;
            _loc52_ = 128;
            if(_loc65_ == 2032)
            {
               _loc52_ = 2;
            }
            if(_loc49_ == -1)
            {
               if(param1.summonCoordType == 1 || param1.summonCoordType == 24)
               {
                  _loc36_ -= param1.summonCoord.x * 2;
               }
            }
            _loc38_ = param1.fixedDirection;
            _loc6_ = 100;
            if(_loc65_ == 2032 || _loc65_ == 2042 || _loc65_ == 2043 || _loc65_ == 2052 || _loc65_ == 2053)
            {
               _loc6_ = 1000;
               if(GameData.isRelease == false && GameData.uid == 100)
               {
               }
            }
            if(param1.zSort != 0)
            {
               _loc6_ = param1.zSort;
            }
            if(!param1.pUserVo && _loc51_ && _loc51_.userVo)
            {
               param1.pUserVo = _loc51_.userVo as UserVO;
            }
            if(param1.summonInheritProperty_hp)
            {
               param1.summonInheritProperty_obj = {"hp":_loc51_.userVo.hp};
            }
            if(param1.summonInheritProperty || param1.summonInheritPropertyPer > 0)
            {
               _loc60_ = param1.summonInheritPropertyPer;
               if(isNaN(_loc60_))
               {
                  _loc60_ = 1;
               }
               param1.summonInheritProperty_obj = {
                  "hp":_loc51_.userVo.hpMax,
                  "hpMax":_loc51_.userVo.hpMax,
                  "mp":_loc51_.userVo.mpMax,
                  "mpMax":_loc51_.userVo.mpMax,
                  "atk":_loc51_.userVo.allatk,
                  "phyDef":_loc51_.userVo.allphyDef,
                  "level":_loc51_.userVo.level,
                  "critical":_loc51_.userVo.allcritical,
                  "lucky":_loc51_.userVo.alllucky,
                  "dodge":_loc51_.userVo.alldodge,
                  "toughness":_loc51_.userVo.alltoughness,
                  "guardian":_loc51_.userVo.allguardian,
                  "hit":_loc51_.userVo.allhit
               };
               if(_loc51_ is FairyEntity)
               {
                  param1.summonInheritProperty_obj.hp = FairyEntity(_loc51_).parChar.userVo.hpMax;
                  param1.summonInheritProperty_obj.hpMax = FairyEntity(_loc51_).parChar.userVo.hpMax;
                  param1.summonInheritProperty_obj.mp = FairyEntity(_loc51_).parChar.userVo.mp;
                  param1.summonInheritProperty_obj.mpMax = FairyEntity(_loc51_).parChar.userVo.mpMax;
               }
               _loc29_ = 1;
               while(_loc29_ < ResistType.Types.length)
               {
                  param1.summonInheritProperty_obj[ResistType.Types[_loc29_]] = _loc51_.userVo[ResistType.Types[_loc29_]];
                  _loc29_++;
               }
               for(var _loc15_:String in param1.summonInheritProperty_obj)
               {
                  param1.summonInheritProperty_obj[_loc15_] *= _loc60_;
               }
               if(param1.pUserVo && param1.pUserVo.isMagic)
               {
                  param1.summonSkillLevel = param1.skillConfig.level;
               }
            }
            if(param1.summonInheritProperty_hpPer)
            {
               param1.summonInheritProperty_obj.hpMax *= param1.summonInheritProperty_hpPer;
               param1.summonInheritProperty_obj.hp = param1.summonInheritProperty_obj.hpMax;
            }
            _loc8_ = ZSort.getManStartZ() + ZSort.getZ() + 100 + _loc6_;
            if(param1.isSummonItem == false)
            {
               if(_loc51_)
               {
                  try
                  {
                     _loc8_ = _loc51_.OnSummonBefore(_loc8_);
                  }
                  catch(error:Error)
                  {
                  }
               }
            }
            _loc10_ = ManCreateManager.getIns().Create(null,_loc36_,_loc18_,_loc49_,_loc65_,_loc52_,_loc23_,"monster",_loc34_,_loc42_,_loc16_,"monster",_loc8_,param1,null,_loc38_);
            if(_loc65_ == 2042 || _loc65_ == 2043)
            {
               ManModelManager.getIns().getManById(_loc65_).isHatredZero = true;
            }
            if(ManModelManager.getIns().getManById(_loc65_).isHatredZero == false)
            {
               _loc10_.addTags("man");
            }
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isXingDou)
            {
               _loc13_ = MazeDungeonManager.getIns().GetBattleBuffs(-1,"birth",_loc65_);
               if(_loc13_)
               {
                  _loc5_ = _loc10_.getComponent(CharEntity) as CharEntity;
                  _loc30_ = 0;
                  while(_loc30_ < _loc13_.length)
                  {
                     BuffManager.getIns().createBuffs(_loc13_[_loc30_].id,_loc5_,_loc5_);
                     _loc30_++;
                  }
               }
               ApplicationFacade.getInstance().sendNotification("CMD_ON_DAMAGE_XingDou",{
                  "att":_loc51_,
                  "hur":_loc51_,
                  "summonMid":_loc65_
               },"summonBirth");
            }
         }
         if(GameData.isDebug == false && GameData.uid != 100)
         {
            _loc10_.mouseEnabled = _loc10_.mouseChildren = false;
         }
         BattleModelManager.getIns().addEntity(_loc10_,_loc10_.campId);
         _loc10_.parentGameObject = param2;
         _loc10_.parentUserVo = _loc51_.userVo;
         if(_loc10_.parentGameObject.tags.indexOf("player") > -1)
         {
            _loc10_.buffTagetType = "5";
         }
         else
         {
            _loc10_.buffTagetType = "3";
         }
         param2.childrensGameObject.push(_loc10_);
         if(param1.isSummonItem == false)
         {
            _loc51_.OnSummon(_loc10_);
            if(param2.monsterBirthVo && param2.monsterBirthVo.properties)
            {
               if(param2.monsterBirthVo.properties.hasOwnProperty("summonBirthId"))
               {
                  _loc48_ = int(param2.monsterBirthVo.properties.summonBirthId);
                  _loc41_ = ManCreateManager.getIns().getMonsterBirthVo(_loc48_);
                  if(_loc41_)
                  {
                     if(_loc41_.properties.hasOwnProperty("summonBirthIdMid"))
                     {
                        if(_loc65_ == Number(_loc41_.properties.summonBirthIdMid))
                        {
                           _loc41_.addMonster(_loc10_);
                           _loc41_.total--;
                        }
                     }
                     else
                     {
                        _loc41_.addMonster(_loc10_);
                        _loc41_.total--;
                     }
                  }
               }
            }
         }
      }
      
      private function SummonMe(param1:SkillParam, param2:GameObject) : void
      {
         var _loc4_:UserVO = null;
         var _loc6_:UserVO = null;
         var _loc5_:Object = null;
         var _loc8_:Number = NaN;
         var _loc3_:CharEntity = param2.getComponent(CharEntity) as CharEntity;
         if(_loc3_)
         {
            _loc6_ = _loc3_.userVo as UserVO;
            _loc5_ = _loc6_.cloneToObject();
            _loc4_ = UserModelManager.getIns().BuildUserVoByObject(_loc5_,_loc6_.campId,_loc5_.playerId,"role",1,_loc5_.name,false,true);
            _loc4_.Id = UserVOBase.getEID();
            _loc4_.equipments = _loc6_.equipments;
            _loc4_.isNotJoinBattle = false;
            _loc4_.MP2HPBuff = [];
            _loc4_.reduceHPBuff = [];
            _loc4_.ps = _loc6_.ps;
            _loc4_.Init();
            _loc8_ = Number(param1.otherdata.inheritPropertyPercent || 1);
            _loc4_.CloneUvoAllProperty(_loc6_,_loc8_);
            _loc4_.keyBoard = _loc6_.keyBoard;
            _loc4_.isRobot = true;
            _loc4_.isNotShowName = true;
            _loc4_.isNotShowTitle = true;
            _loc4_.otherData = {"id":111};
            _loc4_.hp = _loc6_.hp;
         }
         var _loc7_:int = ModelManager.getManResVO(_loc4_.charId).resourceType;
         var _loc9_:GameObject = ManCreateManager.getIns().Create(_loc4_,param2.Position.x,param2.Position.y,param2.DirectionX,_loc4_.charId,_loc4_.campId == 1 ? 2 : 1048576,_loc4_.campId,"player",_loc7_,Role,true,"player3",ZSort.getManStartZ() + 10000,param1);
      }
      
      public function Summon2(param1:SkillParam, param2:Vector2D, param3:int, param4:int) : void
      {
         var _loc16_:* = null;
         var _loc5_:GameObject = null;
         var _loc11_:GameObject = null;
         var _loc12_:Number = param2.x;
         var _loc10_:Number = param2.y;
         if(param1.summonCoordType == 1)
         {
            _loc12_ += param1.summonCoord.x;
            _loc10_ += param1.summonCoord.y;
         }
         if(param1.scaleX != 1)
         {
            if(param1.scaleX == 0)
            {
               param4 = GameFrame.battleModelManager.getRandom("skill.scaleX") > 0.5 ? 1 : -1;
            }
            else if(param1.scaleX == -1)
            {
               param4 = -param4;
            }
            else if(param1.scaleX == 11)
            {
               param4 = 1;
            }
            else if(param1.scaleX == -11)
            {
               param4 = -1;
            }
         }
         if(param1.summonScaleXFaceMid != 0)
         {
            _loc5_ = GameFrame.battleModelManager.getEntityByCharId(param1.summonScaleXFaceMid);
            if(_loc5_)
            {
               param4 = -_loc5_.DirectionX;
            }
         }
         var _loc17_:int = param1.summonMonster;
         var _loc14_:Boolean = false;
         var _loc8_:int = 100;
         if(param1.zSort != 0)
         {
            _loc8_ = param1.zSort;
         }
         var _loc13_:int = param1.fixedDirection;
         var _loc15_:Class = Class(Monster1);
         var _loc6_:Boolean = ManModelManager.getIns().getManById(_loc17_).aiId > 0;
         var _loc9_:int = 11;
         _loc9_ = ModelManager.getManResVO(_loc17_).resourceType;
         var _loc7_:int = 128;
         _loc11_ = ManCreateManager.getIns().Create(null,_loc12_,_loc10_,param4,_loc17_,_loc7_,param3,"monster",_loc9_,_loc15_,_loc6_,"monster",ZSort.getManStartZ() + ZSort.getZ() + _loc8_,param1,null,_loc13_);
         _loc11_.addTags("man");
         _loc11_.mouseEnabled = _loc11_.mouseChildren = false;
         BattleModelManager.getIns().addEntity(_loc11_,_loc11_.campId);
         _loc11_.buffTagetType = "3";
      }
      
      public function SummonMaster(param1:SkillParam, param2:UserVOBase, param3:GameObject) : void
      {
         var _loc5_:GameObject = null;
         var _loc17_:Number = NaN;
         var _loc20_:int = 0;
         var _loc10_:Vector2D = param3.Position.clone();
         var _loc14_:Number = _loc10_.x;
         var _loc11_:Number = _loc10_.y;
         var _loc6_:ManEntity = param3.getComponent(ManEntity) as ManEntity;
         var _loc4_:int = param3.DirectionX;
         if(param1.scaleX != 1)
         {
            if(param1.scaleX == 0)
            {
               _loc4_ = GameFrame.battleModelManager.getRandom("skill.scaleX") > 0.5 ? 1 : -1;
            }
            else if(param1.scaleX == -1)
            {
               _loc4_ = -_loc4_;
            }
            else if(param1.scaleX == 11)
            {
               _loc4_ = 1;
            }
            else if(param1.scaleX == -11)
            {
               _loc4_ = -1;
            }
         }
         if(param1.summonScaleXFaceMid != 0)
         {
            _loc5_ = GameFrame.battleModelManager.getEntityByCharId(param1.summonScaleXFaceMid);
            if(_loc5_)
            {
               _loc4_ = -_loc5_.DirectionX;
            }
         }
         var _loc18_:Class = Class(Monster1);
         var _loc7_:Boolean = false;
         var _loc12_:int = 31;
         var _loc9_:int = 128;
         var _loc16_:int = param1.fixedDirection;
         var _loc8_:int = 100;
         if(param1.zSort != 0)
         {
            _loc8_ = param1.zSort;
         }
         if(!param1.pUserVo && _loc6_ && _loc6_.userVo)
         {
            param1.pUserVo = _loc6_.userVo as UserVO;
         }
         if(param1.summonInheritProperty_hp)
         {
            param1.summonInheritProperty_obj = {"hp":_loc6_.userVo.hp};
         }
         if(param1.summonInheritProperty || param1.summonInheritPropertyPer > 0)
         {
            _loc17_ = param1.summonInheritPropertyPer;
            if(isNaN(_loc17_))
            {
               _loc17_ = 1;
            }
            param1.summonInheritProperty_obj = {
               "hp":_loc6_.userVo.hpMax,
               "hpMax":_loc6_.userVo.hpMax,
               "mp":_loc6_.userVo.mpMax,
               "mpMax":_loc6_.userVo.mpMax,
               "atk":_loc6_.userVo.allatk,
               "phyDef":_loc6_.userVo.allphyDef,
               "level":_loc6_.userVo.level,
               "critical":_loc6_.userVo.allcritical,
               "lucky":_loc6_.userVo.alllucky,
               "dodge":_loc6_.userVo.alldodge,
               "toughness":_loc6_.userVo.alltoughness,
               "guardian":_loc6_.userVo.allguardian,
               "hit":_loc6_.userVo.allhit
            };
            if(_loc6_ is FairyEntity)
            {
               param1.summonInheritProperty_obj.hp = FairyEntity(_loc6_).parChar.userVo.hpMax;
               param1.summonInheritProperty_obj.hpMax = FairyEntity(_loc6_).parChar.userVo.hpMax;
               param1.summonInheritProperty_obj.mp = FairyEntity(_loc6_).parChar.userVo.mp;
               param1.summonInheritProperty_obj.mpMax = FairyEntity(_loc6_).parChar.userVo.mpMax;
            }
            _loc20_ = 1;
            while(_loc20_ < ResistType.Types.length)
            {
               param1.summonInheritProperty_obj[ResistType.Types[_loc20_]] = _loc6_.userVo[ResistType.Types[_loc20_]];
               _loc20_++;
            }
            for(var _loc21_:String in param1.summonInheritProperty_obj)
            {
               param1.summonInheritProperty_obj[_loc21_] *= _loc17_;
            }
         }
         if(param1.summonInheritProperty_hpPer)
         {
            param1.summonInheritProperty_obj.hpMax *= param1.summonInheritProperty_hpPer;
            param1.summonInheritProperty_obj.hp = param1.summonInheritProperty_obj.hpMax;
         }
         var _loc15_:int = param2.campId;
         var _loc19_:int = param2.charId;
         var _loc13_:GameObject = ManCreateManager.getIns().Create(param2,_loc14_,_loc11_,_loc4_,_loc19_,_loc9_,_loc15_,"rope",_loc12_,_loc18_,_loc7_,"player",ZSort.getManStartZ() + ZSort.getZ() + 100 + _loc8_,param1,null,_loc16_);
         if(ManModelManager.getIns().getManById(_loc19_).isHatredZero == false)
         {
            _loc13_.addTags("man");
         }
         _loc13_.mouseEnabled = _loc13_.mouseChildren = false;
         BattleModelManager.getIns().addEntity(_loc13_,_loc13_.campId);
         _loc13_.parentGameObject = param3;
         _loc13_.parentUserVo = _loc6_.userVo;
         if(_loc13_.parentGameObject.tags.indexOf("player") > -1)
         {
            _loc13_.buffTagetType = "5";
         }
         else
         {
            _loc13_.buffTagetType = "3";
         }
         param3.childrensGameObject.push(_loc13_);
         if(param1.isSummonItem == false)
         {
            _loc6_.OnSummon(_loc13_);
         }
      }
      
      public function set Deleted(param1:Boolean) : void
      {
         _Deleted = param1;
         if(param1)
         {
            if(deactive_tip && deactive_tip.parent && deactive_tip.parent.contains(deactive_tip))
            {
               deactive_tip.parent.removeChild(deactive_tip);
            }
         }
      }
      
      public function get Deleted() : Boolean
      {
         return _Deleted;
      }
      
      public function GotoNexScreenByTrigger(param1:Object) : void
      {
         BattleMapBase.Ins.GotoNexScreenByTrigger(param1);
      }
   }
}

