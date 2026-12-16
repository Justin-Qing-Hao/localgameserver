package modules.activityAlone.view
{
   import models.vo.module.ActivityCommon;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.activityAlone.iface.IActivityAlone;
   import modules.utils.IconLoad;
   import modules.utils.LayoutManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class BullKing extends ActivtiyAloneBasic implements IActivityAlone
   {
      
      protected var btnFight0:McMoreButton;
      
      protected var btnFight1:McMoreButton;
      
      public function BullKing()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.setMainPanel();
         super.render();
         this.setView();
      }
      
      protected function setMainPanel() : void
      {
         mainPanel = addMovieClip("bullKing");
      }
      
      override protected function initView() : void
      {
         super.initView();
         btnFight0 = createMcMoreButton("btnFight_0");
         btnFight1 = createMcMoreButton("btnFight_1");
      }
      
      protected function setView() : void
      {
         initView();
         setConfigVo(ActivityCommon.bullKingId);
         createProp();
         this.createTitleText(692,540,255,"",370,"left",20,16776960,true);
         this.createTitleText(628,455,154,"",778,"center",14);
         this.setIconLoad(403,155);
      }
      
      protected function setIconLoad(param1:int, param2:int) : void
      {
         iconLoad = new IconLoad();
         iconLoad.load(iconLoad.getIconUrlByType("activity",vo.icon));
         this.addChild(iconLoad);
         iconLoad.x = param1;
         iconLoad.y = param2;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         _data.id = getDungeonId(int(_loc2_.buttonmc.name.split("_")[1]));
         callGoFight();
      }
      
      protected function getRemain() : int
      {
         return ItemVoManager.getIns().getDungeonHelperNumRemain(9);
      }
      
      override protected function setConfigVo(param1:int) : void
      {
         vo = ItemVoManager.getIns().getConfigVoById(param1,"Activity") as ActivityVo;
         var _loc2_:int = getDungeonId(0);
         remain = getRemain();
         txtNum.text = "今日剩余挑战次数：" + remain;
         _data = {
            "remain":remain,
            "id":_loc2_
         };
         if(remain == 0)
         {
            btnFight0.currentPage = 1;
            btnFight1.currentPage = 1;
            txtNum.text = "花费" + ItemVoManager.getIns().getLevelConfigVo(_loc2_).consume_count + "点券可以再次挑战";
         }
         this.addTip();
      }
      
      protected function createProp() : void
      {
         var _loc5_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc4_:int = int(vo.itemIds.length);
         propMessage = this.createPropBodyMessage(0,0,_loc4_,_loc4_);
         var _loc1_:int = Math.floor(_loc4_ / 2);
         var _loc2_:int = Math.ceil(_loc4_ / 2);
         LayoutManager.displayRankPart(propMessage.array,[_loc1_,_loc1_,2,0,404,290],[_loc2_,_loc2_,2,0,404,401]);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_ = new ItemVo(vo.itemIds[_loc5_],0);
            propMessage.propBodys[_loc5_].addPropByItemVo(_loc3_);
            _loc5_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(458,491,188,25,"left",18,16776960,true);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

