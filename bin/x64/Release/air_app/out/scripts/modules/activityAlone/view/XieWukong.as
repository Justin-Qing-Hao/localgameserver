package modules.activityAlone.view
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.display.MovieClip;
   import models.vo.module.ActivityCommon;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.activityAlone.iface.IActivityAlone;
   import modules.utils.LayoutManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class XieWukong extends ActivtiyAloneBasic implements IActivityAlone
   {
      
      protected var btnFight1:McMoreButton;
      
      protected var btnFight2:McMoreButton;
      
      protected var name:String;
      
      protected var activeId:int;
      
      protected var dungeonHelperId:int;
      
      public function XieWukong()
      {
         super();
      }
      
      protected function setConfig() : void
      {
         name = "xieWukong";
         dungeonHelperId = 14;
         activeId = ActivityCommon.xieWukongId;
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
         var _loc1_:String = AssetsURL.getCartoonUrl(name + ".swf");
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
         var _loc6_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc1_:Array = vo.itemId.split(",");
         var _loc2_:Array = _loc1_[0].split(";");
         var _loc4_:Array = _loc1_[1].split(";");
         var _loc5_:Array = _loc2_.concat(_loc4_);
         propMessage = this.createPropBodyMessage(0,0,_loc5_.length);
         LayoutManager.displayRankPart(propMessage.array,[_loc2_.length,_loc2_.length,30,0,209,404],[_loc4_.length,_loc4_.length,30,0,567,404]);
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc3_ = new ItemVo(_loc5_[_loc6_],0);
            propMessage.propBodys[_loc6_].addPropByItemVo(_loc3_);
            _loc6_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function initView() : void
      {
         initText();
         if(mainPanel["btn_close"])
         {
            btnClose = mainPanel["btn_close"];
            btnClose.addEventListener("click",onClick);
         }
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
         txtNum = createTextField(375,540,188,25,"center",18,16776960,true);
         this.createTitleText(641,558,10,"",947,"left",16,16763904,true);
         this.createTitleText(169,505,240,"",845,"center",16,16777215);
         this.createTitleText(520,505,240,"",946,"center",16,16777215);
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
         btnFight1.currentPage = 0;
         btnFight2.currentPage = 0;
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

