package modules.activityAlone.view
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ActivityCommon;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.activityAlone.iface.IActivityAlone;
   import modules.utils.LayoutManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class MoLong extends ActivtiyAloneBasic implements IActivityAlone
   {
      
      protected var btnFight1:McMoreButton;
      
      protected var btnFight2:McMoreButton;
      
      protected var name:String;
      
      protected var activeId:int;
      
      protected var dungeonHelperId:int;
      
      protected var txtFight:TextField;
      
      public function MoLong()
      {
         super();
      }
      
      protected function setConfig() : void
      {
         name = "moLong";
         dungeonHelperId = 7;
         activeId = ActivityCommon.moLongId;
      }
      
      override protected function render() : void
      {
         this.setConfig();
         mainPanel = addMovieClip(name);
         super.render();
         initView();
         setConfigVo(activeId);
         createProp();
         addCartoon();
      }
      
      protected function addCartoon() : void
      {
         var _loc1_:String = AssetsURL.getCartoonUrl("moLong.swf");
         AssetManager.getIns().loadAsset(_loc1_,"swf",onLoadComplete);
      }
      
      protected function onLoadComplete(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         var _loc2_:MovieClip = _loc3_.loaderInfo.loader.content as MovieClip;
         this.addChild(_loc2_);
      }
      
      protected function createProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemVo = null;
         propMessage = this.createPropBodyMessage(0,0,3);
         LayoutManager.displayRankPart(propMessage.array,[1,1,30,0,280,412],[2,2,30,0,542,412]);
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
         if(mainPanel["btnStove"])
         {
            btnStove = mainPanel["btnStove"];
            btnStove.addEventListener("click",onClick);
         }
         btnFight1 = createMcMoreButton("btnFight_0");
         btnFight2 = createMcMoreButton("btnFight_1");
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(376,357,188,25,"center",18,16776960,true);
         this.createTitleText(362,545,10,"",693,"left",16,16763904,true);
         this.createTitleText(187,513,240,"",691,"center",16);
         this.createTitleText(499,513,240,"",692,"center",16);
      }
      
      override protected function setConfigVo(param1:int) : void
      {
         vo = ItemVoManager.getIns().getConfigVoById(param1,"Activity") as ActivityVo;
         var _loc2_:int = getDungeonId(0);
         remain = ItemVoManager.getIns().getDungeonHelperNumRemain(dungeonHelperId);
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
            goShopHandler(29);
         }
      }
      
      override public function callGoStove() : void
      {
         if(Boolean(goStoveHandler))
         {
            goStoveHandler(34);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

