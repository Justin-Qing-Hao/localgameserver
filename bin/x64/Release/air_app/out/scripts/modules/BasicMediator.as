package modules
{
   import flash.geom.Point;
   import models.managers.ModuleManager;
   import models.managers.UserModelManager;
   import modules.utils.MenuManager;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BasicMediator extends EventMediator implements IModule
   {
      
      protected var nameList:Array;
      
      protected var initData:Object;
      
      public function BasicMediator(param1:String = null, param2:Object = null)
      {
         createNameList();
         super(param1,param2,param1);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         initStartupCommand();
      }
      
      override public function listNotificationInterests() : Array
      {
         return nameList;
      }
      
      protected function createNameList() : void
      {
         nameList = ["NF_START_BATTLE","CLOSE_MODULE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("CLOSE_MODULE" === _loc2_)
         {
            removeMySelf();
         }
      }
      
      protected function initStartupCommand() : void
      {
      }
      
      protected function setTwoHead(param1:Point = null, param2:Point = null) : void
      {
         var _loc3_:int = 0;
         if(UserModelManager.getIns().playerUserVo2)
         {
            if(param1 == null && param2 == null)
            {
               param1 = new Point(10,200);
               param2 = new Point(10,315);
            }
            _loc3_ = 0;
            if(initData)
            {
               _loc3_ = int(initData.localData || 0);
            }
            facade.sendNotification("CLICK_ROLE_HEAD",{
               "show":true,
               "moduleName":moduleName,
               "p1":param1,
               "p2":param2,
               "selectIndex":_loc3_
            });
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            removeMySelf();
         }
      }
      
      protected function get basicModule() : BasicModule
      {
         return viewComponent as BasicModule;
      }
      
      public function get moduleName() : String
      {
         return this.mediatorName;
      }
      
      public function removeMySelf() : void
      {
         MenuManager.getIns().removeMenu();
         TipsManager.getIns().removeTips();
         facade.sendNotification("CLICK_ROLE_HEAD",{
            "show":false,
            "moduleName":moduleName
         });
         facade.sendNotification("CMD_CLOSE_MODULE",null,moduleName);
         if(checkModuleName)
         {
            facade.sendNotification("UPDATE_LIGHT_EFFECT");
         }
      }
      
      protected function get checkModuleName() : Boolean
      {
         switch(moduleName)
         {
            case "createRole":
               return false;
            case "secondPassword":
               return false;
            default:
               return true;
         }
      }
      
      public function setInitData(param1:Object) : void
      {
         initData = param1;
         viewComponent.setInitData(param1);
      }
      
      public function Destroy() : void
      {
         removeMySelf();
      }
      
      override public function onRemove() : void
      {
         initData = null;
         ModuleManager.getIns().remove(this);
         super.onRemove();
      }
   }
}

