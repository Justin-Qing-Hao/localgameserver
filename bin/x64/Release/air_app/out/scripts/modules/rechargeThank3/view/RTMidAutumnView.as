package modules.rechargeThank3.view
{
   import flash.text.TextField;
   import models.vo.module.ShopVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   
   public class RTMidAutumnView extends BasicView
   {
      
      protected var txtTip:TextField;
      
      protected var txtTime:TextField;
      
      protected var count:int = 0;
      
      protected var vo:ShopVo;
      
      protected var propBody:PropBody;
      
      public function RTMidAutumnView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("midAutumnPanel");
         super.render();
         vo = Unify.vo(11025,"Shop");
         propMessage = this.createPropBodyMessage(0,0,2,2,89);
         txtTip = this.createTextField(148,428,368,25,"center",18,16773845,true,8464128);
         this.setProp();
      }
      
      private function setProp() : void
      {
         var _loc4_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc1_:Array = [101000026];
         var _loc3_:Array = [this.getMc("prop1")];
         if(propMessage.propBodys.length == 2)
         {
            _loc1_.push(101000007);
            _loc3_.push(this.getMc("prop2"));
         }
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc2_ = new ItemVo();
            _loc2_.setItemIdNum(_loc1_[_loc4_],0);
            propBody = propMessage.propBodys[_loc4_];
            propBody.addPropByItemVo(_loc2_);
            addPropBodyEvent(propMessage);
            propBody.x = _loc3_[_loc4_].x;
            propBody.y = _loc3_[_loc4_].y;
            _loc4_++;
         }
      }
      
      public function update() : void
      {
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = Unify.totalRechargeMoney;
         var _loc5_:Array = vo.sell_count.split(",");
         var _loc4_:Array = [_loc6_];
         _loc9_ = 0;
         while(_loc9_ < _loc5_.length)
         {
            _loc8_ = int(vo.consume_count);
            _loc2_ = int(_loc5_[_loc9_]);
            _loc3_ = Unify.rechargeMoney;
            count = Math.floor(_loc3_ / _loc8_);
            _loc1_ = Math.floor(_loc3_ / _loc8_ * _loc2_);
            _loc1_ = Math.floor(_loc1_ / _loc2_) * _loc2_;
            propBody = propMessage.propBodys[_loc9_];
            propBody.addFenShu(String(_loc1_));
            _loc7_ = (_loc6_ - _loc3_) / _loc8_ * _loc2_;
            _loc4_.push(_loc7_);
            _loc9_++;
         }
         if(propMessage.propBodys.length == 2)
         {
            txtTip.text = Unify.tip(1108,_loc4_);
         }
         else
         {
            txtTip.text = Unify.tip(1124,_loc4_);
         }
         this.buttonIsGray(this.getBtn("btn_get"),count == 0);
      }
      
      public function get param() : Object
      {
         return {
            "shopId":vo.id,
            "count":count
         };
      }
   }
}

