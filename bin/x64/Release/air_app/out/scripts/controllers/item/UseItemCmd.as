package controllers.item
{
   import com.ywxgame.controller.BasicCommand;
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.utils.StringFilter;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropType;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UseItemCmd extends BasicCommand
   {
      
      private var callBack:Function;
      
      private var id:String;
      
      private var hasPasswordCheck:Boolean;
      
      public function UseItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var data:Object;
         var itemVo:ItemVo;
         var tips:String;
         var propVo:PropVo;
         var name:String;
         var notification:INotification = param1;
         "CMD_USE_ITEM";
         data = notification.getBody();
         itemVo = data.itemVo;
         hasPasswordCheck = true;
         if(itemVo.type == "item")
         {
            propVo = ItemVoManager.getIns().getConfigVoById(itemVo.id) as PropVo;
            if(propVo.propType == 1008)
            {
               facade.sendNotification("CLOSE_MODULE");
               facade.sendNotification("CMD_CREATE_MODULE",null,"heartMedical");
               return;
            }
            if(PropType.isPetItemClass(propVo.propType))
            {
               if(PetHorseManager.getIns().getPetNames().length == 0)
               {
                  CreateComponent.createAutoWarnBar("你还没有灵宠");
                  return;
               }
               facade.sendNotification("CLOSE_MODULE");
               facade.sendNotification("CMD_CREATE_MODULE",null,"petHorse");
               return;
            }
            if(propVo.propType == 1013)
            {
               facade.sendNotification("CLOSE_MODULE");
               facade.sendNotification("CMD_CREATE_MODULE",itemVo,"skill");
               return;
            }
            if(propVo.propSubType == 1)
            {
               facade.sendNotification("CLOSE_MODULE");
               facade.sendNotification("CMD_CREATE_MODULE",3,"refine");
               return;
            }
            if(propVo.propType == 1052)
            {
               facade.sendNotification("CLOSE_MODULE");
               facade.sendNotification("CMD_CREATE_MODULE",propVo,"greetCard");
               return;
            }
            if(propVo.propType == 1011)
            {
               name = GameData.token.split("|")[2];
               if(StringFilter.containsFilter(name))
               {
                  name = Unify.getSimpleString(name);
                  tips = "确定将昵称同步为【" + name + "】？\n（请注意：当前存在屏蔽字，无法完整显示，建议更换昵称。）";
               }
               else
               {
                  name = Unify.getSimpleString(name);
                  tips = ItemVoManager.getIns().getTipIdAndReplace(368,"num",name);
               }
               againSure(0,tips).backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     sendMessageHandler(notification.getBody().callBack,itemVo.id,data);
                  };
               })();
               return;
            }
            if(propVo.propType == 1101)
            {
               facade.sendNotification("OPEN_SELECT_PROP_BOX",itemVo);
               return;
            }
            if(propVo.propType == 1720)
            {
               return;
            }
            if(propVo.isBattle == 1)
            {
               hasPasswordCheck = false;
            }
         }
         sendMessageHandler(notification.getBody().callBack,itemVo.id,data);
      }
      
      private function sendMessageHandler(param1:Function, param2:int, param3:Object) : void
      {
         var _loc7_:RequestVO = null;
         this.callBack = param1;
         id = String(param2);
         var _loc5_:int = int(param3.count);
         var _loc4_:int = int(param3.index || 0);
         var _loc6_:Object = {
            "index":_loc4_,
            "count":_loc5_,
            "id":id
         };
         if(hasPasswordCheck)
         {
            this.sendMessage("scene.itemHandler.useItem",backFunction,_loc6_);
         }
         else
         {
            _loc7_ = new RequestVO("scene.itemHandler.useItem",_loc6_,backFunction);
            facade.sendNotification("cmdRequestServer",_loc7_);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc5_:RequestVO = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         var _loc2_:PropVo = ItemVoManager.getIns().getConfigVoById(id) as PropVo;
         if(_loc2_ && _loc2_.propType == 1031)
         {
            _loc5_ = new RequestVO("league.leagueHandler.brocastFireworks",{
               "itemId":id,
               "name":UserModelManager.getIns().getCurretPlayerInfo().name
            });
            facade.sendNotification("cmdRequestServer",_loc5_);
         }
         if(this.callBack != null)
         {
            this.callBack.call(null,{"itemId":id});
         }
         if(facade.retrieveMediator("backpack") != null)
         {
            if(param1.hasOwnProperty("give"))
            {
               facade.sendNotification("CMD_SHOW_ITEM",param1);
            }
         }
         if(param1.hasOwnProperty("name"))
         {
            _loc3_ = Unify.getSimpleString(param1.name);
            RecordUserManager.getIns().setUseName(_loc3_);
            _loc4_ = ItemVoManager.getIns().getTipsContentById(194) + ":" + _loc3_;
            CreateComponent.createAutoWarnBar(_loc4_);
         }
         if(param1.unionExp)
         {
            this.alert(0,"联盟资金+" + param1.unionExp);
         }
         facade.sendNotification("UPDATE_ITEM",param1);
         facade.sendNotification("USE_ITEM",param1);
      }
   }
}

