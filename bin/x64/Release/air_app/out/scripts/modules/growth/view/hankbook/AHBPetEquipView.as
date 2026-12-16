package modules.growth.view.hankbook
{
   import models.vo.module.EquipmentVo;
   import modules.utils.Unify;
   
   public class AHBPetEquipView extends AHBasView
   {
      
      public function AHBPetEquipView(param1:String)
      {
         super(param1);
      }
      
      override protected function selectIndex(param1:*) : void
      {
         var _loc5_:int = 0;
         var _loc4_:EquipmentVo = null;
         var _loc3_:Array = Unify.vos("Equipment");
         var _loc2_:int = int(_loc3_.length);
         datas = [];
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_.isShowHandbook && _loc4_.roleConditions == 11)
            {
               datas.push(_loc4_);
            }
            _loc5_++;
         }
         curDatas = datas;
         this.setDataNext();
      }
   }
}

