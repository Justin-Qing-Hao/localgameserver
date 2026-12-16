package modules.abasicGame
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import modules.basic.BasicView;
   import modules.utils.ModuleRole;
   
   public class BasicMinLoop extends BasicView
   {
      
      public var meter:int;
      
      public var middle:Number;
      
      protected var _curr:BasicMinItem;
      
      protected var _speed:Number = 2;
      
      protected var items:Array = [];
      
      protected var configVos:Array;
      
      protected var role:ModuleRole;
      
      protected var removes:Array = [];
      
      protected var itemVos:Array = [];
      
      protected var loopBgs:Array = [];
      
      protected var probabilityAll:Number = 0;
      
      protected var container:Sprite;
      
      protected var bottomDestory:int = 1000;
      
      public function BasicMinLoop(param1:String)
      {
         this.moduleName = param1;
         super();
         this.initView();
      }
      
      protected function initView() : void
      {
         middle = 590 >> 1;
         container = new Sprite();
         this.addChild(container);
      }
      
      protected function createBg(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc2_ = this.getMovieClip(param1);
            this.addChild(_loc2_);
            loopBgs.push(_loc2_);
            _loc3_++;
         }
         initLoopBg();
      }
      
      protected function createItem() : void
      {
      }
      
      protected function initLoopBg() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = loopBgs[_loc2_];
            _loc1_.y = _loc2_ * -_loc1_.height;
            _loc2_++;
         }
      }
      
      public function setRole(param1:ModuleRole) : void
      {
         this.role = param1;
         this.addChild(this.role);
         this.initRole();
      }
      
      protected function initRole() : void
      {
         var _loc1_:BasicMinItem = this.items[0];
         this.role.x = _loc1_.x + _loc1_.width / 2;
         this.setRolePosY(_loc1_);
      }
      
      protected function initData() : void
      {
         var _loc5_:int = 0;
         var _loc4_:BMItemVo = null;
         var _loc3_:Boolean = false;
         var _loc1_:int = 0;
         var _loc2_:int = int(configVos.length);
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = configVos[_loc5_];
            _loc3_ = _loc4_.hideAfterMeter != -1 && meter >= _loc4_.hideAfterMeter;
            if(meter >= _loc4_.showAfterMeter)
            {
               if(itemVos.indexOf(_loc4_) == -1)
               {
                  if(_loc3_ == false)
                  {
                     itemVos.push(_loc4_);
                     probabilityAll += _loc4_.probability;
                  }
               }
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < itemVos.length)
         {
            _loc4_ = itemVos[_loc5_];
            _loc3_ = _loc4_.hideAfterMeter != -1 && meter >= _loc4_.hideAfterMeter;
            if(_loc3_)
            {
               _loc1_ = itemVos.indexOf(_loc4_);
               if(_loc1_ >= 0)
               {
                  itemVos.splice(_loc5_--,1);
                  probabilityAll -= _loc4_.probability;
               }
            }
            _loc5_++;
         }
      }
      
      protected function addItemVo() : void
      {
         var _loc4_:int = 0;
         var _loc3_:BMItemVo = null;
         this.initData();
         var _loc1_:Number = Math.random();
         var _loc2_:int = int(itemVos.length);
         _loc1_ *= probabilityAll;
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = itemVos[_loc4_];
            if(_loc1_ <= _loc3_.probability)
            {
               this.addChildItem(_loc3_);
               break;
            }
            _loc1_ -= _loc3_.probability;
            _loc4_++;
         }
      }
      
      protected function addChildItem(param1:BMItemVo) : void
      {
         var _loc2_:BasicMinItem = this.getItem(param1,BasicMinItem);
      }
      
      protected function getItem(param1:BMItemVo, param2:Object) : BasicMinItem
      {
         var _loc3_:BasicMinItem = DisplayObjectPool.getInstance().pop(param2) as BasicMinItem;
         _loc3_.setData(this.moduleName,param1);
         return _loc3_;
      }
      
      public function setRolePosY(param1:BasicMinItem) : void
      {
         if(param1.hit)
         {
            this.role.y = param1.y + param1.hit.y + param1.hit.height / 2;
         }
         else
         {
            this.role.y = param1.y + param1.height / 2;
         }
      }
      
      public function restart() : void
      {
         this.x = this.y = 0;
         this.meter = 0;
         this.removeItems();
         this.probabilityAll = 0;
         this.itemVos.length = 0;
         this.initData();
         this.createItem();
         this.initRole();
         this.initLoopBg();
      }
      
      public function pushPool() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BasicMinItem = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            if(this.y + _loc1_.y > bottomDestory)
            {
               DisplayObjectPool.getInstance().push(_loc1_);
               _loc1_.removeFromParent();
               items.splice(_loc2_ == 0 ? 0 : _loc2_--,1);
            }
            _loc2_++;
         }
      }
      
      public function removeItems() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BasicMinItem = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.removeFromParent(true);
            _loc2_++;
         }
         items.length = 0;
      }
      
      public function onLoop() : void
      {
      }
      
      public function onLoopBg(param1:Number = 0, param2:Number = 0) : void
      {
         var _loc6_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc5_:Number = NaN;
         var _loc4_:Number = NaN;
         _loc6_ = 0;
         while(_loc6_ < loopBgs.length)
         {
            _loc3_ = loopBgs[_loc6_];
            if(param1 != 0)
            {
               if(param1 < 0)
               {
                  if(this.x + _loc3_.x <= -_loc3_.width)
                  {
                     _loc5_ = _loc3_.x + _loc3_.width;
                     _loc3_.y = _loc3_.width + _loc5_;
                     if(_loc6_ == 0)
                     {
                        _loc3_.y += param1;
                     }
                  }
               }
               else if(this.x + _loc3_.x >= _loc3_.width)
               {
                  _loc5_ = _loc3_.x - _loc3_.width;
                  _loc3_.x = -_loc3_.width + _loc5_;
                  if(_loc6_ == 0)
                  {
                     _loc3_.x += param1;
                  }
               }
            }
            if(param2 != 0)
            {
               _loc3_.y += param2;
               if(param2 < 0)
               {
                  if(this.y + _loc3_.y <= -_loc3_.height)
                  {
                     _loc4_ = _loc3_.y + _loc3_.height;
                     _loc3_.y = _loc3_.height + _loc4_;
                     if(_loc6_ == 0)
                     {
                        _loc3_.y += param2;
                     }
                  }
               }
               else if(this.y + _loc3_.y >= _loc3_.height)
               {
                  _loc4_ = _loc3_.y - _loc3_.height;
                  _loc3_.y = -_loc3_.height + _loc4_;
                  if(_loc6_ == 0)
                  {
                     _loc3_.y += param2;
                  }
               }
            }
            _loc6_++;
         }
      }
      
      public function dieHit() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BasicMinItem = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            if(role.y > _loc1_.y && _loc1_.canHit)
            {
               if(_loc1_.dieHit)
               {
                  if(_loc1_.dieHit.hitTestObject(role.hitAreaRolet))
                  {
                     dieHitComplete(_loc1_);
                  }
               }
               else if(_loc1_.hitTestObject(role.hitAreaRolet))
               {
                  dieHitComplete(_loc1_);
               }
            }
            _loc2_++;
         }
      }
      
      protected function dieHitComplete(param1:BasicMinItem) : void
      {
         _curr = param1;
      }
      
      public function checkHit() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:BasicMinItem = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            if(role.y > _loc1_.y && _loc1_.canHit)
            {
               if(_loc1_.hit)
               {
                  if(_loc1_.hit.hitTestObject(role.hitAreaPoint))
                  {
                     checkHitComplete(_loc1_);
                     return true;
                  }
               }
               else if(_loc1_.hitTestObject(role.hitAreaPoint))
               {
                  checkHitComplete(_loc1_);
                  return true;
               }
            }
            _loc2_++;
         }
         return false;
      }
      
      protected function checkHitComplete(param1:BasicMinItem) : void
      {
         _curr = param1;
         curr.checkHit();
      }
      
      public function get curr() : BasicMinItem
      {
         return _curr;
      }
      
      public function set speed(param1:Number) : void
      {
         _speed = param1;
      }
      
      public function get speed() : Number
      {
         return _speed;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BasicMinItem = null;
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
         }
         super.dispose();
      }
   }
}

