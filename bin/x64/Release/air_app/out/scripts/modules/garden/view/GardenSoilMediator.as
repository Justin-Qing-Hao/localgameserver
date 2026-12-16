package modules.garden.view
{
   import flash.display.Sprite;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.constants.Const;
   import models.vo.module.ItemVoManager;
   import modules.EventMediator;
   import modules.garden.model.GardenProxy;
   import modules.utils.CancelButtonView;
   import org.moon.WarnBar;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GardenSoilMediator extends EventMediator
   {
      
      private var viewer:GardenSoilView = new GardenSoilView();
      
      private var proxy:GardenProxy;
      
      private var allParams:Array;
      
      private var cancelButton:CancelButtonView;
      
      private var cover:Sprite;
      
      public function GardenSoilMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         proxy = facade.retrieveProxy("GardenProxy") as GardenProxy;
         viewer.newAddEventListener("event-click",onClick);
         cancelButton = new CancelButtonView(532,462);
         cancelButton.newAddEventListener(Const.CANCEL_BATCH,onCancel);
         cancelButton.changeSkin(viewer.getMovieClip("btnCancel"));
         updateMyInfo();
         cover = BasicUI.getRect(GameData.STAGE_WIDTH,GameData.STAGE_HEIGHT,0,0,0,0);
         cover.name = "cover";
      }
      
      protected function onCancel(param1:MoonEvent = null) : void
      {
         cancelButton.removeFromParent();
         clearTimeout(GardenProxy.fertiTime);
         var _loc2_:Sprite = GameData.stage.getChildByName("cover") as Sprite;
         if(_loc2_)
         {
            GameData.stage.removeChild(_loc2_);
         }
      }
      
      private function updateMyInfo() : void
      {
         proxy.getInfo({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var warnBar:WarnBar;
         var btnName:String = param1;
         switch(btnName)
         {
            case "btn_clear":
               warnBar = viewer.getWarnBar();
               warnBar.backFunction = function():void
               {
                  allParams = viewer.clearDatas;
                  if(allParams.length > 0)
                  {
                     viewer.addCover(allParams.length / 2);
                     startClear();
                  }
               };
               break;
            case "btn_fertiTotal":
               proxy.againSure(1189).backFunction = function():void
               {
                  proxy.fertiTotal(viewer.allFertiTotals);
                  GameData.stage.addChild(cancelButton);
               };
               break;
            case "btn_pick":
               allParams = viewer.allPicks;
               viewer.addCover(allParams.length * 2);
               startPick();
         }
      }
      
      protected function startClear() : void
      {
         var _loc1_:Object = null;
         if(allParams.length > 0)
         {
            _loc1_ = allParams.shift();
            proxy.uproot(_loc1_);
            setTimeout(startClear,500);
         }
      }
      
      protected function startPick() : void
      {
         var _loc1_:Object = null;
         if(allParams.length > 0)
         {
            _loc1_ = allParams.shift();
            viewer.setSoil(_loc1_);
            proxy.pick(_loc1_);
            setTimeout(startPick,2000);
            if(!container.getChildByName("cover") && allParams.length > 0)
            {
               container.addChild(cover);
            }
         }
         else if(container.getChildByName("cover"))
         {
            container.removeChild(cover);
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var tips:String;
         var e:MoonEvent = param1;
         var param:Object = e.data.param;
         switch(e.data.type)
         {
            case "bag":
               facade.sendNotification("GARDEN_BAG_OPEN",e.data.soilIndex);
               break;
            case "ripe":
               proxy.ripe(param);
               break;
            case "pick":
               proxy.pick(param);
               break;
            case "water":
               if(viewer.water > 0)
               {
                  proxy.water(param);
               }
               else
               {
                  viewer.alert(0,"仙露已用完，请明天再来浇灌。");
               }
               break;
            case "uproot":
               if(!viewer.currentSoil.isRemove)
               {
                  viewer.alert(0,"有成熟的未采摘！");
                  return;
               }
               viewer.againSure(342).backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     proxy.uproot(param);
                  };
               })();
               break;
            case "fertilization":
               tips = ItemVoManager.getIns().getTipIdAndReplaces(343,"num",viewer.currentSoil.fertilizerData);
               viewer.againSure(0,tips).backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     proxy.fertilization(param);
                  };
               })();
               break;
            case "active":
               proxy.activeSoil(e.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_GARDENINFO","PLAY_PICK_ACTION","REMOVE_PLANT","PLAY_EFFECT","CMD_GIVE_ITEM","JIAO_FAIL"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_GARDENINFO":
               viewer.setData(param1.getBody());
               break;
            case "PLAY_PICK_ACTION":
               viewer.selectSoil(param1.getBody());
               viewer.addCover();
               viewer.playAction();
               break;
            case "REMOVE_PLANT":
               viewer.removeData();
               break;
            case "CMD_GIVE_ITEM":
               viewer.removeCover();
               viewer.updateMoney();
               break;
            case "PLAY_EFFECT":
               viewer.playEffect();
               break;
            case "JIAO_FAIL":
               this.onCancel();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

