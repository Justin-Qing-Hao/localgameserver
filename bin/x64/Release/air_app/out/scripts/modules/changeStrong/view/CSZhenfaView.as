package modules.changeStrong.view
{
   import com.ywxgame.models.manager.CSManager;
   import com.ywxgame.models.manager.FormationsManager;
   import models.vo.module.StrongerShowVo;
   import models.vo.players.ItemVo;
   import modules.changeStrong.utils.LeftItem;
   import org.moon.event.MoonEvent;
   
   public class CSZhenfaView extends ACSBasicView
   {
      
      public function CSZhenfaView()
      {
         super();
      }
      
      override protected function initData() : void
      {
         var _loc8_:int = 0;
         var _loc7_:StrongerShowVo = null;
         var _loc4_:ItemVo = null;
         var _loc2_:Array = null;
         var _loc6_:Object = null;
         var _loc1_:int = 0;
         var _loc5_:Array = CSManager.getIns().getStrongerShows(["formationFlag"]);
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length)
         {
            _loc7_ = _loc5_[_loc8_];
            _loc4_ = new ItemVo(-1,0);
            _loc4_.part = "formationFlag";
            this.datas.push(_loc4_);
            _loc2_ = _loc7_.strongerResources.split(";");
            _loc6_ = FormationsManager.getIns().getDataById(_loc8_ + 1);
            for each(var _loc3_:Object in _loc6_)
            {
               _loc1_ = _loc2_.indexOf(String(_loc3_.id));
               if(_loc1_ >= 0)
               {
                  _loc2_.splice(_loc1_,1);
               }
            }
            _loc3_ = {
               "consume_type":"item",
               "consume_subType":_loc2_.join(","),
               "consume_count":"1,1,1,1"
            };
            _loc4_.data = _loc3_;
            _loc8_++;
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
         var _loc5_:Number = _loc4_.resourcesType;
         if(501 === _loc5_)
         {
            _loc3_ = CSManager.getIns().getZhenfa(_loc2_.itemVo);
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

