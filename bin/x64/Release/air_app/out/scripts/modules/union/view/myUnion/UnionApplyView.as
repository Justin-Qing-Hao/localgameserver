package modules.union.view.myUnion
{
   import com.ywxgame.models.manager.UnionManager;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.union.view.utils.UnionSeekView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class UnionApplyView extends BasicViewNumPageNextPrev
   {
      
      private var items:Array = [];
      
      private var seekView:UnionSeekView;
      
      private var totalMans:Array;
      
      private var currentMans:Array;
      
      private var btnOrderFight:McMoreButton;
      
      private var btnOrderLevel:McMoreButton;
      
      public function UnionApplyView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("unionAudit");
         super.render();
         btnOrderFight = createMcMoreButton("btn_orderFight");
         btnOrderLevel = createMcMoreButton("btn_orderLevel");
         seekView = new UnionSeekView(mainPanel["seekPanel"]);
         seekView.newAddEventListener("event-click",onSeek);
      }
      
      private function onSeek(param1:MoonEvent) : void
      {
         var _loc2_:Array = null;
         if(param1.dataType == "SHOW_ONE_LIST")
         {
            _loc2_ = UnionManager.getIns().seek(String(param1.data),1);
            if(_loc2_.length <= 0)
            {
               alert(0,"找不到该人员");
               return;
            }
            currentMans = _loc2_;
         }
         else
         {
            if(currentMans == totalMans)
            {
               alert(0,"已经显示全部了");
               return;
            }
            currentMans = totalMans;
         }
         showList();
      }
      
      override protected function initModuleName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         listNum = 8;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new Item(moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.hide(items);
         Unify.displayRank(items,1,0,20,51,145);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
         this.setData();
      }
      
      public function setData() : void
      {
         totalMans = UnionManager.getIns().getApplyList();
         currentMans = totalMans;
         showList();
      }
      
      private function showList() : void
      {
         total = currentMans.length;
         total = Math.ceil(total / listNum);
         if(mcPageBar)
         {
            removeMcPageBar();
         }
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(470,510);
            }
         }
         updateNextPage();
      }
      
      override protected function updateNextPage() : void
      {
         if(mcPageBar)
         {
            current = mcPageBar.currentPage;
            super.updateNextPage();
         }
         updateViewer(current);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         param1--;
         var _loc3_:Array = currentMans;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < listNum)
         {
            _loc4_ = _loc5_ + param1 * listNum;
            if(_loc4_ < _loc3_.length)
            {
               _loc2_ = items[_loc5_];
               _loc2_.visible = true;
               _loc2_.setData(_loc3_[_loc4_]);
            }
            _loc5_++;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         _loc2_.currentPage = 1 - _loc2_.currentPage;
         if(_loc2_ == btnOrderFight)
         {
            Unify.arraySortByParam(currentMans,"power");
         }
         else
         {
            Unify.arraySortByParam(currentMans,"level");
         }
         if(_loc2_.currentPage == 1)
         {
            currentMans.reverse();
         }
         showList();
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < listNum)
            {
               _loc1_ = items[_loc2_];
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
            super.dispose();
         }
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.UnionManager;
import com.ywxgame.models.vo.union.UnionMemberVo;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.MenuManager;
import modules.utils.TipEvent;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   private var txtNameUser:TextField;
   
   private var txtNameRole:TextField;
   
   private var txtLevel:TextField;
   
   private var txtFight:TextField;
   
   private var vo:UnionMemberVo;
   
   private var txtTip:TipEvent;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("itemApply");
      txtNameUser = createText(0,147,0);
      txtNameRole = createText(188,65);
      txtLevel = createText(325,59);
      txtFight = createText(444,88);
      mainPanel["btn_agree"].addEventListener("click",onClick);
      mainPanel["btn_reject"].addEventListener("click",onClick);
      txtTip = new TipEvent(mainPanel);
   }
   
   private function createText(param1:Number, param2:int, param3:uint = 6233605) : TextField
   {
      return createTextField(param1,7,param2,25,"center",18,param3);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as UnionMemberVo;
      txtNameUser.text = "" + Unify.getSimpleString(vo.name,9);
      txtNameRole.text = "" + Unify.getRoleName(vo.charId);
      txtLevel.text = "" + vo.level;
      txtFight.text = "" + vo.power;
      txtTip.removeAll();
      txtTip.addRectEvent("2",TipEvent.getRect(txtNameUser),0,"UID：" + vo.uid + "\n单击查看个人资料");
      txtTip.addClickEvent("2",this.createMenu,1);
   }
   
   protected function createMenu() : void
   {
      MenuManager.getIns().lookPersonMenu(txtNameUser);
      MenuManager.getIns().backFunction = (function():*
      {
         var callBack:Function;
         return callBack = function(param1:Object):void
         {
            if(param1 == 0)
            {
               Unify.sendNotification("CMD_PERSON_SHOW",{"uid":vo.uid},"person");
            }
            else if(param1 == 1)
            {
               Unify.sendNotification("CMD_PERSON_SHOW",{"uid":vo.uid},"personalShow");
            }
         };
      })();
      TipsManager.getIns().removeTips();
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc2_:Object = {
         "targetId":vo.uid,
         "agree":0
      };
      if(param1.currentTarget == mainPanel["btn_agree"])
      {
         _loc2_.agree = 1;
         if(UnionManager.getIns().unionMemberIsMax)
         {
            this.alert(0,"联盟成员已满");
            return;
         }
      }
      UnionManager.getIns().removeApplyByUid(vo.uid);
      this.newDispatchEvent("event-click",_loc2_);
   }
   
   override public function dispose() : void
   {
      if(txtTip)
      {
         txtTip.dispose();
         txtTip = null;
         mainPanel["btn_agree"].removeEventListener("click",onClick);
         mainPanel["btn_reject"].removeEventListener("click",onClick);
         txtNameUser = null;
         txtNameRole = null;
         txtLevel = null;
         txtFight = null;
         vo = null;
      }
      super.dispose();
   }
}
