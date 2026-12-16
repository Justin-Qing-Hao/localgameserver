package modules.union.view.myUnion
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class UnionBlacklistView extends BasicViewNumPageNextPrev
   {
      
      private var items:Array = [];
      
      private var currentMans:Array = [];
      
      private var txtNum:TextField;
      
      public function UnionBlacklistView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("blacklistPanel");
         super.render();
      }
      
      override protected function initModuleName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         listNum = 6;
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
         Unify.displayRank(items,1,0,1,153,157);
         this.txtNum = this.createTextField(163,488,100,25,"left");
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         if(param1 is Array)
         {
            currentMans.length = 0;
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               _loc2_ = JSON.parse(String(param1[_loc3_]));
               currentMans.push(_loc2_);
               _loc3_++;
            }
            Unify.arraySortByParam(currentMans,"power");
            currentMans.reverse();
            showList();
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < currentMans.length)
            {
               _loc2_ = currentMans[_loc3_];
               if(_loc2_.uid == param1)
               {
                  currentMans.splice(_loc3_,1);
                  break;
               }
               _loc3_++;
            }
            updateViewer(current);
         }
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
               mcPageBar = createPageBar(470,440);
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
         this.txtNum.text = "人数：" + _loc3_.length + "/" + UnionManager.getIns().myUnionInfo.unionVo.blacklistNum;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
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
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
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
   
   private var txtTime:TextField;
   
   private var vo:Object;
   
   private var txtTip:TipEvent;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("itemBlacklist");
      txtNameUser = createText(0,136,0);
      txtNameRole = createText(130,65);
      txtLevel = createText(208,59);
      txtFight = createText(259,113);
      txtTime = createText(367,150);
      mainPanel["btn_yc"].addEventListener("click",onClick);
      txtTip = new TipEvent(mainPanel);
   }
   
   private function createText(param1:Number, param2:int, param3:uint = 6233605) : TextField
   {
      return createTextField(param1,10,param2,25,"center",18,param3);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1;
      txtNameUser.text = "" + Unify.getSimpleString(vo.name,9);
      txtNameRole.text = "" + Unify.getRoleName(vo.charId);
      txtLevel.text = "" + vo.level;
      txtFight.text = "" + vo.power;
      txtTime.text = "" + DateModelManager.getIns().getFullDateTime(vo.time);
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
      var _loc2_:Object = {"targetId":vo.uid};
      this.newDispatchEvent("event-click",_loc2_);
   }
   
   override public function dispose() : void
   {
      if(txtTip)
      {
         txtTip.dispose();
         txtTip = null;
         mainPanel["btn_yc"].removeEventListener("click",onClick);
         txtNameUser = null;
         txtNameRole = null;
         txtLevel = null;
         txtFight = null;
         vo = null;
      }
      super.dispose();
   }
}
