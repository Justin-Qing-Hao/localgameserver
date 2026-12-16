package modules.gameHighJump.view
{
   import flash.display.MovieClip;
   import models.vo.module.ItemVoManager;
   import modules.abasicGame.BMItemVo;
   import modules.abasicGame.BasicMinItem;
   import modules.abasicGame.BasicMinLoop;
   import modules.gameHighJump.model.GHJProxy;
   
   public class HJCloud extends BasicMinLoop
   {
      
      public static const minx:int = 150;
      
      public static const maxx:int = 800;
      
      protected var bottom:Number;
      
      protected var startHeight:Number;
      
      public function HJCloud(param1:String)
      {
         super(param1);
      }
      
      override protected function initView() : void
      {
         this.createBg("loopSideBg");
         super.initView();
         configVos = ItemVoManager.getIns().getConfigVosByKey("ClimbHighItem");
         this.initData();
         this.createItem();
      }
      
      override protected function createItem() : void
      {
         var _loc1_:int = 0;
         items.length = 0;
         this.addChildItem(itemVos[0]);
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            this.addItemVo();
            _loc1_++;
         }
         this._curr = items[0];
      }
      
      override protected function initData() : void
      {
         bottom = 590;
         super.initData();
      }
      
      override public function onLoop() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MinItem = null;
         if(this.role.y < middle)
         {
            _speed = 0;
         }
         else
         {
            _speed = 0;
         }
         this.startHeight += speed;
         bottomDestory = bottom + 120;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.onLoop();
            if(_loc1_.canHit == false)
            {
               _loc1_.alpha -= 0.05;
               _loc1_.y += 10;
            }
            _loc1_.y += speed;
            if(this.y + _loc1_.y > bottomDestory)
            {
               _loc1_.removeFromParent(true);
               this.addItemVo();
               this.newDispatchEvent("remove");
            }
            _loc2_++;
         }
         this.pushPool();
         this.onLoopBg(0,speed);
      }
      
      public function checkFall() : void
      {
         var _loc2_:MinItem = items[0];
         var _loc1_:Boolean = role.y > _loc2_.y + _loc2_.height;
         if(_loc1_)
         {
            this.onLoopBg(0,-2);
         }
      }
      
      override public function onLoopBg(param1:Number = 0, param2:Number = 0) : void
      {
         var _loc5_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc4_:Number = NaN;
         _loc5_ = 0;
         while(_loc5_ < loopBgs.length)
         {
            _loc3_ = loopBgs[_loc5_];
            _loc3_.y += param2;
            if(param2 < 0)
            {
               if(this.y + _loc3_.y <= -_loc3_.height)
               {
                  _loc4_ = _loc3_.y + _loc3_.height;
                  _loc3_.y = _loc3_.height + _loc4_;
                  if(_loc5_ == 0)
                  {
                     _loc3_.y += param2;
                  }
               }
            }
            else if(this.y + _loc3_.y >= _loc3_.height)
            {
               _loc4_ = _loc3_.y - _loc3_.height;
               _loc3_.y = -_loc3_.height + _loc4_;
               if(_loc5_ == 0)
               {
                  _loc3_.y += param2;
               }
            }
            _loc5_++;
         }
      }
      
      public function get jumpHigh() : Number
      {
         return MinItem(curr).jumpHigh;
      }
      
      override protected function addChildItem(param1:BMItemVo) : void
      {
         var _loc10_:MinItem = null;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc6_:BasicMinItem = this.getItem(param1,MinItem);
         container.addChildAt(_loc6_,0);
         var _loc4_:Number = 800;
         var _loc8_:Number = 150;
         if(items.length == 0)
         {
            startHeight = bottom - _loc6_.height;
         }
         else
         {
            _loc10_ = items[items.length - 1];
            _loc5_ = GHJProxy.helpVo.distanceMin;
            if(_loc10_.width < _loc4_)
            {
               _loc2_ = _loc10_.x + _loc10_.width / 2;
               _loc9_ = 470;
               if(_loc2_ < _loc9_)
               {
                  _loc3_ = _loc10_.x + _loc10_.width;
                  _loc7_ = _loc4_ - (_loc10_.x + _loc10_.width) - _loc5_;
                  _loc6_.x = _loc10_.x + _loc5_ + Math.random() * _loc7_;
                  if(_loc6_.x > _loc4_)
                  {
                     _loc6_.x = _loc4_ - _loc6_.width;
                  }
               }
               else
               {
                  _loc3_ = _loc10_.x - _loc10_.width;
                  _loc7_ = _loc3_ - _loc5_;
                  _loc6_.x = _loc3_ - _loc5_ - Math.random() * _loc7_;
                  if(_loc6_.x < _loc8_)
                  {
                     _loc6_.x = _loc8_;
                  }
               }
            }
            else
            {
               _loc6_.x = _loc8_ + Math.random() * (_loc4_ - _loc6_.width - _loc8_);
            }
            startHeight -= GHJProxy.helpVo.hightDistance;
         }
         _loc6_.y = startHeight;
         items.push(_loc6_);
      }
      
      override protected function dieHitComplete(param1:BasicMinItem) : void
      {
         super.dieHitComplete(param1);
         if(curr.itemVo.hitIsDie == 1)
         {
            newDispatchEvent("over");
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MinItem = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.removeFromParent(true);
               _loc2_++;
            }
            items = null;
            itemVos = null;
            configVos = null;
         }
         super.dispose();
      }
   }
}

