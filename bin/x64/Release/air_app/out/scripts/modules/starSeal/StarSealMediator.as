package modules.starSeal
{
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import modules.BasicMediator;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class StarSealMediator extends BasicMediator
   {
      
      private var viewer:StarSealModule;
      
      public function StarSealMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as StarSealModule;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:int = 0;
         super.buttonHandler(param1);
         if(param1 == "btn_set")
         {
            facade.sendNotification("CMD_CREATE_MODULE",null,"keyboardSet");
         }
         else if(param1 == "btn_go")
         {
            if(viewer.checkHasProp == false)
            {
               viewer.alert(0,"道具不足");
               return;
            }
            _loc2_ = viewer.selectId;
            if(_loc2_ > 0)
            {
               CommandModelManager.goToBattle(_loc2_,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
               facade.sendNotification("CLOSE_MODULE");
            }
            else
            {
               CreateComponent.createAutoWarnBar("请先选择需要调整的副本");
            }
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return nameList;
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

