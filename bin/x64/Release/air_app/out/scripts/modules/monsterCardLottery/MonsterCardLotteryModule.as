package modules.monsterCardLottery
{
   import flash.display.MovieClip;
   import models.vo.module.MonsterCardLotteryVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class MonsterCardLotteryModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      public function MonsterCardLotteryModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc1_:MovieClip = null;
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(623);
         var _loc2_:MonsterCardLotteryVo = Unify.vo(2,"MonsterCardLottery") as MonsterCardLotteryVo;
         if(userVo.level >= _loc2_.roleLevel)
         {
            tabbar = this.getMcTabBar(["btn1","btn2"]);
         }
         else
         {
            tabbar = this.getMcTabBar(["btn1"]);
            _loc1_ = mainPanel["btn2"];
            _loc1_.gotoAndStop(1);
            this.imageIsGray(_loc1_,true);
            help.tip.addDisplayEvent("btn2",0,"角色等级达到" + _loc2_.roleLevel + "级开放");
         }
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

