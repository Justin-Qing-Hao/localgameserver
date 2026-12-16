package modules.speedDevelop.view
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.display.MovieClip;
   import models.vo.module.ActivityVo;
   import models.vo.module.SpeedDevelopVo;
   import models.vo.players.ItemVo;
   import modules.activityAlone.view.XieWukong;
   import modules.speedDevelop.model.SDProxy;
   import modules.utils.IconLoad;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   
   public class SDPlayerView extends XieWukong
   {
      
      private var avo:ActivityVo;
      
      private var cartoon:MovieClip;
      
      private var iconLoad:IconLoad;
      
      public function SDPlayerView()
      {
         super();
      }
      
      override protected function setConfig() : void
      {
         name = "playerPanel";
      }
      
      public function update(param1:Object) : void
      {
         var _loc3_:int = Number(param1);
         _loc3_ -= 1;
         var _loc4_:SpeedDevelopVo = SDProxy.getSDVo();
         var _loc2_:int = int(_loc4_.xie_activityId.split(";")[_loc3_]);
         dungeonHelperId = _loc4_.dungeonHelperType.split(";")[_loc3_];
         avo = Unify.vo(_loc2_,"Activity");
         activeId = avo.id;
         vo = Unify.vo(activeId,"Activity");
         if(txtNum)
         {
            setConfigVo(activeId);
            createProp();
            addCartoon();
         }
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(356,500,209,25,"center",18,16776960,true);
         this.createTitleText(184,461,210,"",845,"center",16,16777215);
         this.createTitleText(529,461,210,"",946,"center",16,16777215);
      }
      
      override protected function createProp() : void
      {
         var _loc6_:int = 0;
         var _loc3_:ItemVo = null;
         if(!propMessage)
         {
            super.createProp();
         }
         LayoutManager.displayRankPart(propMessage.array,[2,2,30,0,211,363],[2,2,30,0,561,363]);
         var _loc1_:Array = vo.itemId.split(",");
         var _loc2_:Array = _loc1_[0].split(";");
         var _loc4_:Array = _loc1_[1].split(";");
         var _loc5_:Array = _loc2_.concat(_loc4_);
         removePropBodyAll(propMessage);
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc3_ = new ItemVo(_loc5_[_loc6_],0);
            propMessage.propBodys[_loc6_].addPropByItemVo(_loc3_);
            _loc6_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function addCartoon() : void
      {
         this.addCover(3);
         if(cartoon)
         {
            this.removeChild(cartoon);
            cartoon = null;
         }
         if(iconLoad)
         {
            this.removeChild(iconLoad);
            iconLoad = null;
         }
         if(mainPanel["roleMc"])
         {
            this.hide("roleMc");
         }
         var _loc1_:String = AssetsURL.getCartoonUrl(avo.posNames[1] + ".swf");
         AssetManager.getIns().loadAsset(_loc1_,"swf",onLoadComplete);
      }
      
      override protected function onLoadComplete(... rest) : void
      {
         this.removeCover();
         var _loc2_:AssetItem = rest[0];
         cartoon = _loc2_.loaderInfo.loader.content as MovieClip;
         cartoon.y = -10;
         this.addChild(cartoon);
         setNoMouseEvent(cartoon);
         iconLoad = new IconLoad();
         iconLoad.x = 88;
         iconLoad.y = 140;
         this.addChildAt(iconLoad,0);
         iconLoad.load(iconLoad.getIconUrlByType("speedDevelop",vo.icon));
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

