package modules.refineEquip
{
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;

   public class RefineEquipModule extends BasicModule
   {

      private var tabbar:McTabBar;

      private var redContainer:Sprite = new Sprite();

      public function RefineEquipModule()
      {
         super();
      }

      public function get container() : MovieClip
      {
         return mainPanel.container;
      }

      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         mainPanel.addChild(redContainer);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1295);
         tabbar = getMcTabBar(["btn1","btn2","btn3","btn4","btn5"],mainPanel);
         tabbar.setCloses([3]);
         getMc("btn4").visible = false;
         getMc("btn5").y = getMc("btn4").y;
         tabbar.tabbarIndex = 0;
         this.getMc("btn5").visible = ItemVoManager.getIns().isPassLevel(48);
         this.updateRed();
      }

      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         if(initData.localData != null)
         {
            tabbar.tabbarIndex = initData.localData;
         }
      }

      public function updateRed() : void
      {
         var red:Sprite;
         var itemVo:ItemVo;
         var addRed:* = function(param1:String):void
         {
            red = Unify.redSprite;
            red.x = mainPanel[param1].x + 3;
            red.y = mainPanel[param1].y + 3;
            redContainer.addChild(red);
         };
         redContainer.removeChildren();
         for each(itemVo in userVo.equipments.realEquip_1)
         {
            if(JudgmentManager.getIns().equipIsStrong_1(itemVo))
            {
               addRed("btn1");
               break;
            }
         }
         if(JudgmentManager.getIns().equipIsMake_1())
         {
            addRed("btn2");
         }
      }

      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }

      override public function dispose() : void
      {
         if(tabbar)
         {
            tabbar.dispose();
            tabbar = null;
         }
         super.dispose();
      }
   }
}
