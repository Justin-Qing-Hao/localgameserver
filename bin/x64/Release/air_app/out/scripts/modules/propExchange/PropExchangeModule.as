package modules.propExchange
{
   import models.proxys.RequestProxy;
   import models.vo.module.PropExchangeVo;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class PropExchangeModule extends BasicModule
   {
      
      private var id:Object;
      
      private var num:int;
      
      private var vo:PropExchangeVo;
      
      private var items:Array = [];
      
      public function PropExchangeModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         super.setInitData(param1);
         id = param1.localData.id;
         num = param1.localData.num;
         vo = Unify.vo(id,"PropExchange");
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            _loc2_ = new Item(this.getMc("item_" + _loc3_));
            _loc2_.newAddEventListener("event-click",onClick);
            _loc2_.setData(vo);
            items.push(_loc2_);
            _loc3_++;
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Array = param1.data.split("_");
         var _loc4_:String = _loc6_[0];
         var _loc2_:Object = _loc6_[1];
         var _loc3_:RequestProxy = new RequestProxy();
         if(_loc4_ == "dungeon")
         {
            _loc4_ = "battle";
         }
         if(_loc4_ == "propExchange")
         {
            _loc3_.sendNotification("PROP_EXCHANGE",{
               "id":id,
               "total":num
            });
         }
         else
         {
            _loc5_ = true;
            if(_loc4_ == "shopAlone")
            {
               _loc2_ = {
                  "type":_loc6_[1],
                  "data":{
                     "id":_loc6_[2],
                     "total":num
                  }
               };
               _loc5_ = false;
            }
            _loc3_.openModule(_loc4_,_loc2_,_loc5_);
            _loc3_.sendNotification("CLOSE_PROP_EXCHANGE");
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.utils.Unify;

class Item extends BasicView
{
   
   private var txtTitle:TextField;
   
   private var txtName:TextField;
   
   private var txtButtonName:TextField;
   
   private var way:String;
   
   private var dungeonId:int;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      txtTitle = this.createTextField(36,13,72,30,"center",22,6233605,true,14065018);
      txtName = this.createTextField(153,17,115,26,"center",18,6233605);
      txtButtonName = this.createTextField(324,17,72,23,"center",16,6233605);
      this.addItem(txtTitle);
      this.addItem(txtName);
      this.addItem(txtButtonName);
      this.addBtnEventByName("btnGo");
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:int = int(this.mainPanel.name.split("_")[1]);
      txtTitle.text = param1["title_" + _loc2_];
      txtName.text = param1["name_" + _loc2_];
      txtButtonName.text = param1["buttonName_" + _loc2_];
      way = param1["way_" + _loc2_];
      dungeonId = param1["dungeonId_" + _loc2_];
      this.mainPanel.visible = way != "-1";
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:String = null;
      if(dungeonId > 0)
      {
         if(!Unify.isPassLevel(dungeonId))
         {
            _loc2_ = ItemVoManager.getIns().getLevelConfigName(dungeonId);
            this.alert(0,Unify.tip(1106,_loc2_));
            return;
         }
      }
      this.newDispatchEvent("event-click",way);
   }
   
   public function destroy() : void
   {
      this.removeBtnEventByName("btnGo");
   }
}
