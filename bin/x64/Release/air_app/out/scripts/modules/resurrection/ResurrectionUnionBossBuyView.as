package modules.resurrection
{
   import com.wdcgame.net.AssetManager;
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.managers.ModelManager;
   import models.vo.module.MallVo;
   import viewers.component.IconItem;
   
   public class ResurrectionUnionBossBuyView extends Sprite
   {
      
      private var _time:int;
      
      private var _btns:MovieClip;
      
      private var lastDate:Date;
      
      public function ResurrectionUnionBossBuyView()
      {
         var _loc2_:* = undefined;
         var _loc3_:Class = null;
         var _loc5_:MallVo = null;
         var _loc4_:int = 0;
         super();
         var _loc1_:Class = AssetManager.getIns().getClass("resurrection","mc_buy_item");
         if(_loc1_)
         {
            _loc2_ = new _loc1_();
            addChild(_loc2_);
            _loc3_ = AssetManager.getIns().getClass("resurrection","btns_fh1");
            _btns = new _loc3_();
            addChild(_btns);
            _btns.y = 54;
            _time = 10000;
            lastDate = new Date();
            TextField(_btns["txt_time"]).mouseEnabled = false;
            updateTimeTxt(_time);
            if(_loc2_.txt_sl)
            {
               _loc5_ = ModelManager.getShopPropItem(101001001);
               _loc2_.txt_sl.text = int(_loc5_.consume_count) * 1;
               _loc2_.txt_buyn.text = "1";
            }
            _loc2_.mc_useTip.visible = false;
            _loc2_.txt_num.visible = false;
            _loc4_ = BagModelManager.getIns().getUseItemNumById(101001001);
            _loc2_.mc_icon.addChild(new IconItem(101001001,_loc4_,false));
            updateTimeTxt(_time);
            setTimeout(updatetime,1000);
         }
      }
      
      private function updatetime() : void
      {
         var _loc1_:Date = new Date();
         _time -= _loc1_.time - this.lastDate.time;
         this.lastDate = _loc1_;
         updateTimeTxt(_time / 1000);
         if(_time < 0)
         {
            if(this.parent && this.parent.contains(this))
            {
               this.parent.removeChild(this);
            }
         }
         else
         {
            setTimeout(updatetime,1000);
         }
      }
      
      public function get btns() : MovieClip
      {
         return _btns;
      }
      
      private function updateTimeTxt(param1:int) : void
      {
         _btns["txt_time"].text = "" + param1;
      }
   }
}

