package modules.activityAlone.view
{
   import models.vo.module.ActivityCommon;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.LayoutManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class FightGm extends BullKing
   {
      
      protected var btnFight2:McMoreButton;
      
      public function FightGm()
      {
         super();
      }
      
      override protected function setMainPanel() : void
      {
         mainPanel = addMovieClip("fightGm");
      }
      
      override protected function setView() : void
      {
         initView();
      }
      
      private function createProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemVo = null;
         propMessage = this.createPropBodyMessage(0,0,4);
         LayoutManager.displayRankPart(propMessage.array,[2,2,20,0,184,288],[2,2,20,0,415,288]);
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
         setConfigVo(ActivityCommon.fightGmId);
         createProp();
         this.setIconLoad(144,129);
         this.addTip();
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(293,500,188,25,"center",18,16776960,true);
         this.createTitleText(141,406,218,"",845,"center",16);
         this.createTitleText(374,406,218,"",846,"center",16);
         this.createTitleText(682,517,240,"",847,"center",20,16478720,true);
      }
      
      override protected function setConfigVo(param1:int) : void
      {
         vo = ItemVoManager.getIns().getConfigVoById(param1,"Activity") as ActivityVo;
         var _loc2_:int = getDungeonId(0);
         remain = ItemVoManager.getIns().getDungeonHelperNumRemain(12);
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
            goShopHandler(31);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

