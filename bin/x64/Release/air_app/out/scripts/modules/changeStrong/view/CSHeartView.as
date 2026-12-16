package modules.changeStrong.view
{
   import com.ywxgame.models.manager.CSManager;
   import com.ywxgame.models.manager.HeartMedicalManager;
   import controllers.ClickRoleHead;
   import models.vo.module.MedicalVo;
   import models.vo.module.StrongerShowVo;
   import models.vo.players.ItemVo;
   import modules.changeStrong.utils.LeftItem;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class CSHeartView extends ACSBasicView
   {
      
      public function CSHeartView()
      {
         super();
      }
      
      override protected function initData() : void
      {
         var _loc11_:int = 0;
         var _loc3_:Array = null;
         var _loc1_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:MedicalVo = null;
         var _loc7_:Array = CSManager.getIns().getStrongerShows(["heart","heartMedical"]);
         var _loc5_:ItemVo = new ItemVo(-1,0);
         _loc5_.part = "heartMedical";
         _loc5_.data = _loc7_[0];
         this.datas.push(_loc5_);
         HeartMedicalManager.getIns().setType(ClickRoleHead.index,2);
         var _loc2_:Object = HeartMedicalManager.getIns().data;
         var _loc4_:Array = Unify.vos("Medical");
         var _loc6_:int = int(_loc4_.length);
         _loc11_ = 0;
         while(_loc11_ < 6)
         {
            _loc3_ = [];
            _loc1_ = _loc11_ + 10001;
            _loc9_ = 0;
            while(_loc9_ < _loc6_)
            {
               _loc8_ = _loc4_[_loc9_];
               if(_loc8_.heartId == _loc1_)
               {
                  _loc3_.push(_loc8_.id);
               }
               _loc9_++;
            }
            Unify.arraySortByParam(_loc3_,"id",true);
            _loc1_ = int(_loc7_[_loc11_ + 1].targetId);
            _loc5_ = new ItemVo(_loc1_,0);
            _loc5_.part = "heartMedical";
            _loc5_.id = _loc1_;
            this.datas.push(_loc5_);
            for each(var _loc10_:int in _loc3_)
            {
               if(_loc2_.hasOwnProperty(_loc10_))
               {
                  _loc5_.id = _loc10_;
                  break;
               }
            }
            _loc11_++;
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
            case 701:
               _loc3_ = CSManager.getIns().getHeart(_loc2_.itemVo);
               break;
            case 702:
               _loc3_ = CSManager.getIns().getHeartMedical(_loc2_.itemVo);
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

