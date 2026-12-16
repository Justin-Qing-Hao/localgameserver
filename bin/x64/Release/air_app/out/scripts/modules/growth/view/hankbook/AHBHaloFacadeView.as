package modules.growth.view.hankbook
{
   import models.vo.module.HaloFacadeVo;
   import modules.utils.Unify;
   
   public class AHBHaloFacadeView extends AHBasView
   {
      
      public function AHBHaloFacadeView(param1:String)
      {
         super(param1);
      }
      
      override protected function selectIndex(param1:*) : void
      {
         var _loc6_:int = 0;
         var _loc5_:HaloFacadeVo = null;
         var _loc4_:String = types[param1];
         var _loc3_:Array = Unify.vos("HaloFacade");
         var _loc2_:int = int(_loc3_.length);
         datas = [];
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc5_ = _loc3_[_loc6_];
            if(_loc5_.isShowHandbook)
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

