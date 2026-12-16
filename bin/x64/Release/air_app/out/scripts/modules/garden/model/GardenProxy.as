package modules.garden.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.proxys.RequestProxy;
   import models.vo.module.GardenVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import modules.utils.time.TimeFactory;
   import org.moon.basic.BasicUI;
   
   public class GardenProxy extends RequestProxy
   {
      
      public static const NAME:String = "GardenProxy";
      
      public static var fertiTime:Number = 0;
      
      private static var gardenOwnVo:GardenOwnVo;
      
      private var dataLog:Object;
      
      private var dataList:Object;
      
      public function GardenProxy(param1:String = null, param2:Object = null)
      {
         super("GardenProxy",param2);
      }
      
      public static function get gardenConfigVo() : GardenVo
      {
         return ItemVoManager.getIns().getConfigVoById(1,"Garden") as GardenVo;
      }
      
      public static function get gardenSeverVo() : GardenOwnVo
      {
         return gardenOwnVo;
      }
      
      public function getInfo(param1:Object) : void
      {
         sendMessage("scene.gardenHandler.getGardenInfo",getInfoBack,param1);
      }
      
      private function getInfoBack(param1:Object) : void
      {
         gardenOwnVo = new GardenOwnVo();
         updateSoil(param1);
      }
      
      public function sow(param1:Object) : void
      {
         sendMessage("scene.gardenHandler.sow",sowBack,param1);
      }
      
      private function sowBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         updateSoil(param1);
         playEffect();
      }
      
      public function pick(param1:Object) : void
      {
         sendMessage("scene.gardenHandler.pick",pickBack,param1,pickFail);
      }
      
      private function pickFail(param1:Object) : void
      {
         trace(param1);
      }
      
      private function pickBack(param1:Object) : void
      {
         updateSoil(param1);
         facade.sendNotification("PLAY_PICK_ACTION");
         setTimeout(delayFun,500,param1);
         playEffect();
      }
      
      public function uproot(param1:Object) : void
      {
         sendMessage("scene.gardenHandler.uproot",uprootBack,param1);
      }
      
      private function uprootBack(param1:Object) : void
      {
         facade.sendNotification("REMOVE_PLANT");
         updateSoil(param1);
      }
      
      public function water(param1:Object) : void
      {
         sendMessage("scene.gardenHandler.water",waterBack,param1);
      }
      
      private function waterBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         updateSoil(param1);
         playEffect();
         alert(339);
      }
      
      public function fertiTotal(param1:Array) : void
      {
         var name:String;
         var param:Object;
         var array:Array = param1;
         var send:* = function():void
         {
            param = array.shift();
            sendMessage("scene.gardenHandler.fertilization",succeed,param,fail);
         };
         var succeed:* = function(param1:*):void
         {
            updateSoil(param1);
            facade.sendNotification("PLAY_PICK_ACTION",param);
            facade.sendNotification("CMD_CONSUME_ITEM",param1);
            facade.sendNotification("CMD_GIVE_ITEM",param1);
            var _loc3_:Object = param1.give[0];
            var _loc2_:PropVo = ItemVoManager.getIns().getPropVoById(_loc3_.id);
            name = _loc2_.name;
            GardenProxy.fertiTime = setTimeout(next,1200);
         };
         var next:* = function():void
         {
            alert(0,"恭喜获得：" + name);
            if(array.length > 0)
            {
               send();
            }
            else
            {
               fail({"code":500});
            }
         };
         var fail:* = function(param1:Object):void
         {
            if(param1.code != 200)
            {
               GameData.stage.removeChild(cover);
               facade.sendNotification("JIAO_FAIL");
            }
         };
         var cover:Sprite = BasicUI.getRect(GameData.STAGE_WIDTH,GameData.STAGE_HEIGHT,0,0,0,0.05);
         cover.name = "cover";
         GameData.stage.addChild(cover);
         send();
      }
      
      public function fertilization(param1:Object) : void
      {
         sendMessage("scene.gardenHandler.fertilization",fertilizationBack,param1,null,fertFailBack);
      }
      
      private function fertilizationBack(param1:Object) : void
      {
         updateSoil(param1);
         facade.sendNotification("PLAY_PICK_ACTION");
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         setTimeout(delayFun,500,param1);
         playEffect();
      }
      
      private function fertFailBack(param1:Object) : void
      {
         trace(param1);
      }
      
      public function ripe(param1:Object) : void
      {
         sendMessage("scene.gardenHandler.matureWithTicket",ripeBack,param1);
      }
      
      private function ripeBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         updateSoil(param1);
         playEffect();
      }
      
      public function log(param1:Object) : void
      {
         if(getTimerCountDown("dataLog",countdown).time == countdown)
         {
            sendMessage("garden.gardenLog.getLog",logBack,param1);
         }
         else
         {
            logBack(dataLog);
         }
      }
      
      private function logBack(param1:Object) : void
      {
         dataLog = param1;
         facade.sendNotification("garden.gardenLog.getLog",param1);
      }
      
      public function list(param1:Object) : void
      {
         if(getTimerCountDown("dataList",countdown).time == countdown)
         {
            sendMessage("scene.gardenHandler.getGardenSimpleInfo",listBack,param1);
         }
         else
         {
            listBack(dataList);
         }
      }
      
      private function listBack(param1:Object) : void
      {
         dataList = param1;
         facade.sendNotification("scene.gardenHandler.getGardenSimpleInfo",param1);
      }
      
      public function hisGardenInfo(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Array = UnionManager.getIns().myUnionInfo.unionMemberVos;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.uid == param1.uid)
            {
               sendMessage("scene.gardenHandler.getFriendGardenInfo",hisGardenInfoBack,param1);
               return;
            }
            _loc4_++;
         }
         this.alert(1013);
      }
      
      private function hisGardenInfoBack(param1:Object) : void
      {
         getInfoBack(param1);
      }
      
      public function activeSoil(param1:Object) : void
      {
         sendMessage("scene.gardenHandler.activeSoil",activeSoilBack,param1);
      }
      
      private function activeSoilBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         updateSoil(param1);
      }
      
      private function playEffect() : void
      {
         facade.sendNotification("PLAY_EFFECT");
      }
      
      private function updateSoil(param1:Object) : void
      {
         GameData.serverTime = param1.garden.serverTime;
         gardenOwnVo.buildFromObject(param1.garden);
         facade.sendNotification("UPDATE_GARDENINFO",gardenOwnVo);
      }
      
      private function delayFun(param1:Object) : void
      {
         var _loc2_:int = 0;
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         if(param1.give)
         {
            _loc2_ = int(param1.give[0].subType);
            this.alert(0,"恭喜获得：" + ItemVoManager.getIns().getPropName(_loc2_));
         }
      }
      
      override public function onRemove() : void
      {
         TimeFactory.getIns().removeTime("dataLog");
         TimeFactory.getIns().removeTime("dataList");
         gardenOwnVo = null;
      }
      
      public function setProtect(param1:Object) : void
      {
         sendMessage("scene.gardenHandler.gardenProtect",setProtectBack,param1);
      }
      
      private function setProtectBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         EveryWeekSetting.getIns().initData(param1);
         updateSoil(param1);
      }
   }
}

