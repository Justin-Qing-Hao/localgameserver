package modules.unionBoss.view
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.unionBoss.model.UnionBossProxy;
   import modules.utils.CreateComponent;
   import modules.utils.LayoutManager;
   import org.moon.ListBar;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class UnBossSetTimeView extends BasicView
   {
      
      private var listBar:ListBar;
      
      private var bossIndex:int = 0;
      
      private var txtTime:TextField;
      
      private var txtTips:TextField;
      
      private var ampms:Array = ["上午","下午"];
      
      private var time:Number;
      
      private var mcTabbar:McTabBar;
      
      private var mcTimeBar:McTabBar;
      
      private var bossId:Number;
      
      private var bossIds:Array = [];
      
      private var names:Array = [];
      
      public function UnBossSetTimeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("timePanel");
         super.render();
         this.txtTime = createTextField(421,245,97,25,"center",18);
         this.txtTips = createTextField(270,437,400,25,"center",18,0);
         this.createTitleText(258,520,423,"请点击时间刻度进行设定，只能选择8点-22点为入侵时间",0,"center",16,8536623);
         mcTabbar = getMcTabBar(["btn_0","btn_1"]);
         mcTabbar.tabbarIndex = 1;
         this.createTimeSelect();
         this.createListBar();
      }
      
      private function createTimeSelect() : void
      {
         var _loc8_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc3_:McButton = null;
         var _loc2_:int = 12;
         var _loc5_:Number = 6.283185307179586;
         var _loc7_:Number = 1.0471975511965976;
         var _loc6_:Number = 110;
         var _loc1_:Array = [];
         mcTimeBar = new McTabBar();
         _loc8_ = 0;
         while(_loc8_ < _loc2_)
         {
            _loc4_ = addMovieClip("timeSelect");
            _loc3_ = new McButton();
            _loc3_.data = _loc8_ + 1;
            _loc3_.buttonmc = _loc4_;
            _loc1_.push(_loc4_);
            mcTimeBar.addItem(_loc3_);
            _loc8_++;
         }
         LayoutManager.displayCircle(_loc1_,442,230,_loc6_,_loc5_,_loc7_);
         mcTimeBar.newAddEventListener("change",onTabbarChange);
         mcTimeBar.tabbarIndex = 2;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(mcTabbar && mcTimeBar && listBar)
         {
            setBossId();
         }
      }
      
      private function createListBar() : void
      {
         var _loc1_:int = 0;
         names.length = 0;
         bossIds = UnionManager.getIns().myUnionInfo.unionVo.unionBossId.split(";");
         _loc1_ = 0;
         while(_loc1_ < bossIds.length)
         {
            names.push(ItemVoManager.getIns().getMonsterNameById(bossIds[_loc1_]));
            _loc1_++;
         }
         if(names.length > 0)
         {
            bossIndex = 0;
            setBossId();
            listBar = CreateComponent.createListBar(listBar,names,onListBar,mainPanel["btn_gh"],385,73);
            this.addChild(listBar);
         }
      }
      
      private function onListBar(param1:MoonEvent) : void
      {
         bossIndex = int(param1.data);
         setBossId();
      }
      
      private function setBossId() : void
      {
         bossId = bossIds[bossIndex];
         time = mcTimeBar.tabbarIndex + 1 + 12 * mcTabbar.tabbarIndex;
         var _loc1_:String = ampms[mcTabbar.tabbarIndex];
         var _loc2_:String = time + ":00";
         var _loc3_:String = UnionBossProxy.fightWeek;
         txtTime.text = _loc1_ + _loc2_ + "点";
         txtTips.htmlText = "挑战【" + TipsManager.red(names[bossIndex]) + "】将于" + _loc3_ + _loc1_ + TipsManager.red(_loc2_) + "点开始";
      }
      
      public function checkTimeIsRight() : Object
      {
         var _loc1_:String = ampms[mcTabbar.tabbarIndex];
         var _loc2_:String = time + ":00";
         _loc2_ = _loc1_ + _loc2_ + "点";
         var _loc3_:Object = {
            "boo":false,
            "timeStr":_loc2_,
            "bossId":bossId,
            "time":time
         };
         if(mcTabbar.tabbarIndex == 0)
         {
            if(time >= 8)
            {
               _loc3_.boo = true;
            }
         }
         else if(time <= 22)
         {
            _loc3_.boo = true;
         }
         return _loc3_;
      }
      
      override public function dispose() : void
      {
         if(listBar)
         {
            listBar.newRemoveEventListener("change",onListBar);
            listBar.removeFromParent(true);
            listBar = null;
            mcTabbar.dispose();
            mcTabbar = null;
         }
         super.dispose();
      }
   }
}

