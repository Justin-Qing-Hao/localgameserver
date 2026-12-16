package modules.worldBoss
{
   import com.ywxgame.models.manager.WBManager;
   import flash.text.TextField;
   import modules.BasicMediator;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import modules.worldBoss.controller.WBFightCmd;
   import modules.worldBoss.model.WBProxy;
   import modules.worldBoss.view.WBRoomMediator;
   import org.moon.TextManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WorldBossMediator extends BasicMediator
   {
      
      private var viewer:WorldBossModule;
      
      private var proxy:WBProxy;
      
      private var txtTime:TextField;
      
      public function WorldBossMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as WorldBossModule;
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new WBProxy();
         facade.registerProxy(proxy);
         facade.registerCommand("CMD_FIGHT",WBFightCmd);
         facade.registerMediator(new WBRoomMediator("WBROOM_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnFight")
         {
            if(WBManager.getIns().hasCount)
            {
               this.createTime();
               facade.sendNotification("OPEN_WBROOM",viewer.param);
            }
            else
            {
               viewer.alert(0,"次数不足");
            }
         }
         else if(param1 == "btn_add")
         {
            proxy.buyCount();
         }
      }
      
      private function createTime() : void
      {
         var time:ITime;
         var onTime:* = function(param1:Object):void
         {
            var _loc2_:Boolean = false;
            if(viewer.parent)
            {
               _loc2_ = param1.value > 0;
               viewer.buttonIsGray(viewer.getBtn("btnFight"),_loc2_);
               txtTime.visible = _loc2_;
               txtTime.text = "(" + param1.value + ")";
            }
         };
         if(txtTime == null)
         {
            txtTime = TextManager.createTextField(390,500,19,19,"center",18,16777215);
            txtTime.name = "WorldBossMediator";
            viewer.addChild(txtTime);
         }
         time = TimeFactory.getIns().createTime(txtTime.name);
         time.setTimeStart(3);
         time.setBackFunction(onTime);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_NUM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE_NUM" === _loc2_)
         {
            viewer.updateNum();
         }
      }
      
      override public function onRemove() : void
      {
         if(txtTime)
         {
            TimeFactory.getIns().removeTime(txtTime.name);
            txtTime = null;
         }
         facade.removeProxy("WBProxy");
         facade.removeMediator("WBROOM_MEDIATOR");
         facade.removeCommand("CMD_FIGHT");
      }
   }
}

