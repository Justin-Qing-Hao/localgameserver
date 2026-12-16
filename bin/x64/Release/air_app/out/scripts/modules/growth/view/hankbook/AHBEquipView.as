package modules.growth.view.hankbook
{
   import models.vo.module.EquipmentVo;
   import modules.utils.Unify;
   
   public class AHBEquipView extends AHBasView
   {
      
      public function AHBEquipView(param1:String)
      {
         super(param1);
      }
      
      override protected function selectIndex(param1:*) : void
      {
         var _loc6_:int = 0;
         var _loc5_:EquipmentVo = null;
         var _loc4_:String = types[param1];
         var _loc3_:Array = Unify.vos("Equipment");
         var _loc2_:int = int(_loc3_.length);
         datas = [];
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc5_ = _loc3_[_loc6_];
            if(_loc5_.isShowHandbook && _loc5_.part == _loc4_ && (_loc5_.roleConditions == 0 || Unify.checkRole(_loc5_.roleConditions)))
            {
               datas.push(_loc5_);
            }
            _loc6_++;
         }
         curDatas = datas;
         this.setDataNext();
      }
   }
}

