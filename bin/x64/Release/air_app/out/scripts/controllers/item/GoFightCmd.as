package controllers.item
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import models.constants.Const;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.DungeonHelperVo;
   import models.vo.module.DungeonTreasureShareVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GoFightCmd extends SimpleCommand
   {
      
      public function GoFightCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:DungeonHelperVo = null;
         Const.CMD_GO_FIGHT;
         var _loc2_:int = int(param1.getBody());
         if(ItemVoManager.getIns().hasConfigVoById(_loc2_,"DungeonHelper"))
         {
            _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"DungeonHelper") as DungeonHelperVo;
            if(_loc3_.openModule != "-1")
            {
               facade.sendNotification("CLOSE_MODULE");
               facade.sendNotification("CMD_CREATE_MODULE",null,_loc3_.openModule);
            }
            else
            {
               goToBattle(_loc2_);
            }
         }
         else
         {
            goToBattle(_loc2_);
         }
      }
      
      public function goToBattle(param1:int) : void
      {
         var _loc2_:Object = null;
         var _loc3_:LevelConfigVO = null;
         var _loc4_:DungeonTreasureShareVo = ItemVoManager.getIns().getDungeonTreasureShareByDungeonId(param1);
         if(_loc4_ && _loc4_.openModule != "-1")
         {
            facade.sendNotification("CLOSE_MODULE");
            _loc2_ = null;
            if(_loc4_.openModule == "createTeam")
            {
               _loc2_ = 1;
            }
            facade.sendNotification("CMD_CREATE_MODULE",_loc2_,_loc4_.openModule);
            return;
         }
         if(ItemVoManager.getIns().isLevelNum(param1))
         {
            _loc3_ = LevelModelManager.getIns().getLevelByID(param1);
            if(_loc3_.isTownCity)
            {
               if(UserModelManager.getIns().getLastEnterTown().bId == param1)
               {
                  return;
               }
               CommandModelManager.exitBattle();
               CommandModelManager.goToTown(5);
            }
            else
            {
               CommandModelManager.goToBattle(param1,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
            }
            facade.sendNotification("CLOSE_MODULE");
         }
         else
         {
            CreateComponent.createAutoWarnBar("",3,184);
         }
      }
   }
}

