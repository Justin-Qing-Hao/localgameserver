package modules.title.view
{
   import com.ywxgame.face.IData;
   import com.ywxgame.models.vo.OrderVo;
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class TitleListView extends BasicViewNumPage implements IData
   {
      
      private var datas:Array;
      
      private var items:Array;
      
      private var tabbar:McTabBar;
      
      private var currItem:Item;
      
      public function TitleListView()
      {
         super();
      }
      
      public function setData(param1:Object) : void
      {
         datas = param1 as Array;
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc3_:Item = null;
         var _loc2_:MovieClip = null;
         var _loc1_:McButton = null;
         onePageNum = 12;
         items = [];
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = new Item(this.moduleName);
            this.addChild(_loc3_);
            items.push(_loc3_);
            _loc4_++;
         }
         Unify.displayRank(items,2,3,3,107,90);
         createNumPageBar(datas.length,305,508);
         tabbar = new McTabBar();
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc2_ = items[_loc4_].btnBg;
            _loc1_ = new McButton();
            _loc1_.buttonmc = _loc2_;
            tabbar.addMcItem(_loc1_);
            _loc4_++;
         }
         tabbar.newAddEventListener("change",onTabbarChange);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         sendMessage();
      }
      
      private function sendMessage() : void
      {
         var _loc1_:int = tabbar.tabbarIndex;
         currItem = items[_loc1_];
         this.newDispatchEvent("event-click",currItem.getData());
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         super.onNumTabBarHandler(param1);
         if(tabbar)
         {
            tabbar.tabbarIndex = 1;
            tabbar.tabbarIndex = 0;
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = _loc4_ + param1 * onePageNum;
            _loc2_ = items[_loc4_];
            if(_loc3_ < datas.length)
            {
               _loc2_.setData(datas[_loc3_]);
               _loc2_.visible = true;
            }
            _loc4_++;
         }
      }
      
      public function updateItem(param1:Object, param2:String) : void
      {
         var _loc6_:int = 0;
         var _loc5_:OrderVo = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < datas.length)
         {
            _loc5_ = datas[_loc6_];
            if(_loc5_.pNum >= 0)
            {
               if(param2 == "CMD_PUT_ON_ITEM")
               {
                  if(_loc5_.pNum == ClickRoleHead.index)
                  {
                     _loc5_.pNum = -1;
                     _loc4_ = _loc6_ - recordPage * onePageNum;
                     if(_loc4_ >= 0 && _loc4_ < items.length)
                     {
                        items[_loc4_].setData(_loc5_);
                     }
                  }
               }
            }
            _loc3_ = int(ItemVoManager.getIns().getConfigVoById(param1.id,"Title").series);
            if(_loc5_.series == _loc3_)
            {
               _loc5_.entityId = param1.entityId;
               _loc5_.id = param1.id;
               if(param2 == "CMD_PUT_ON_ITEM")
               {
                  _loc5_.pNum = ClickRoleHead.index;
               }
               else if(param2 == "CMD_PUT_DOWN_ITEM")
               {
                  _loc5_.pNum = -1;
               }
               else
               {
                  _loc5_.isUpdate = param1.isUpdate;
               }
               currItem.setData(_loc5_);
               sendMessage();
            }
            _loc6_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.vo.OrderVo;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.TitleVo;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.Prop;
import org.moon.sun.McButton;

class Item extends BasicView implements IData
{
   
   private var txtLevel:TextField;
   
   private var prop:Prop;
   
   private var mcBtn:McButton;
   
   private var orderVo:OrderVo;
   
   private var titleVo:TitleVo;
   
   private var iconUse:MovieClip;
   
   private var iconUpdate:MovieClip;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("listItem");
      this.addChild(mainPanel);
      iconUse = MaterialManager.getIns().getMovieClip("usePNum");
      iconUpdate = getMovieClip("iconUpdate");
      iconUpdate.x = 145;
      iconUpdate.y = 20;
      txtLevel = createTextField(21,22,34,23);
   }
   
   public function setData(param1:Object) : void
   {
      orderVo = param1 as OrderVo;
      titleVo = ItemVoManager.getIns().getConfigVoById(orderVo.id,"Title") as TitleVo;
      txtLevel.text = Unify.getLevelFormat(titleVo.lv);
      clearData();
      addProp();
      if(orderVo.isUpdate)
      {
         btnBg.addChild(iconUpdate);
         if(orderVo.entityId)
         {
            iconUpdate.gotoAndStop(2);
         }
         else
         {
            iconUpdate.gotoAndStop(1);
         }
      }
      if(orderVo.pNum >= 0)
      {
         btnBg.addChild(iconUse);
         iconUse.gotoAndStop(orderVo.pNum + 1);
      }
   }
   
   private function clearData() : void
   {
      if(prop)
      {
         prop.removeFromParent(true);
         prop = null;
      }
      if(btnBg.contains(iconUpdate))
      {
         btnBg.removeChild(iconUpdate);
      }
      if(btnBg.contains(iconUse))
      {
         btnBg.removeChild(iconUse);
      }
   }
   
   private function addProp() : void
   {
      if(prop)
      {
         prop.removeFromParent(true);
         prop = null;
      }
      prop = new Prop(null);
      prop.newAddEventListener("complete",onPropCom);
      prop.isCenter = false;
      btnBg.addChild(prop);
      prop.setPropId(titleVo.id);
   }
   
   private function onPropCom(param1:*) : void
   {
      prop.x = (-prop.width >> 1) + 122;
      prop.y = (-prop.height >> 1) + 36;
   }
   
   public function get btnBg() : MovieClip
   {
      return mainPanel["btnBg"];
   }
   
   public function getData() : Object
   {
      return {
         "orderVo":orderVo,
         "titleVo":titleVo
      };
   }
}
