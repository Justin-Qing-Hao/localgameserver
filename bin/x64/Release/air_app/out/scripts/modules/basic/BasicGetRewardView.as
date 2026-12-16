package modules.basic
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.utils.MaterialManager;
   import modules.utils.prop.ItemType;
   
   public class BasicGetRewardView extends BasicViewScroll
   {
      
      public var btnClose:SimpleButton;
      
      protected var index:int = 1;
      
      public var totalPage:int = 1;
      
      public var remain:int = 1;
      
      public var isShowRemain:Boolean = false;
      
      protected var txtNum:TextField;
      
      protected var height:int = 0;
      
      public function BasicGetRewardView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         mainPanel = MaterialManager.getIns().getMovieClip("getRewardPanel");
         this.addChild(mainPanel);
         btnClose = this.getBtn("btn_close");
         createScroll(646,160,357,265);
         mainPanel.addChild(container);
         mainPanel.addChild(scrollBar);
         scrollBar.isAutoBottom = true;
         txtNum = createTextField(280,445,187,25,"left");
         mainPanel.addChild(txtNum);
      }
      
      public function removeData() : void
      {
         index = 1;
         remain = 1;
         container.removeChildren();
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc2_:Array = null;
         var _loc4_:TextField = null;
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         if(param1.hasOwnProperty("give"))
         {
            _loc2_ = param1.give;
            _loc4_ = createTextField(0,0,10,10,"left",16);
            _loc4_.text = "第" + index + "次领取获得:";
            addItem(_loc4_);
            _loc4_.y = height;
            height += _loc4_.height;
            _loc5_ = 0;
            for(; _loc5_ < _loc2_.length; _loc5_++)
            {
               _loc3_ = _loc2_[_loc5_];
               _loc4_ = createTextField(0,0,10,10,"left",16);
               if(ItemType.isSeven(_loc3_.type))
               {
                  _loc3_.id = _loc3_.subType;
                  _loc4_.appendText(ItemVoManager.getIns().getPropName(_loc3_.id) + "X" + _loc3_.count);
               }
               else if(_loc3_.type == "coin")
               {
                  if(_loc3_.subType == "duelPoint")
                  {
                     continue;
                  }
                  _loc4_.appendText(ItemType.getMoneyName(_loc3_.subType) + "+" + _loc3_.count);
               }
               addItem(_loc4_);
               _loc4_.y = height;
               _loc4_.x = 50;
               height += _loc4_.height;
            }
         }
         remain = totalPage - index;
         remain = remain < 0 ? 0 : remain;
         txtNum.text = "剩余领取次数：" + remain;
         index = index + 1;
         txtNum.visible = isShowRemain;
      }
   }
}

