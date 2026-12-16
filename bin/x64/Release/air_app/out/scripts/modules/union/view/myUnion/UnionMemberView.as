package modules.union.view.myUnion
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.geom.Rectangle;
   import models.vo.module.UnionVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.union.view.utils.UnionSeekView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class UnionMemberView extends BasicViewNumPageNextPrev
   {
      
      private var items:Array = [];
      
      private var btnOrderFight:McMoreButton;
      
      private var btnOrderDevote:McMoreButton;
      
      private var btnOrderLeave:McMoreButton;
      
      private var seekView:UnionSeekView;
      
      private var totalMans:Array;
      
      private var currentMans:Array;
      
      private var prevPage:int = -1;
      
      public function UnionMemberView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("unionMember");
         super.render();
         btnOrderFight = createMcMoreButton("btn_orderFight");
         btnOrderDevote = createMcMoreButton("btn_orderDevote");
         btnOrderLeave = createMcMoreButton("btn_orderLeave");
         seekView = new UnionSeekView(mainPanel["seekPanel"]);
         seekView.newAddEventListener("event-click",onSeek);
         this.addTips();
      }
      
      private function addTips() : void
      {
         var _loc3_:UnionVo = null;
         var _loc1_:Array = null;
         var _loc2_:String = null;
         help = new BasicHelp(this.mainPanel);
         if(UnionManager.getIns().jobFmzUp)
         {
            _loc3_ = UnionManager.getIns().myUnionInfo.unionVo;
            _loc1_ = _loc3_.job.split(";");
            _loc2_ = UnionManager.getIns().unionLevel + "级联盟\n";
            _loc2_ += "可设置的职位：" + _loc1_[0] + "个副盟，" + _loc1_[1] + "个护法，" + _loc1_[2] + "个精英\n";
            _loc2_ += "每天踢人上限：" + _loc3_.kickNumDayMax + "个";
            help.tip.addRectEvent("zz",new Rectangle(810,110,60,30),0,_loc2_);
         }
      }
      
      private function onSeek(param1:MoonEvent) : void
      {
         var _loc2_:Array = null;
         current = 1;
         if(param1.dataType == "SHOW_ONE_LIST")
         {
            _loc2_ = UnionManager.getIns().seek(String(param1.data),0);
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
         Unify.displayRank(items,1,0,8,41,145);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         _loc2_.currentPage = 1 - _loc2_.currentPage;
         if(_loc2_ == btnOrderFight)
         {
            Unify.arraySortByParam(currentMans,"power");
         }
         else if(_loc2_ == btnOrderDevote)
         {
            Unify.arraySortByParam(currentMans,"totalDevote");
         }
         else if(_loc2_ == btnOrderLeave)
         {
            Unify.arraySortByParam(currentMans,"lastLoginTime");
         }
         if(_loc2_.currentPage == 1)
         {
            currentMans.reverse();
         }
         showList();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData() : void
      {
         if(mcPageBar)
         {
            prevPage = mcPageBar.currentPage;
         }
         totalMans = UnionManager.getIns().myUnionInfo.unionMemberVos;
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
      
      override public function updateCurrPage(param1:int) : void
      {
         if(prevPage != -1)
         {
            if(mcPageBar)
            {
               mcPageBar.currentPage = prevPage;
            }
            updateNextPage();
         }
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
               _loc2_.setRank(_loc4_ + 1);
               _loc2_.setData(_loc3_[_loc4_]);
            }
            _loc5_++;
         }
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
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.MenuManager;
import modules.utils.TipEvent;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.WarnBar;
import org.moon.event.MoonEvent;

class Item extends BasicView implements IData
{
   
   private var iconRank:MovieClip;
   
   private var txtRank:TextField;
   
   private var txtNameUser:TextField;
   
   private var txtNameRole:TextField;
   
   private var txtLevel:TextField;
   
   private var txtFight:TextField;
   
   private var txtDevote:TextField;
   
   private var txtJob:TextField;
   
   private var txtTime:TextField;
   
   private var vo:UnionMemberVo;
   
   private var btnJob:SimpleButton;
   
   private var btnCancel:SimpleButton;
   
   private var btnKick:SimpleButton;
   
   private var rank:int;
   
   private var txtTip:TipEvent;
   
   private var jobData:Object = {
      15:1,
      16:2,
      17:3,
      20:4,
      21:5
   };
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("itemMember");
      iconRank = mainPanel.icon;
      iconRank.stop();
      txtRank = createText(0,38);
      txtNameUser = createText(58,147,0);
      txtNameRole = createText(212,65);
      txtLevel = createText(288,59);
      txtFight = createText(348,88);
      txtDevote = createText(440,113);
      txtJob = createText(565,65);
      txtTime = createText(632,93);
      btnJob = mainPanel["btn_job"];
      btnKick = mainPanel["btn_kick"];
      btnCancel = mainPanel["btn_cancel"];
      btnJob.addEventListener("click",onClick);
      btnKick.addEventListener("click",onClick);
      btnCancel.addEventListener("click",onClick);
      btnCancel.y = btnJob.y;
      txtTip = new TipEvent(mainPanel);
   }
   
   public function onClick(param1:MouseEvent) : void
   {
      var _loc5_:Array = null;
      var _loc2_:int = 0;
      var _loc3_:WarnBar = null;
      if(param1.currentTarget == btnJob)
      {
         if(UnionManager.getIns().myUnionInfo.job == 0)
         {
            _loc5_ = [15,16,17,20,21];
         }
         else
         {
            _loc5_ = [16,17,20,21];
         }
         for(var _loc4_:String in jobData)
         {
            if(jobData[_loc4_] == vo.job)
            {
               _loc2_ = _loc5_.indexOf(Number(_loc4_));
               _loc5_.splice(_loc2_,1);
            }
         }
         MenuManager.getIns().commonMenu(btnJob,MaterialManager.getIns().getClass("menu_button_text"),_loc5_);
         MenuManager.getIns().backFunction = menuBackFunction;
      }
      else if(param1.currentTarget == btnCancel)
      {
         this.newDispatchEvent("event-click",{
            "type":1,
            "targetId":vo.uid,
            "job":5
         });
      }
      else
      {
         _loc3_ = this.againSure(0,"你确定踢出" + vo.name + "？",false,false,false,"不再接收此人加入联盟申请");
         _loc3_.newAddEventListener("sure",onSure);
      }
   }
   
   private function onSure(param1:MoonEvent) : void
   {
      var _loc2_:WarnBar = param1.currentTarget as WarnBar;
      newDispatchEvent("event-click",{
         "type":0,
         "targetId":vo.uid,
         "block":_loc2_.isTick
      });
   }
   
   protected function menuBackFunction(param1:String) : void
   {
      var _loc2_:int = int(jobData[param1]);
      this.newDispatchEvent("event-click",{
         "type":1,
         "targetId":vo.uid,
         "job":_loc2_
      });
   }
   
   private function createText(param1:Number, param2:int, param3:uint = 6233605) : TextField
   {
      return createTextField(param1,7,param2,25,"center",16,param3);
   }
   
   public function setRank(param1:int) : void
   {
      rank = param1;
      txtRank.text = "";
      iconRank.visible = false;
      if(param1 <= 3)
      {
         iconRank.visible = true;
         iconRank.gotoAndStop(param1);
      }
      else
      {
         txtRank.text = "" + param1;
      }
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as UnionMemberVo;
      txtNameUser.text = "" + Unify.getSimpleString(vo.name,10);
      var _loc3_:Array = ["#3c5484","#3c5484","#3c5484","#3c5484","#5F1E05"];
      var _loc2_:String = _loc3_[vo.job];
      txtNameRole.htmlText = TipsManager.selectColor("" + Unify.getRoleName(vo.charId),_loc2_);
      txtLevel.htmlText = TipsManager.selectColor("" + vo.level,_loc2_);
      txtFight.htmlText = TipsManager.selectColor("" + vo.power,_loc2_);
      txtDevote.htmlText = TipsManager.selectColor("" + vo.totalDevote,_loc2_);
      txtJob.htmlText = TipsManager.selectColor("" + vo.jobName,_loc2_);
      txtTime.htmlText = TipsManager.selectColor("" + vo.leaveTime,_loc2_);
      btnJob.visible = btnKick.visible = btnCancel.visible = true;
      btnCancel.visible = false;
      if(UnionManager.getIns().myUnionInfo.job == 0)
      {
         if(Unify.uidIsMySelf(vo.uid))
         {
            btnJob.visible = btnKick.visible = btnCancel.visible = false;
         }
         else if(vo.job == 5)
         {
            btnCancel.visible = false;
         }
      }
      else if(UnionManager.getIns().myUnionInfo.job == 1)
      {
         if(Unify.uidIsMySelf(vo.uid))
         {
            btnJob.visible = btnKick.visible = btnCancel.visible = false;
         }
         else if(vo.job == 1 || vo.job == 0)
         {
            btnJob.visible = btnKick.visible = btnCancel.visible = false;
         }
         else if(vo.job == 5)
         {
            btnCancel.visible = false;
         }
         else
         {
            btnJob.visible = true;
         }
      }
      else
      {
         btnJob.visible = btnKick.visible = btnCancel.visible = false;
      }
      txtTip.removeAll();
      txtTip.addRectEvent("1",TipEvent.getRect(txtDevote),0,"本周贡献：" + vo.weekDevote + "\n" + vo.prevDevoteTime);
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
   
   override public function dispose() : void
   {
      if(txtTip)
      {
         txtTip.dispose();
         txtTip = null;
         btnJob.removeEventListener("click",onClick);
         btnKick.removeEventListener("click",onClick);
         btnCancel.removeEventListener("click",onClick);
      }
      super.dispose();
   }
}
