package modules.union.view
{
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.union.UnionListVo;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.union.view.utils.UnionSeekView;
   import modules.utils.DisplayObjectTips;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class UnionListView extends BasicViewNumPageNextPrev
   {
      
      public static var showType:int;
      
      private var tabbar:McTabBar;
      
      private var items:Array = [];
      
      private var seekView:UnionSeekView;
      
      private var seekList:Array = [];
      
      private var icon:MovieClip;
      
      private var btnSm:SimpleButton;
      
      private var disTip:DisplayObjectTips;
      
      public function UnionListView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("unionList");
         super.render();
         icon = mainPanel["icon"];
         icon.gotoAndStop(1);
         btnSm = getBtn("btn_sm");
         disTip = new DisplayObjectTips();
         disTip.addEvent(btnSm,260);
         tabbar = getMcTabBar(["btn_1","btn_2","btn_3"]);
         var _loc1_:Number = Number(mainPanel.btn_1.x);
         mainPanel.btn_1.x = mainPanel.btn_2.x;
         mainPanel.btn_2.x = _loc1_;
         tabbar.tabbarIndex = 1;
         seekView = new UnionSeekView(mainPanel["seekPanel"]);
         seekView.newAddEventListener("event-click",onSeek);
         seekView.visible = false;
         createTitleText(31,558,281,"你最多可以同时申请加入10个联盟");
      }
      
      private function onSeek(param1:MoonEvent) : void
      {
         if(param1.dataType == "SHOW_ONE_LIST")
         {
            this.newDispatchEvent("SHOW_ONE_LIST",param1.data);
         }
         else
         {
            seekList.length = 0;
            if(seekView.clickType == 0)
            {
               setData();
            }
            else
            {
               alert(0,"已经显示全部了");
            }
         }
      }
      
      public function showSeek(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UnionListVo = null;
         if(param1.rows.length == 0)
         {
            alert(0,"未搜索到相关联盟");
            return;
         }
         removeMcPageBar();
         Unify.hide(items);
         var _loc4_:Array = param1.rows;
         seekList.length = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = new UnionListVo();
            _loc2_.buildFromObject(_loc4_[_loc3_]);
            _loc2_.buildFromObject(_loc4_[_loc3_].applyForSetting);
            seekList.push(_loc2_);
            _loc3_++;
         }
         total = seekList.length;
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
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData() : void
      {
         if(seekView)
         {
            seekView.visible = tabbar.tabbarIndex == 2;
         }
         if(tabbar.tabbarIndex == 0)
         {
            total = UnionManager.getIns().unionListTotalVitality;
         }
         else if(tabbar.tabbarIndex == 1)
         {
            total = UnionManager.getIns().unionListTotalRecommend;
         }
         else if(tabbar.tabbarIndex == 2)
         {
            total = UnionManager.getIns().unionListTotal;
         }
         showList();
      }
      
      private function showList() : void
      {
         total = Math.ceil(total / listNum);
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(470,510);
            }
         }
         else if(total > 1)
         {
            if(mcPageBar.totalPage != total)
            {
               mcPageBar = createPageBar(470,510);
            }
         }
         else
         {
            removeMcPageBar();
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
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Item = null;
         var _loc2_:int = param1;
         Unify.hide(items);
         if(seekList.length == 0)
         {
            if(tabbar.tabbarIndex == 0)
            {
               _loc4_ = UnionManager.getIns().getUnionListVitality();
               _loc6_ = 0;
               while(_loc6_ < listNum)
               {
                  _loc5_ = _loc6_ + (param1 - 1) * listNum;
                  if(_loc5_ < _loc4_.length)
                  {
                     _loc3_ = items[_loc6_];
                     _loc3_.visible = true;
                     _loc3_.setData(_loc4_[_loc5_]);
                  }
                  _loc6_++;
               }
            }
            else if(tabbar.tabbarIndex == 1)
            {
               _loc4_ = UnionManager.getIns().getUnionListRecommend();
               _loc6_ = 0;
               while(_loc6_ < listNum)
               {
                  _loc5_ = _loc6_ + (param1 - 1) * listNum;
                  if(_loc5_ < _loc4_.length)
                  {
                     _loc3_ = items[_loc6_];
                     _loc3_.visible = true;
                     _loc3_.setData(_loc4_[_loc5_]);
                  }
                  _loc6_++;
               }
            }
            else if(tabbar.tabbarIndex == 2)
            {
               if(UnionManager.getIns().hasUnionListByPage(_loc2_))
               {
                  _loc4_ = UnionManager.getIns().getUnionListByPage(_loc2_);
                  _loc6_ = 0;
                  while(_loc6_ < _loc4_.length)
                  {
                     _loc3_ = items[_loc6_];
                     _loc3_.visible = true;
                     _loc3_.setData(_loc4_[_loc6_]);
                     _loc6_++;
                  }
               }
               else
               {
                  this.newDispatchEvent("change",_loc2_);
               }
            }
         }
         else
         {
            _loc4_ = seekList;
            param1--;
            _loc6_ = 0;
            while(_loc6_ < listNum)
            {
               _loc5_ = _loc6_ + param1 * listNum;
               if(_loc5_ < _loc4_.length)
               {
                  _loc3_ = items[_loc6_];
                  _loc3_.visible = true;
                  _loc3_.setData(_loc4_[_loc5_]);
               }
               _loc6_++;
            }
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(mcPageBar)
         {
            current = 1;
            mcPageBar.currentPage = current;
         }
         showType = tabbar.tabbarIndex + 1;
         icon.gotoAndStop(showType);
         btnSm.visible = showType == 1;
         seekList.length = 0;
         this.newDispatchEvent("CHANGE_LIST",tabbar.tabbarIndex);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.FightPowerManager;
import com.ywxgame.models.manager.UnionManager;
import com.ywxgame.models.vo.union.UnionListVo;
import flash.display.DisplayObject;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.abc.TextAttrManager;
import modules.basic.BasicView;
import modules.union.view.UnionListView;
import modules.union.view.utils.UnionIntroduceTips;
import modules.utils.TipEvent;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView implements IData
{
   
   private var iconRank:MovieClip;
   
   private var introduce:MovieClip;
   
   private var mcCamp:MovieClip;
   
   private var txtRank:TextField;
   
   private var txtCamp:TextField;
   
   private var txtNameUnion:TextField;
   
   private var txtLevel:TextField;
   
   private var txtManNum:TextField;
   
   private var txtNameLeader:TextField;
   
   private var txtTotalMoney:TextField;
   
   private var btnApply:McMoreButton;
   
   private var vo:UnionListVo;
   
   private var introduceTips:UnionIntroduceTips;
   
   private var txtTip:TextAttrManager;
   
   private var tipEvent:TipEvent;
   
   private var campColors:Array = ["#000000","#009900","#FFFFFF","#FF0000","#7F25C0"];
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("itemList");
      btnApply = createMcMoreButton("btnApply");
      iconRank = mainPanel.icon;
      introduce = mainPanel.introduce;
      mcCamp = mainPanel.mcCamp;
      iconRank.stop();
      mcCamp.stop();
      txtRank = createText(0,38);
      txtCamp = createText(58,73,0);
      txtNameUnion = createText(133,127);
      txtLevel = createText(281,48);
      txtManNum = createText(348,85);
      txtNameLeader = createText(437,186);
      txtTotalMoney = createText(631,107);
      introduceTips = new UnionIntroduceTips(mainPanel);
      txtTip = new TextAttrManager(this);
      tipEvent = new TipEvent(mainPanel);
      tipEvent.addDisplayEvent("mcCamp",0,"阵营");
   }
   
   private function createText(param1:Number, param2:int, param3:uint = 6233605) : TextField
   {
      return createTextField(param1,7,param2,25,"center",18,param3);
   }
   
   public function setData(param1:Object) : void
   {
      introduceTips.setData(param1);
      vo = param1 as UnionListVo;
      iconRank.visible = false;
      mcCamp.visible = false;
      txtRank.text = "";
      txtCamp.text = "";
      if(vo.rank <= 3)
      {
         iconRank.visible = true;
         iconRank.gotoAndStop(vo.rank);
      }
      else
      {
         txtRank.text = "" + vo.rank;
      }
      btnApply.buttonmc.visible = UnionManager.getIns().myUnionId == "";
      if(vo.camp == 0)
      {
         txtCamp.text = "" + vo.campName;
      }
      else
      {
         mcCamp.visible = true;
         mcCamp.gotoAndStop(vo.camp);
         tipEvent.updateTip("mcCamp",vo.campName);
      }
      txtNameUnion.text = "" + Unify.getSimpleString(vo.name);
      txtLevel.text = "" + vo.level;
      txtManNum.text = "" + vo.userNum + "/" + vo.numMax;
      txtNameLeader.text = Unify.getSimpleString(vo.leaderName,10);
      txtTotalMoney.mouseEnabled = false;
      txtTotalMoney.removeEventListener("mouseOver",onMOver);
      if(UnionListView.showType == 1)
      {
         txtTotalMoney.text = "" + vo.vitality;
      }
      else if(UnionListView.showType == 2)
      {
         txtTotalMoney.text = "" + vo.getRecommendTime(1);
         txtTotalMoney.mouseEnabled = true;
         txtTotalMoney.addEventListener("mouseOver",onMOver);
      }
      else if(UnionListView.showType == 3)
      {
         txtTotalMoney.text = "" + vo.exp;
      }
      if(UnionManager.getIns().showUid)
      {
         txtTip.removeRects();
         txtTip.createRect(140,10,100,0,20,0,"联盟ID：" + vo.id + "，盟主UID：" + vo.leaderId);
      }
   }
   
   private function onMOver(param1:MouseEvent) : void
   {
      TipsManager.getIns().showSimple(vo.getRecommendTime(2),param1.currentTarget as DisplayObject);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(vo.roleLevel > userVo.level)
      {
         alert(0,"角色等级不足");
         return;
      }
      FightPowerManager.getIns().getFightPower(getSelfPower);
   }
   
   private function getSelfPower(param1:Object) : void
   {
      if(vo.rolePower > param1.p1)
      {
         alert(0,"角色战力不足");
         return;
      }
      this.newDispatchEvent("event-click",{
         "type":btnApply.currentPage,
         "leagueId":vo.id,
         "password":vo.password
      });
   }
   
   override public function dispose() : void
   {
      if(txtTip)
      {
         txtTip.dispose();
         txtTip = null;
         introduceTips.dispose();
         introduceTips = null;
      }
      removeMcBtnEvent(btnApply);
      btnApply.removeFromParent(true);
   }
}
