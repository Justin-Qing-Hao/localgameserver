package modules.growth.view.hankbook
{
   import models.vo.module.TitleVo;
   import modules.utils.Unify;
   
   public class AHBTitleView extends AHBasView
   {
      
      public function AHBTitleView(param1:String)
      {
         super(param1);
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ABItemView = null;
         items = [];
         listNum = 3;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new ABTitleView(moduleName);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,7,7,307,138);
      }
      
      override protected function selectIndex(param1:*) : void
      {
         var _loc5_:int = 0;
         var _loc4_:TitleVo = null;
         var _loc3_:Array = Unify.vos("Title");
         var _loc2_:int = int(_loc3_.length);
         datas = [];
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_.isShowHandbook && (_loc4_.roleConditions == 0 || Unify.checkRole(_loc4_.roleConditions)))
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

