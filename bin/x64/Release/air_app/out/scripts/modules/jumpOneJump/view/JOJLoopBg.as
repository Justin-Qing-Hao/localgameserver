package modules.jumpOneJump.view
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import models.GameData;
   import models.vo.module.ItemVoManager;
   import models.vo.module.JumpItemVo;
   import modules.basic.BasicView;
   import modules.jumpOneJump.model.JOJProxy;
   import modules.utils.ModuleRole;
   import modules.utils.Unify;
   
   public class JOJLoopBg extends BasicView
   {
      
      private var loopBgs:Array = [];
      
      public var items:Vector.<Item> = new Vector.<Item>();
      
      private var _speed:Number;
      
      public var role:ModuleRole;
      
      private var middle:Number;
      
      private var jumpItemVos:Array = [];
      
      private var probabilityAll:Number = 0;
      
      private var wuyaVo:JumpItemVo;
      
      private var wuya:Item;
      
      private var curr:Item;
      
      public function JOJLoopBg(param1:String)
      {
         this.moduleName = param1;
         super();
         middle = 940 >> 1;
         this.initData();
         this.createBg();
         this.createCloud();
      }
      
      private function createBg() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = this.getMovieClip("loopBg");
            this.addChild(_loc1_);
            _loc1_.x = _loc2_ * _loc1_.width;
            loopBgs.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function createCloud() : void
      {
         var _loc2_:int = 0;
         items.length = 0;
         var _loc1_:Array = [jumpItemVos[0],jumpItemVos[1]];
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            this.getCloud(_loc1_[_loc2_]);
            _loc2_++;
         }
      }
      
      private function getCloud(param1:JumpItemVo) : void
      {
         var _loc8_:Item = null;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc6_:Item = new Item(this.moduleName,param1);
         this.addChild(_loc6_);
         if(items.length == 0)
         {
            _loc6_.x = 0;
         }
         else
         {
            _loc8_ = items[items.length - 1];
            _loc5_ = _loc8_.x + _loc8_.width + _loc6_.itemVo.basisDistance + 30;
            _loc7_ = GameData.STAGE_WIDTH - _loc5_ - _loc6_.width - 60;
            _loc6_.x = _loc5_ + Math.random() * _loc7_;
         }
         _loc6_.y = this.itemY;
         _loc6_.alpha = 0;
         TweenLite.to(_loc6_,0.2,{
            "alpha":1,
            "onComplete":_loc6_.addEventMoveCloud
         });
         items.push(_loc6_);
         if(items.length >= 2)
         {
            _loc3_ = JOJProxy.meter;
            if(_loc3_ >= wuyaVo.showAfterMeter)
            {
               _loc4_ = Math.random();
               if(param1.crowProbability > _loc4_ && _loc8_.itemVo.crowProbability > _loc4_)
               {
                  _loc2_ = _loc6_.x - (_loc8_.x + _loc8_.width);
                  if(_loc2_ >= wuyaVo.basisDistance)
                  {
                     if(wuya)
                     {
                        this.removeWuYa();
                     }
                     wuya = new Item(this.moduleName,wuyaVo);
                     this.addChild(wuya);
                     wuya.x = _loc8_.x + _loc8_.width + _loc2_ / 2;
                     wuya.y = this.itemY;
                     wuya.alpha = 0;
                     TweenLite.to(wuya,0.2,{
                        "alpha":1,
                        "onComplete":wuya.addEventMoveCloud
                     });
                  }
               }
            }
         }
      }
      
      public function get itemY() : Number
      {
         return GameData.STAGE_HEIGHT * 3 / 5;
      }
      
      protected function initData() : void
      {
         var _loc6_:int = 0;
         var _loc5_:JumpItemVo = null;
         var _loc2_:int = JOJProxy.meter;
         var _loc1_:int = JOJProxy.helpVo.meterMax;
         var _loc4_:Array = ItemVoManager.getIns().getConfigVosByKey("JumpItem");
         Unify.arraySortByParam(_loc4_,"id");
         var _loc3_:int = int(_loc4_.length);
         if(_loc2_ < _loc1_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc3_ - 1)
            {
               _loc5_ = _loc4_[_loc6_];
               if(_loc5_.type == 1)
               {
                  if(_loc2_ >= _loc5_.showAfterMeter)
                  {
                     if(jumpItemVos.indexOf(_loc5_) == -1)
                     {
                        jumpItemVos.push(_loc5_);
                        probabilityAll += _loc5_.probability;
                     }
                  }
               }
               else if(_loc5_.type == 2)
               {
                  wuyaVo = _loc5_;
               }
               _loc6_++;
            }
         }
         else
         {
            jumpItemVos.push(_loc4_[_loc3_ - 1]);
         }
      }
      
      protected function addJumpItemVo() : void
      {
         var _loc6_:int = 0;
         var _loc5_:JumpItemVo = null;
         this.initData();
         var _loc2_:int = JOJProxy.meter;
         var _loc1_:int = JOJProxy.helpVo.meterMax;
         var _loc3_:Number = Math.random();
         var _loc4_:int = int(jumpItemVos.length);
         _loc3_ *= probabilityAll;
         if(_loc2_ < _loc1_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               _loc5_ = jumpItemVos[_loc6_];
               if(_loc3_ <= _loc5_.probability)
               {
                  this.getCloud(_loc5_);
                  break;
               }
               _loc3_ -= _loc5_.probability;
               _loc6_++;
            }
         }
         else
         {
            this.getCloud(jumpItemVos[_loc4_ - 1]);
         }
      }
      
      public function setRole(param1:ModuleRole) : void
      {
         this.role = param1;
         this.initRole();
      }
      
      public function jumpUp() : void
      {
         if(this.curr)
         {
            this.curr.removeEvent();
         }
      }
      
      private function initRole() : void
      {
         var _loc1_:Item = this.items[0];
         this.role.x = _loc1_.x + _loc1_.width / 2;
         this.setRolePosY(_loc1_);
         this.newDispatchEvent("change");
      }
      
      private function setRolePosY(param1:Item) : void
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
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < loopBgs.length)
         {
            _loc1_ = loopBgs[_loc3_];
            _loc1_.x = _loc3_ * _loc1_.width;
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.removeEvent();
            this.removeChild(_loc2_);
            _loc3_++;
         }
         this.removeWuYa();
         this.probabilityAll = 0;
         this.jumpItemVos.length = 0;
         this.initData();
         this.createCloud();
         this.initRole();
      }
      
      private function removeWuYa() : void
      {
         if(wuya)
         {
            wuya.removeEvent();
            this.removeChild(wuya);
            wuya = null;
         }
      }
      
      public function end() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.removeEvent();
            _loc2_++;
         }
         this.removeWuYa();
      }
      
      public function resurgence() : void
      {
         curr = this.items[this.items.length - 1];
         this.role.x = curr.x + curr.width / 2;
         this.setRolePosY(curr);
         this.checkHit();
      }
      
      public function onLoop() : void
      {
         if(this.role.x > middle)
         {
            this.onMove();
         }
      }
      
      public function onBackMove() : void
      {
         this.onMove();
      }
      
      private function onMove() : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:MovieClip = null;
         var _loc3_:Item = null;
         _loc4_ = 0;
         while(_loc4_ < loopBgs.length)
         {
            _loc2_ = loopBgs[_loc4_];
            _loc2_.x -= speed;
            if(_loc2_.x <= -_loc2_.width)
            {
               _loc1_ = _loc2_ == loopBgs[0] ? loopBgs[1] : loopBgs[0];
               _loc2_.x = _loc1_.x + _loc1_.width;
               if(_loc4_ == 0)
               {
                  _loc2_.x -= speed;
               }
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc3_ = items[_loc4_];
            _loc3_.x -= speed;
            _loc4_++;
         }
         if(wuya)
         {
            wuya.x -= speed;
         }
         this.role.x -= speed;
      }
      
      private function removeCloud() : void
      {
         var _loc1_:Item = items[0];
         if(_loc1_.x < -_loc1_.width)
         {
            this.removeChild(_loc1_);
            this.items.splice(0,1);
         }
         if(wuya)
         {
            if(wuya.x < -wuya.width)
            {
               this.removeChild(wuya);
               wuya = null;
            }
         }
         if(items.indexOf(this.curr) == items.length - 1)
         {
            this.addJumpItemVo();
         }
      }
      
      public function checkHit() : Boolean
      {
         var mc:Item;
         var hitWuYaCom:* = function():void
         {
            mc = items[items.length - 1];
            checkCom();
            newDispatchEvent("remove");
         };
         var checkCom:* = function():void
         {
            setRolePosY(mc);
            curr = mc;
            curr.removeEvent();
            if(curr.itemVo.id == 99)
            {
               newDispatchEvent("ROLE_PASS");
            }
         };
         var i:int = 0;
         while(i < items.length)
         {
            mc = items[i];
            if(role.y > mc.y)
            {
               if(mc.hit)
               {
                  if(mc.hit.hitTestObject(role.hitAreaPoint))
                  {
                     checkCom();
                     return true;
                  }
               }
               else if(mc.hitTestObject(role.hitAreaPoint))
               {
                  checkCom();
                  return true;
               }
            }
            i = i + 1;
         }
         if(wuya)
         {
            if(wuya.hit.hitTestObject(role))
            {
               TweenLite.to(wuya,1,{"y":1200});
               TweenLite.to(role,1,{
                  "y":900,
                  "onComplete":hitWuYaCom
               });
               return true;
            }
         }
         return false;
      }
      
      public function set speed(param1:Number) : void
      {
         _speed = param1;
      }
      
      public function get speed() : Number
      {
         return _speed;
      }
      
      public function moveComplete() : void
      {
         var _loc1_:JumpItemVo = null;
         if(this.curr)
         {
            this.removeCloud();
            _loc1_ = this.curr.itemVo;
            if(_loc1_.parameter == -1)
            {
               this.newDispatchEvent("change");
            }
            else
            {
               if(_loc1_.id == 6 || _loc1_.id == 7)
               {
                  this.curr.addEventOther(this);
               }
               if(_loc1_.id == 7 || _loc1_.id == 8)
               {
                  this.newDispatchEvent("change");
               }
               else if(_loc1_.id == 9)
               {
                  this.newDispatchEvent("change");
               }
            }
            this.checkRoleX();
         }
      }
      
      private function checkRoleX() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         var _loc2_:Array = null;
         if(this.role.x < -this.role.width / 3)
         {
            _loc3_ = 0;
            while(_loc3_ < items.length)
            {
               _loc1_ = items[_loc3_];
               _loc1_.removeEvent();
               this.removeChild(_loc1_);
               _loc3_++;
            }
            items.length = 0;
            _loc2_ = [jumpItemVos[1],jumpItemVos[2]];
            _loc3_ = 0;
            while(_loc3_ < 2)
            {
               this.getCloud(_loc2_[_loc3_]);
               _loc3_++;
            }
            this.initRole();
            this.checkRoleX();
         }
      }
      
      public function get endDistance() : Number
      {
         return curr.x + 133;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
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
            jumpItemVos = null;
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.events.Event;
import flash.geom.Point;
import models.GameData;
import models.vo.module.JumpItemVo;
import modules.basic.BasicView;
import modules.jumpOneJump.view.JOJLoopBg;

class Item extends BasicView
{
   
   private var vo:JumpItemVo;
   
   private var target:Number;
   
   private var sign:int = 1;
   
   private var distance:int = 100;
   
   private var time:int = 0;
   
   private var main:JOJLoopBg;
   
   private var cloud:MovieClip;
   
   public var id:int;
   
   public function Item(param1:String, param2:JumpItemVo)
   {
      this.moduleName = param1;
      this.vo = param2;
      this.id = param2.id;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("item_" + vo.id);
      if(this.mainPanel.cloud)
      {
         cloud = this.mainPanel.cloud;
         cloud.gotoAndStop(1);
      }
      if(vo.id == 7)
      {
         mainPanel.hit.height = 62;
         mainPanel.hit.y = 0;
      }
   }
   
   public function get itemVo() : JumpItemVo
   {
      return vo;
   }
   
   public function playCloud() : void
   {
      if(this.cloud)
      {
         cloud.play();
      }
   }
   
   public function addEventMoveCloud() : void
   {
      if(vo.id == 8 || vo.id == 9 || vo.id == 10)
      {
         distance = vo.parameter;
         if(vo.id == 8)
         {
            this.target = this.x + distance;
         }
         else if(vo.id == 9)
         {
            this.target = this.y - distance;
         }
         else if(vo.id == 10)
         {
            this.target = this.y;
         }
         this.removeEvent();
         this.addEventListener("enterFrame",onLoop);
      }
   }
   
   public function addEventOther(param1:JOJLoopBg) : void
   {
      this.main = param1;
      this.removeEvent();
      this.addEventListener("enterFrame",onLoop);
   }
   
   public function removeEvent() : void
   {
      this.removeEventListener("enterFrame",onLoop);
   }
   
   public function onLoop(param1:Event) : void
   {
      var _loc5_:Item = null;
      var _loc6_:Number = NaN;
      var _loc7_:Number = NaN;
      var _loc4_:Point = null;
      var _loc2_:Number = NaN;
      var _loc3_:int = int(vo.speed);
      if(vo.id == 6)
      {
         this.x += _loc3_;
         this.main.role.x += _loc3_;
         _loc5_ = main.items[main.items.length - 1];
         this.main.newDispatchEvent("add",_loc3_);
         if(this.hitTestObject(_loc5_) || this.x + this.width > _loc5_.x)
         {
            this.removeEvent();
            if(_loc5_.id == 8)
            {
               _loc5_.removeEvent();
            }
            this.main.newDispatchEvent("change");
         }
      }
      else if(vo.id == 7)
      {
         this.time++;
         _loc6_ = vo.parameter * 30;
         _loc7_ = _loc6_ - 30;
         if(this.time >= _loc7_)
         {
            this.playCloud();
         }
         if(this.time > _loc6_)
         {
            _loc4_ = mainPanel.parent.localToGlobal(new Point(mainPanel.x,mainPanel.y));
            if(_loc4_.x > 0)
            {
               this.main.role.y += 20;
               this.main.role.jumpDown();
               if(this.main.role.y > GameData.STAGE_HEIGHT + 110)
               {
                  this.removeEvent();
                  this.main.newDispatchEvent("remove");
               }
            }
         }
      }
      else if(vo.id == 8)
      {
         this.x += _loc3_ * sign;
         if(Math.abs(this.target - this.x) < 1)
         {
            this.sign = -1;
         }
         else if(Math.abs(this.target - this.x) > distance)
         {
            this.sign = 1;
         }
         if(this.x >= GameData.STAGE_WIDTH)
         {
            this.sign = -1;
            this.target = GameData.STAGE_WIDTH;
         }
      }
      else if(vo.id == 9)
      {
         distance = vo.parameter;
         this.y -= _loc3_ * sign;
         if(Math.abs(this.target - this.y) < 1)
         {
            this.sign = -1;
         }
         else if(Math.abs(this.target - this.y) > distance)
         {
            this.sign = 1;
         }
      }
      else if(vo.id == 10)
      {
         distance = vo.parameter / 2;
         _loc2_ = this.target / 2;
         this.y -= _loc3_ * sign;
         if(this.y < target - _loc2_)
         {
            this.sign = -1;
         }
         else if(this.y > target + _loc2_)
         {
            this.sign = 1;
         }
      }
   }
   
   public function get hit() : MovieClip
   {
      return this.mainPanel.hit;
   }
   
   override public function dispose() : void
   {
      this.removeEvent();
      super.dispose();
   }
}
