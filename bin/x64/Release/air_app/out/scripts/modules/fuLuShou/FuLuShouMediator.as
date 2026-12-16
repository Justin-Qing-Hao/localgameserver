package modules.fuLuShou
{
   import com.ywxgame.models.manager.BuffSceneManager;
   import models.configs.BuffRewardConfigVO;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.BuffSceneConfigVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicMediator;
   import modules.fuLuShou.model.FuLuShouProxy;
   import modules.fuLuShou.utils.FuLuShouConst;
   import modules.fuLuShou.view.FuLuShouHelpMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FuLuShouMediator extends BasicMediator
   {
      
      private var viewer:FuLuShouModule;
      
      private var proxy:FuLuShouProxy;
      
      public function FuLuShouMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as FuLuShouModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var str:String;
         var e:MoonEvent = param1;
         var id:int = int(FuLuShouConst.IDS[int(e.data) - 1]);
         if(e.dataType == "btnHelp")
         {
            facade.sendNotification("OPEN_FLS_HELP_MEDIATOR",e.data);
         }
         else if(e.dataType == "btnFight")
         {
            str = checkBodyBuff(id);
            if(str == "")
            {
               goFight(id);
            }
            else
            {
               viewer.againSure(0,str).backFunction = (function():*
               {
                  var backFun:Function;
                  return backFun = function():void
                  {
                     goFight(id);
                  };
               })();
            }
         }
         else if(e.dataType == "btnSweep")
         {
            this.viewer.addCover(1);
            proxy.sweep({"mid":id});
         }
         else
         {
            facade.sendNotification("CMD_AGAIN_FIGHT",id);
         }
      }
      
      private function goFight(param1:int) : void
      {
         CommandModelManager.goToBattle(param1,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
         facade.sendNotification("CLOSE_MODULE");
      }
      
      private function checkBodyBuff(param1:int) : String
      {
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:BuffSceneConfigVo = null;
         var _loc6_:int = 0;
         var _loc7_:Array = [101001,102001,103001];
         var _loc5_:Array = [240,241,242];
         var _loc2_:BuffRewardConfigVO = ItemVoManager.getIns().getConfigVoById(param1,"BuffReward") as BuffRewardConfigVO;
         var _loc4_:Array = _loc2_.buffSceneId;
         _loc9_ = 0;
         while(_loc9_ < _loc4_.length)
         {
            _loc8_ = int(_loc4_[_loc9_]);
            if(BuffSceneManager.getIns().getBuffById(_loc8_))
            {
               _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc8_,"BuffScene") as BuffSceneConfigVo;
               _loc6_ = 0;
               while(_loc6_ < _loc7_.length)
               {
                  if(_loc3_.type == _loc7_[_loc6_])
                  {
                     return ItemVoManager.getIns().getTipsContentById(_loc5_[_loc6_]);
                  }
                  _loc6_++;
               }
            }
            _loc9_++;
         }
         return "";
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new FuLuShouHelpMediator("FLS_HELP_MEDIATOR",viewComponent,moduleName));
         proxy = new FuLuShouProxy();
         facade.registerProxy(proxy);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_NUM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_NUM" === _loc2_)
         {
            viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("FuLuShouProxy");
         facade.removeMediator("FLS_HELP_MEDIATOR");
      }
   }
}

