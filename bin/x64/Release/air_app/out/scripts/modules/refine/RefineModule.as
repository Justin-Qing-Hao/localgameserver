package modules.refine
{
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.display.Sprite;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import flash.events.MouseEvent;
   import localfix.YuxuPanel;
   import models.configs.CommonConfig;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class RefineModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var redContainer:Sprite = new Sprite();
      
      public function RefineModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         if(mainPanel["refineEquip"])
         {
            mainPanel["refineEquip"].visible = Unify.isPassLevel(CommonConfig.refineStoneDayMaxNum);
            mainPanel["refineEquip"].addEventListener("click",openYuxu,false,10,true);
         }
         mainPanel.addChild(redContainer);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(800);
         tabbar = getMcTabBar(["btn1","btn2","btn3","btn4","btn5"],mainPanel);
         tabbar.tabbarIndex = 0;
         this.getMc("btn5").visible = ItemVoManager.getIns().isPassLevel(48);
         this.updateRed();
      }
      
      private function openYuxu(event:MouseEvent = null) : void
      {
         if(event) event.stopImmediatePropagation();
         YuxuPanel.open(this,mainPanel,"refineEquip");
      }

      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         if(initData.localData === "yuxu")
         {
            openYuxu();
         }
         else if(initData.localData != null)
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
            red.x = mainPanel[param1].x;
            red.y = mainPanel[param1].y;
            redContainer.addChild(red);
         };
         redContainer.removeChildren();
         for each(itemVo in userVo.equipments.realEquip)
         {
            if(JudgmentManager.getIns().equipIsStrong(itemVo))
            {
               addRed("btn1");
            }
            if(JudgmentManager.getIns().equipIsAdvance(itemVo))
            {
               addRed("btn2");
            }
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

