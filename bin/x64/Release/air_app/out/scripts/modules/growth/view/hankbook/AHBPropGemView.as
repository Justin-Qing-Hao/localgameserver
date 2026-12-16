package modules.growth.view.hankbook
{
   import models.vo.module.PropVo;
   import modules.utils.Unify;
   
   public class AHBPropGemView extends AHBasView
   {
      
      public function AHBPropGemView(param1:String)
      {
         super(param1);
      }
      
      override protected function selectIndex(param1:*) : void
      {
         var _loc6_:int = 0;
         var _loc5_:PropVo = null;
         var _loc4_:String = types[param1];
         var _loc3_:Array = Unify.vos("Prop");
         var _loc2_:int = int(_loc3_.length);
         datas = [];
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc5_ = _loc3_[_loc6_];
            if(_loc5_.propSubType == 1)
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

