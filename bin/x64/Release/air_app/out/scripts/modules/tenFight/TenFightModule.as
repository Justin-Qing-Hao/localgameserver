package modules.tenFight
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.ywxgame.models.manager.HaloManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import localfix.LocalDailyFourUI;
   import models.vo.module.HaloDungeonVo;
   import models.vo.module.HaloHelperVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   
   public class TenFightModule extends BasicModule
   {
      
      protected var txtRemain:TextField;
      
      public function TenFightModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(908);
         txtRemain = this.createTextField(377,531,192,25,"center",18,16777215);
         this.update();
         LocalDailyFourUI.bind(this,this.mainPanel,this.txtRemain);
      }
      
      public function update() : void
      {
         var _loc1_:int = HaloManager.getIns().rewardRemain;
         txtRemain.text = Unify.tip(909,_loc1_);
         this.getBtn("btn_add").visible = _loc1_ <= 0;
         LocalDailyFourUI.refresh();
      }
      
      public function initProp(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:HaloDungeonVo = null;
         var _loc5_:LevelConfigVO = ItemVoManager.getIns().getLevelConfigVo(param1);
         if(_loc5_)
         {
            _loc3_ = int(_loc5_.showItemIds.length);
            this.propMessage = this.createPropBodyMessage(368,397,_loc3_,_loc3_,5);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               this.propMessage.propBodys[_loc4_].addPropByItemVo(new ItemVo(_loc5_.showItemIds[_loc4_],0));
               _loc4_++;
            }
            this.addPropBodyEvent(propMessage);
            _loc2_ = Unify.vo(param1,"HaloDungeon");
            this.addCartoon(_loc2_.animation);
         }
      }
      
      public function get param() : Object
      {
         var _loc1_:HaloHelperVo = HaloManager.getIns().helpVo;
         return {
            "id":_loc1_.id,
            "money":_loc1_.challengeTicket
         };
      }
      
      private function addCartoon(param1:String) : void
      {
         if(LocalDailyFourUI.preview(this.mainPanel,param1))
         {
            return;
         }
         param1 = AssetsURL.getCartoonUrl("tenFight/" + param1);
         AssetManager.getIns().loadAsset(param1,"swf",onLoadComplete);
      }
      
      private function onLoadComplete(... rest) : void
      {
         var _loc3_:AssetItem = null;
         var _loc2_:MovieClip = null;
         if(mainPanel && mainPanel.animation)
         {
            _loc3_ = rest[0];
            _loc2_ = _loc3_.loaderInfo.loader.content as MovieClip;
            mainPanel.animation.addChild(_loc2_);
         }
      }
      
      override public function dispose() : void
      {
         LocalDailyFourUI.unbind(this);
         super.dispose();
      }
   }
}

