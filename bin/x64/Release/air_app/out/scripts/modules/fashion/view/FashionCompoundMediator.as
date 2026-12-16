package modules.fashion.view
{
   import com.ywxgame.face.IItemVo;
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.EventMediator;
   import modules.fashion.model.FashionProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FashionCompoundMediator extends EventMediator implements IItemVo
   {
      
      protected var viewer:FashionCompoundView;
      
      protected var proxy:FashionProxy;
      
      public function FashionCompoundMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         initViewer(param2);
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("FashionProxy") as FashionProxy;
      }
      
      protected function initViewer(param1:Object) : void
      {
         viewer = new FashionCompoundView();
         viewer.newAddEventListener("event-click",onSendMessage);
         container = param1 as Sprite;
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.data)
         {
            facade.sendNotification("CMD_ITEM_TRANSPOND",param1.data,"ITEM_TO_BAG");
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var backFun:*;
         var btnName:String = param1;
         if(btnName == "btnSubmit")
         {
            if(viewer.hasParam)
            {
               backFun = function():void
               {
                  proxy.compound(viewer.param);
               };
               if(viewer.expRemain > 0)
               {
                  viewer.againSure(0,ItemVoManager.getIns().getTipIdAndReplace(265,"num",viewer.expRemain)).backFunction = backFun;
               }
               else
               {
                  backFun();
               }
            }
         }
         else if(btnName == "btnBatch")
         {
            if(viewer.currentItemVo)
            {
               if(viewer.currentItemVo.level < CommonConfig.fashionRefineMaxLev)
               {
                  facade.sendNotification("OPEN_F_BATCH_MEDIATOR",viewer.currentItemVo);
               }
               else
               {
                  viewer.alert(745,"时装等级不可超过最高限制");
               }
            }
            else
            {
               viewer.alert(0,"请先放入时装");
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_F_COMPOUND_MEDIATOR","UPDATE_FASION","ITEM_DRAG","CLOSE_VIEW","CLEAR_ITEM","UPDATE_ROLE_HEAD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               viewer.clearData();
               break;
            case "CLEAR_ITEM":
               if(viewer.parent)
               {
                  viewer.clearReturnData();
               }
               break;
            case "OPEN_F_COMPOUND_MEDIATOR":
               container.addChild(viewer);
               break;
            case "UPDATE_FASION":
               if(viewer.parent)
               {
                  viewer.update();
               }
               break;
            case "ITEM_DRAG":
               if(viewer.parent)
               {
                  viewer.setData(param1.getBody());
               }
               break;
            case "UPDATE_ROLE_HEAD":
               viewer.clearData();
         }
      }
      
      public function get itemVo() : ItemVo
      {
         return viewer.itemVo;
      }
      
      public function set itemVo(param1:ItemVo) : void
      {
         if(viewer.parent)
         {
            viewer.itemVo = param1;
         }
      }
      
      public function getItemCurr() : FashionAItem
      {
         return viewer.getItemCurr();
      }
      
      public function get hasEmpty() : Boolean
      {
         return viewer.hasEmpty;
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

