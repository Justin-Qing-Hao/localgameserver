package modules.unionWar.view
{
   import com.wdcgame.net.AssetItem;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.union.UnionWarVo;
   import flash.display.Bitmap;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.unionWar.model.UnionWarManager;
   
   public class UnWarTanSuoView extends UnWarViewBase
   {
      
      private var myInfo:Object;
      
      public function UnWarTanSuoView(param1:AssetItem, param2:Object = null)
      {
         super(param1);
         this.myInfo = param2 || {};
         init();
      }
      
      private function init() : void
      {
         var _loc2_:Bitmap = getBitmap("maskbg");
         _loc2_.width = 940;
         _loc2_.height = 590;
         this.addChild(_loc2_);
         _loc2_ = getBitmap("ts_bg");
         _loc2_.x = 143;
         _loc2_.y = 113;
         addChild(_loc2_);
         var _loc4_:SimpleButton = getSimpleButton("btn_close");
         _loc4_.name = "btn_close";
         _loc4_.addEventListener("click",onBtnClick);
         _loc4_.x = 723;
         _loc4_.y = 126;
         this.addChild(_loc4_);
         var _loc1_:SimpleButton = getSimpleButton("btn_ts_sc");
         _loc1_.name = "btn_ts_sc";
         _loc1_.addEventListener("click",this.onBtnClick);
         _loc1_.x = 279;
         _loc1_.y = 438;
         addChild(_loc1_);
         var _loc6_:SimpleButton = getSimpleButton("btn_ts_zl");
         _loc6_.name = "btn_ts_zl";
         _loc6_.addEventListener("click",this.onBtnClick);
         _loc6_.x = 531;
         _loc6_.y = 438;
         addChild(_loc6_);
         var _loc5_:String = "今日剩余次数：" + (myInfo.copyNum || 0);
         var _loc3_:TextField = createTextField(364,486,200,1,"center",16,7220992,false,0,_loc5_);
         this.addChild(_loc3_);
         EventManager.on("evt_closeUnionWar",this.evt_closeUnionWar);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         switch(param1.currentTarget.name)
         {
            case "btn_close":
               this.destroy();
               break;
            case "btn_ts_sc":
               _loc2_ = Math.random() * unionWarVo.helpVo.exploreDungeonId1.length;
               _loc2_ = int(unionWarVo.helpVo.exploreDungeonId1[_loc2_]);
               UnionWarManager.getIns().exploreLeagueWar(1,_loc2_,null);
               break;
            case "btn_ts_zl":
               _loc2_ = Math.random() * unionWarVo.helpVo.exploreDungeonId2.length;
               _loc2_ = int(unionWarVo.helpVo.exploreDungeonId2[_loc2_]);
               UnionWarManager.getIns().exploreLeagueWar(2,_loc2_,null);
         }
      }
      
      protected function get unionWarVo() : UnionWarVo
      {
         return UnionManager.getIns().unionWarVo;
      }
      
      private function evt_closeUnionWar() : void
      {
         this.destroy();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         EventManager.off("evt_closeUnionWar",this.evt_closeUnionWar);
      }
   }
}

