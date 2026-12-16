package controllers
{
   import models.managers.BattleModelManager;
   import models.vo.BattleLevelParam;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.container.TownBattleMap;
   import viewers.container.TownBattleMapMediator;
   
   public class CreateTownCityCmd extends ModuleCommand
   {
      
      public function CreateTownCityCmd()
      {
         super();
         "CMD_CREATE_TOWN_CITY";
      }
      
      override public function execute(param1:INotification) : void
      {
         BattleModelManager.getIns().init();
         var _loc2_:BattleLevelParam = param1.getBody() as BattleLevelParam;
         var _loc3_:TownBattleMap = new TownBattleMap(_loc2_);
         facade.registerMediator(new TownBattleMapMediator(_loc3_));
         getGameLayer().addChild(_loc3_);
         getGame().AddBattle(_loc3_);
      }
   }
}

