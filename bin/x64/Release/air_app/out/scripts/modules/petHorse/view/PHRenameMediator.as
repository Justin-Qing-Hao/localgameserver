package modules.petHorse.view
{
   import com.ywxgame.utils.StringFilter;
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PHRenameMediator extends PHAbagMediator
   {
      
      public function PHRenameMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new PHRenameView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Object = null;
         if(param1 == "btn_sure")
         {
            _loc2_ = viewer.getParam();
            trace(StringFilter.containsFilter(_loc2_.name));
            if(_loc2_.name == "")
            {
               CreateComponent.createAutoWarnBar("名字不能为空");
            }
            else if(StringFilter.containsFilter(_loc2_.name))
            {
               CreateComponent.createAutoWarnBar("名字中不能带敏感词汇",3,150);
            }
            else if(PHRenameView(viewer).hasItem)
            {
               proxy.rename(_loc2_);
               viewer.removeFromParent();
            }
            else
            {
               viewer.fastBuyItem({
                  "itemId":CommonConfig.petReName,
                  "backFun":proxy.rename,
                  "params":[_loc2_]
               });
            }
         }
         else
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         super.listNotificationInterests();
         list.push("OPEN_PH_RENAME_MEDIATOR","FAST_BUY_COMPLETE");
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("FAST_BUY_COMPLETE" === _loc2_)
         {
            viewer.removeFromParent();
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

