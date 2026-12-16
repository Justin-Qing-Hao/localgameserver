package modules.treeKing.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.Sprite;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.players.ItemVo;
   import models.vo.wing.DungeonWingHelperVo;
   import modules.EventMediator;
   import modules.treeKing.model.TreeKingProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TKDifficultyMediator extends EventMediator
   {
      
      private var viewer:TKDifficultyView = new TKDifficultyView();
      
      private var proxy:TreeKingProxy;
      
      public function TKDifficultyMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MidAutumnProxy") as TreeKingProxy;
         proxy.getId({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var ticket:int;
         var itemVo:ItemVo;
         var num:int;
         var str:String;
         var btnName:String = param1;
         var vo:DungeonWingHelperVo = Unify.vo(1,"DungeonWingHelper");
         if(btnName == "btnFight")
         {
            if(viewer.count > 0)
            {
               CommandModelManager.goToBattle(viewer.difficultyId,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
               facade.sendNotification("CLOSE_MODULE");
            }
            else
            {
               viewer.alert(0,"次数不足");
            }
         }
         else if(btnName == "btnAdd")
         {
            ticket = 0;
            itemVo = BagModelManager.getIns().getUseItemVoById(Number(vo.consume_subType));
            num = itemVo ? itemVo.count : 0;
            str = "";
            if(itemVo && num >= Number(vo.consume_count))
            {
               str = Unify.tip(925,[int(vo.consume_count),itemVo.configVo.name]);
               ticket = 0;
            }
            else
            {
               str = Unify.tip(926,vo.challengeTicket);
               ticket = 1;
            }
            viewer.againSure(0,str).backFunction = (function():*
            {
               var callBack:Function;
               return callBack = function():void
               {
                  proxy.buyId({"ticket":ticket});
               };
            })();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_DICFFICTY","CLOSE_VIEW","UPDATE_ID"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_DICFFICTY":
               container.addChild(viewer);
               break;
            case "UPDATE_ID":
               viewer.setData(param1.getBody());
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

