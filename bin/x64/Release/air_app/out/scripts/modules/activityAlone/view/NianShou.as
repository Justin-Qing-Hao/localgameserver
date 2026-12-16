package modules.activityAlone.view
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.ywxgame.models.manager.ShareCountManager;
   import flash.display.MovieClip;
   import models.vo.module.ActivityCommon;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.activityAlone.iface.IActivityAlone;
   import modules.basic.BasicHelp;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class NianShou extends ActivtiyAloneBasic implements IActivityAlone
   {
      
      protected var btnFight0:McMoreButton;
      
      protected var btnFight1:McMoreButton;
      
      protected var btnFight2:McMoreButton;
      
      public function NianShou()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("nianShou");
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(749);
         initView();
         setConfigVo(ActivityCommon.nianShouId);
         createProp();
         addCartoon();
      }
      
      private function addCartoon() : void
      {
         var _loc1_:String = AssetsURL.getCartoonUrl("nianShou.swf");
         AssetManager.getIns().loadAsset(_loc1_,"swf",onLoadComplete);
      }
      
      private function onLoadComplete(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         var _loc2_:MovieClip = _loc3_.loaderInfo.loader.content as MovieClip;
         this.addChild(_loc2_);
      }
      
      protected function createProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemVo = null;
         propMessage = this.createPropBodyMessage(0,0,9);
         LayoutManager.displayRankPart(propMessage.array,[3,3,3,0,136,433],[3,3,3,0,393,433]);
         var _loc3_:Array = propMessage.array.slice(6,9);
         Unify.displayRank(_loc3_,3,3,0,646,433);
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
         btnFight0 = createMcMoreButton("btnFight_0");
         btnFight1 = createMcMoreButton("btnFight_1");
         btnFight2 = createMcMoreButton("btnFight_2");
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(376,378,188,25,"center",18,16776960,true);
         this.createTitleText(362,564,10,"",560,"left",18,16763904,true);
      }
      
      override protected function setConfigVo(param1:int) : void
      {
         vo = ItemVoManager.getIns().getConfigVoById(param1,"Activity") as ActivityVo;
         var _loc2_:int = getDungeonId(0);
         var _loc3_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc2_);
         remain = ShareCountManager.boxById(_loc3_.treasureShareId);
         txtNum.text = "今日剩余挑战次数：" + remain;
         _data = {
            "remain":remain,
            "id":_loc2_
         };
         if(remain == 0)
         {
            btnFight0.currentPage = 1;
            btnFight1.currentPage = 1;
            btnFight2.currentPage = 1;
            txtNum.text = "花费" + ItemVoManager.getIns().getLevelConfigVo(_loc2_).consume_count + "点券可以再次挑战";
         }
         this.addTip();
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
            goShopHandler(10);
         }
      }
      
      override public function get rePlayType() : String
      {
         return "fromGMRePlay";
      }
      
      override public function dispose() : void
      {
         if(btnFight0)
         {
            removeMcBtnEvent(btnFight0);
            removeMcBtnEvent(btnFight1);
            removeMcBtnEvent(btnFight2);
         }
         super.dispose();
      }
   }
}

