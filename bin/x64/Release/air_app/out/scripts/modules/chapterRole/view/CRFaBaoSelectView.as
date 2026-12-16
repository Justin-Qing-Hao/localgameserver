package modules.chapterRole.view
{
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   
   public class CRFaBaoSelectView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      public function CRFaBaoSelectView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("faBaoSelectPanel");
         super.render();
         var _loc2_:Array = Unify.vos("ChapterRoleMagicweapon");
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc1_ = new Item(this.getMc("item_" + _loc3_));
            _loc1_.setData(_loc2_[_loc3_]);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc3_++;
         }
      }
      
      private function onClick(param1:*) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.dispose();
            _loc2_++;
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ChapterRoleMagicweaponVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;

class Item extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtDes:TextField;
   
   protected var iconLoad:IconLoad;
   
   private var vo:ChapterRoleMagicweaponVo;
   
   public function Item(param1:MovieClip)
   {
      super();
      mainPanel = param1;
      txtName = this.createTextField(25,150,120,27,"center",20,0);
      txtDes = this.createtTitleTextMultiline(0,218,165,118,"",0,16,8796185);
      mainPanel.addChild(txtName);
      mainPanel.addChild(txtDes);
      this.addBtnEventByName("btn");
      iconLoad = new IconLoad();
      mainPanel.addChild(iconLoad);
      iconLoad.x = 8;
      iconLoad.y = 22;
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as ChapterRoleMagicweaponVo;
      txtName.text = vo.name;
      var _loc2_:Array = vo.attributeV1.split(";");
      txtDes.htmlText = vo.describe.replace("num",Number(_loc2_[1]) * 100 + "%");
      iconLoad.load(iconLoad.getIconUrlByType("chapter",vo.icon1));
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"id":vo.id});
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn");
      super.dispose();
   }
}
