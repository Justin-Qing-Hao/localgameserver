package modules.whiteDragonTask.controller
{
   import com.ywxgame.controller.BasicUICommand;
   import flash.events.MouseEvent;
   import modules.utils.Unify;
   import modules.whiteDragonTask.model.WDTProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BuyWelfareCommand extends BasicUICommand
   {
      
      private var view:ViewItem;
      
      private var proxy:WDTProxy;
      
      public function BuyWelfareCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         view = new ViewItem();
         this.addChild(view);
         view.btnSure.addEventListener("click",onClick);
         view.btnRecharge.addEventListener("click",onClick);
         view.btnClose.addEventListener("click",onClick);
         proxy = facade.retrieveProxy("WDTProxy") as WDTProxy;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == view.btnSure)
         {
            if(!Unify.checkTicket(WDTProxy.help.open_ticket))
            {
               return;
            }
            proxy.buyWelfare();
         }
         else if(param1.currentTarget == view.btnRecharge)
         {
            Unify.goTopUp();
            return;
         }
         view.removeFromParent(true);
      }
   }
}

import flash.display.SimpleButton;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.prop.PropBody;
import modules.whiteDragonTask.model.WDTProxy;

class ViewItem extends BasicView
{
   
   public var btnSure:SimpleButton;
   
   public var btnRecharge:SimpleButton;
   
   public var btnClose:SimpleButton;
   
   private var icon:IconLoad;
   
   public function ViewItem()
   {
      this.moduleName = "whiteDragonTask";
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc9_:int = 0;
      var _loc6_:String = null;
      var _loc2_:PropBody = null;
      mainPanel = this.addMovieClip("buyPanel");
      btnSure = this.getBtn("btn_sure");
      btnRecharge = this.getBtn("btn_recharge");
      btnClose = this.getBtn("btn_close");
      var _loc8_:Array = WDTProxy.help.open_type.split(";");
      var _loc7_:Array = WDTProxy.help.open_subType.split(";");
      var _loc5_:Array = WDTProxy.help.open_count.split(";");
      var _loc1_:Array = [];
      var _loc3_:Array = [];
      _loc9_ = 0;
      while(_loc9_ < _loc8_.length)
      {
         _loc6_ = _loc8_[_loc9_];
         if(_loc6_ == "item")
         {
            _loc1_ = String(_loc7_[_loc9_]).split(",");
            _loc3_ = String(_loc5_[_loc9_]).split(",");
         }
         _loc9_++;
      }
      var _loc4_:int = int(_loc3_.length);
      propMessage = this.createPropBodyMessage(338,349,_loc4_,_loc4_,13);
      _loc9_ = 0;
      while(_loc9_ < _loc4_)
      {
         _loc2_ = propMessage.propBodys[_loc9_];
         _loc2_.addPropByItemVo(new ItemVo(_loc1_[_loc9_],_loc3_[_loc9_]));
         _loc9_++;
      }
      this.addPropBodyEvent(propMessage);
      icon = new IconLoad();
      icon.x = 312;
      icon.y = 140;
      this.addItem(icon);
      icon.load(icon.getIconUrlByType("whiteDragonTask",WDTProxy.help.icon));
   }
   
   override public function dispose() : void
   {
      if(propMessage)
      {
         this.removePropBodyAll(propMessage);
         propMessage.removeFromParent(true);
         propMessage = null;
      }
      super.dispose();
   }
}
