package modules.worldBoss.view
{
   import com.ywxgame.models.manager.WBManager;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeAbstract;
   import modules.utils.time.TimeFactory;
   import modules.worldBoss.model.ServerBossVo;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class WBRoomView extends BasicViewNumPage
   {
      
      protected var tabbar:McTabBar;
      
      protected var items:Array = [];
      
      protected var datas:Array;
      
      protected var timeName:String = "WBRoomView";
      
      protected var txtTime:TextField;
      
      protected var time:ITime;
      
      public function WBRoomView()
      {
         super();
         txtTime = this.createTextField(605,514,19,19,"center",18,16777215);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("roomPanel");
         super.render();
         this.createItem();
         tabbar = this.getMcTabBar(["btn1","btn2","btn3"]);
         tabbar.tabbarIndex = 0;
         mainPanel.addChild(txtTime);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 9;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,3,5,30,112);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.selectData();
      }
      
      public function selectData() : void
      {
         var _loc4_:int = 0;
         var _loc3_:ServerBossVo = null;
         var _loc2_:int = tabbar.tabbarIndex;
         var _loc1_:Array = WBManager.getIns().roomDatas;
         var _loc5_:Array = [];
         if(_loc1_.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               _loc3_ = _loc1_[_loc4_];
               if(_loc2_ == 0)
               {
                  _loc5_.push(_loc3_);
               }
               else if(_loc2_ == 1)
               {
                  if(_loc3_.remainTime > 0)
                  {
                     _loc5_.push(_loc3_);
                  }
               }
               else if(_loc2_ == 2)
               {
                  if(_loc3_.remainTime < 0)
                  {
                     _loc5_.push(_loc3_);
                  }
               }
               _loc4_++;
            }
            this.setData(_loc5_);
         }
      }
      
      public function createTime() : void
      {
         var _loc2_:Object = WBManager.getIns().roomDatas[0];
         var _loc1_:String = WBManager.getIns().getTimeNameById(_loc2_.bossId);
         time = TimeFactory.getIns().getContentTime(_loc1_);
         if(time)
         {
            time.setBackFunction(backTimeHandler);
            backTimeHandler(TimeAbstract(time).timeData);
         }
         else
         {
            backTimeHandler({"value":10});
         }
      }
      
      private function backTimeHandler(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         if(this.parent)
         {
            _loc2_ = param1.value > 0;
            this.buttonIsGray(this.getBtn("btnRefresh"),_loc2_);
            this.txtTime.visible = _loc2_;
            this.txtTime.text = "(" + param1.value + ")";
         }
      }
      
      public function setData(param1:Array) : void
      {
         this.datas = param1;
         this.createNumPageBar(this.datas.length,456,511);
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
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.setData(datas[_loc3_]);
               _loc2_.visible = true;
            }
            _loc4_++;
         }
      }
      
      public function cancelTime() : void
      {
         TimeFactory.getIns().removeTime(timeName);
         if(time)
         {
            time.setBackFunction(null);
         }
      }
      
      public function startTime() : void
      {
         this.cancelTime();
         var _loc1_:ITime = TimeFactory.getIns().createTime(timeName,"up");
         _loc1_.setBackFunction(updateTime);
         _loc1_.setTimeStart(0);
      }
      
      protected function updateTime(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = items[_loc3_];
            if(_loc2_.visible)
            {
               _loc2_.updateTime();
            }
            _loc3_++;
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
import models.managers.DateModelManager;
import models.vo.module.WorldBossVo;
import modules.basic.BasicHelp;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import modules.worldBoss.model.ServerBossVo;
import org.moon.sun.McProgressRectBar;

class Item extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtState:TextField;
   
   private var txtTime:TextField;
   
   private var progress:McProgressRectBar;
   
   private var iconState:MovieClip;
   
   private var iconFight:MovieClip;
   
   protected var iconLoad:IconLoad;
   
   protected var serverBossVo:ServerBossVo;
   
   protected var localBossVo:WorldBossVo;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("roomItem");
      this.addBtnEventByName("btn");
      this.iconState = this.getMc("iconState");
      this.iconFight = this.getMc("iconFight");
      this.txtName = this.createTextField(135,18,103,22,"left");
      this.txtState = this.createTextField(157,52,37,22,"left");
      this.txtTime = this.createTextField(30,94,72,22,"center",16,16777215,true);
      this.progress = this.getMcProgressRect(this.getMc("progress"));
      this.setNoMouseEvent(this.getMc("progress"));
      iconLoad = new IconLoad();
      this.mainPanel.iconHead.addChild(iconLoad);
      help = new BasicHelp(mainPanel);
   }
   
   public function setData(param1:ServerBossVo) : void
   {
      serverBossVo = param1;
      localBossVo = Unify.vo(serverBossVo.bossId,"WorldBoss") as WorldBossVo;
      txtName.text = localBossVo.bossName + serverBossVo.roomIndex;
      txtState.htmlText = serverBossVo.roomStatusName;
      iconState.gotoAndStop(serverBossVo.roomStatus + 1);
      iconLoad.load(iconLoad.getIconUrlByType("worldBoss",localBossVo.iconName2),30,30);
      progress.value = serverBossVo.hpRatio;
      this.updateTime();
      help.tip.removeEvent("iconFight");
      if(serverBossVo.rebirthTime == 0)
      {
         help.tip.addDisplayEvent("iconFight",0,"剩余血量：" + Math.floor(serverBossVo.hp));
      }
   }
   
   public function updateTime() : void
   {
      var _loc1_:Number = NaN;
      if(serverBossVo)
      {
         _loc1_ = Number(serverBossVo.remainTime);
         if(_loc1_ > 0)
         {
            txtTime.text = DateModelManager.getIns().getRemainMinuteSecond(serverBossVo.rebirthTime);
            progress.progressmc.visible = false;
            iconFight.gotoAndStop(2);
         }
         else
         {
            txtTime.text = "";
            progress.progressmc.visible = true;
            iconFight.gotoAndStop(1);
            if(serverBossVo.rebirthTime != 0)
            {
               progress.value = 1;
            }
         }
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"roomId":serverBossVo.roomId});
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn");
   }
}
