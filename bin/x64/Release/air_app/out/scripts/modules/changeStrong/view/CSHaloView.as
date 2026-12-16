package modules.changeStrong.view
{
   import com.ywxgame.models.manager.CSManager;
   import models.vo.module.StrongerShowVo;
   import models.vo.players.ItemVo;
   import modules.changeStrong.utils.LeftItem;
   import org.moon.event.MoonEvent;
   
   public class CSHaloView extends ACSBasicView
   {
      
      public function CSHaloView()
      {
         super();
      }
      
      override protected function initData() : void
      {
         var _loc4_:int = 0;
         var _loc3_:StrongerShowVo = null;
         var _loc1_:ItemVo = null;
         var _loc2_:Array = CSManager.getIns().getStrongerShows(["halo"]);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            _loc1_ = new ItemVo(-1,0);
            _loc1_.part = "halo";
            _loc1_.data = _loc3_;
            this.datas.push(_loc1_);
            _loc4_++;
         }
         createNumPage(this.datas.length);
      }
      
      override protected function onClickLeft(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         currLeftItem = param1.data as LeftItem;
         var _loc2_:Object = param1.data.param;
         var _loc4_:StrongerShowVo = _loc2_.vo;
         this.setShowVo(_loc4_);
         switch(_loc4_.resourcesType)
         {
            case 601:
               _loc3_ = CSManager.getIns().getHalo1(_loc2_.itemVo);
               break;
            case 602:
               _loc3_ = CSManager.getIns().getHalo2(_loc2_.itemVo);
               break;
            case 603:
               _loc3_ = CSManager.getIns().getHalo3(_loc2_.itemVo);
         }
         if(_loc3_)
         {
            this.updateRightTop(_loc3_);
            this.selectLight(param1.data);
         }
         else
         {
            this.hideRight();
            this.cilckTip(0,_loc4_.describe2);
         }
      }
   }
}

