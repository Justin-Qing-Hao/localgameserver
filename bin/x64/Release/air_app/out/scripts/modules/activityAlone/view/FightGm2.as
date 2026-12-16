package modules.activityAlone.view
{
   import flash.text.TextField;
   import localfix.LocalActivityUI;
   import models.vo.module.ActivityCommon;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.utils.LayoutManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class FightGm2 extends FightGm
   {
      
      private var txtFight:TextField;
      
      public function FightGm2()
      {
         super();
      }
      
      override protected function setMainPanel() : void
      {
         mainPanel = addMovieClip("fightGm2");
         help = new BasicHelp(mainPanel);
         help.tip.addDisplayEvent("lockIcon",371);
         this.createTitleText(268,104,16,"",1131,"center",13,13085296);
      }
      
      override protected function setView() : void
      {
         initView();
      }
      
      private function createProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemVo = null;
         propMessage = this.createPropBodyMessage(0,0,6);
         LayoutManager.displayRankPart(propMessage.array,[3,3,9,0,184,397],[3,3,9,0,423,397]);
         _loc2_ = 0;
         while(_loc2_ < vo.itemIds.length)
         {
            _loc1_ = new ItemVo(vo.itemIds[_loc2_],0);
            propMessage.propBodys[_loc2_].addPropByItemVo(_loc1_);
            _loc2_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function initView() : void
      {
         initText();
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
         if(mainPanel["btnShop"])
         {
            btnShop = mainPanel["btnShop"];
            btnShop.addEventListener("click",onClick);
         }
         btnFight1 = createMcMoreButton("btnFight_0");
         btnFight2 = createMcMoreButton("btnFight_1");
         setConfigVo(ActivityCommon.fightGm2Id);
         createProp();
         this.setIconLoad(130,133);
         this.addTip();
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(306,550,188,25,"center",18,16776960,true);
         this.createTitleText(430,505,188,"",1072,"center",16,16777215,true);
         this.createTitleText(667,550,252,"单机常驻",0,"center",18,16436319,true);
      }
      
      override protected function setConfigVo(param1:int) : void
      {
         vo = ItemVoManager.getIns().getConfigVoById(param1,"Activity") as ActivityVo;
         var _loc2_:int = getDungeonId(0);
         remain = ItemVoManager.getIns().getDungeonHelperNumRemain(20);
         txtNum.text = "今日剩余挑战次数：" + remain;
         _data = {
            "remain":remain,
            "id":_loc2_
         };
         if(remain == 0)
         {
            btnFight1.currentPage = 1;
            btnFight2.currentPage = 1;
            txtNum.text = "花费" + ItemVoManager.getIns().getLevelConfigVo(_loc2_).consume_count + "点券可以再次挑战";
         }
         LocalActivityUI.displayChallenge(20,txtNum,btnFight1,btnFight2);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         _data.id = getDungeonId(int(_loc2_.buttonmc.name.split("_")[1]));
         callGoFight();
      }
      
      override public function callGoShop() : void
      {
         if(Boolean(goShopHandler))
         {
            goShopHandler(37);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

