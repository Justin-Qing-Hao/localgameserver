package modules.worldBoss
{
   import com.ywxgame.models.manager.WBManager;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.OpenTimeVo;
   import models.vo.module.WorldBossVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import modules.utils.time.TimeFactory;
   import org.moon.event.MoonEvent;
   
   public class WorldBossModule extends BasicModule
   {
      
      protected var listView:ListView;
      
      protected var bossView:BossView;
      
      protected var txtTitle:TextField;
      
      protected var txtTime:TextField;
      
      protected var txtNum:TextField;
      
      protected var txtLevel:TextField;
      
      protected var vo:WorldBossVo;
      
      public function WorldBossModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(735);
         txtTitle = this.createTextField(1,68,933,26,"center",18,16777215,true,5439488);
         txtNum = this.createTextField(680,498,160,26,"left",20);
         txtTime = this.createTextField(333,559,290,26,"center",20,0);
         txtLevel = this.createTextField(350,492,290,26,"center",20,16772170);
         bossView = new BossView(this.getMc("bossView"));
         listView = new ListView(this.getMc("listView"));
         listView.newAddEventListener("event-click",onClick);
         listView.sendEvent();
         mainPanel.addChild(txtNum);
         help.tip.addDisplayEvent(txtNum.name,738);
         this.updateText();
         this.updateNum();
      }
      
      protected function updateText() : void
      {
         var _loc2_:int = Unify.getOpenTimeId(CommonConfig.openTimeWorldBoss);
         var _loc1_:OpenTimeVo = Unify.vo(_loc2_,"OpenTime") as OpenTimeVo;
         txtTitle.text = WBManager.getIns().helpVo.describe;
         txtTime.text = _loc1_.describe;
      }
      
      public function updateNum() : void
      {
         txtNum.text = "剩余奖励次数：" + WBManager.getIns().remain;
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         vo = param1.data as WorldBossVo;
         bossView.setData(vo);
         help.tip.removeEvent("btnDec");
         help.tip.addDisplayEvent("btnDec",0,vo.describe);
         var _loc2_:Boolean = Unify.playerLevel >= vo.bossLevel;
         this.getBtn("btnFight").visible = _loc2_;
         txtLevel.visible = !_loc2_;
         txtLevel.text = "角色等级需要" + vo.bossLevel + "级才开启";
         TimeFactory.getIns().removeTime("WBProxy");
      }
      
      public function get param() : Object
      {
         return {"bossId":vo.id};
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.WorldBossVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.basic.BasicViewNumPageArrowNoText;
import modules.utils.IconLoad;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.event.MoonEvent;
import org.moon.sun.McTabBar;

class ListView extends BasicViewNumPageArrowNoText
{
   
   protected var tabbar:McTabBar;
   
   public function ListView(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.createItem();
      this.setData();
   }
   
   private function createItem() : void
   {
      var _loc2_:int = 0;
      var _loc1_:Item = null;
      onePageNum = 3;
      _loc2_ = 0;
      while(_loc2_ < onePageNum)
      {
         _loc1_ = new Item();
         mainPanel.addChild(_loc1_);
         items.push(_loc1_);
         _loc2_++;
      }
      Unify.displayRank(items,1,1,1,11,65);
   }
   
   private function setData() : void
   {
      var _loc4_:int = 0;
      var _loc2_:Item = null;
      var _loc3_:Array = Unify.vos("WorldBoss");
      Unify.arraySortByParam(_loc3_,"order");
      this.setVosData(_loc3_);
      this.createMcNumberBar();
      var _loc1_:Array = [];
      _loc4_ = 0;
      while(_loc4_ < items.length)
      {
         _loc2_ = items[_loc4_];
         _loc1_.push(_loc2_.getMainPanel());
         _loc4_++;
      }
      tabbar = this.getMcTabBar(_loc1_);
      tabbar.tabbarIndex = 0;
   }
   
   override protected function updateViewer(param1:int) : void
   {
      super.updateViewer(param1);
      if(tabbar)
      {
         tabbar.setAllCanSelect();
      }
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      this.sendEvent();
   }
   
   public function sendEvent() : void
   {
      var _loc1_:Item = items[tabbar.tabbarIndex];
      this.newDispatchEvent("event-click",_loc1_.vo);
   }
}

class Item extends BasicView implements IData
{
   
   protected var txtName:TextField;
   
   protected var txtLevel:TextField;
   
   protected var iconLoad:IconLoad;
   
   public var vo:WorldBossVo;
   
   public function Item()
   {
      super();
      this.moduleName = "worldBoss";
      this.mainPanel = this.addMovieClip("listItem");
      txtLevel = this.createTextField(59,11,42,22,"left",16,16777215,true);
      txtName = this.createTextField(13,80,87,22,"center",14,16777113,true,6759971);
      this.addItem(txtLevel);
      this.addItem(txtName);
      iconLoad = new IconLoad();
      this.mainPanel.iconHead.addChild(iconLoad);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as WorldBossVo;
      iconLoad.load(iconLoad.getIconUrlByType("worldBoss",vo.iconName2),30,30);
      txtName.text = vo.bossName;
      txtLevel.text = Unify.getLevelFormat(vo.bossLevel);
   }
}

class BossView extends BasicViewNumPageArrowNoText
{
   
   protected var iconLoad:IconLoad;
   
   public function BossView(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.createItem();
      this.createMcNumberBar();
      iconLoad = new IconLoad();
      this.mainPanel.iconBoss.addChild(iconLoad);
   }
   
   private function createItem() : void
   {
      onePageNum = 8;
      this.propMessage = this.createPropBodyMessage(80,290,onePageNum,onePageNum,4);
      this.addItem(this.propMessage);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:WorldBossVo = param1 as WorldBossVo;
      iconLoad.load(iconLoad.getIconUrlByType("worldBoss",_loc2_.iconName1),360,150);
      this.setVosData(_loc2_.showItem);
      mcNumberBar.setCurrentPageAndUpdatePage(1);
      mcNumberBar.totalPage = Math.ceil(total / onePageNum);
      mcNumberBar.updatePage();
   }
   
   override protected function updateViewer(param1:int) : void
   {
      var _loc5_:int = 0;
      var _loc4_:int = 0;
      var _loc2_:Number = NaN;
      var _loc3_:PropBody = null;
      Unify.hide(this.propMessage.array);
      this.removePropBodyAll(this.propMessage);
      _loc5_ = 0;
      while(_loc5_ < onePageNum)
      {
         _loc4_ = int(getArrayIndex(_loc5_));
         if(_loc4_ < total)
         {
            _loc2_ = Number(vos[_loc4_]);
            _loc3_ = this.propMessage.array[_loc5_];
            _loc3_.visible = true;
            _loc3_.addPropByItemVo(new ItemVo(_loc2_,0));
         }
         _loc5_++;
      }
      this.addPropBodyEvent(this.propMessage);
   }
}
