package controllers.item
{
   import com.ywxgame.controller.BasicUICommand;
   import com.ywxgame.models.manager.BagModelManager;
   import models.vo.players.ItemVo;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SellItemCmd extends BasicUICommand
   {
      
      private var type:String;
      
      private var id:String;
      
      private var view:ViewPanel;
      
      public function SellItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_SELL_ITEM";
         var _loc2_:Object = param1.getBody();
         var _loc3_:ItemVo = _loc2_.itemVo;
         type = _loc3_.type;
         if(_loc3_.type == "item")
         {
            id = String(_loc3_.id);
         }
         else
         {
            id = _loc3_.entityId;
         }
         if(_loc3_.extract.level > 0 || _loc3_.extract.exp > 0)
         {
            this.alert(817);
            return;
         }
         view = new ViewPanel(_loc3_);
         view.newAddEventListener("event-click",onSend);
         this.addChild(view);
      }
      
      public function onSend(param1:MoonEvent) : void
      {
         var _loc2_:Object = {
            "count":param1.data,
            "type":type,
            "id":id
         };
         this.sendMessage("scene.itemHandler.sellObject",backFunction,_loc2_);
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:String = param1.id;
         var _loc3_:int = int(param1.count);
         if(param1.type == "item")
         {
            if(BagModelManager.getIns().getIsConsumeItemById(int(_loc2_)))
            {
               BagModelManager.getIns().type = "item use";
            }
            else
            {
               BagModelManager.getIns().type = "item common";
            }
            BagModelManager.getIns().removeItemById(int(_loc2_),_loc3_);
         }
         else
         {
            BagModelManager.getIns().type = param1.type;
            BagModelManager.getIns().removeItemByEntityId(_loc2_,_loc3_);
         }
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.event.MoonEvent;
import org.moon.sun.McNumberBar;

class ViewPanel extends BasicView
{
   
   private var txt:TextField;
   
   private var mcNumberBar:McNumberBar;
   
   private var count:int = 1;
   
   private var itemVo:ItemVo;
   
   public function ViewPanel(param1:ItemVo)
   {
      super();
      this.itemVo = param1;
      this.mainPanel = MaterialManager.getIns().getMovieClip("sellCountPanel");
      this.addChild(this.mainPanel);
      propMessage = this.createPropBodyMessage(433,250);
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(param1.id,1));
      this.addPropBodyEvent(propMessage);
      txt = this.createTextField(207,202,518,28,"center",20);
      this.updateTxt();
      this.addBtnEventAll();
      this.createMcNumberBar();
   }
   
   private function createMcNumberBar() : void
   {
      mcNumberBar = new McNumberBar();
      mcNumberBar.createMaterialSkin();
      this.addChild(mcNumberBar);
      mcNumberBar.move(392,336);
      mcNumberBar.newAddEventListener("change",onChange);
      mcNumberBar.totalPage = itemVo.count;
      mcNumberBar.setCurrentPageAndUpdatePage(itemVo.count);
   }
   
   private function onChange(param1:MoonEvent) : void
   {
      count = int(param1.data);
      updateTxt();
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget.name == "btnSure")
      {
         this.newDispatchEvent("event-click",count);
      }
      this.removeFromParent(true);
   }
   
   private function updateTxt() : void
   {
      var _loc1_:PropBody = propMessage.propBodys[0];
      txt.htmlText = Unify.tip(1206,[_loc1_.prop.Name,count]);
   }
}
