package controllers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.wdcgame.net.SimulateServerFrame;
   import com.wdcgame.net.vo.AssetVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.EventManager;
   import flash.display.Sprite;
   import localfix.StageTrace;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.vo.BattleLevelParam;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.container.BattleMap;
   import viewers.container.BattleMapMediator;
   import viewers.container.layers.BattleTopLayer;
   import viewers.container.layers.BattleTopLayerMediator;
   import viewers.container.layers.UIBattleLayer;
   import viewers.container.layers.UIBattleLayerMediator;
   import viewers.container.layers.UnionBossUIBattleLayer;
   import viewers.container.layers.UnionUIBattleLayerMediator;
   import viewers.container.layers.WorldBossUIBattleLayer;
   import viewers.container.layers.WorldUIBattleLayerMediator;
   import viewers.container.uis.ReportPVPView;
   
   public class CreateBattleCmd extends ModuleCommand
   {
      
      public function CreateBattleCmd()
      {
         super();
         "cmdCreateBattle";
      }
      
      override public function execute(param1:INotification) : void
      {
         StageTrace.phase("scene.create.execute");
         var _loc8_:Vector.<GameObject> = undefined;
         var _loc4_:String = null;
         var _loc12_:int = 0;
         var _loc6_:UnionBossUIBattleLayer = null;
         var _loc5_:WorldBossUIBattleLayer = null;
         SimpleTextLog.getIns().log("Const.CMD_CREATE_BATTLE");
         if(GameFrame.current.isPaused)
         {
            CommandModelManager.resume();
         }
         BattleModelManager.getIns().init();
         GameFrame.current.Clear();
         SimpleTextLog.getIns().clear();
         SimulateServerFrame.destroyIns();
         ReportPVPView.HasReport = false;
         ManCreateManager.getIns().init();
         if(GameData.isRelease == false)
         {
            if(GameObject.getAllObjs().length > 0)
            {
               _loc8_ = GameObject.getAllObjs();
               _loc4_ = "内网报：发现界面残留对像:" + _loc8_.length;
               _loc12_ = 0;
               while(_loc12_ < _loc8_.length)
               {
                  _loc4_ += _loc8_[_loc12_].name + "@";
                  _loc12_++;
               }
               throw new Error(_loc4_);
            }
         }
         var _loc3_:BattleMap = new BattleMap(param1.getBody());
         facade.registerMediator(new BattleMapMediator(_loc3_));
         getGameLayer().addChild(_loc3_);
         getGame().AddBattle(_loc3_);
         GameFrame.stage.focus = null;
         var _loc10_:BattleLevelParam = param1.getBody() as BattleLevelParam;
         var _loc7_:Vector.<AssetVO> = new Vector.<AssetVO>();
         _loc7_.push(ResourceManager.getIns().getAssetVO("mission"));
         var _loc11_:UIBattleLayer = new UIBattleLayer(_loc7_,getGameLayer() as Sprite,0,0);
         facade.registerMediator(new UIBattleLayerMediator(_loc11_));
         if(_loc10_.isUnionBoss)
         {
            _loc7_.length = 0;
            _loc7_.push(ResourceManager.getIns().getAssetVO("unionBossBattle"));
            _loc6_ = new UnionBossUIBattleLayer(_loc7_,getUILayer() as Sprite,0,0);
            facade.registerMediator(new UnionUIBattleLayerMediator(_loc6_));
            facade.sendNotification("SHOW_TASK_NAVIGATE",false);
         }
         else if(_loc10_.isWorldBoss)
         {
            _loc7_.length = 0;
            _loc7_.push(ResourceManager.getIns().getAssetVO("unionBossBattle"));
            _loc5_ = new WorldBossUIBattleLayer(_loc7_,getUILayer() as Sprite,0,0);
            facade.registerMediator(new WorldUIBattleLayerMediator(_loc5_));
            facade.sendNotification("SHOW_TASK_NAVIGATE",false);
         }
         _loc7_.length = 0;
         _loc7_.push(ResourceManager.getIns().getAssetVO("mission2"));
         var _loc2_:BattleTopLayer = new BattleTopLayer(_loc7_,getGameLayer() as Sprite);
         facade.registerMediator(new BattleTopLayerMediator(_loc2_));
         var _loc9_:LevelRecordVO = LevelModelManager.getIns().getRecordById(_loc10_.Config.id);
         if(_loc9_)
         {
            _loc9_.dailyFight();
         }
         EventManager.emit("event_enter_battle");
      }
   }
}

