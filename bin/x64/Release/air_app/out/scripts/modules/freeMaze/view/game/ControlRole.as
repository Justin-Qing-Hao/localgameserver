package modules.freeMaze.view.game
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.utils.Timer;
   import flash.utils.clearTimeout;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import models.GameData;
   import modules.basic.BasicView;
   import modules.freeMaze.model.BuffDataManager;
   import modules.freeMaze.model.KeyDataManager;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.utils.FMUnify;
   import modules.freeMaze.view.item.BasicItem;
   import modules.utils.ModuleRole;
   
   public class ControlRole extends BasicView
   {
      
      public static const A:Number = 65;
      
      public static const S:Number = 83;
      
      public static const D:Number = 68;
      
      public static const W:Number = 87;
      
      public static const J:Number = 74;
      
      public static const K:Number = 75;
      
      protected var keys:Object = {};
      
      protected var keyDouble:Object = {};
      
      protected var isRun:Boolean;
      
      protected var isJump:Boolean;
      
      protected var role:ModuleRole;
      
      protected var jumpState:int = 0;
      
      protected var walkState:int = 0;
      
      protected var walkSpeed:Number = 5;
      
      protected var addSpeed:Number = 0;
      
      protected var jumpSpeedInit:Number = 15;
      
      protected var jumpSpeedCurr:Number = 0;
      
      private var doors:Array = [];
      
      private var floors:Array = [];
      
      private var props:Array = [];
      
      private var snares:Array = [];
      
      private var moveFloors:Array = [];
      
      private var cover:Sprite = new Sprite();
      
      private var isHitMoveFloor:Boolean;
      
      private var timer:Timer;
      
      private var godTime:Number;
      
      private var airDrop:AirDrop;
      
      public var pocket:Pocket;
      
      public var callBack:Function;
      
      public function ControlRole()
      {
         super();
         role = new ModuleRole();
         role.createHitPoint(0,30,6);
         role.createHitRole(0);
         this.addChild(role);
         airDrop = new AirDrop();
         this.addChild(airDrop);
         this.initKeyData();
         this.addChild(cover);
      }
      
      private function initKeyData() : void
      {
         this.keys[65] = false;
         this.keys[83] = false;
         this.keys[68] = false;
         this.keys[87] = false;
         this.keys[74] = false;
         this.keys[75] = false;
      }
      
      public function playGame() : void
      {
         this.keyboardClose();
         this.keyboardOpen();
         this.role.idle();
      }
      
      public function keyboardOpen() : void
      {
         if(FMConst.isPlayAnation)
         {
            this.keyboardClose();
            GameData.stage.addEventListener("keyDown",onKeyDown);
            GameData.stage.addEventListener("keyUp",onKeyUp);
            this.timeOpen();
         }
      }
      
      public function keyboardClose() : void
      {
         this.initKeyData();
         GameData.stage.removeEventListener("keyDown",onKeyDown);
         GameData.stage.removeEventListener("keyUp",onKeyUp);
         this.timeClose();
         airDrop.clear();
      }
      
      public function timeOpen() : void
      {
         this.timeClose();
         timer = new Timer(30,0);
         timer.addEventListener("timer",onLoop);
         timer.start();
      }
      
      public function timeClose() : void
      {
         if(timer)
         {
            timer.stop();
            timer.removeEventListener("timer",onLoop);
            timer = null;
         }
      }
      
      protected function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc3_:uint = param1.keyCode;
         var _loc2_:Object = {};
         _loc2_[_loc3_] = 1;
         KeyDataManager.getIns().push(_loc2_);
         this.onKeyDownCom(_loc3_);
      }
      
      public function onKeyDownCom(param1:uint) : void
      {
         var _loc4_:Boolean = false;
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         if(param1 == 87 && this.keys[param1] == false)
         {
            this.initDoor();
         }
         this.keys[param1] = true;
         if(this.isRun == false)
         {
            if(keyDouble[param1])
            {
               _loc3_ = Number(keyDouble[param1]);
               _loc2_ = getTimer();
               if(_loc2_ - _loc3_ < 200)
               {
                  this.isRun = true;
               }
            }
         }
         switch(int(param1) - 65)
         {
            case 0:
               if(this.isRun)
               {
                  this.setWalkState(-2);
               }
               else
               {
                  this.setWalkState(-1);
               }
               break;
            case 3:
               if(this.isRun)
               {
                  this.setWalkState(2);
               }
               else
               {
                  this.setWalkState(1);
               }
               break;
            case 10:
               if(this.isJump == false)
               {
                  this.isJump = true;
                  this.isHitMoveFloor = false;
                  this.jumpSpeedCurr = this.jumpSpeedInit + BuffDataManager.getIns().jump;
               }
         }
      }
      
      protected function onKeyUp(param1:KeyboardEvent) : void
      {
         var _loc3_:uint = param1.keyCode;
         var _loc2_:Object = {};
         _loc2_[_loc3_] = 0;
         KeyDataManager.getIns().push(_loc2_);
         this.onKeyUpCom(_loc3_);
         this.userItem(param1);
      }
      
      protected function userItem(param1:KeyboardEvent) : void
      {
         var _loc2_:int = int(param1.keyCode);
         pocket.userItem(_loc2_,airDrop.showBuff);
      }
      
      public function onKeyUpCom(param1:uint) : void
      {
         keyDouble[param1] = getTimer();
         this.keys[param1] = false;
         if(param1 == 65 || param1 == 68)
         {
            this.isRun = false;
            if(this.keys[65])
            {
               this.setWalkState(-1);
            }
            else if(this.keys[68])
            {
               this.setWalkState(1);
            }
         }
         this.checkIsIdle();
      }
      
      protected function checkIsIdle() : Boolean
      {
         if(this.keys[65] == false && this.keys[65] == this.keys[68])
         {
            this.walkState = 0;
            if(this.isJump == false)
            {
               role.idle();
               return true;
            }
         }
         return false;
      }
      
      public function setWalkState(param1:int) : void
      {
         this.walkState = param1;
         role.scaleX = param1 > 0 ? 1 : -1;
         if(this.isJump == false)
         {
            if(Math.abs(param1) == 1)
            {
               role.walk();
            }
            else if(Math.abs(param1) == 2)
            {
               role.run();
            }
         }
      }
      
      protected function jumpOver() : void
      {
         this.isJump = false;
         if(!this.checkIsIdle())
         {
            this.setWalkState(this.walkState);
         }
      }
      
      protected function roleDie(param1:String) : void
      {
         this.initKeyData();
         this.keyboardClose();
         this.role.die();
         this.newDispatchEvent("game over",param1);
      }
      
      protected function onLoop(param1:Event) : void
      {
         var _loc3_:Number = NaN;
         var _loc5_:BasicItem = null;
         var _loc2_:Array = null;
         var _loc8_:int = 0;
         var _loc4_:MovieClip = null;
         KeyDataManager.getIns().onLoop();
         airDrop.onLoop(floors,role.hitAreaRolet);
         cover.graphics.clear();
         if(FMConst.isDifficulty)
         {
            cover.graphics.beginFill(0);
            cover.graphics.drawRect(0,0,940,590);
            cover.graphics.drawCircle(role.x,role.y - 50,80);
         }
         if(walkState != 0)
         {
            _loc3_ = BuffDataManager.getIns().speed;
            _loc3_ = _loc3_ == 0 ? 1 : _loc3_;
            role.x += walkState * walkSpeed * _loc3_;
         }
         role.x += addSpeed;
         var _loc7_:Number = 566;
         if(role.y > _loc7_)
         {
            role.y = _loc7_;
            this.jumpOver();
         }
         if(role.x < 0)
         {
            role.x = 0;
         }
         else if(role.x > 940)
         {
            role.x = 940;
         }
         for each(_loc5_ in snares)
         {
            _loc5_.play();
         }
         for each(_loc5_ in moveFloors)
         {
            _loc5_.play();
         }
         if(FMUnify.isPlayTest2)
         {
            for each(_loc5_ in snares)
            {
               _loc2_ = _loc5_.grandsons;
               _loc8_ = 0;
               while(_loc8_ < _loc2_.length)
               {
                  _loc4_ = _loc2_[_loc8_];
                  if(_loc4_)
                  {
                     if(role.hitAreaRolet.hitTestObject(_loc4_))
                     {
                        if(_loc4_.parent.alpha > 0.6 && role.alpha == 1)
                        {
                           if(BuffDataManager.getIns().life == 1)
                           {
                              BuffDataManager.getIns().removeLife();
                              this.setIsCanHit(false);
                              return;
                           }
                           this.roleDie(null);
                           return;
                        }
                     }
                  }
                  _loc8_++;
               }
            }
         }
         for each(_loc5_ in moveFloors)
         {
            _loc2_ = _loc5_.grandsons;
            _loc8_ = 0;
            while(_loc8_ < _loc2_.length)
            {
               _loc4_ = _loc2_[_loc8_];
               if(_loc4_)
               {
                  if(isHitMoveFloor || this.isJump && role.isJumpDown)
                  {
                     if(role.hitAreaPoint.hitTestObject(_loc4_))
                     {
                        if(_loc5_.originalId == 31000)
                        {
                           this.jumpOver();
                           isHitMoveFloor = true;
                           role.y = _loc5_.y + _loc4_.y + 5;
                        }
                        else if(_loc5_.originalId == 32000)
                        {
                           role.y = _loc5_.y + _loc4_.y + 5;
                           this.jumpOver();
                           role.run();
                           addSpeed = _loc5_.isForward ? 30 : -30;
                           role.x += addSpeed;
                        }
                        else if(_loc5_.originalId == 33000)
                        {
                           _loc5_.alonePlay();
                           role.y = _loc5_.y - 50;
                           this.isJump = true;
                           this.isHitMoveFloor = false;
                           this.jumpSpeedCurr = this.jumpSpeedInit * 1.5;
                        }
                        return;
                     }
                  }
               }
               _loc8_++;
            }
         }
         for each(_loc5_ in floors)
         {
            if(this.isJump && role.isJumpDown)
            {
               if(role.hitAreaPoint.hitTestObject(_loc5_))
               {
                  this.jumpOver();
                  isHitMoveFloor = false;
                  role.y = _loc5_.y + 5;
                  addSpeed = 0;
                  return;
               }
            }
         }
         if(addSpeed != 0)
         {
            if(addSpeed > 0)
            {
               addSpeed -= 1;
               if(addSpeed < 0)
               {
                  addSpeed = 0;
               }
            }
            else
            {
               addSpeed += 1;
               if(addSpeed > 0)
               {
                  addSpeed = 0;
               }
            }
         }
         if(this.isJump)
         {
            role.y -= jumpSpeedCurr = jumpSpeedCurr - 1;
            if(jumpSpeedCurr > 0)
            {
               role.jumpUp();
            }
            else
            {
               role.jumpDown();
            }
            return;
         }
         var _loc6_:Boolean = true;
         for each(_loc5_ in floors)
         {
            if(role.hitAreaPoint.hitTestObject(_loc5_))
            {
               _loc6_ = false;
            }
         }
         if(_loc6_ && this.isJump == false)
         {
            this.isJump = true;
            jumpSpeedCurr = -1;
            role.jumpDown();
         }
      }
      
      private function initDoor() : void
      {
         var _loc7_:Number = NaN;
         var _loc1_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         for each(var _loc5_:Sprite in doors)
         {
            if(role.hitAreaRolet.hitTestObject(_loc5_))
            {
               _loc7_ = _loc5_.x + _loc5_.width / 2;
               _loc1_ = _loc5_.y + _loc5_.height / 2;
               _loc6_ = role.x;
               _loc8_ = role.y - role.height / 2;
               _loc2_ = _loc7_ - _loc6_;
               _loc3_ = _loc1_ - _loc8_;
               _loc4_ = 60;
               if(Math.sqrt(_loc2_ * _loc2_ + _loc3_ * _loc3_) < _loc4_)
               {
                  if(Boolean(this.callBack))
                  {
                     airDrop.clear();
                     this.setIsCanHit(false);
                     this.callBack(_loc5_);
                     break;
                  }
               }
            }
         }
      }
      
      public function idle() : void
      {
         role.idle();
      }
      
      public function setRolePositon(param1:Number, param2:Number, param3:Boolean) : void
      {
         this.role.x = param1;
         this.role.y = param2;
         if(param3)
         {
            this.role.scaleX = 1;
            this.walkState = 0;
            this.jumpState = 0;
            this.addSpeed = 0;
            this.isJump == false;
         }
      }
      
      public function setRoleAlpha(param1:Number) : void
      {
         if(role)
         {
            role.alpha = param1;
         }
      }
      
      public function setIsCanHit(param1:Boolean) : void
      {
         var boo:Boolean = param1;
         if(BuffDataManager.getIns().hasArmor == false)
         {
            clearTimeout(godTime);
            if(role)
            {
               this.setRoleAlpha(boo ? 1 : 0.7);
               if(boo == false)
               {
                  godTime = setTimeout((function():*
                  {
                     var delay:Function;
                     return delay = function():void
                     {
                        setIsCanHit(true);
                     };
                  })(),1000);
               }
            }
         }
      }
      
      public function setData(param1:Array) : void
      {
         doors = param1[0];
         floors = param1[1];
         props = param1[2];
         snares = param1[3];
         moveFloors = param1[4];
      }
      
      public function playRecord() : void
      {
         KeyDataManager.getIns().playRecord(this);
         this.keyboardClose();
         this.timeOpen();
      }
      
      override public function dispose() : void
      {
         this.keyboardClose();
         role.removeFromParent(true);
         role = null;
      }
   }
}

