package modules.growth.view.hankbook
{
   import models.vo.module.FormationFlagVo;
   import modules.utils.Unify;
   
   public class AHBFormationView extends AHBasView
   {
      
      public function AHBFormationView(param1:String)
      {
         super(param1);
      }
      
      override protected function selectIndex(param1:*) : void
      {
         var _loc6_:int = 0;
         var _loc5_:FormationFlagVo = null;
         var _loc4_:String = types[param1];
         var _loc3_:Array = Unify.vos("FormationFlag");
         var _loc2_:int = int(_loc3_.length);
         datas = [];
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc5_ = _loc3_[_loc6_];
            if(_loc5_.isShowHandbook && _loc4_.indexOf(_loc5_.partType) >= 0)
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

