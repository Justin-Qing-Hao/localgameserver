package models.managers
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.MovieClipAni;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.wdcgame.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import controllers.WBattleLoading;
   import dragonBones.Armature;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.constants.ResistType;
   import models.vo.BattleLevelParam;
   import models.vo.GateWayParam;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetBattleFuLuVo;
   import models.vo.pet.PetElfVo;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.facade.Facade;
   import prefabs.scripts.ManEntity;
   import utils.WaitLayer;
   import viewers.component.IconBase;
   import viewers.container.layers.UIBattleLayer;
   import viewers.container.uis.petbrawl.PetBrawlUI;
   import viewers.container.uis.petbrawl.PetFuLuItem;
   
   public class PetBrawlManager extends Singleton
   {
      
      private var _createResponse:Object;
      
      private var ismuli:Object;
      
      private var istoNext:Boolean;
      
      private var _loaded:Boolean;
      
      private var bp:BattleLevelParam;
      
      private var roomId:Object;
      
      private var _isSingle:Boolean;
      
      private var ui:PetBrawlUI;
      
      private var wloading:WBattleLoading;
      
      private var fightui:PetBrawlUI;
      
      private var _settleUI:PetBrawlUI;
      
      private var _currId:int;
      
      private var _json:Object;
      
      private var _isPause:Boolean;
      
      private var _finished:Boolean;
      
      private var _isOtherEixt:Boolean;
      
      private var isChangePlayerStatus:Boolean;
      
      private var _isChangePlayerStatus:Boolean;
      
      private var _end:Boolean;
      
      private var _sendLoadingEndInter:uint;
      
      public function PetBrawlManager()
      {
         super();
      }
      
      public static function getIns() : PetBrawlManager
      {
         return Singleton.getIns(PetBrawlManager);
      }
      
      public function getSsendLoadingEndInter() : uint
      {
         return this._sendLoadingEndInter;
      }
      
      private function get facade() : Facade
      {
         return ApplicationFacade.getInstance();
      }
      
      public function test() : void
      {
         var _loc1_:Object = {
            "message":{
               "pets":[{
                  "playerId":"100",
                  "btlPets":[{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"炽魂圣雀",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":170861301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"圣天狻猊",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":171461301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"天瑞圣虎",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":170661301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"九幽獬豸",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":171361301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"苍穹蒲牢",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":171561301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"千叶灵花",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":170561301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"玄天火马",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":170161301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"雪魄冰马",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":170761301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"极地雪人",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":170361301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"绝世貔貅",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":171061301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  }],
                  "charId":"2093",
                  "btlCards":[0,4,3],
                  "btlTally":[],
                  "rid":"100_r3",
                  "name":"100"
               },{
                  "playerId":"2002",
                  "btlPets":[{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"皎月兔皇",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":170261301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"绝世貔貅",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":171061301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"极地雪���",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":170361301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"圣天狻猊",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":171461301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"穹雷狴犴",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":171661301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"九幽獬豸",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":171361301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"圣境玄武",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":171261301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"千叶灵花",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":170561301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"九渊神龙",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":170961301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  },{
                     "mpMax":0,
                     "phyDef":1414,
                     "windResist":30,
                     "name":"天瑞圣虎",
                     "hit":12555,
                     "rayResist":30,
                     "skillLv":"11;11;11",
                     "waterResist":30,
                     "lucky":8010,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "aoyiSkillLv":11,
                     "power":672356,
                     "id":170661301,
                     "lightResist":30,
                     "darkResist":30,
                     "petElfSkill":1,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "critical":13279,
                     "soilResist":30,
                     "reHP":330,
                     "atk":10138
                  }],
                  "charId":2092,
                  "btlCards":[8,2,4],
                  "btlTally":[],
                  "rid":"2002_r3",
                  "name":"2002"
               }],
               "dungeonId":2000101,
               "roomId":"0$000001"
            },
            "target":{
               "heartbeat":60,
               "message":{}
            },
            "currentTarget":{
               "heartbeat":60,
               "message":{}
            },
            "eventPhase":2,
            "type":"onPrepareCreateOnlineCopy",
            "bubbles":false,
            "cancelable":false
         };
         _isSingle = true;
         this.onPrepare(_loc1_);
      }
      
      private function testSettle() : void
      {
         var _loc1_:Object = {
            "message":{
               "failProtect":0,
               "winType":0,
               "addPetBtlM":50,
               "newLevel":1,
               "reportId":"petPvp1uic9b2k",
               "petPvpSeason":{
                  "score":0,
                  "log":["1743667048487 0 2002 0 2002_r3 petPvp1uic9b2k"],
                  "escape":1,
                  "escapeMax":1,
                  "failMax":1,
                  "totalEscape":1,
                  "winMax":1,
                  "level":1,
                  "fail":1
               },
               "oldLevel":1,
               "addScore":"0"
            },
            "target":{
               "heartbeat":60,
               "message":{}
            },
            "currentTarget":{
               "heartbeat":60,
               "message":{}
            },
            "eventPhase":2,
            "type":"onPetPVPFinish",
            "bubbles":false,
            "cancelable":false
         };
         _loc1_ = {
            "message":{
               "failProtect":11,
               "winType":2,
               "addPetBtlM":111,
               "newLevel":1,
               "reportId":"petPvp344c4a7",
               "oldLevel":1,
               "petPvpSeason":{
                  "score":100,
                  "log":["1743412791625 0 2002 0 2002_r4 petPvp1ui4h8b0","1743413520903 2 2002 0 2002_r4 petPvp344hv3d","1743413727982 0 2002 0 2002_r3 petPvp344i5in","1743414353198 0 2002 0 2002_r3 petPvp344ip2v","1743414556304 2 2002 0 2002_r3 petPvp344iu4s","1743497723875 2 2002 0 2002_r3 petPvp1ui744tc","1743498859666 2 2002 0 2002_r3 petPvp34758im","1743500276435 2 2002 0 2002_r3 petPvp1ui76kpp","1743500407030 2 2002 0 2002_r3 petPvp1ui76ovf","1743500542053 2 2002 0 2002_r3 petPvp3476t6a","1743501351005 2 2002 0 2002_r3 petPvp1ui77mdl","1743501576788 2 2002 0 2002_r3 petPvp1ui77til","1743556303717 2 2002 0 2002_r3 petPvp1ui8tc4t","1743556498349 2 2002 0 2002_r3 petPvp348ti7q","1743558603827 2 2002 0 2002_r3 petPvp1ui8vjie","1743666244643 0 2002 0 2002_r3 petPvp34c8on0","1743995093211 2 2002 0 2002_r3 petPvp343r7tb","1743995504877 2 2002 0 2002_r3 petPvp1ui3rimm","1743995882743 2 2002 0 2002_r3 petPvp1ui3rrc7","1744012614863 1 2002 1 2002_r3 petPvp344c4a7"],
                  "winMax":1,
                  "escapeMax":0,
                  "fail":6,
                  "totalEscape":6,
                  "oldEscape":3,
                  "escape":0,
                  "escapeTime":1743667070932,
                  "win":1,
                  "level":1,
                  "failMax":0
               },
               "addScore":100
            },
            "target":{
               "heartbeat":60,
               "message":{}
            },
            "currentTarget":{
               "heartbeat":60,
               "message":{}
            },
            "eventPhase":2,
            "type":"onPetPVPFinish",
            "bubbles":false,
            "cancelable":false
         };
         createSettle(_loc1_.message,bp.userObjects);
      }
      
      public function onMatch(param1:Object) : void
      {
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("petBrawl.onMatch",JSON.stringify(param1));
         }
         _isOtherEixt = false;
         _isChangePlayerStatus = false;
         if(param1.message.code == 200)
         {
            _isSingle = false;
         }
      }
      
      public function onPetPvpBtlExit() : void
      {
         _isOtherEixt = true;
         if(_isChangePlayerStatus)
         {
            WaitLayer.Remove();
            if(this.wloading)
            {
               this.wloading.destroy();
               this.wloading = null;
            }
            ApplicationFacade.getInstance().sendNotification("LOAD_PETPVP_GAME",null);
            this.exit();
         }
      }
      
      public function onPrepare(param1:Object) : void
      {
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Object = null;
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("petBrawl.onPrepare",JSON.stringify(param1));
         }
         var _loc2_:Number = Number(param1.message.dungeonId);
         var _loc5_:String = param1.message.roomId;
         var _loc6_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc2_);
         if(_loc6_.isPetBrawl() == false)
         {
            return;
         }
         this.roomId = _loc5_;
         if(param1.type == "onPrepareCreateOnlineCopy")
         {
            this.bp = new BattleLevelParam(_loc6_,1,false,false,null);
            this.bp.isPetBrawl = true;
            this.setLevelParamOtherData(this.bp);
            _loc4_ = param1.message.pets;
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               _loc7_ = 0;
               while(_loc7_ < 3)
               {
                  _loc3_ = _loc4_[_loc8_].btlPets[_loc7_];
                  if(!_loc3_)
                  {
                  }
                  _loc7_++;
               }
               bp.addManObject({
                  "charId":_loc4_[_loc8_].charId,
                  "name":_loc4_[_loc8_].name,
                  "playerId":_loc4_[_loc8_].playerId
               });
               _loc8_++;
            }
            startLoad();
            ApplicationFacade.getInstance().sendNotification("LOAD_PETPVP_GAME",param1);
         }
      }
      
      public function onPetPVPFinish(param1:Object) : void
      {
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("petBrawl.onPetPVPFinish",JSON.stringify(param1));
         }
         clearInterval(_sendLoadingEndInter);
         _sendLoadingEndInter = 0;
         SimpleTextLog.getIns().log2("clearInterval_sendLoadingEndInter");
         if(_isPause)
         {
            _isPause = false;
            WaitLayer.Remove();
         }
         WaitLayer.Clear();
         if(!bp)
         {
            return;
         }
         createSettle(param1.message,bp.userObjects);
         ApplicationFacade.getInstance().sendNotification("CMD_CONSUME_ITEM",param1.message);
         EveryDaySetting.getIns().initData(param1.message);
         ApplicationFacade.getInstance().sendNotification("CMD_GIVE_ITEM",param1.message);
         if(param1 && param1.message && param1.message.hasOwnProperty("error"))
         {
            CreateComponent.createAutoWarnBar(param1.message.error);
         }
         _finished = true;
      }
      
      public function startFight(param1:Vector.<GameObject>) : void
      {
         var _loc21_:int = 0;
         var _loc19_:int = 0;
         var _loc5_:ManEntity = null;
         var _loc4_:ManEntity = null;
         var _loc18_:ManEntity = null;
         var _loc24_:PetFuLuItem = null;
         var _loc12_:Array = null;
         var _loc6_:Number = NaN;
         _loc24_ = null;
         var _loc16_:Array = null;
         var _loc26_:int = 0;
         var _loc15_:Array = null;
         var _loc25_:int = 0;
         var _loc22_:MovieClipAni = null;
         var _loc9_:Array = null;
         var _loc20_:int = 0;
         var _loc14_:Armature = null;
         var _loc27_:int = 0;
         var _loc28_:int = 0;
         _end = false;
         SimpleTextLog.getIns().log2("startFight--------------------------------------------");
         var _loc3_:Object = this.bp.petFuluObjects || {};
         var _loc10_:Array = [];
         var _loc2_:Array = [];
         var _loc13_:Object = {};
         var _loc7_:Array = [];
         var _loc23_:Array = [{"items":[]},{"items":[]}];
         _loc21_ = 0;
         while(_loc21_ < param1.length)
         {
            _loc18_ = param1[_loc21_].getComponent(ManEntity) as ManEntity;
            if(_loc18_)
            {
               if(_loc21_ == 0)
               {
                  _loc5_ = _loc18_;
               }
               else
               {
                  _loc4_ = _loc18_;
               }
               _loc12_ = _loc3_[_loc18_.userVo.userId];
               _loc19_ = 0;
               while(_loc19_ < _loc12_.length)
               {
                  _loc6_ = Number(_loc12_[_loc19_]);
                  _loc24_ = new PetFuLuItem(ItemVoManager.getIns().getConfigVoById(_loc6_,"PetBattleFuLu") as PetBattleFuLuVo,_loc18_.userVo.userId);
                  _loc23_[_loc21_].items.push(_loc24_);
                  _loc19_++;
               }
            }
            _loc21_++;
         }
         _loc23_[0].other = _loc23_[1].items;
         _loc23_[1].other = _loc23_[0].items;
         var _loc8_:Boolean = false;
         _loc21_ = 0;
         while(_loc21_ < _loc23_.length)
         {
            _loc16_ = _loc23_[_loc21_].items;
            _loc26_ = 0;
            while(_loc26_ < _loc16_.length)
            {
               if(_loc16_[_loc26_].getOtherCanNotUseFuLu())
               {
                  _loc15_ = _loc23_[_loc21_].other;
                  _loc25_ = 0;
                  while(_loc25_ < _loc15_.length)
                  {
                     _loc24_ = _loc15_[_loc25_];
                     if(_loc24_.isFuLu())
                     {
                        _loc24_.canNotUseFuLu = true;
                     }
                     _loc25_++;
                  }
               }
               _loc26_++;
            }
            _loc21_++;
         }
         var _loc11_:Array = _loc23_[0].items.concat(_loc23_[1].items);
         _loc21_ = 0;
         while(_loc21_ < param1.length)
         {
            _loc18_ = param1[_loc21_].getComponent(ManEntity) as ManEntity;
            _loc19_ = 0;
            while(_loc19_ < _loc11_.length)
            {
               _loc24_ = _loc11_[_loc19_];
               if(!_loc24_.canNotUseFuLu)
               {
                  if(_loc18_)
                  {
                     if(_loc24_.playerId == _loc18_.userVo.userId && !_loc13_[_loc18_.userVo.userId] && _loc24_.isFuLu())
                     {
                        _loc22_ = ModelManager.getTransMonsterEffectAll(Vector2D.weak(_loc18_.GetPosition().x,_loc18_.GetPosition().y));
                        _loc22_.display.mc.removeChildren();
                        _loc22_.display.mc.addChild(new IconBase(_loc24_.icon));
                        this.fightui.addChild(_loc22_.display);
                        _loc13_[_loc18_.userVo.userId] = 1;
                     }
                     _loc9_ = _loc24_.getBuffOnStart(_loc18_.userVo.charId,_loc18_.userVo.userId == _loc24_.playerId);
                     if(_loc9_.length > 0)
                     {
                        SimpleTextLog.getIns().log2(_loc6_,"宠物符箓 给",_loc18_.userVo.userId + " 加buff",_loc9_,"谁给加的" + _loc24_.playerId);
                     }
                     if(_loc24_.playerId == _loc18_.userVo.userId)
                     {
                        if(_loc24_.getPropertyOnStart())
                        {
                           _loc10_.push(_loc24_.playerId);
                        }
                        if(_loc24_.getPropertySwitchOnStart())
                        {
                           _loc2_.push(_loc24_.playerId);
                        }
                        _loc9_ = _loc9_.concat(_loc24_.getResistBuffs(_loc18_.manConfig,_loc18_ == _loc5_ ? _loc4_.manConfig : _loc5_.manConfig));
                     }
                     _loc20_ = 0;
                     while(_loc20_ < _loc9_.length)
                     {
                        _loc7_.push([_loc18_,_loc9_[_loc20_]]);
                        _loc20_++;
                     }
                     if(_loc24_.getEffectOnStart(_loc18_.userVo.charId,_loc18_.userVo.userId == _loc24_.playerId))
                     {
                        _loc14_ = ManResourceManager.getIns().getResourceByURL(AssetsURL.getAssetsUrl(_loc24_.param.aniPath)).dragonFactory.buildArmature("res");
                        _loc14_.animation.gotoAndPlay("idle");
                        this.fightui.addArmature(_loc14_,_loc18_.GetPosition().x,_loc18_.GetPosition().y);
                     }
                  }
               }
               _loc19_++;
            }
            _loc21_++;
         }
         _loc27_ = 0;
         while(_loc27_ < this.bp.otherData.startBuffIds.length)
         {
            BuffManager.getIns().createBuffs(this.bp.otherData.startBuffIds[_loc27_],_loc5_,_loc5_);
            BuffManager.getIns().createBuffs(this.bp.otherData.startBuffIds[_loc27_],_loc4_,_loc4_);
            _loc27_++;
         }
         var _loc17_:Array = [{},{}];
         if(_loc2_.length > 0)
         {
            _loc21_ = 0;
            while(_loc21_ < param1.length)
            {
               _loc18_ = param1[_loc21_].getComponent(ManEntity) as ManEntity;
               if(_loc18_)
               {
                  setPropery(_loc18_.userVo,_loc17_[_loc21_]);
               }
               _loc21_++;
            }
         }
         if(_loc2_.length == 1)
         {
            setPropery(_loc17_[1],_loc5_.userVo);
            setPropery(_loc17_[0],_loc4_.userVo);
         }
         else if(_loc10_.length == 2)
         {
         }
         if(_loc10_.length == 1)
         {
            _loc21_ = 0;
            while(_loc21_ < param1.length)
            {
               _loc18_ = param1[_loc21_].getComponent(ManEntity) as ManEntity;
               if(_loc18_)
               {
                  if(_loc18_.userVo.userId != _loc10_[0])
                  {
                     setPropery(_loc21_ == 1 ? _loc5_.userVo : _loc4_.userVo,_loc18_.userVo);
                  }
               }
               _loc21_++;
            }
         }
         else if(_loc10_.length == 2)
         {
            setPropery(_loc5_.userVo,_loc4_.userVo);
         }
         _loc28_ = 0;
         while(_loc28_ < _loc7_.length)
         {
            _loc18_ = _loc7_[_loc28_][0];
            BuffManager.getIns().createBuffs(_loc7_[_loc28_][1],_loc18_,_loc18_);
            _loc28_++;
         }
         UserVO(_loc5_.userVo).traceProperty();
         UserVO(_loc4_.userVo).traceProperty();
         SimpleTextLog.getIns().log2("--------------------------------------------startFight");
      }
      
      private function setPropery(param1:*, param2:*) : void
      {
         param2.hp = param1.hp;
         param2.mp = param1.mp;
         param2.hpMax = param1.hpMax;
         param2.mpMax = param1.hpMax;
         param2.hit = param1.hit;
         param2.phyDef = param1.phyDef;
         param2.atk = param1.atk;
         param2.reHP = param1.reHP;
         param2.reMP = param1.reMP;
         param2.dodge = param1.dodge;
         param2.critical = param1.critical;
         param2.toughness = param1.toughness;
         param2.lucky = param1.lucky;
         param2.guardian = param1.guardian;
         param2.lightResist = param1.lightResist;
         param2.darkResist = param1.darkResist;
         param2.waterResist = param1.waterResist;
         param2.fireResist = param1.fireResist;
         param2.woodResist = param1.woodResist;
         param2.soilResist = param1.soilResist;
         param2.windResist = param1.windResist;
         param2.rayResist = param1.rayResist;
         param2.character = param1.character;
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2(param2.name + "属性变为" + param1.name,param2.hp,param2.atk);
         }
      }
      
      private function startLoad() : void
      {
         WaitLayer.Show();
         var _loc2_:WBattleLoading = new WBattleLoading(this.bp);
         _loc2_.vs = true;
         _loc2_.isRobot = true;
         _loc2_.addEventListener("event_asset_load_complete",this.onLoadingComplete);
         var _loc3_:Sprite = _loc2_.createMathLoadingView(this.bp.manObjects[0]);
         _loc3_.x = 51;
         _loc3_.y = 34;
         var _loc5_:Sprite = _loc2_.createMathLoadingView(this.bp.manObjects[1]);
         _loc5_.x = 624;
         _loc5_.y = 34;
         var _loc1_:IMediator = facade.retrieveMediator("loadingLayer");
         _loc1_.getViewComponent().addChild(_loc3_);
         _loc1_.getViewComponent().addChild(_loc5_);
         this.wloading = _loc2_;
         var _loc4_:DisplayObject = _loc2_.createLoadingTimeOutView();
         _loc1_.getViewComponent().addChild(_loc4_);
         _loc4_.x = 940 / 2;
         _loc4_.y = 350;
      }
      
      protected function onLoadingComplete(param1:Event) : void
      {
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("petBrawl.onLoadingComplete");
         }
         if(param1)
         {
            param1.target.removeEventListener("event_asset_load_complete",this.onLoadingComplete);
         }
         if(_isSingle)
         {
            this.onPetPvpBtlChangeState({"message":{
               "btlWin":["100_r3","","2002_r3"],
               "btlStage":0,
               "players":[{
                  "phyDef":5064,
                  "fightPower":32663793,
                  "showWing":1,
                  "cost":[],
                  "heart":{
                     "10001":5,
                     "10002":5,
                     "10003":5,
                     "10004":5,
                     "10005":5,
                     "10006":5
                  },
                  "showTitle":1,
                  "uid":"100",
                  "btlPets":[{
                     "sex":"2",
                     "btlPetId":"7",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010072",
                     "id":170761301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"雪魄冰马"
                  },{
                     "sex":"2",
                     "btlPetId":"16",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010151",
                     "id":171661301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"穹雷狴犴"
                  },{
                     "sex":"2",
                     "btlPetId":"11",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010101",
                     "id":171161301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"超人汪汪"
                  },{
                     "sex":"1",
                     "btlPetId":"6",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010002",
                     "id":170661301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"天瑞圣虎"
                  },{
                     "sex":"2",
                     "btlPetId":"13",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010121",
                     "id":171361301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"九幽獬豸"
                  },{
                     "sex":"2",
                     "btlPetId":"9",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010081",
                     "id":170961301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"九渊神龙"
                  },{
                     "sex":"2",
                     "btlPetId":"14",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010131",
                     "id":171461301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"圣天狻猊"
                  },{
                     "sex":"1",
                     "btlPetId":"3",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010042",
                     "id":170361301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"极地雪人"
                  },{
                     "sex":"1",
                     "btlPetId":"4",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010051",
                     "id":170461301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"大荒年兽"
                  },{
                     "sex":"2",
                     "btlPetId":"15",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010141",
                     "id":171561301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"苍穹蒲牢"
                  }],
                  "btlTianFu":[260000003],
                  "btlCards":[3,2,7],
                  "halo":{},
                  "entityId":"100_r3_c0",
                  "btlTally":[250000001],
                  "onBtl":[],
                  "reMP":1039,
                  "showFashion":0,
                  "level":148,
                  "baoZhu":{},
                  "status":4,
                  "exp":6904234,
                  "secretSkill":{
                     "1103040":{"13041001":{
                        "equip":0,
                        "id":"13041001",
                        "critical":87,
                        "reMP":1.2,
                        "hpMax":436,
                        "level":1
                     }},
                     "1103120":{
                        "13120001":{
                           "phyDef":20,
                           "equip":0,
                           "id":"13120001",
                           "critical":199,
                           "level":1,
                           "reHP":5.5
                        },
                        "13120002":{
                           "phyDef":20,
                           "equip":0,
                           "id":"13120002",
                           "critical":199,
                           "level":1,
                           "reHP":5.5
                        },
                        "13120003":{
                           "phyDef":20,
                           "equip":0,
                           "id":"13120003",
                           "critical":199,
                           "level":1,
                           "reHP":5.5
                        },
                        "13120004":{
                           "phyDef":20,
                           "equip":0,
                           "id":"13120004",
                           "critical":199,
                           "level":1,
                           "reHP":5.5
                        },
                        "13121001":{
                           "phyDef":20,
                           "equip":0,
                           "id":"13121001",
                           "critical":199,
                           "level":1,
                           "reHP":5.5
                        }
                     },
                     "1103060":{"13060002":{
                        "reMP":1.7,
                        "equip":0,
                        "id":"13060002",
                        "hit":125,
                        "atk":62,
                        "level":1
                     }},
                     "1103110":{"13110001":{
                        "guardian":199,
                        "lucky":199,
                        "equip":0,
                        "id":"13110001",
                        "hpMax":997,
                        "level":1
                     }},
                     "1103080":{
                        "13080001":{
                           "reMP":1.7,
                           "equip":0,
                           "id":"13080001",
                           "hit":125,
                           "atk":62,
                           "level":1
                        },
                        "13080002":{
                           "reMP":1.7,
                           "equip":0,
                           "id":"13080002",
                           "hit":125,
                           "atk":62,
                           "level":1
                        }
                     },
                     "1103070":{
                        "13070001":{
                           "level":1,
                           "equip":0,
                           "id":"13070001",
                           "dodge":125,
                           "mpMax":311,
                           "toughness":125
                        },
                        "13070002":{
                           "level":1,
                           "equip":0,
                           "id":"13070002",
                           "dodge":125,
                           "mpMax":311,
                           "toughness":125
                        },
                        "13070003":{
                           "level":1,
                           "equip":0,
                           "id":"13070003",
                           "dodge":125,
                           "mpMax":311,
                           "toughness":125
                        }
                     }
                  },
                  "useFuLu":null,
                  "toughness":105,
                  "medical":{
                     "101008001":3,
                     "101008039":3,
                     "101008003":3,
                     "101008036":3,
                     "101008037":3,
                     "101008006":3,
                     "101008007":3,
                     "101008040":3,
                     "101008009":3,
                     "101008043":3,
                     "101008012":3,
                     "101008013":3,
                     "101008015":3,
                     "101008049":3,
                     "101008018":3,
                     "101008019":3,
                     "101008021":3,
                     "101008055":3,
                     "101008024":3,
                     "101008025":3,
                     "101008027":3,
                     "101008033":3,
                     "101008030":3,
                     "101008031":3
                  },
                  "dodge":3000,
                  "playerId":"100",
                  "skill":{
                     "1103040":0,
                     "1103010":0,
                     "1103110":0,
                     "1103080":0,
                     "1303010":1,
                     "1103020":0,
                     "1103120":0,
                     "1303210":1,
                     "1203010":1,
                     "1103030":0,
                     "1203210":1,
                     "1103070":7
                  },
                  "hpMax":116782,
                  "usePet":{},
                  "guardian":105,
                  "btlResult":0,
                  "rid":"100_r3",
                  "petPvpSeason":{
                     "score":500,
                     "winMax":0,
                     "log":["1744013340262 0 2002 0 2002_r3 petPvp1ui4d0o4","1744014722846 2 2002 0 2002_r3 petPvp344ebdk","1744014866801 2 2002 0 2002_r3 petPvp344ej3j","1744015081888 2 2002 0 2002_r3 petPvp344emgp","1744015404058 0 2002 0 2002_r3 petPvp344et72","1744017281324 0 2002 0 2002_r3 petPvp344gs8c","1744025715459 2 2002 0 2002_r3 petPvp1ui4ovbq","1744026411976 1 2002 1 2002_r3 petPvp1ui4pmor","1744094987865 1 2002 2 2002_r3 petPvp346sgff","1744095409252 1 2002 3 2002_r3 petPvp1ui6svvg","1744104174392 2 2002 3 2002_r3 petPvp3475nen","1744117172090 2 2002 3 2002_r3 petPvp347idg1","1744160974753 0 2002 0 2002_r3 petPvp1ui8t3s4","1744161634489 1 2002 1 2002_r3 petPvp1ui8togo","1744163850773 2 2002 1 2002_r3 petPvp34901ih","1744164499175 1 2002 2 2002_r3 petPvp3490dcj","1744255218294 0 2002 0 2002_r3 petPvp1uibovi6","1744267406643 2 一淼淼一 0 682337385_r44 petPvp34c5676","1744337404880 2 2002 0 2002_r3 petPvp1uie9ifj","1744337922043 2 2002 0 2002_r3 petPvp34ea2kn"],
                     "escapeMax":4,
                     "escape":0,
                     "oldEscape":6,
                     "failMax":1,
                     "fail":11,
                     "win":6,
                     "totalEscape":12,
                     "escapeTime":1744334306593,
                     "level":2
                  },
                  "equipments":{
                     "wing":{
                        "wingFacade":259020009,
                        "entityId":"100_r3_150020001w",
                        "hole":5,
                        "wingSkillId":9000201,
                        "id":"150020001",
                        "part":"wing",
                        "facades":{
                           "259020009":{"createTime":1738727086492},
                           "259020001":{"createTime":1517899440605},
                           "259020002":{"createTime":1517899441633}
                        },
                        "inlay":{},
                        "level":3,
                        "name":"三阶青鸾之翼"
                     },
                     "fashionArmor":{
                        "quality":3,
                        "exp":45600,
                        "id":"120302014",
                        "part":"fashionArmor",
                        "createTime":1517898658749,
                        "expiredTime":-1,
                        "hpMax":2438,
                        "equType":0,
                        "entityId":"frJsjj6IUG",
                        "roleConditions":3,
                        "type":"fashion",
                        "reHP":14,
                        "level":20,
                        "name":"通天幻衣"
                     },
                     "fairy":{
                        "atk":336.88,
                        "exp":740,
                        "step":5,
                        "id":"190010001",
                        "part":"fairy",
                        "lucky":233.75,
                        "train":{
                           "critical":3,
                           "hit":3,
                           "atk":3,
                           "lucky":1
                        },
                        "index":0,
                        "type":"fairy",
                        "entityId":"100_r3_0_0f",
                        "haloLevel":0,
                        "createTime":1527472078281,
                        "critical":261.25,
                        "hit":226.88,
                        "quality":6,
                        "level":100,
                        "name":"不灭魔灵"
                     },
                     "fashionHelmet":{
                        "quality":3,
                        "exp":36000,
                        "level":18,
                        "id":"120303014",
                        "part":"fashionHelmet",
                        "expiredTime":-1,
                        "equType":0,
                        "entityId":"fByFss6ULz",
                        "roleConditions":3,
                        "reMP":7,
                        "type":"fashion",
                        "createTime":1517898656725,
                        "mpMax":1219,
                        "name":"通天幻饰"
                     },
                     "pet":{
                        "phyDef":549,
                        "hit":100,
                        "atk":3294,
                        "capacity":3,
                        "switchAble":0,
                        "petEXP":500084,
                        "defQualification":1545,
                        "critical":0,
                        "hpQualification":1424,
                        "capacityProgress":{
                           "level":0,
                           "exp":0
                        },
                        "facadeId":239010131,
                        "fightPower":119506,
                        "entityId":"pHy5h7jU9i4179",
                        "roost":2,
                        "aoyiSkill":{
                           "pet":{},
                           "horse":{}
                        },
                        "quality":6,
                        "skill":{
                           "passivity":{
                              "8201010":1,
                              "8200410":1,
                              "8200710":1
                           },
                           "horse":{
                              "5113120":1,
                              "5113320":1,
                              "5113220":1
                           },
                           "pet":{
                              "4113320":1,
                              "4113130":1,
                              "4113230":1
                           }
                        },
                        "bone":3,
                        "toughness":0,
                        "physical":1,
                        "lucky":0,
                        "facades":{"239010131":{"createTime":1742905220354}},
                        "level":91,
                        "id":"171461301",
                        "part":"pet",
                        "dodge":0,
                        "reHpQualification":1550,
                        "showFace":1,
                        "hpMax":76095,
                        "physicalProgress":{
                           "level":0,
                           "exp":0
                        },
                        "userName":"100",
                        "guardian":100,
                        "atkQualification":1850,
                        "boneProgress":{
                           "level":0,
                           "exp":0
                        },
                        "equipments":{},
                        "reHP":155,
                        "sex":2,
                        "character":4,
                        "type":1,
                        "nickName":"",
                        "name":"圣天狻猊"
                     },
                     "fashionWeapon":{
                        "phyDef":49,
                        "atk":244,
                        "exp":36000,
                        "id":"120301014",
                        "part":"fashionWeapon",
                        "quality":3,
                        "expiredTime":-1,
                        "equType":0,
                        "entityId":"fBJTsoa88f",
                        "roleConditions":3,
                        "type":"fashion",
                        "createTime":1517898660754,
                        "level":18,
                        "name":"通天幻兵"
                     },
                     "helmet":{
                        "phyDef":2,
                        "quality":1,
                        "mpMax":25,
                        "id":"110103002",
                        "part":"helmet",
                        "createTime":1540363214356,
                        "intensifyExp":0,
                        "gemHole":{},
                        "equType":0,
                        "entityId":"eBkLRX96i74002",
                        "recastSkill":{},
                        "recast":{},
                        "roleConditions":3,
                        "extract":{
                           "level":0,
                           "exp":0
                        },
                        "type":"equipment",
                        "injectLevel":0,
                        "inlay":{},
                        "level":0,
                        "name":"凝魂扣"
                     },
                     "title":{
                        "type":"title",
                        "entityId":"100_r3_140001001t",
                        "id":"140001002",
                        "part":"title",
                        "createTime":1504507902900,
                        "expiredTime":-1,
                        "reHP":9,
                        "hpMax":1625,
                        "name":"天庭守护者"
                     },
                     "armor":{
                        "phyDef":116,
                        "quality":7,
                        "guardian":721,
                        "reHP":20,
                        "id":"110703001",
                        "part":"armor",
                        "dodge":731,
                        "intensifyExp":0,
                        "hpMax":7712,
                        "gemHole":{},
                        "equType":0,
                        "createTime":1729156695678,
                        "entityId":"ecqtnvRnH24002",
                        "recastSkill":{},
                        "recast":{},
                        "roleConditions":3,
                        "extract":{
                           "level":0,
                           "exp":0
                        },
                        "type":"equipment",
                        "injectLevel":0,
                        "inlay":{},
                        "level":0,
                        "name":"摇光灵袍"
                     },
                     "ornament":{
                        "atk":416,
                        "hit":832,
                        "quality":9,
                        "lucky":832,
                        "mpMax":2080,
                        "id":"110900049",
                        "part":"ornament",
                        "createTime":1714030216995,
                        "reMP":12,
                        "intensifyExp":0,
                        "gemHole":{},
                        "toughness":832,
                        "equType":0,
                        "woodResist":-10,
                        "entityId":"ery-9IFwbC4194",
                        "recastSkill":{},
                        "recast":{},
                        "roleConditions":0,
                        "extract":{
                           "level":0,
                           "exp":0
                        },
                        "type":"equipment",
                        "injectLevel":0,
                        "inlay":{},
                        "level":0,
                        "name":"廉贞冥戒·三阶"
                     },
                     "weapon":{
                        "atk":951,
                        "reMP":6,
                        "quality":6,
                        "lucky":389,
                        "id":"110603003",
                        "part":"weapon",
                        "createTime":1593308964487,
                        "intensifyExp":0,
                        "gemHole":{},
                        "equType":0,
                        "entityId":"eSJhQv_rC84008",
                        "recastSkill":{},
                        "recast":{
                           "critical":{
                              "exp":35,
                              "level":0,
                              "add":35
                           },
                           "atk":{
                              "exp":80,
                              "level":1,
                              "add":40
                           },
                           "lucky":{
                              "exp":85,
                              "level":1,
                              "add":85
                           }
                        },
                        "roleConditions":3,
                        "critical":410,
                        "extract":{
                           "level":0,
                           "exp":0
                        },
                        "type":"equipment",
                        "injectLevel":0,
                        "inlay":{
                           "0":101204007,
                           "1":101201007,
                           "2":101203007,
                           "3":101202007,
                           "4":101209007
                        },
                        "level":96,
                        "name":"太虚灵刃"
                     }
                  },
                  "reHP":30,
                  "critical":105,
                  "hit":259,
                  "atk":2641818,
                  "showHalo":1,
                  "charId":2093,
                  "mpMax":10769,
                  "name":"100"
               },{
                  "phyDef":50004,
                  "fightPower":2419319,
                  "showWing":1,
                  "heart":{
                     "10001":5,
                     "10002":5,
                     "10006":5
                  },
                  "showTitle":1,
                  "uid":"2002",
                  "btlPets":[{
                     "sex":"2",
                     "btlPetId":"14",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010131",
                     "id":171461301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"圣天狻猊"
                  },{
                     "sex":"1",
                     "btlPetId":"4",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010051",
                     "id":170461301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"大荒年兽"
                  },{
                     "sex":"2",
                     "btlPetId":"7",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010072",
                     "id":170761301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"雪魄冰马"
                  },{
                     "sex":"2",
                     "btlPetId":"15",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010141",
                     "id":171561301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"苍穹蒲牢"
                  },{
                     "sex":"2",
                     "btlPetId":"8",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010011",
                     "id":170861301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"炽魂圣雀"
                  },{
                     "sex":"1",
                     "btlPetId":"6",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010002",
                     "id":170661301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"天瑞圣虎"
                  },{
                     "sex":"1",
                     "btlPetId":"3",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010042",
                     "id":170361301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"极地雪人"
                  },{
                     "sex":"2",
                     "btlPetId":"11",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010101",
                     "id":171161301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"超人汪汪"
                  },{
                     "sex":"1",
                     "btlPetId":"2",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010031",
                     "id":170261301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"皎月兔皇"
                  },{
                     "sex":"2",
                     "btlPetId":"13",
                     "entityId":"",
                     "sysPetLv":"11",
                     "facadeId":"239010121",
                     "id":171361301,
                     "fightPower":1429004,
                     "showFace":1,
                     "name":"九幽獬豸"
                  }],
                  "btlCards":[3,7,0],
                  "halo":{},
                  "entityId":"2002_r3_c0",
                  "btlTally":[],
                  "onBtl":[],
                  "reMP":96,
                  "showFashion":1,
                  "level":112,
                  "baoZhu":{},
                  "status":4,
                  "exp":9522291,
                  "secretSkill":{"1102610":{
                     "12110001":{
                        "guardian":199,
                        "lucky":199,
                        "equip":0,
                        "id":"12110001",
                        "hpMax":997,
                        "level":1
                     },
                     "12110002":{
                        "guardian":199,
                        "lucky":199,
                        "equip":0,
                        "id":"12110002",
                        "hpMax":997,
                        "level":1
                     },
                     "12110003":{
                        "guardian":199,
                        "lucky":199,
                        "equip":1,
                        "id":"12110003",
                        "hpMax":997,
                        "level":1
                     }
                  }},
                  "useFuLu":null,
                  "medical":{},
                  "usePet":{},
                  "playerId":"2002",
                  "skill":{
                     "1102080":16,
                     "1202210":1,
                     "1102020":1,
                     "1302210":1,
                     "1102010":1,
                     "1102030":16,
                     "1102610":17,
                     "1202010":1,
                     "1102070":0,
                     "1102040":1,
                     "1302010":1,
                     "1102620":2
                  },
                  "hpMax":101463,
                  "cost":[],
                  "btlResult":0,
                  "rid":"2002_r3",
                  "petPvpSeason":{
                     "score":500,
                     "winMax":2,
                     "log":["1744014722849 2 100 0 100_r3 petPvp344ebdk","1744014866806 2 100 0 100_r3 petPvp344ej3j","1744015081890 2 100 0 100_r3 petPvp344emgp","1744015404070 1 100 1 100_r3 petPvp344et72","1744017281332 0 100 0 100_r3 petPvp344gs8c","1744025715451 2 100 0 100_r3 petPvp1ui4ovbq","1744026411968 0 100 0 100_r3 petPvp1ui4pmor","1744094987869 0 100 0 100_r3 petPvp346sgff","1744095409240 0 100 0 100_r3 petPvp1ui6svvg","1744104174396 2 100 0 100_r3 petPvp3475nen","1744117172093 2 100 0 100_r3 petPvp347idg1","1744160974745 1 100 1 100_r3 petPvp1ui8t3s4","1744161634483 0 100 0 100_r3 petPvp1ui8togo","1744163647373 0 100 0 100_r3 petPvp348vno1","1744163850775 2 100 0 100_r3 petPvp34901ih","1744164499183 0 100 0 100_r3 petPvp3490dcj","1744255218271 1 100 1 100_r3 petPvp1uibovi6","1744267830601 1 一淼淼一 2 682337385_r44 petPvpkan939c5eeq","1744337404875 2 100 2 100_r3 petPvp1uie9ifj","1744337922045 2 100 2 100_r3 petPvp34ea2kn"],
                     "escapeMax":6,
                     "escape":0,
                     "oldEscape":11,
                     "failMax":0,
                     "fail":16,
                     "win":5,
                     "totalEscape":17,
                     "escapeTime":1744334311597,
                     "level":2
                  },
                  "equipments":{
                     "helmet":{
                        "phyDef":1,
                        "quality":1,
                        "mpMax":46,
                        "id":"110102002",
                        "part":"helmet",
                        "createTime":1526954577338,
                        "intensifyExp":0,
                        "gemHole":{},
                        "equType":0,
                        "entityId":"eS1tUcxb1X4005",
                        "recastSkill":{},
                        "recast":{},
                        "roleConditions":2,
                        "extract":{
                           "level":0,
                           "exp":0
                        },
                        "type":"equipment",
                        "injectLevel":0,
                        "inlay":{},
                        "level":0,
                        "name":"常悟僧帽"
                     },
                     "fashionArmor":{
                        "quality":1,
                        "exp":7200,
                        "id":"120202012",
                        "part":"fashionArmor",
                        "createTime":1524878160004,
                        "expiredTime":-1,
                        "hpMax":788,
                        "name":"通天幻衣",
                        "equType":0,
                        "entityId":"fHyg_LoSbTf4003",
                        "roleConditions":2,
                        "type":"fashion",
                        "reHP":4,
                        "level":6,
                        "baoZhuLv":0
                     },
                     "fashionHelmet":{
                        "quality":0,
                        "exp":1200,
                        "mpMax":100,
                        "id":"120203001",
                        "part":"fashionHelmet",
                        "expiredTime":-1,
                        "name":"夏日沙滩幻饰",
                        "equType":0,
                        "entityId":"fr1OXkGBez",
                        "roleConditions":2,
                        "reMP":1,
                        "type":"fashion",
                        "createTime":1511493407816,
                        "level":0,
                        "baoZhuLv":0
                     },
                     "pet":{
                        "phyDef":225,
                        "hit":0,
                        "atk":1416,
                        "capacity":4,
                        "switchAble":1,
                        "petEXP":158859,
                        "defQualification":1096,
                        "critical":0,
                        "hpQualification":1254,
                        "capacityProgress":{
                           "level":0,
                           "exp":0
                        },
                        "facadeId":0,
                        "fightPower":54780,
                        "entityId":"pByGWdZZsZ",
                        "roost":2,
                        "aoyiSkill":{
                           "pet":{},
                           "horse":{}
                        },
                        "quality":4,
                        "skill":{
                           "passivity":{
                              "8201710":2,
                              "8201410":1,
                              "8200910":1,
                              "8201110":1
                           },
                           "horse":{
                              "5101210":1,
                              "5101310":1,
                              "5101110":1
                           },
                           "pet":{
                              "4101120":1,
                              "4101220":1,
                              "4101310":1
                           }
                        },
                        "bone":3,
                        "toughness":0,
                        "physical":4,
                        "lucky":100,
                        "facades":{},
                        "level":51,
                        "id":170241201,
                        "part":"pet",
                        "dodge":0,
                        "reHpQualification":1214,
                        "showFace":1,
                        "hpMax":38789,
                        "physicalProgress":{
                           "level":0,
                           "exp":0
                        },
                        "userName":"2002",
                        "guardian":0,
                        "atkQualification":1374,
                        "boneProgress":{
                           "level":0,
                           "exp":0
                        },
                        "equipments":{"petElf":{
                           "phyDef":0,
                           "exp":0,
                           "id":"240010101",
                           "part":"petElf",
                           "lucky":0,
                           "petElfAtt":{"petEntityId":"pByGWdZZsZ"},
                           "hpMax":0,
                           "type":"petElf",
                           "entityId":"elfBk3jeORxh4034",
                           "reHP":0,
                           "hit":0,
                           "atk":0,
                           "level":0,
                           "toughness":213
                        }},
                        "reHP":69,
                        "sex":1,
                        "character":13,
                        "type":1,
                        "nickName":"",
                        "name":"咏月玉兔"
                     },
                     "amulet":{
                        "phyDef":10.25,
                        "atk":51.25,
                        "mpMax":356.25,
                        "id":"130010001",
                        "part":"amulet",
                        "srValue":0,
                        "hpMax":512.5,
                        "index":0,
                        "name":"两仪伞",
                        "type":"amulet",
                        "entityId":"2002_r3_130010001_0",
                        "createTime":1526526094022,
                        "growthRate":8,
                        "quality":1,
                        "inlay":{},
                        "level":10,
                        "fiveElements":[3]
                     },
                     "wing":{
                        "wingFacade":259010001,
                        "entityId":"2002_r3_150010001w",
                        "hole":3,
                        "wingSkillId":0,
                        "id":"150010001",
                        "part":"wing",
                        "facades":{"259010001":{"createTime":1538962958174}},
                        "inlay":{
                           "0":{
                              "type":"feather",
                              "lucky":66,
                              "entityId":"prJzVwnpYm4008",
                              "id":"160000002",
                              "hpMax":569,
                              "name":"蓝凫之羽"
                           },
                           "1":{
                              "type":"feather",
                              "entityId":"pSyudoUZvX4002",
                              "id":"160000002",
                              "hit":34,
                              "atk":24,
                              "name":"蓝凫之羽"
                           },
                           "2":{
                              "name":"雪鸟之羽",
                              "type":"feather",
                              "entityId":"pH1hyvhptQ4004",
                              "toughness":21,
                              "id":"160000001"
                           }
                        },
                        "level":1,
                        "name":"燕之翼"
                     },
                     "title":{
                        "type":"title",
                        "entityId":"2002_r3_140015001t",
                        "mpMax":60,
                        "id":"140015001",
                        "part":"title",
                        "createTime":1552909522069,
                        "expiredTime":-1,
                        "reHP":1,
                        "hpMax":120,
                        "name":"VIP1"
                     },
                     "weapon":{
                        "atk":6,
                        "quality":0,
                        "id":"110002003",
                        "part":"weapon",
                        "createTime":1552876949238,
                        "intensifyExp":0,
                        "gemHole":{},
                        "equType":0,
                        "entityId":"erkx6cHt2vN4019",
                        "recastSkill":{},
                        "recast":{},
                        "roleConditions":2,
                        "extract":{
                           "level":0,
                           "exp":0
                        },
                        "type":"equipment",
                        "injectLevel":0,
                        "inlay":{},
                        "level":0,
                        "name":"禅杖"
                     }
                  },
                  "hit":105,
                  "atk":20030,
                  "showHalo":1,
                  "charId":2092,
                  "mpMax":4819,
                  "name":"2002"
               }],
               "session":1,
               "time":20,
               "startBtlTime":0
            }});
            setTimeout(this.onPetPvpBtlChangeState,2000,{"message":{
               "players":[{
                  "phyDef":5064,
                  "skill":{},
                  "mpMax":10769,
                  "uid":"100",
                  "fightPower":32663793,
                  "usePet":{},
                  "hit":259,
                  "useFuLu":270000004,
                  "btlTianFu":[260000003],
                  "equipments":{
                     "wing":{
                        "part":"wing",
                        "wingFacade":259020009,
                        "inlay":{},
                        "id":"150020001",
                        "hole":5,
                        "entityId":"100_r3_150020001w",
                        "wingSkillId":9000201,
                        "facades":{
                           "259020009":{"createTime":1738727086492},
                           "259020001":{"createTime":1517899440605},
                           "259020002":{"createTime":1517899441633}
                        },
                        "level":3,
                        "name":"三阶青鸾之翼"
                     },
                     "fashionHelmet":{
                        "entityId":"fByFss6ULz",
                        "exp":36000,
                        "mpMax":1219,
                        "id":"120303014",
                        "part":"fashionHelmet",
                        "quality":3,
                        "expiredTime":-1,
                        "reMP":7,
                        "type":"fashion",
                        "createTime":1517898656725,
                        "equType":0,
                        "roleConditions":3,
                        "level":18,
                        "name":"通天幻饰"
                     },
                     "armor":{
                        "dodge":731,
                        "entityId":"ecqtnvRnH24002",
                        "gemHole":{},
                        "recastSkill":{},
                        "intensifyExp":0,
                        "level":0,
                        "id":"110703001",
                        "guardian":721,
                        "part":"armor",
                        "quality":7,
                        "injectLevel":0,
                        "hpMax":7712,
                        "type":"equipment",
                        "phyDef":116,
                        "createTime":1729156695678,
                        "recast":{},
                        "extract":{
                           "level":0,
                           "exp":0
                        },
                        "equType":0,
                        "roleConditions":3,
                        "reHP":20,
                        "inlay":{},
                        "name":"摇光灵袍"
                     },
                     "fashionWeapon":{
                        "entityId":"fBJTsoa88f",
                        "exp":36000,
                        "id":"120301014",
                        "part":"fashionWeapon",
                        "quality":3,
                        "expiredTime":-1,
                        "name":"通天幻兵",
                        "type":"fashion",
                        "phyDef":49,
                        "createTime":1517898660754,
                        "equType":0,
                        "roleConditions":3,
                        "level":18,
                        "atk":244
                     },
                     "weapon":{
                        "entityId":"eSJhQv_rC84008",
                        "gemHole":{},
                        "recastSkill":{},
                        "intensifyExp":0,
                        "level":96,
                        "id":"110603003",
                        "part":"weapon",
                        "quality":6,
                        "injectLevel":0,
                        "atk":951,
                        "reMP":6,
                        "type":"equipment",
                        "createTime":1593308964487,
                        "recast":{
                           "critical":{
                              "exp":35,
                              "level":0,
                              "add":35
                           },
                           "atk":{
                              "exp":80,
                              "level":1,
                              "add":40
                           },
                           "lucky":{
                              "exp":85,
                              "level":1,
                              "add":85
                           }
                        },
                        "lucky":389,
                        "critical":410,
                        "extract":{
                           "level":0,
                           "exp":0
                        },
                        "equType":0,
                        "roleConditions":3,
                        "inlay":{
                           "0":101204007,
                           "1":101201007,
                           "2":101203007,
                           "3":101202007,
                           "4":101209007
                        },
                        "name":"太虚灵刃"
                     },
                     "fashionArmor":{
                        "entityId":"frJsjj6IUG",
                        "exp":45600,
                        "id":"120302014",
                        "part":"fashionArmor",
                        "quality":3,
                        "expiredTime":-1,
                        "hpMax":2438,
                        "type":"fashion",
                        "createTime":1517898658749,
                        "equType":0,
                        "roleConditions":3,
                        "reHP":14,
                        "level":20,
                        "name":"通天幻衣"
                     },
                     "title":{
                        "hpMax":1625,
                        "type":"title",
                        "createTime":1504507902900,
                        "id":"140001002",
                        "entityId":"100_r3_140001001t",
                        "part":"title",
                        "reHP":9,
                        "expiredTime":-1,
                        "name":"天庭守护者"
                     },
                     "helmet":{
                        "entityId":"eBkLRX96i74002",
                        "gemHole":{},
                        "recastSkill":{},
                        "intensifyExp":0,
                        "level":0,
                        "id":"110103002",
                        "part":"helmet",
                        "quality":1,
                        "mpMax":25,
                        "injectLevel":0,
                        "type":"equipment",
                        "phyDef":2,
                        "createTime":1540363214356,
                        "recast":{},
                        "extract":{
                           "level":0,
                           "exp":0
                        },
                        "equType":0,
                        "roleConditions":3,
                        "inlay":{},
                        "name":"凝魂扣"
                     },
                     "ornament":{
                        "woodResist":-10,
                        "entityId":"ery-9IFwbC4194",
                        "gemHole":{},
                        "recastSkill":{},
                        "intensifyExp":0,
                        "level":0,
                        "id":"110900049",
                        "part":"ornament",
                        "quality":9,
                        "mpMax":2080,
                        "injectLevel":0,
                        "atk":416,
                        "reMP":12,
                        "type":"equipment",
                        "hit":832,
                        "createTime":1714030216995,
                        "recast":{},
                        "lucky":832,
                        "extract":{
                           "level":0,
                           "exp":0
                        },
                        "equType":0,
                        "roleConditions":0,
                        "toughness":832,
                        "inlay":{},
                        "name":"廉贞冥戒·三阶"
                     }
                  },
                  "showHalo":1,
                  "cost":[],
                  "halo":{},
                  "btlCards":[5,6],
                  "baoZhu":{},
                  "dodge":3000,
                  "btlResult":0,
                  "toughness":105,
                  "level":148,
                  "reMP":1039,
                  "guardian":105,
                  "charId":2093,
                  "entityId":"100_r3_c0",
                  "secretSkill":{
                     "1103040":{"13041001":{
                        "hpMax":436,
                        "equip":0,
                        "id":"13041001",
                        "critical":87,
                        "level":1,
                        "reMP":1.2
                     }},
                     "1103120":{
                        "13120001":{
                           "phyDef":20,
                           "equip":0,
                           "id":"13120001",
                           "critical":199,
                           "reHP":5.5,
                           "level":1
                        },
                        "13120002":{
                           "phyDef":20,
                           "equip":0,
                           "id":"13120002",
                           "critical":199,
                           "reHP":5.5,
                           "level":1
                        },
                        "13120003":{
                           "phyDef":20,
                           "equip":0,
                           "id":"13120003",
                           "critical":199,
                           "reHP":5.5,
                           "level":1
                        },
                        "13120004":{
                           "phyDef":20,
                           "equip":0,
                           "id":"13120004",
                           "critical":199,
                           "reHP":5.5,
                           "level":1
                        },
                        "13121001":{
                           "phyDef":20,
                           "equip":0,
                           "id":"13121001",
                           "critical":199,
                           "reHP":5.5,
                           "level":1
                        }
                     },
                     "1103060":{"13060002":{
                        "equip":0,
                        "reMP":1.7,
                        "id":"13060002",
                        "hit":125,
                        "level":1,
                        "atk":62
                     }},
                     "1103110":{"13110001":{
                        "hpMax":997,
                        "equip":0,
                        "lucky":199,
                        "guardian":199,
                        "level":1,
                        "id":"13110001"
                     }},
                     "1103080":{
                        "13080001":{
                           "equip":0,
                           "reMP":1.7,
                           "id":"13080001",
                           "hit":125,
                           "level":1,
                           "atk":62
                        },
                        "13080002":{
                           "equip":0,
                           "reMP":1.7,
                           "id":"13080002",
                           "hit":125,
                           "level":1,
                           "atk":62
                        }
                     },
                     "1103070":{
                        "13070001":{
                           "equip":0,
                           "mpMax":311,
                           "id":"13070001",
                           "dodge":125,
                           "toughness":125,
                           "level":1
                        },
                        "13070002":{
                           "equip":0,
                           "mpMax":311,
                           "id":"13070002",
                           "dodge":125,
                           "toughness":125,
                           "level":1
                        },
                        "13070003":{
                           "equip":0,
                           "mpMax":311,
                           "id":"13070003",
                           "dodge":125,
                           "toughness":125,
                           "level":1
                        }
                     }
                  },
                  "name":"100",
                  "status":4,
                  "onBtl":[1],
                  "showFashion":0,
                  "exp":6904234,
                  "heart":{
                     "10001":5,
                     "10002":5,
                     "10003":5,
                     "10004":5,
                     "10005":5,
                     "10006":5
                  },
                  "showWing":1,
                  "btlTally":[],
                  "hpMax":116782,
                  "btlPets":[{
                     "fightPower":672356,
                     "id":170161301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"1",
                     "name":"玄天火马"
                  },{
                     "capacityProgress":{
                        "level":0,
                        "exp":0
                     },
                     "phyDef":1414,
                     "facades":{},
                     "hpQualification":1,
                     "atk":10138,
                     "userName":"",
                     "equipments":{"petElf":{
                        "entityId":"elf_DA680Mg25006",
                        "exp":0,
                        "petElfAtt":{"special":{
                           "hpMax":0,
                           "phyDef":0,
                           "lucky":0,
                           "critical":65,
                           "dodge":0,
                           "hit":65,
                           "reHP":0,
                           "toughness":0,
                           "atk":32
                        }},
                        "id":"240060101",
                        "part":"petElf",
                        "hit":213,
                        "hpMax":0,
                        "type":"petElf",
                        "phyDef":0,
                        "lucky":0,
                        "critical":213,
                        "dodge":0,
                        "reHP":0,
                        "toughness":0,
                        "level":5,
                        "atk":106
                     }},
                     "petEXP":1,
                     "fightPower":672356,
                     "hit":12555,
                     "atkQualification":1,
                     "lucky":8010,
                     "switchAble":1,
                     "quality":6,
                     "skill":{"pet":{
                        "4105320":"11",
                        "4105130":"11",
                        "4105230":"11"
                     }},
                     "reHpQualification":1,
                     "toughness":13279,
                     "level":150,
                     "defQualification":1,
                     "guardian":6453,
                     "physical":1,
                     "entityId":"sys6",
                     "sex":"1",
                     "id":170661301,
                     "character":1,
                     "part":"pet",
                     "dodge":10690,
                     "boneProgress":{
                        "level":0,
                        "exp":0
                     },
                     "physicalProgress":{
                        "level":0,
                        "exp":0
                     },
                     "hpMax":308034,
                     "type":1,
                     "capacity":1,
                     "aoyiSkill":{"pet":{"4105410":11}},
                     "bone":1,
                     "critical":13279,
                     "darkResist":120,
                     "facadeId":"239010002",
                     "nickName":"",
                     "roost":"2",
                     "reHP":330,
                     "showFace":1,
                     "name":"天瑞圣虎"
                  },{
                     "fightPower":672356,
                     "id":170961301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"9",
                     "name":"九渊神龙"
                  },{
                     "fightPower":672356,
                     "id":170361301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"3",
                     "name":"极地雪人"
                  },{
                     "fightPower":672356,
                     "id":171261301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"12",
                     "name":"圣境玄武"
                  },{
                     "fightPower":672356,
                     "id":171361301,
                     "facadeId":239010042,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"13",
                     "name":"九幽獬豸"
                  },{
                     "fightPower":672356,
                     "id":171161301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"11",
                     "name":"超人汪汪"
                  },{
                     "fightPower":672356,
                     "id":171061301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"10",
                     "name":"绝世貔貅"
                  },{
                     "fightPower":672356,
                     "id":170561301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"5",
                     "name":"千叶灵花"
                  },{
                     "fightPower":672356,
                     "id":171461301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"14",
                     "name":"圣天狻猊"
                  }],
                  "showTitle":1,
                  "playerId":"100",
                  "loading":true,
                  "critical":105,
                  "reHP":30,
                  "rid":"100_r3",
                  "atk":2641818
               },{
                  "phyDef":50004,
                  "mpMax":4819,
                  "uid":"2002",
                  "fightPower":2419319,
                  "usePet":{},
                  "hit":105,
                  "useFuLu":null,
                  "equipments":{
                     "wing":{
                        "part":"wing",
                        "wingFacade":259010001,
                        "inlay":{
                           "0":{
                              "hpMax":569,
                              "type":"feather",
                              "lucky":66,
                              "id":"160000002",
                              "entityId":"prJzVwnpYm4008",
                              "name":"蓝凫之羽"
                           },
                           "1":{
                              "type":"feather",
                              "atk":24,
                              "id":"160000002",
                              "entityId":"pSyudoUZvX4002",
                              "hit":34,
                              "name":"蓝凫之羽"
                           },
                           "2":{
                              "name":"雪鸟之羽",
                              "type":"feather",
                              "entityId":"pH1hyvhptQ4004",
                              "toughness":21,
                              "id":"160000001"
                           }
                        },
                        "id":"150010001",
                        "hole":3,
                        "entityId":"2002_r3_150010001w",
                        "wingSkillId":0,
                        "facades":{"259010001":{"createTime":1538962958174}},
                        "level":1,
                        "name":"燕之翼"
                     },
                     "fashionHelmet":{
                        "entityId":"fr1OXkGBez",
                        "exp":1200,
                        "mpMax":100,
                        "reMP":1,
                        "id":"120203001",
                        "part":"fashionHelmet",
                        "quality":0,
                        "expiredTime":-1,
                        "name":"夏日沙滩幻饰",
                        "type":"fashion",
                        "createTime":1511493407816,
                        "equType":0,
                        "roleConditions":2,
                        "level":0,
                        "baoZhuLv":0
                     },
                     "weapon":{
                        "entityId":"erkx6cHt2vN4019",
                        "gemHole":{},
                        "recastSkill":{},
                        "intensifyExp":0,
                        "level":0,
                        "id":"110002003",
                        "part":"weapon",
                        "quality":0,
                        "injectLevel":0,
                        "atk":6,
                        "type":"equipment",
                        "createTime":1552876949238,
                        "recast":{},
                        "extract":{
                           "level":0,
                           "exp":0
                        },
                        "equType":0,
                        "roleConditions":2,
                        "inlay":{},
                        "name":"禅杖"
                     },
                     "fashionArmor":{
                        "entityId":"fHyg_LoSbTf4003",
                        "exp":7200,
                        "id":"120202012",
                        "part":"fashionArmor",
                        "quality":1,
                        "expiredTime":-1,
                        "name":"通天幻衣",
                        "type":"fashion",
                        "createTime":1524878160004,
                        "hpMax":788,
                        "equType":0,
                        "roleConditions":2,
                        "reHP":4,
                        "level":6,
                        "baoZhuLv":0
                     },
                     "amulet":{
                        "quality":1,
                        "createTime":1526526094022,
                        "mpMax":356.25,
                        "atk":51.25,
                        "level":10,
                        "id":"130010001",
                        "part":"amulet",
                        "growthRate":8,
                        "index":0,
                        "hpMax":512.5,
                        "srValue":0,
                        "type":"amulet",
                        "phyDef":10.25,
                        "fiveElements":[3],
                        "entityId":"2002_r3_130010001_0",
                        "inlay":{},
                        "name":"两仪伞"
                     },
                     "title":{
                        "hpMax":120,
                        "type":"title",
                        "createTime":1552909522069,
                        "mpMax":60,
                        "id":"140015001",
                        "entityId":"2002_r3_140015001t",
                        "part":"title",
                        "reHP":1,
                        "expiredTime":-1,
                        "name":"VIP1"
                     },
                     "helmet":{
                        "entityId":"eS1tUcxb1X4005",
                        "gemHole":{},
                        "recastSkill":{},
                        "intensifyExp":0,
                        "level":0,
                        "id":"110102002",
                        "part":"helmet",
                        "quality":1,
                        "mpMax":46,
                        "injectLevel":0,
                        "type":"equipment",
                        "phyDef":1,
                        "createTime":1526954577338,
                        "recast":{},
                        "extract":{
                           "level":0,
                           "exp":0
                        },
                        "equType":0,
                        "roleConditions":2,
                        "inlay":{},
                        "name":"常悟僧帽"
                     },
                     "pet":{
                        "capacityProgress":{
                           "level":0,
                           "exp":0
                        },
                        "phyDef":225,
                        "facades":{},
                        "hpQualification":1254,
                        "atk":1416,
                        "userName":"2002",
                        "equipments":{"petElf":{
                           "phyDef":0,
                           "exp":0,
                           "petElfAtt":{"petEntityId":"pByGWdZZsZ"},
                           "id":"240010101",
                           "part":"petElf",
                           "hit":0,
                           "hpMax":0,
                           "type":"petElf",
                           "lucky":0,
                           "entityId":"elfBk3jeORxh4034",
                           "reHP":0,
                           "toughness":213,
                           "level":0,
                           "atk":0
                        }},
                        "petEXP":158859,
                        "fightPower":54780,
                        "hit":0,
                        "atkQualification":1374,
                        "lucky":100,
                        "switchAble":1,
                        "quality":4,
                        "skill":{
                           "passivity":{
                              "8201710":2,
                              "8201410":1,
                              "8200910":1,
                              "8201110":1
                           },
                           "horse":{
                              "5101210":1,
                              "5101310":1,
                              "5101110":1
                           },
                           "pet":{
                              "4101120":1,
                              "4101220":1,
                              "4101310":1
                           }
                        },
                        "reHpQualification":1214,
                        "toughness":0,
                        "level":51,
                        "defQualification":1096,
                        "guardian":0,
                        "physical":4,
                        "entityId":"pByGWdZZsZ",
                        "sex":1,
                        "id":170241201,
                        "character":13,
                        "part":"pet",
                        "dodge":0,
                        "boneProgress":{
                           "level":0,
                           "exp":0
                        },
                        "physicalProgress":{
                           "level":0,
                           "exp":0
                        },
                        "hpMax":38789,
                        "type":1,
                        "capacity":4,
                        "aoyiSkill":{
                           "horse":{},
                           "pet":{}
                        },
                        "bone":3,
                        "critical":0,
                        "facadeId":0,
                        "nickName":"",
                        "roost":2,
                        "reHP":69,
                        "showFace":1,
                        "name":"咏月玉兔"
                     }
                  },
                  "showHalo":1,
                  "cost":[],
                  "medical":{},
                  "halo":{},
                  "skill":{
                     "1102080":16,
                     "1202210":1,
                     "1102020":1,
                     "1302210":1,
                     "1102010":1,
                     "1102030":16,
                     "1102610":17,
                     "1202010":1,
                     "1102070":0,
                     "1102040":1,
                     "1302010":1,
                     "1102620":2
                  },
                  "btlCards":[2,4],
                  "baoZhu":{},
                  "entityId":"2002_r3_c0",
                  "btlResult":0,
                  "level":112,
                  "reMP":96,
                  "status":4,
                  "charId":2092,
                  "secretSkill":{"1102610":{
                     "12110001":{
                        "hpMax":997,
                        "equip":0,
                        "lucky":199,
                        "guardian":199,
                        "level":1,
                        "id":"12110001"
                     },
                     "12110002":{
                        "hpMax":997,
                        "equip":0,
                        "lucky":199,
                        "guardian":199,
                        "level":1,
                        "id":"12110002"
                     },
                     "12110003":{
                        "hpMax":997,
                        "equip":1,
                        "lucky":199,
                        "guardian":199,
                        "level":1,
                        "id":"12110003"
                     }
                  }},
                  "name":"2002",
                  "onBtl":[6],
                  "showFashion":1,
                  "exp":9522291,
                  "heart":{
                     "10001":5,
                     "10002":5,
                     "10006":5
                  },
                  "showWing":1,
                  "btlTally":[],
                  "hpMax":101463,
                  "btlPets":[{
                     "fightPower":672356,
                     "id":171461301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"14",
                     "name":"圣天狻猊"
                  },{
                     "fightPower":672356,
                     "id":171261301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"12",
                     "name":"圣境玄武"
                  },{
                     "fightPower":672356,
                     "id":170561301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"5",
                     "name":"千叶灵花"
                  },{
                     "fightPower":672356,
                     "id":170861301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"8",
                     "name":"炽魂圣雀"
                  },{
                     "fightPower":672356,
                     "id":170461301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"4",
                     "name":"大荒年兽"
                  },{
                     "fightPower":672356,
                     "id":170261301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"2",
                     "name":"皎月兔皇"
                  },{
                     "capacityProgress":{
                        "level":0,
                        "exp":0
                     },
                     "phyDef":1414,
                     "facades":{},
                     "hpQualification":1,
                     "atk":10138,
                     "userName":"",
                     "equipments":{"petElf":{
                        "entityId":"elfHAidmesdJ45007",
                        "exp":0,
                        "petElfAtt":{"special":{
                           "hpMax":0,
                           "phyDef":0,
                           "lucky":0,
                           "critical":65,
                           "dodge":65,
                           "hit":0,
                           "reHP":0,
                           "toughness":65,
                           "atk":0
                        }},
                        "id":"240040101",
                        "part":"petElf",
                        "hit":0,
                        "hpMax":0,
                        "type":"petElf",
                        "phyDef":0,
                        "lucky":0,
                        "critical":213,
                        "dodge":213,
                        "reHP":0,
                        "toughness":213,
                        "level":5,
                        "atk":0
                     }},
                     "petEXP":1,
                     "fightPower":672356,
                     "hit":12555,
                     "atkQualification":1,
                     "lucky":8010,
                     "switchAble":1,
                     "quality":6,
                     "skill":{"pet":{
                        "4108320":"11",
                        "4108130":"11",
                        "4108230":"11"
                     }},
                     "reHpQualification":1,
                     "toughness":13279,
                     "level":150,
                     "defQualification":1,
                     "guardian":6453,
                     "physical":1,
                     "entityId":"sys9",
                     "sex":"2",
                     "id":170961301,
                     "character":1,
                     "part":"pet",
                     "dodge":10690,
                     "boneProgress":{
                        "level":0,
                        "exp":0
                     },
                     "physicalProgress":{
                        "level":0,
                        "exp":0
                     },
                     "hpMax":308034,
                     "type":1,
                     "capacity":1,
                     "aoyiSkill":{"pet":{"4108410":11}},
                     "bone":1,
                     "critical":13279,
                     "facadeId":"239010081",
                     "nickName":"",
                     "roost":"2",
                     "reHP":330,
                     "showFace":1,
                     "name":"九渊神龙"
                  },{
                     "fightPower":672356,
                     "id":170361301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"3",
                     "name":"极地雪人"
                  },{
                     "fightPower":672356,
                     "id":171161301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"11",
                     "name":"超人汪汪"
                  },{
                     "fightPower":672356,
                     "id":171561301,
                     "sysPetLv":"11",
                     "entityId":"",
                     "btlPetId":"15",
                     "name":"苍穹蒲牢"
                  }],
                  "showTitle":1,
                  "playerId":"2002",
                  "loading":true,
                  "rid":"2002_r3",
                  "atk":20030
               }],
               "time":20,
               "session":1,
               "btlWin":["100_r3","","2002_r3"],
               "btlStage":1,
               "startBtlTime":0
            }});
            return;
         }
         var _loc3_:String = "room.waitingRoomHandler.changePlayerStatus";
         var _loc2_:RequestVO = new RequestVO(_loc3_,{
            "roomId":this.roomId,
            "status":4
         },null,onSendChangePlayerStatusCallBack);
         _loc2_.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function startLoad2() : void
      {
         clearInterval(_sendLoadingEndInter);
         _sendLoadingEndInter = 0;
         SimpleTextLog.getIns().log2("clearInterval(_sendLoadingEndInter)");
         var _loc2_:WBattleLoading = new WBattleLoading(this.bp);
         _loc2_.addEventListener("event_asset_load_complete",this.onLoadingComplete2);
         var _loc1_:IMediator = facade.retrieveMediator("loadingLayer");
         this.wloading = _loc2_;
      }
      
      protected function onLoadingComplete2(param1:Event) : void
      {
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("petBrawl.onLoadingComplete2");
         }
         clearInterval(_sendLoadingEndInter);
         _sendLoadingEndInter = 0;
         param1.target.removeEventListener("event_asset_load_complete",this.onLoadingComplete);
         if(_isSingle)
         {
            this.onPetPvpBtlChangeState({"message":{
               "startBtlTime":0,
               "btlWin":["100_r3","","2002_r3"],
               "players":[{
                  "status":4,
                  "playerId":"2002",
                  "onBtl":[9],
                  "rid":"2002_r3",
                  "usePet":{},
                  "charId":2092,
                  "btlPets":[{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":171461301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"圣天狻猊"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":170561301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"千叶灵花"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":170361301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"极地雪人"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":170161301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"玄天火马"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":170961301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"九渊神龙"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":171361301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"九幽獬豸"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":171661301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"穹雷狴犴"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":171061301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"绝世貔貅"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":171161301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"超人汪汪"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":170861301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"炽魂圣雀"
                  }],
                  "btlTally":[],
                  "loading":true,
                  "btlTianFu":[260000003],
                  "useFuLu":270000004,
                  "btlResult":0,
                  "cost":[],
                  "btlCards":[2,5],
                  "name":"2002"
               },{
                  "status":4,
                  "playerId":"100",
                  "onBtl":[3],
                  "rid":"100_r3",
                  "usePet":{},
                  "charId":"2093",
                  "btlPets":[{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":170161301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"玄天火马"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":170561301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"千叶灵花"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":171561301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"苍穹蒲牢"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":170761301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"雪魄冰马"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":170661301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"天瑞圣虎"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":171261301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"圣境玄武"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":171361301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"九幽獬豸"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":170861301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"炽魂圣雀"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":170361301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"极地雪人"
                  },{
                     "critical":13279,
                     "mpMax":0,
                     "phyDef":1414,
                     "reHP":330,
                     "atk":10138,
                     "skillLv":"11;11;11",
                     "hit":12555,
                     "rayResist":30,
                     "aoyiSkillLv":11,
                     "petElfSkill":1,
                     "lucky":8010,
                     "power":672356,
                     "dodge":10690,
                     "reMP":0,
                     "toughness":13279,
                     "guardian":6453,
                     "id":170961301,
                     "lightResist":30,
                     "darkResist":30,
                     "hpMax":308034,
                     "type":1,
                     "fireResist":30,
                     "woodResist":30,
                     "waterResist":30,
                     "soilResist":30,
                     "windResist":30,
                     "name":"九渊神龙",
                     "facadeId":239010042
                  }],
                  "btlTally":[],
                  "loading":true,
                  "useFuLu":270000004,
                  "btlTianFu":[260000004],
                  "btlResult":0,
                  "cost":[],
                  "btlCards":[8,9],
                  "name":"100"
               }],
               "btlStage":2,
               "session":1,
               "time":20
            }});
            return;
         }
         if(_finished || !this.bp)
         {
            return;
         }
         sendLoadingEndInter();
         _sendLoadingEndInter = setInterval(sendLoadingEndInter,2000);
         SimpleTextLog.getIns().log2("setInterval_sendLoadingEndInter");
      }
      
      public function sendLoadingEndInter() : void
      {
         var _loc2_:String = "room.petPvpRoomHandler.loadingEnd";
         var _loc1_:RequestVO = new RequestVO(_loc2_,{"roomId":this.roomId},null,onSendloadingEndCallBack);
         _loc1_.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function onSendloadingEndCallBack(param1:Object) : void
      {
         if(param1 && param1.code == 500)
         {
            WaitLayer.Remove();
            clearInterval(_sendLoadingEndInter);
            _sendLoadingEndInter = 0;
            SimpleTextLog.getIns().log2("clearInterval_sendLoadingEndInter");
         }
      }
      
      private function onSendChangePlayerStatusCallBack(param1:Object) : void
      {
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("petBrawl.onSendChangePlayerStatusCallBack",JSON.stringify(param1));
         }
         _isChangePlayerStatus = true;
         if(_isOtherEixt)
         {
            WaitLayer.Remove();
            if(this.wloading)
            {
               this.wloading.destroy();
               this.wloading = null;
            }
            ApplicationFacade.getInstance().sendNotification("LOAD_PETPVP_GAME",null);
            this.exit();
            return;
         }
      }
      
      public function onPlayerChangeStatus(param1:Object) : void
      {
         if(param1.message.status != 3)
         {
            if(param1.message.status == 4)
            {
            }
         }
      }
      
      public function fightEnd(param1:int, param2:Array) : void
      {
         var self:PetBrawlManager;
         var win:int = param1;
         var hps:Array = param2;
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("fightEnd","hps=" + hps);
         }
         if(_finished)
         {
            return;
         }
         if(_end)
         {
            return;
         }
         _end = true;
         CommandModelManager.pause();
         self = this;
         if(self.fightui)
         {
            self.fightui.showStateEfect(win);
         }
         setTimeout(function():void
         {
            var _loc3_:int = 0;
            var _loc2_:String = null;
            var _loc1_:RequestVO = null;
            if(!self.bp)
            {
               return;
            }
            if(self.bp && self.bp.isPetBrawlSee)
            {
               if(self.fightui)
               {
                  self.fightui.destroy();
               }
               self.fightui = null;
               self.play(null,false,self._currId + 1);
            }
            else
            {
               WaitLayer.Show();
               self._isPause = true;
               if(win == 1)
               {
                  _loc3_ = 5;
               }
               else if(win == 2)
               {
                  _loc3_ = 4;
               }
               else if(win == 0)
               {
                  _loc3_ = 2;
               }
               _loc2_ = "room.petPvpRoomHandler.setBtlResult";
               _loc1_ = new RequestVO(_loc2_,{
                  "roomId":self.roomId,
                  "btlResult":_loc3_,
                  "hps":hps
               },null,onSendSetBtlResultCallBack);
               _loc1_.loading = true;
               ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc1_);
               if(self.fightui)
               {
                  self.fightui.showWaitResult();
               }
            }
         },2600);
      }
      
      public function onPetPvpBtlChangeState(param1:Object) : void
      {
         var _loc10_:int = 0;
         var _loc16_:Object = null;
         var _loc2_:IMediator = null;
         var _loc8_:String = null;
         var _loc12_:Number = NaN;
         var _loc11_:* = undefined;
         var _loc3_:int = 0;
         var _loc7_:Array = null;
         var _loc9_:Object = null;
         var _loc13_:Number = NaN;
         _loc12_ = NaN;
         var _loc15_:Object = null;
         var _loc5_:int = 0;
         var _loc17_:PetConfigVO = null;
         var _loc4_:PetUserVO = null;
         var _loc14_:PetElfVo = null;
         var _loc6_:int = 0;
         var _loc19_:* = undefined;
         var _loc18_:UIBattleLayer = null;
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("petBrawl.onPetPvpBtlChangeState",JSON.stringify(param1));
         }
         if(_isPause)
         {
            _isPause = false;
            WaitLayer.Remove();
         }
         if(param1.message.btlStage == 0)
         {
            if(this.wloading)
            {
               this.wloading.destroy();
            }
            this.wloading = null;
            WaitLayer.Remove();
            facade.sendNotification("CLOSE_VIEW");
            ApplicationFacade.getInstance().removeMediator("TownMapMediator");
            facade.sendNotification("CMD_CLOSE_MODULE",null,"closeAllModule");
            facade.removeMediator("petWar");
            if(bp.manObjects.length > 0)
            {
            }
            if(this.fightui)
            {
               this.fightui.destroy();
            }
            clearOldBattle();
            _loc2_ = facade.retrieveMediator("uilayer");
            ui = new PetBrawlUI();
            ui.createWaitBg();
            ui.showRole(param1.message.players);
            _loc2_.getViewComponent().addChild(ui);
            _loc10_ = 0;
            while(_loc10_ < param1.message.players.length)
            {
               _loc16_ = param1.message.players[_loc10_];
               _loc12_ = Number(_loc16_.playerId);
               if(_loc12_ == UserModelManager.getIns().getCurretPlayerInfo().uid)
               {
                  ui.showPet(_loc16_.btlPets,_loc16_.btlCards || [],_loc16_.onBtl || []);
                  ui.showFuluItems(_loc16_.btlTally);
                  _loc11_ = ItemVoManager.getIns().getConfigVoById(1,"PetBattleHelper");
                  _loc3_ = int(_loc11_.fuluUseMaxNum);
                  _loc7_ = _loc16_.cost || [];
                  _loc3_ -= _loc7_.length;
                  ui.showFuluUseMaxNum(_loc3_);
                  _loc8_ = _loc16_.rid;
               }
               if(!bp.userObjects || bp.userObjects.length < param1.message.players.length)
               {
                  _loc9_ = {
                     "charId":_loc16_.charId,
                     "playerId":_loc12_
                  };
                  if(_loc16_.petPvpSeason)
                  {
                     _loc9_.name = _loc16_.name;
                     _loc9_.fightPower = _loc16_.fightPower;
                     _loc9_.petPvpSeason = _loc16_.petPvpSeason;
                  }
                  bp.addUserObject(_loc9_);
               }
               _loc10_++;
            }
            ui.showWaitCountDown(param1.message.time);
            ui.createFightWinView(param1.message.btlWin || [],_loc8_);
         }
         else if(param1.message.btlStage == 1)
         {
            _loc13_ = 0.45;
            ui.showLoading();
            WaitLayer.Show();
            this.bp.users.length = 0;
            bp.clearPetFuLu();
            bp.clearMaster();
            _loc10_ = 0;
            while(_loc10_ < param1.message.players.length)
            {
               _loc16_ = param1.message.players[_loc10_];
               _loc12_ = Number(_loc16_.playerId);
               _loc15_ = _loc16_.btlPets[_loc16_.onBtl[0]];
               _loc5_ = int(_loc15_.id);
               _loc15_.id = _loc15_.charId = _loc5_;
               _loc17_ = ItemVoManager.getIns().getConfigVoById(_loc5_) as PetConfigVO;
               _loc4_ = UserModelManager.getIns().BuildUserVoByObject(_loc15_,_loc10_ == 0 ? 1 : 2,0,"pet",1,"pet",false,false,false,{
                  "resistRatio":_loc13_,
                  "petcg":(param1.message.cg != ModelManager.CurrCg ? param1.message.cg : null)
               }) as PetUserVO;
               _loc4_.userId = _loc12_;
               _loc4_.playerId = _loc12_;
               _loc4_.isMe = _loc10_ == 0;
               _loc4_.campId = _loc10_ + 1;
               _loc4_.hpMax *= CommonConfig.petBattleHpMaxQualificationIndex;
               _loc4_.hp = _loc4_.hpMax;
               _loc4_.isPk = true;
               _loc4_.isPetBrawl = true;
               _loc4_.isPetBrawlMe = _loc12_ == UserModelManager.getIns().getCurretPlayerInfo().uid;
               bp.addUservo(_loc4_,false);
               if(_loc15_.equipments && _loc15_.equipments.petElf)
               {
                  _loc14_ = ItemVoManager.getIns().getConfigVoById(_loc15_.equipments.petElf.id,"PetElf") as PetElfVo;
                  if(!_loc14_)
                  {
                     CreateComponent.createAutoWarnBar("找不到petelf:" + _loc15_.equipments.petElf.id);
                     throw new Error("找不到petelf:" + _loc15_.equipments.petElf.id);
                  }
               }
               _loc6_ = 0;
               while(_loc6_ < ResistType.Types.length)
               {
                  _loc19_ = ResistType.Types[_loc6_];
                  if(_loc19_)
                  {
                     if(_loc15_.hasOwnProperty(_loc19_))
                     {
                        var _loc20_:§--UNKNOWN--§ = _loc19_;
                        var _loc21_:Number = _loc4_[_loc20_] + Math.round(_loc15_[_loc19_] * _loc13_);
                        _loc4_[_loc20_] = _loc21_;
                     }
                  }
                  _loc6_++;
               }
               bp.addMaster(_loc16_);
               bp.takePetFuLu(_loc12_,_loc16_.useFuLu);
               bp.addPetTianFu(_loc12_,_loc16_.btlTianFu);
               _loc4_.traceProperty();
               _loc10_++;
            }
            startLoad2();
         }
         else if(param1.message.btlStage == 2)
         {
            if(ui)
            {
               ui.destroy();
            }
            ui = null;
            clearInterval(_sendLoadingEndInter);
            _sendLoadingEndInter = 0;
            SimpleTextLog.getIns().log2("clearInterval_sendLoadingEndInter");
            EventManager.on("battle_start",this.on_event_enter_battle);
            WaitLayer.Remove();
            this.bp.isOver = false;
            this.bp.addTime(-2147483647);
            BattleModelManager.getIns().setCurrentLevelInfo(this.bp);
            ApplicationFacade.getInstance().sendNotification("CMD_WANT_GO_WHERE",null,"battle");
            GameData.playerIsInTown = false;
            ApplicationFacade.getInstance().sendNotification("cmdCreateBattle",this.bp);
            _loc18_ = ApplicationFacade.getInstance().retrieveMediator("UIBattleLayerMediator").getViewComponent() as UIBattleLayer;
            this.fightui = new PetBrawlUI();
            this.fightui.createFightView(param1);
            _loc18_.addChild(this.fightui);
         }
      }
      
      private function on_event_enter_battle() : void
      {
         var _loc4_:UIBattleLayer = null;
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         if(ui)
         {
            ui.destroy();
         }
         EventManager.off("battle_start",this.on_event_enter_battle);
         if(this.wloading)
         {
            this.wloading.destroy();
         }
         this.wloading = null;
         if(this.bp && this.bp.isPetBrawlSee)
         {
            _loc4_ = ApplicationFacade.getInstance().retrieveMediator("UIBattleLayerMediator").getViewComponent() as UIBattleLayer;
            this.fightui = new PetBrawlUI();
            _loc4_.addChild(this.fightui);
            if(bp.otherData.btlWin)
            {
               this.fightui.createFightWinView(bp.otherData.btlWin,bp.otherData.playerList[0]);
            }
            _loc1_ = bp.otherData.btlInfo;
            _loc2_ = [-1,-1];
            if(_loc1_[0].useFuLu is Array)
            {
               _loc2_[1] = _loc1_[0].useFuLu[0];
            }
            else
            {
               _loc2_[1] = _loc1_[0].useFuLu;
            }
            if(_loc1_[0].btlTianFu is Array)
            {
               _loc2_[0] = _loc1_[0].btlTianFu[0];
            }
            else
            {
               _loc2_[0] = _loc1_[0].btlTianFu;
            }
            _loc3_ = [-1,-1];
            if(_loc1_[1].useFuLu is Array)
            {
               _loc3_[1] = _loc1_[1].useFuLu[0];
            }
            else
            {
               _loc3_[1] = _loc1_[1].useFuLu;
            }
            if(_loc1_[1].btlTianFu is Array)
            {
               _loc3_[0] = _loc1_[1].btlTianFu[0];
            }
            else
            {
               _loc3_[0] = _loc1_[1].btlTianFu;
            }
            this.fightui.createFightUseFUIcon(_loc2_,_loc3_);
         }
      }
      
      private function onCreate(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         if(param1.code == 200)
         {
            _createResponse = param1;
            ismuli = param1.isOnline;
            if(!ismuli)
            {
               _loc3_ = int(param1.dungeonId);
               _loc2_ = param1.userdata;
               param1.message = {"playerInfos":[_loc2_]};
               CommandModelManager.goToBattle(_loc3_,1,ismuli,1,param1);
            }
         }
         else if(this.istoNext)
         {
            facade.sendNotification("nfLoadingAssetscomplete");
            this.onExit(null);
         }
      }
      
      private function onExit(param1:Object) : void
      {
      }
      
      public function setPetOnOff(param1:int, param2:Boolean, param3:*) : void
      {
         var _loc5_:String = "room.petPvpRoomHandler.setPetPvpWaitPet";
         var _loc4_:RequestVO = new RequestVO(_loc5_,{
            "roomId":this.roomId,
            "index":param1
         },null,param3);
         _loc4_.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc4_);
      }
      
      private function onSendSetBtlResultCallBack(param1:Object) : void
      {
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("petBrawl.onSendSetBtlResultCallBack",JSON.stringify(param1));
         }
         if(param1.code != 200)
         {
         }
         if(_isSingle)
         {
            onLoadingComplete(null);
         }
      }
      
      public function delPetPvpCard(param1:int, param2:Function) : void
      {
         var _loc4_:String = "room.petPvpRoomHandler.delPetPvpCard";
         var _loc3_:RequestVO = new RequestVO(_loc4_,{
            "roomId":this.roomId,
            "index":param1
         },null,param2);
         _loc3_.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc3_);
      }
      
      public function setPetPvpWaitFuLu(param1:int, param2:Boolean, param3:Function) : void
      {
         var _loc5_:String = "room.petPvpRoomHandler.setPetPvpWaitFuLu";
         var _loc4_:RequestVO = new RequestVO(_loc5_,{
            "roomId":this.roomId,
            "fulu":param1,
            "putOn":param2
         },null,param3);
         _loc4_.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc4_);
      }
      
      private function clearOldBattle() : void
      {
         var _loc1_:GateWayParam = new GateWayParam(4,-1,null,false);
         CommandModelManager.exitBattle(_loc1_);
         BattleModelManager.getIns().removePetBrawlResource();
      }
      
      private function createSettle(param1:Object, param2:Object) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         if(!param1.petPvpSeason)
         {
            CreateComponent.createAutoWarnBar("!response.petPvpSeason");
            param1.petPvpSeason = {};
         }
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            if(param2[_loc6_].playerId == UserModelManager.getIns().getCurretPlayerInfo().uid)
            {
               param2[_loc6_].isme = true;
               param2[_loc6_].petPvpSeason = param1.petPvpSeason;
               param2[_loc6_].addScore = param1.addScore;
            }
            else
            {
               param2[_loc6_].addScore = param1.addScore * -1;
            }
            _loc6_++;
         }
         _loc5_ = 0;
         while(_loc5_ < param2.length)
         {
            _loc4_ = param2[_loc5_];
            if(param2[_loc5_].isme)
            {
               param2.splice(_loc5_,1);
               param2.unshift(_loc4_);
               break;
            }
            _loc5_++;
         }
         _settleUI = new PetBrawlUI();
         _settleUI.showSettle(param1,param2);
         var _loc3_:IMediator = facade.retrieveMediator("uilayer");
         _loc3_.getViewComponent().addChild(_settleUI);
      }
      
      public function exit(param1:int = -1) : void
      {
         if(_settleUI)
         {
            _settleUI.destroy();
            _settleUI = null;
         }
         if(fightui)
         {
            fightui.destroy();
            fightui = null;
         }
         if(ui)
         {
            ui.destroy();
            ui = null;
         }
         this.bp = null;
         _finished = false;
         _isPause = false;
         clearInterval(_sendLoadingEndInter);
         _sendLoadingEndInter = 0;
         SimpleTextLog.getIns().log2("clearInterval_sendLoadingEndInter");
         CommandModelManager.exitBattle();
         CommandModelManager.gtoToLastTown(param1);
      }
      
      public function playVideo(param1:String = "100_r3_rebirth_suc") : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:RequestVO = new RequestVO("copyReport.copyReportHandler.getReport",{"reportId":param1});
         _loc2_.alwaycallBackFunc = onGetRepot;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function onGetRepot(param1:Object) : void
      {
         var res:Object = param1;
         var error:Boolean = false;
         if(res.code == 200)
         {
            if(res.hasOwnProperty("report"))
            {
               if(res.report.hasOwnProperty("cg"))
               {
                  CGModelManager.isUse = res.report.cg != ModelManager.CurrCg;
                  if(CGModelManager.isUse && !CGModelManager.getIns().hasCg(res.report.cg))
                  {
                     ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",[0,0,0]);
                     CGModelManager.getIns().loadCg(res.report.cg,function():void
                     {
                        play(res,CGModelManager.isUse,1);
                     });
                     return;
                  }
               }
            }
         }
         if(error)
         {
            CreateComponent.createAutoWarnBar("已过期！");
            return;
         }
         if(res.code == 200)
         {
            _json = null;
            this.play(res,CGModelManager.isUse,1);
         }
         else
         {
            CreateComponent.createAutoWarnBar("已过期！");
         }
      }
      
      public function play(param1:Object, param2:Boolean, param3:int) : void
      {
         var _loc18_:int = 0;
         var _loc4_:IMediator = null;
         var _loc23_:* = undefined;
         var _loc21_:Object = null;
         var _loc16_:Number = NaN;
         var _loc17_:Object = null;
         var _loc10_:int = 0;
         var _loc9_:Object = null;
         var _loc8_:int = 0;
         var _loc22_:PetConfigVO = null;
         var _loc7_:PetUserVO = null;
         var _loc11_:int = 0;
         var _loc24_:* = undefined;
         if(!_json && param1)
         {
            _json = param1;
         }
         this._currId = param3;
         if(!_json.report.report.btlSeasson[param3])
         {
            this._settleUI = new PetBrawlUI();
            _loc18_ = 0;
            if(_json.report.report.win == _json.report.report.playerList[0])
            {
               _loc18_ = 1;
            }
            if(!_json.report.report.win)
            {
               _loc18_ = 3;
            }
            this._settleUI.showVideoSettle({"winType":_loc18_},_json.report.report.userDataInfo);
            _loc4_ = facade.retrieveMediator("uilayer");
            _loc4_.getViewComponent().addChild(_settleUI);
            return;
         }
         CommandModelManager.exitBattle();
         var _loc6_:Array = _json.report.report.btlSeasson[param3].btlInfo;
         var _loc12_:int = 0;
         var _loc14_:Number = Number(_json.report.dungeonId || 2000101);
         var _loc19_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc14_);
         if(_loc19_.isPetBrawl() == false)
         {
            return;
         }
         this.bp = new BattleLevelParam(_loc19_,1,false,false,null);
         this.bp.isPetBrawl = true;
         this.bp.isPetBrawlSee = true;
         this.bp.users.length = 0;
         this.setLevelParamOtherData(this.bp);
         var _loc15_:Number = 0.45;
         if(bp.masters.length == 0)
         {
         }
         _loc12_ = 0;
         while(_loc12_ < _loc6_.length)
         {
            _loc21_ = _loc6_[_loc12_];
            _loc17_ = _loc21_.onBtl;
            _loc10_ = 0;
            while(_loc10_ < _json.report.report.userDataInfo.length)
            {
               _loc9_ = _json.report.report.userDataInfo[_loc10_];
               if(_loc9_.rid == _loc21_.rid)
               {
                  this.bp.addMaster(_loc9_);
                  this.bp.addManObject({"charId":_loc9_.charId});
                  _loc16_ = Number(_loc9_.playerId);
               }
               if(!_loc23_)
               {
                  _loc23_ = _loc9_.playerId;
               }
               _loc10_++;
            }
            if(!_loc17_)
            {
               SimpleTextLog.getIns().log2("没上阵宠物，进入下一场");
               play(null,false,this._currId + 1);
               return;
            }
            _loc8_ = int(_loc17_.id);
            _loc17_.id = _loc17_.charId = _loc8_;
            _loc22_ = ItemVoManager.getIns().getConfigVoById(_loc8_) as PetConfigVO;
            _loc7_ = UserModelManager.getIns().BuildUserVoByObject(_loc17_,_loc12_ == 0 ? 1 : 2,0,"pet",1,"pet",false,false,false,{
               "resistRatio":_loc15_,
               "petcg":(_json.report.cg != ModelManager.CurrCg ? _json.report.cg : null)
            }) as PetUserVO;
            _loc7_.userId = _loc16_;
            _loc7_.playerId = _loc16_;
            _loc7_.rid = _loc21_.rid;
            _loc7_.isMe = _loc12_ == 0;
            _loc7_.campId = _loc12_ + 1;
            _loc7_.isPk = true;
            _loc7_.isPetBrawl = true;
            _loc7_.isPetBrawlMe = _loc23_ == _loc16_;
            _loc7_.hpMax *= CommonConfig.petBattleHpMaxQualificationIndex;
            _loc7_.hp = _loc7_.hpMax;
            bp.addUservo(_loc7_,false);
            _loc11_ = 0;
            while(_loc11_ < ResistType.Types.length)
            {
               _loc24_ = ResistType.Types[_loc11_];
               if(_loc24_)
               {
                  if(_loc17_.hasOwnProperty(_loc24_))
                  {
                     var _loc25_:§--UNKNOWN--§ = _loc24_;
                     var _loc26_:Number = _loc7_[_loc25_] + Math.round(_loc17_[_loc24_] * _loc15_);
                     _loc7_[_loc25_] = _loc26_;
                  }
               }
               _loc11_++;
            }
            bp.takePetFuLu(_loc16_,_loc21_.useFuLu);
            bp.addPetTianFu(_loc16_,_loc21_.btlTianFu);
            bp.otherData;
            _loc7_.traceProperty();
            _loc12_++;
         }
         if(!bp.otherData)
         {
            bp.otherData = {};
         }
         bp.otherData.btlInfo = _loc6_;
         bp.otherData.playerList = _json.report.report.playerList;
         if(!bp.otherData.btlWin && param3 > 0)
         {
            bp.otherData.btlWin = _json.report.report.btlWin.slice(0,param3 - 1);
         }
         var _loc13_:WBattleLoading = new WBattleLoading(this.bp);
         _loc13_.addEventListener("event_asset_load_complete",this.onLoadingCompleteByVideo);
         var _loc20_:Sprite = _loc13_.createLoadingView();
         _loc20_.x = 940 / 2;
         _loc20_.y = 590 / 2;
         var _loc5_:IMediator = facade.retrieveMediator("loadingLayer");
         _loc5_.getViewComponent().addChild(_loc20_);
         this.wloading = _loc13_;
         CommandModelManager.resume();
      }
      
      private function setLevelParamOtherData(param1:BattleLevelParam) : void
      {
         var _loc2_:Object = ItemVoManager.getIns().getConfigVoById(1,"PetBattleHelper");
         param1.totalTime = _loc2_.battleTime - 3;
         param1.otherData = {
            "kuanBao":{
               "frame":(param1.totalTime - _loc2_.rageTime + 3) * 30,
               "buffs":_loc2_.rageBuffIds.split(";")
            },
            "startBuffIds":[]
         };
         SimpleTextLog.getIns().log("PetBattleHelper",_loc2_,"v.startBuffIds",_loc2_.startBuffIds);
         if(_loc2_.startBuffIds)
         {
            param1.otherData.startBuffIds = _loc2_.startBuffIds.split(";");
         }
      }
      
      protected function onLoadingCompleteByVideo(param1:Event) : void
      {
         EventManager.on("battle_start",this.on_event_enter_battle);
         this.bp.isOver = false;
         this.bp.addTime(-2147483647);
         BattleModelManager.getIns().setCurrentLevelInfo(this.bp);
         ApplicationFacade.getInstance().sendNotification("CMD_WANT_GO_WHERE",null,"battle");
         GameData.playerIsInTown = false;
         ApplicationFacade.getInstance().sendNotification("cmdCreateBattle",this.bp);
      }
      
      public function showKuanBao() : void
      {
         if(this.fightui)
         {
            this.fightui.showKuanBao();
         }
      }
   }
}

