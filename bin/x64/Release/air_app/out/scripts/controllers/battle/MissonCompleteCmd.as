package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.PvpMatchManager;
   import com.ywxgame.models.vo.PvpSeasonVo;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.clearInterval;
   import flash.utils.setTimeout;
   import localfix.LocalDailyFourUI;
   import localfix.LocalDemonTowerUI;
   import localfix.LocalPetTrialUI;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.ChapterRoleManager;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.PetLeiTaiManager;
   import models.managers.UserModelManager;
   import models.proxys.NewBattleHander;
   import models.vo.BattleLevelParam;
   import models.vo.LevelResultParam;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import modules.relicTreasure.model.RelicTreasureProxy;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.container.uis.LoadingBattleProgressMediator;
   
   public class MissonCompleteCmd extends SimpleCommand
   {
      
      public static var Old_result:LevelResultParam;
      
      private var data:Object;
      
      private var result:LevelResultParam;
      
      private var _hasRec:Boolean;
      
      private var _inter:uint;
      
      private var down:int;
      
      public function MissonCompleteCmd()
      {
         super();
      }
      
      private static function mcprobe(tag:String) : void
      {
         var ldr:URLLoader;
         try
         {
            ldr = new URLLoader();
            ldr.load(new URLRequest("__zm5sp/MC_" + tag));
         }
         catch(e:Error)
         {
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var notification:INotification;
         var needFinish:Boolean;
         var levp:BattleLevelParam;
         var message:Object;
         var route:String;
         var rqvo:RequestVO;
         var lm:LoadingBattleProgressMediator;
         var rqvo2:RequestVO;
         var res:Boolean;
         var func:*;
         var dunid:int;
         var l:LevelConfigVO;
         var v:Boolean;
         mcprobe("ENTER");
         if(LocalDailyFourUI.mission(param1,this.execute))
         {
            mcprobe("BLOCK_DAILYFOUR");
            return;
         }
         mcprobe("PASS_DAILYFOUR");
         if(LocalDemonTowerUI.mission(param1,this.execute))
         {
            mcprobe("BLOCK_DEMONTOWER");
            return;
         }
         mcprobe("PASS_DEMONTOWER");
         notification = param1;
         if(facade.hasMediator("GameOverMediator"))
         {
            mcprobe("BLOCK_GAMEOVER_MEDIATOR_RESIDUAL");
            return;
         }
         mcprobe("PASS_GAMEOVER_MEDIATOR");
         "cmdMissionComplete";
         result = notification.getBody() as LevelResultParam;
         SimpleTextLog.getIns().log2("BattleConst.CMD_MISSION_COMPLETE",JSON.stringify(result));
         needFinish = true;
         levp = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         if(!levp)
         {
            return;
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.Config.islh())
         {
            if(notification.getType() == "onCopyAbnormal")
            {
               NewBattleHander.getIns().onCopyAbnormal();
               message = notification.getBody().message || {};
               CreateComponent.createAutoWarnBar(message.error || "有玩家数据异常",3);
               if(CreateComponent.autoWarnBars.length > 0)
               {
                  GameFrame.stage.addChild(CreateComponent.autoWarnBars[CreateComponent.autoWarnBars.length - 1]);
               }
               return;
            }
            NewBattleHander.getIns().fail();
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isPetLeiTai() && !levp.isPetLeiTaiSee)
         {
            CommandModelManager.exitBattle(null,null,-1,false);
            CommandModelManager.gtoToLastTown();
            PetLeiTaiManager.getIns().fightEnd(result.win);
            return;
         }
         if(levp.isUnionWar)
         {
            if(notification.getType() == "onCopyAbnormal")
            {
               UnionWarManager.getIns().onCopyAbnormal();
               message = notification.getBody().message || {};
               CreateComponent.createAutoWarnBar(message.error || "有玩家数据异常",3);
               if(CreateComponent.autoWarnBars.length > 0)
               {
                  GameFrame.stage.addChild(CreateComponent.autoWarnBars[CreateComponent.autoWarnBars.length - 1]);
               }
               return;
            }
            UnionWarManager.getIns().quit(result.win);
            return;
         }
         if(!(BattleModelManager.getIns().levelInfo && (BattleModelManager.getIns().levelInfo.Config.isQc() || BattleModelManager.getIns().levelInfo.Config.isXzQc())))
         {
            if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.Config.isPk())
            {
               GameFrame.current.Stop();
               route = "scene.arenaHandler.endArenaBattle";
               rqvo = new RequestVO(route,null);
               rqvo.param = {
                  "targetId":BattleLevelParam(BattleModelManager.getIns().levelInfo).Response.rid,
                  "win":(result.win ? 1 : 0)
               };
               rqvo.alwaycallBackFunc = onEndPKBack;
               facade.sendNotification("cmdRequestServer",rqvo);
               return;
            }
            if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.Config.isTongTian())
            {
               GameFrame.current.Stop();
               route = "scene.tongtianHandler.endAttack";
               rqvo = new RequestVO(route,null);
               rqvo.param = {
                  "targetId":BattleLevelParam(BattleModelManager.getIns().levelInfo).Response.rid,
                  "win":(result.win ? 1 : 0)
               };
               rqvo.alwaycallBackFunc = onEndTongTianBack;
               facade.sendNotification("cmdRequestServer",rqvo);
               return;
            }
            if(levp && levp.isCard)
            {
               GameFrame.current.Stop();
               if(levp.isPreview == false)
               {
                  route = "scene.cardHandler.endBattle";
                  rqvo = new RequestVO(route,null);
                  rqvo.param = {
                     "entityId":levp.cardUserData.entityId,
                     "win":(result.win ? 1 : 0)
                  };
                  rqvo.alwaycallBackFunc = onEndCardBack;
                  facade.sendNotification("cmdRequestServer",rqvo);
                  return;
               }
               result.card = {};
               result.card.text = [];
               result.card.text.push({
                  "s":"洞主：" + levp.cardUserData.userdata.username,
                  "fontsize":24,
                  "color":16776960
               });
               result.card.text.push({
                  "s":" 守备强度：" + levp.cardUserData.userdata.defensive,
                  "fontsize":24,
                  "color":16750848
               });
            }
            else
            {
               if(levp && levp.isPetPk)
               {
                  GameFrame.current.Stop();
                  route = "scene.petArenaHandler.endArenaBattle";
                  rqvo = new RequestVO(route,null);
                  rqvo.param = {
                     "targetId":BattleLevelParam(BattleModelManager.getIns().levelInfo).Response.rid,
                     "win":(result.win ? 1 : 0)
                  };
                  rqvo.alwaycallBackFunc = onEndPetPkdBack;
                  facade.sendNotification("cmdRequestServer",rqvo);
                  return;
               }
               if(levp && levp.isPetTower)
               {
                  GameFrame.current.Stop();
                  route = "scene.petHandler.endChallengeDugeon";
                  rqvo = new RequestVO(route,null);
                  rqvo.param = {"win":(result.win ? 1 : 0)};
                  rqvo.alwaycallBackFunc = onEndPetTowerdBack;
                  facade.sendNotification("cmdRequestServer",rqvo);
                  return;
               }
               if(!(levp && levp.isUnionBoss))
               {
                  if(!(levp && levp.isWorldBoss))
                  {
                     if(!(levp && levp.isPvP == false && notification.getType() == "onPVPFinish"))
                     {
                        if(!(levp && levp.isPvP2 == false && notification.getType() == "onPVP2Finish"))
                        {
                           if(levp && levp.Config.isHalo() == false && notification.getType() == "onHaloResult")
                           {
                              facade.removeProxy("teamLoginSocketProxy");
                           }
                           else
                           {
                              if(notification.getType() == "onCopyAbnormal")
                              {
                                 facade.sendNotification("nfLoadingAssetscomplete");
                                 message = notification.getBody().message || {};
                                 CreateComponent.createAutoWarnBar(message.error || "有玩家数据异常",3);
                                 CommandModelManager.exitBattle();
                                 CommandModelManager.gtoToLastTown();
                                 facade.sendNotification("CMD_CLOSE_MODULE",null,"pvpMatch");
                                 facade.sendNotification("CMD_CLOSE_MODULE",null,"pvp2Match");
                                 if(facade.hasMediator("LoadingBattleProgressMediator"))
                                 {
                                    lm = facade.retrieveMediator("LoadingBattleProgressMediator") as LoadingBattleProgressMediator;
                                    lm.onClose();
                                 }
                                 return;
                              }
                              if(levp.Config.isChapter())
                              {
                                 GameFrame.current.Stop();
                                 route = "scene.chapterRoleHandler.endChapterDungeon";
                                 rqvo = new RequestVO(route,null);
                                 rqvo.param = {
                                    "win":(result.win ? 1 : 0),
                                    "star":result.star,
                                    "starInfo":result.starInfo
                                 };
                                 rqvo.alwaycallBackFunc = onEndChapterRoleBack;
                                 facade.sendNotification("cmdRequestServer",rqvo);
                                 return;
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         if(levp && levp.Config.isRelic())
         {
            rqvo2 = new RequestVO("scene.activityHandler.endRelicTreasure",{"win":(result.win ? 1 : 0)},null,this.onEndRelic);
            facade.sendNotification("cmdRequestServer",rqvo2);
            CommandModelManager.pause();
            return;
         }
         GameFrame.current.Stop();
         if(levp && levp.isPvP && notification.getType() == "onPVPFinish")
         {
            this.result = MissonCompleteCmd.Old_result;
            if(!this.result)
            {
               return;
            }
            this.onEndPVPBack(notification.getBody());
            return;
         }
         if(levp && levp.isPvP2 && notification.getType() == "onPVP2Finish")
         {
            this.result = MissonCompleteCmd.Old_result;
            if(!this.result)
            {
               return;
            }
            this.onEndPVP2Back(notification.getBody());
            return;
         }
         if(levp && levp.Config.isQc2())
         {
            Old_result = result;
            CommandModelManager.finishBattle(result);
            this.startLoad();
            return;
         }
         if(levp && levp.isPvP && notification.getType() == "onPVPVideoFinish")
         {
            this.result = MissonCompleteCmd.Old_result;
            if(!this.result)
            {
               return;
            }
            this.onEndPVPVideoBack(notification.getBody());
            return;
         }
         if(levp && levp.isPvP2 && notification.getType() == "onPVPVideoFinish")
         {
            this.result = MissonCompleteCmd.Old_result;
            if(!this.result)
            {
               return;
            }
            this.onEndPVP2VideoBack(notification.getBody());
            return;
         }
         if(levp && levp.Config.isTeacher() && notification.getType() == "onFinishTeacherCopy")
         {
            this.result = MissonCompleteCmd.Old_result;
            if(!this.result)
            {
               return;
            }
            route = "scene.copyHandler.getMasterCopyRewardData";
            rqvo = new RequestVO(route,null);
            rqvo.param = {};
            rqvo.alwaycallBackFunc = onEndTeacherBack;
            facade.sendNotification("cmdRequestServer",rqvo);
            return;
         }
         if(levp && notification.getType() == "onHaloResult")
         {
            res = true;
            if(notification.getBody().message && notification.getBody().message.hasOwnProperty("battleResult"))
            {
               res = notification.getBody().message.battleResult == 5;
            }
            this.result = new LevelResultParam(res,0,0,0,0,0,levp.Config.id,0,0,0,0,null);
            this.result.data = {};
            if(notification.getBody().message)
            {
               SimpleTextLog.getIns().log2("onHaloResult",JSON.stringify(notification.getBody().message));
               this.result.data.drops = notification.getBody().message.drops || [];
               this.result.data.score = notification.getBody().message.score || 0;
               if(notification.getBody().message.code != 200)
               {
                  func = function():void
                  {
                     CommandModelManager.exitBattle();
                     CommandModelManager.gtoToLastTown();
                  };
                  CreateComponent.createAutoWarnBar(notification.getBody().message.error || "有玩家数据异常",3);
                  setTimeout(func,1000);
                  return;
               }
            }
            startLoad();
            return;
         }
         if(levp && levp.isPvP)
         {
            Old_result = result;
            CommandModelManager.finishBattle(result);
            return;
         }
         if(levp && levp.isPvP2)
         {
            Old_result = result;
            CommandModelManager.finishBattle(result);
            if(levp.Config.isQc2())
            {
               this.startLoad();
            }
            return;
         }
         if(levp && levp.Config.isTeacher())
         {
            Old_result = result;
            CommandModelManager.finishBattle(result);
            return;
         }
         if(levp && levp.isXingDou)
         {
            return;
         }
         if(!(levp && levp.isUnionWar))
         {
            if(levp && levp.isUnionBoss == false && levp.isWorldBoss == false && levp.isPetLeiTai == false)
            {
               CommandModelManager.finishBattle(result);
            }
         }
         if(levp && levp.Config.isHalo())
         {
            result = null;
         }
         if(!result)
         {
            return;
         }
         if(result.win)
         {
            dunid = result.levelId;
            l = LevelModelManager.getIns().getLevelByID(dunid);
            if(l.closeType == 1)
            {
               route = "scene.copyHandler.getCard";
               rqvo = new RequestVO(route,null,onGetCardBack);
               v = true;
               if(GameFrame.battleModelManager.levelInfo.Config.difficult == 2)
               {
                  v = GameFrame.battleModelManager.levelInfo.hasReward;
                  Unify.saveLogToSever({
                     "uid":GameData.uid,
                     "getCard":1,
                     "v":v
                  });
               }
               if(v)
               {
                  facade.sendNotification("cmdRequestServer",rqvo);
                  setTimeout(serverError,10000);
               }
               else
               {
                  startLoad();
               }
            }
            else
            {
               startLoad();
            }
         }
         else
         {
            startLoad();
         }
      }
      
      private function onEndRelic(param1:*) : void
      {
         SimpleTextLog.getIns().log2("onendrelic",JSON.stringify(param1));
         if(param1.code == 200)
         {
            result.rewardItems = param1.give;
            facade.sendNotification("CMD_GIVE_ITEM",param1);
            RelicTreasureProxy.relicTreasure = param1.relicTreasure;
         }
         else
         {
            result.rewardItems = [];
         }
         CommandModelManager.finishBattle(result);
         startLoad();
      }
      
      private function onEndDungeonWing(param1:Object) : void
      {
         if(param1.code != 200)
         {
            CreateComponent.createAutoWarnBar(param1.error || "异常",3);
         }
      }
      
      private function onEndPKBack(param1:Object) : void
      {
         var _loc2_:UserVOBase = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         param1;
         result.pk = {};
         result.pk.jjb = 0;
         var _loc3_:Vector.<UserVOBase> = BattleModelManager.getIns().levelInfo.users;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_] && _loc3_[_loc4_].isMe == false)
            {
               _loc2_ = _loc3_[_loc4_];
               break;
            }
            _loc4_++;
         }
         if(!_loc2_)
         {
            SimpleTextLog.getIns().log2("只有自己一个人");
            return;
         }
         result.pk.text = [];
         result.pk.text.push({
            "s":"对手：" + _loc2_.name,
            "fontsize":24,
            "color":16776960
         });
         result.pk.text.push({
            "s":"战力：" + _loc2_.fightPower,
            "fontsize":24,
            "color":16750848
         });
         if(param1.hasOwnProperty("give"))
         {
            _loc6_ = 0;
            while(_loc6_ < param1.give.length)
            {
               _loc5_ = param1.give[_loc6_];
               if(_loc5_.type == "coin" && _loc5_.subType == "arenaMoney")
               {
                  result.pk.jjb += _loc5_.count;
                  result.pk.text.push({
                     "s":"竞技币x" + _loc5_.count,
                     "fontsize":20,
                     "color":16777164
                  });
               }
               _loc6_++;
            }
         }
         if(param1.hasOwnProperty("battleScore"))
         {
            result.pk.text.push({
               "s":"功勋x" + param1.battleScore,
               "fontsize":20,
               "color":16777164
            });
         }
         UserModelManager.getIns().getCurretPlayerInfo().addArenaCoin(result.pk.jjb);
         startLoad();
      }
      
      private function onEndTongTianBack(param1:Object) : void
      {
         var _loc2_:UserVOBase = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         param1;
         result.pk = {};
         result.pk.jjb = 0;
         var _loc3_:Vector.<UserVOBase> = BattleModelManager.getIns().levelInfo.users;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_] && _loc3_[_loc4_].isMe == false)
            {
               _loc2_ = _loc3_[_loc4_];
               break;
            }
            _loc4_++;
         }
         if(!_loc2_)
         {
            SimpleTextLog.getIns().log2("只有自己一个人");
            return;
         }
         result.pk.text = [];
         result.pk.text.push({
            "s":"护送者：" + _loc2_.name,
            "fontsize":24,
            "color":16776960
         });
         result.pk.items = [];
         if(param1.hasOwnProperty("give"))
         {
            _loc6_ = 0;
            while(_loc6_ < param1.give.length)
            {
               _loc5_ = param1.give[_loc6_];
               if(_loc5_.type == "coin" && _loc5_.subType == "jingshu")
               {
                  result.pk.jjb += _loc5_.count;
                  result.pk.text.push({
                     "s":"经书x" + _loc5_.count,
                     "fontsize":20,
                     "color":16777164
                  });
               }
               else if(_loc5_.type == "item")
               {
                  result.pk.items.push(param1.give[_loc6_]);
               }
               _loc6_++;
            }
         }
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         startLoad();
      }
      
      private function onEndTeacherBack(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc3_:String = null;
         var _loc2_:RequestVO = null;
         param1;
         var _loc4_:String = JSON.stringify(param1);
         SimpleTextLog.getIns().log2("onEndTeacherBack",_loc4_);
         SimpleTextLog.getIns().log2("result",JSON.stringify(result));
         result.pk = {};
         result.pk.jjb = 0;
         result.pk.text = [];
         result.pk.items = [];
         result.pk.itemY = 50;
         if(param1.code == 200 && !param1.error)
         {
            if(result.win == false)
            {
               SimpleTextLog.getIns().log2("有奖励，但是失败了");
               result.win = true;
            }
            if(param1.liking > 0)
            {
               result.pk.items.push({
                  "subType":101044002,
                  "count":param1.liking
               });
            }
            if(param1.hasOwnProperty("give"))
            {
               _loc6_ = 0;
               while(_loc6_ < param1.give.length)
               {
                  _loc5_ = param1.give[_loc6_];
                  if(_loc5_.type == "coin" && _loc5_.subType == "teacherMoney")
                  {
                     result.pk.items.push({
                        "subType":101044001,
                        "count":_loc5_.count
                     });
                  }
                  else if(_loc5_.type == "coin" && _loc5_.subType == "studentMoney")
                  {
                     result.pk.items.push({
                        "subType":101044003,
                        "count":_loc5_.count
                     });
                  }
                  else if(_loc5_.type == "item")
                  {
                     result.pk.items.push(param1.give[_loc6_]);
                  }
                  _loc6_++;
               }
            }
            _loc3_ = "scene.copyHandler.getMasterCopyReward";
            _loc2_ = new RequestVO(_loc3_,null);
            _loc2_.param = {};
            _loc2_.alwaycallBackFunc = onGetTeacherBack;
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
         else if(param1.code == 200 && param1.error)
         {
            result.pk.text.push({
               "s":param1.error,
               "fontsize":24,
               "color":16776960
            });
         }
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         EveryWeekSetting.getIns().initData(param1);
         startLoad();
      }
      
      private function onGetTeacherBack(param1:Object) : void
      {
         EveryWeekSetting.getIns().initData(param1);
      }
      
      private function onEndCardBack(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         _loc4_ = 0;
         _loc3_ = null;
         param1;
         result.card = {};
         var _loc2_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         result.card.text = [];
         result.card.text.push({
            "s":"洞主：" + _loc2_.cardUserData.userdata.username,
            "fontsize":24,
            "color":16776960
         });
         result.card.text.push({
            "s":" 守备强度：" + _loc2_.cardUserData.userdata.defensive,
            "fontsize":24,
            "color":16750848
         });
         if(param1.hasOwnProperty("give"))
         {
            _loc4_ = 0;
            while(_loc4_ < param1.give.length)
            {
               _loc3_ = param1.give[_loc4_];
               if(_loc3_.type == "coin" && _loc3_.subType == "fairyMoney")
               {
                  result.card.jjb = _loc3_.count;
                  result.card.text.push({
                     "s":ModelManager.getIns().getObjectTypeVO(_loc3_.type,_loc3_.subType).describe + "x" + _loc3_.count,
                     "fontsize":20,
                     "color":16777164
                  });
               }
               _loc4_++;
            }
            _loc4_ = 0;
            while(_loc4_ < param1.give.length)
            {
               _loc3_ = param1.give[_loc4_];
               if(_loc3_.type == "item")
               {
                  result.card.text.push({
                     "s":ItemVoManager.getIns().getPropName(_loc3_.subType) + "x" + _loc3_.count + " ",
                     "fontsize":20,
                     "color":16777164
                  });
               }
               _loc4_++;
            }
         }
         else
         {
            result.card.jjb = 0;
         }
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
         startLoad();
      }
      
      private function onEndPetPkdBack(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         param1;
         result.pk = {};
         result.pk.jjb = 0;
         var _loc2_:Object = BattleLevelParam(GameFrame.battleModelManager.levelInfo).Response;
         result.pk.text = [];
         result.pk.text.push({
            "s":"对手：" + _loc2_.name,
            "fontsize":24,
            "color":16776960
         });
         result.pk.text.push({
            "s":"战力：" + (_loc2_.totalScore - _loc2_.battleScore),
            "fontsize":24,
            "color":16750848
         });
         if(param1.hasOwnProperty("give"))
         {
            _loc4_ = 0;
            while(_loc4_ < param1.give.length)
            {
               _loc3_ = param1.give[_loc4_];
               if(_loc3_.type == "coin" && _loc3_.subType == "petArenaMoney")
               {
                  result.pk.jjb += _loc3_.count;
                  result.pk.text.push({
                     "s":ModelManager.getIns().getObjectTypeVO(_loc3_.type,_loc3_.subType).describe + "x" + _loc3_.count,
                     "fontsize":20,
                     "color":16777164
                  });
               }
               _loc4_++;
            }
         }
         if(param1.hasOwnProperty("battleScore"))
         {
            result.pk.text.push({
               "s":"功勋x" + param1.battleScore,
               "fontsize":20,
               "color":16777164
            });
         }
         UserModelManager.getIns().getCurretPlayerInfo().addPetArenaCoin(result.pk.jjb);
         startLoad();
      }
      
      private function onEndPetTowerdBack(param1:Object) : void
      {
         if(!LocalPetTrialUI.finishResponse(this.result,param1))
         {
            return;
         }
         param1;
         result.data = param1;
         facade.sendNotification("CMD_BATTLE_OVER",param1,"petTower");
         startLoad();
      }
      
      private function onEndPVPBack(param1:Object) : void
      {
         var _loc2_:UserVOBase = null;
         var _loc4_:int = 0;
         param1;
         result.data = param1;
         result.pvp = {};
         result.pvp.jjb = 0;
         var _loc3_:Vector.<UserVOBase> = BattleModelManager.getIns().levelInfo.users;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_] && _loc3_[_loc4_].isMe == false)
            {
               _loc2_ = _loc3_[_loc4_];
               break;
            }
            _loc4_++;
         }
         if(!_loc2_)
         {
            SimpleTextLog.getIns().log2("只有自己一个人");
            return;
         }
         if(param1.hasOwnProperty("isVideo") == false)
         {
            result.pvp.text = [];
            result.pvp.text.push({
               "s":"对手昵称：" + _loc2_.name,
               "fontsize":24,
               "color":16776960
            });
            result.pvp.text.push({
               "s":"对手UID：" + _loc2_.userId + "   ",
               "fontsize":16,
               "color":12414776
            });
            result.pvp.text.push({
               "s":"对手段位：" + PvpMatchManager.getIns().hisPvpVo.pvpGarde.name + "",
               "fontsize":24,
               "color":16750848
            });
            result.pvp.text.push({
               "s":"段位积分：" + param1.message.addScore,
               "fontsize":20,
               "color":16777164
            });
         }
         result.pvp.other = {
            "name":_loc2_.name,
            "uid":_loc2_.userId
         };
         startLoad();
      }
      
      private function onEndPVP2Back(param1:Object) : void
      {
         var _loc4_:UserVOBase = null;
         var _loc7_:int = 0;
         _loc7_ = 0;
         var _loc9_:int = 0;
         var _loc2_:String = null;
         var _loc11_:PvpSeasonVo = null;
         var _loc5_:int = 0;
         var _loc12_:* = undefined;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc15_:int = 0;
         var _loc13_:Object = null;
         param1;
         result.data = param1;
         SimpleTextLog.getIns().log2("onEndPVP2Back=============",JSON.stringify(param1));
         result.pvp2 = {};
         result.pvp2.jjb = 0;
         var _loc6_:Vector.<UserVOBase> = BattleModelManager.getIns().levelInfo.users;
         var _loc3_:Vector.<UserVOBase> = new Vector.<UserVOBase>();
         _loc3_.push(null);
         _loc3_.push(null);
         _loc3_.push(null);
         _loc3_.push(null);
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            if(_loc6_[_loc7_] && _loc6_[_loc7_].isMe)
            {
               _loc4_ = _loc6_[_loc7_];
               break;
            }
            _loc7_++;
         }
         if(!_loc4_)
         {
            SimpleTextLog.getIns().log2("没有自己");
            return;
         }
         var _loc14_:int = 2;
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            if(_loc6_[_loc7_] && _loc6_[_loc7_].isMe == false)
            {
               if(_loc6_[_loc7_].campId == _loc4_.campId)
               {
                  _loc3_[1] = _loc6_[_loc7_];
               }
               else
               {
                  _loc3_[_loc14_] = _loc6_[_loc7_];
                  _loc14_++;
               }
            }
            _loc7_++;
         }
         _loc3_[0] = _loc4_;
         result.pvp2.data = [null,null,null,null];
         _loc9_ = 0;
         while(_loc9_ < _loc3_.length)
         {
            if(_loc3_[_loc9_])
            {
               _loc2_ = "战力：";
               if(isNaN(_loc3_[_loc9_].fightPowerCorrection) == false)
               {
                  _loc2_ += _loc3_[_loc9_].fightPowerCorrection;
                  _loc2_ += "(修正)";
               }
               else
               {
                  _loc2_ += _loc3_[_loc9_].fightPowerOld;
               }
               _loc2_ += "\n";
               _loc11_ = new PvpSeasonVo();
               _loc5_ = 0;
               _loc12_ = "";
               _loc8_ = 2;
               if(_loc3_[_loc9_].isMe)
               {
                  _loc11_.buildFromObject(param1.message.pvp2Season);
                  _loc11_.fightPower = _loc3_[_loc9_].fightPower;
                  _loc5_ = int(param1.message.addScore);
                  _loc11_.score -= _loc5_;
                  if(_loc5_ != 0)
                  {
                     _loc5_ = Math.abs(_loc5_);
                     if(result.win)
                     {
                        if(_loc5_ > 0)
                        {
                           _loc12_ = "+" + _loc5_;
                        }
                        _loc8_ = 2;
                     }
                     else
                     {
                        if(_loc5_ > 0)
                        {
                           _loc12_ = "-" + _loc5_;
                        }
                        _loc8_ = 1;
                     }
                  }
               }
               else
               {
                  _loc10_ = int(BattleLevelParam(GameFrame.battleModelManager.levelInfo).Response.message.playerInfos.length);
                  _loc15_ = 0;
                  while(_loc15_ < _loc10_)
                  {
                     _loc13_ = BattleLevelParam(GameFrame.battleModelManager.levelInfo).Response.message.playerInfos[_loc15_];
                     if(_loc13_ && _loc13_.playerId == _loc3_[_loc9_].userId)
                     {
                        _loc11_.buildFromObject(_loc13_.pvp2Season);
                        _loc11_.fightPower = _loc3_[_loc9_].fightPower;
                        if(_loc9_ == 1)
                        {
                           if(result.win)
                           {
                              _loc5_ = _loc11_.pvpGarde.sucIntegral;
                              _loc5_ = Math.abs(_loc5_);
                              if(_loc5_ > 0)
                              {
                                 _loc12_ = "+" + _loc5_;
                              }
                              var _loc16_:PvpSeasonVo = _loc11_;
                              var _loc17_:Number = _loc16_.win + 1;
                              _loc16_.win = _loc17_;
                              _loc16_ = _loc11_;
                              _loc17_ = _loc16_.winMax + 1;
                              _loc16_.winMax = _loc17_;
                           }
                           else
                           {
                              _loc5_ = _loc11_.pvpGarde.failIntegral;
                              _loc5_ = Math.abs(_loc5_);
                              if(_loc5_ > 0)
                              {
                                 _loc12_ = "-" + _loc5_;
                              }
                              _loc8_ = 1;
                              _loc16_ = _loc11_;
                              _loc17_ = _loc16_.fail + 1;
                              _loc16_.fail = _loc17_;
                           }
                        }
                        else if(result.win)
                        {
                           _loc5_ = _loc11_.pvpGarde.failIntegral;
                           _loc5_ = Math.abs(_loc5_);
                           if(_loc5_ > 0)
                           {
                              _loc12_ = "-" + _loc5_;
                           }
                           _loc8_ = 1;
                           _loc16_ = _loc11_;
                           _loc17_ = _loc16_.fail + 1;
                           _loc16_.fail = _loc17_;
                        }
                        else
                        {
                           _loc5_ = _loc11_.pvpGarde.sucIntegral;
                           _loc5_ = Math.abs(_loc5_);
                           if(_loc5_ > 0)
                           {
                              _loc12_ = "+" + _loc5_;
                           }
                           _loc16_ = _loc11_;
                           _loc17_ = _loc16_.win + 1;
                           _loc16_.win = _loc17_;
                           _loc16_ = _loc11_;
                           _loc17_ = _loc16_.winMax + 1;
                           _loc16_.winMax = _loc17_;
                        }
                        break;
                     }
                     _loc15_++;
                  }
               }
               _loc2_ += "胜率：" + _loc11_.winProgress + "%\n";
               _loc2_ += "最高连胜：" + _loc11_.winMax + "\n";
               _loc2_ += "积分：" + _loc11_.score + "\n";
               if(_loc9_ > 1)
               {
                  result.pvp2.other = {
                     "name":_loc3_[_loc9_].name,
                     "uid":_loc3_[_loc9_].userId
                  };
               }
               _loc8_ = 3;
               result.pvp2.data[_loc9_] = {
                  "name":_loc3_[_loc9_].name,
                  "des":_loc2_,
                  "pvpsvo":_loc11_,
                  "uvo":_loc3_[_loc9_],
                  "score":_loc12_,
                  "updown":_loc8_
               };
            }
            _loc9_++;
         }
         startLoad();
      }
      
      private function onEndPVP2VideoBack(param1:Object) : void
      {
         var _loc4_:UserVOBase = null;
         var _loc7_:int = 0;
         _loc7_ = 0;
         var _loc9_:int = 0;
         var _loc2_:String = null;
         var _loc11_:PvpSeasonVo = null;
         var _loc5_:int = 0;
         var _loc12_:* = undefined;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc15_:int = 0;
         var _loc13_:Object = null;
         param1;
         result.data = param1;
         SimpleTextLog.getIns().log2("onEndPVP2VideoBack=============",param1);
         result.pvp2Video = true;
         result.pvp2 = {};
         result.pvp2.jjb = 0;
         var _loc6_:Vector.<UserVOBase> = BattleModelManager.getIns().levelInfo.users;
         var _loc3_:Vector.<UserVOBase> = new Vector.<UserVOBase>();
         _loc3_.push(null);
         _loc3_.push(null);
         _loc3_.push(null);
         _loc3_.push(null);
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            if(_loc6_[_loc7_].isMe)
            {
               _loc4_ = _loc6_[_loc7_];
               break;
            }
            _loc7_++;
         }
         if(!_loc4_)
         {
            SimpleTextLog.getIns().log2("没有自己");
            return;
         }
         var _loc14_:int = 2;
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            if(_loc6_[_loc7_].isMe == false)
            {
               if(_loc6_[_loc7_].campId == _loc4_.campId)
               {
                  _loc3_[1] = _loc6_[_loc7_];
               }
               else
               {
                  _loc3_[_loc14_] = _loc6_[_loc7_];
                  _loc14_++;
               }
            }
            _loc7_++;
         }
         _loc3_[0] = _loc4_;
         result.pvp2.data = [null,null,null,null];
         _loc9_ = 0;
         while(_loc9_ < _loc3_.length)
         {
            if(_loc3_[_loc9_])
            {
               _loc2_ = "战力：";
               if(isNaN(_loc3_[_loc9_].fightPowerCorrection) == false)
               {
                  _loc2_ += _loc3_[_loc9_].fightPowerCorrection;
                  _loc2_ += "(修正)";
               }
               else
               {
                  _loc2_ += _loc3_[_loc9_].fightPowerOld;
               }
               _loc2_ += "\n";
               _loc11_ = new PvpSeasonVo();
               _loc5_ = 0;
               _loc12_ = "";
               _loc8_ = 2;
               _loc10_ = int(BattleLevelParam(GameFrame.battleModelManager.levelInfo).Response.message.playerInfos.length);
               _loc15_ = 0;
               while(_loc15_ < _loc10_)
               {
                  _loc13_ = BattleLevelParam(GameFrame.battleModelManager.levelInfo).Response.message.playerInfos[_loc15_];
                  if(_loc13_ && _loc13_.playerId == _loc3_[_loc9_].userId)
                  {
                     _loc11_.buildFromObject(_loc13_.pvp2Season);
                     _loc11_.fightPower = _loc3_[_loc9_].fightPower;
                     if(_loc9_ == 1)
                     {
                        if(result.win)
                        {
                           _loc5_ = _loc11_.pvpGarde.sucIntegral;
                           _loc5_ = Math.abs(_loc5_);
                           if(_loc5_ > 0)
                           {
                              _loc12_ = "+" + _loc5_;
                           }
                           var _loc16_:PvpSeasonVo = _loc11_;
                           var _loc17_:Number = _loc16_.win + 1;
                           _loc16_.win = _loc17_;
                           _loc16_ = _loc11_;
                           _loc17_ = _loc16_.winMax + 1;
                           _loc16_.winMax = _loc17_;
                        }
                        else
                        {
                           _loc5_ = _loc11_.pvpGarde.failIntegral;
                           _loc5_ = Math.abs(_loc5_);
                           if(_loc5_ > 0)
                           {
                              _loc12_ = "-" + _loc5_;
                           }
                           _loc8_ = 1;
                           _loc16_ = _loc11_;
                           _loc17_ = _loc16_.fail + 1;
                           _loc16_.fail = _loc17_;
                        }
                     }
                     else if(result.win)
                     {
                        _loc5_ = _loc11_.pvpGarde.failIntegral;
                        _loc5_ = Math.abs(_loc5_);
                        if(_loc5_ > 0)
                        {
                           _loc12_ = "-" + _loc5_;
                        }
                        _loc8_ = 1;
                        _loc16_ = _loc11_;
                        _loc17_ = _loc16_.fail + 1;
                        _loc16_.fail = _loc17_;
                     }
                     else
                     {
                        _loc5_ = _loc11_.pvpGarde.sucIntegral;
                        _loc5_ = Math.abs(_loc5_);
                        if(_loc5_ > 0)
                        {
                           _loc12_ = "+" + _loc5_;
                        }
                        _loc16_ = _loc11_;
                        _loc17_ = _loc16_.win + 1;
                        _loc16_.win = _loc17_;
                        _loc16_ = _loc11_;
                        _loc17_ = _loc16_.winMax + 1;
                        _loc16_.winMax = _loc17_;
                     }
                     break;
                  }
                  _loc15_++;
               }
               _loc2_ += "胜率：" + _loc11_.winProgress + "%\n";
               _loc2_ += "最高连胜：" + _loc11_.winMax + "\n";
               _loc2_ += "积分：" + _loc11_.score + "\n";
               if(_loc9_ > 1)
               {
                  result.pvp2.other = {
                     "name":_loc3_[_loc9_].name,
                     "uid":_loc3_[_loc9_].userId
                  };
               }
               _loc8_ = 3;
               result.pvp2.data[_loc9_] = {
                  "name":_loc3_[_loc9_].name,
                  "des":_loc2_,
                  "pvpsvo":_loc11_,
                  "uvo":_loc3_[_loc9_],
                  "score":_loc12_,
                  "updown":_loc8_
               };
            }
            _loc9_++;
         }
         startLoad();
      }
      
      private function onEndPVPVideoBack(param1:Object) : void
      {
         var _loc2_:UserVOBase = null;
         var _loc4_:int = 0;
         param1;
         result.data = param1;
         result.pvpVideo = {};
         result.pvpVideo.jjb = 0;
         var _loc3_:Vector.<UserVOBase> = BattleModelManager.getIns().levelInfo.users;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_].isMe == false)
            {
               _loc2_ = _loc3_[_loc4_];
               break;
            }
            _loc4_++;
         }
         result.pvpVideo.other = {
            "name":_loc2_.name,
            "uid":_loc2_.userId
         };
         startLoad();
      }
      
      private function serverError() : void
      {
         if(!_hasRec)
         {
            CreateComponent.createAutoWarnBar("服务器无响应！");
            startLoad();
         }
      }
      
      private function onGetCardBack(param1:Object) : void
      {
         if(GameFrame.battleModelManager.levelInfo.Config.difficult == 2)
         {
            Unify.saveLogToSever({
               "uid":GameData.uid,
               "onGetCardBack":1,
               "res":param1
            });
         }
         if(param1.code == 200)
         {
            result.rewardItems = param1.items;
            startLoad();
         }
      }
      
      private function onEndChapterRoleBack(param1:Object) : void
      {
         param1;
         if(param1.code == 200)
         {
            result.rewardItems = param1.give;
            facade.sendNotification("CMD_GIVE_ITEM",param1);
            ChapterRoleManager.getIns().initData(param1);
         }
         startLoad();
      }
      
      private function delayCall() : void
      {
         if(!_hasRec)
         {
            facade.sendNotification("requestSync",{
               "res":true,
               "callBack":startLoad
            });
         }
         else
         {
            clearInterval(_inter);
         }
      }
      
      public function startLoad() : void
      {
         mcprobe("STARTLOAD");
         var _loc1_:LevelRecordVO = LevelModelManager.getIns().getRecordById(GameFrame.battleModelManager.levelInfo.Config.id);
         if(result.win)
         {
            if(_loc1_)
            {
               _loc1_.Pass();
               _loc1_.update(result.star,result.starInfo);
               SimpleTextLog.getIns().log2("rv.passNum=" + _loc1_.passNum,_loc1_.levelConfig.name,_loc1_.levelConfig.id);
            }
            if(GameFrame.battleModelManager.levelInfo.Config.finishBId > 0)
            {
               _loc1_ = LevelModelManager.getIns().getRecordById(GameFrame.battleModelManager.levelInfo.Config.finishBId);
               _loc1_.Pass();
               _loc1_.update(result.star,result.starInfo);
               Debug.Log("rv.passNum=" + _loc1_.passNum);
            }
         }
         _hasRec = true;
         facade.sendNotification("CMD_GAMEOVER",result);
      }
   }
}

