package viewers.entitys.enemys
{
   import com.wdcgame.engine.ai.actions.XiYingEffect;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.AIControl;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.IPatrolViewControl;
   import com.wdcgame.engine.entitys.IViewControl;
   import com.wdcgame.engine.entitys.ViewRecControl;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.Vector2D;
   import models.managers.BattleModelManager;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E130701 extends MonsterEntity
   {
      
      private static const Sons1Ids:Array = [131401,131402,601308,1800826];
      
      private static const Sons2Ids:Array = [131301,131302,601307,1800825];
      
      private var _lasState:String;
      
      private var _sons2:Vector.<ManEntity>;
      
      private var _son1:ManEntity;
      
      private var _time:Number = 0;
      
      private var _moving:Boolean;
      
      private var _enableGravs:Array = [];
      
      private var _son1DeadTime:Number;
      
      private var _hided:Boolean;
      
      private var _son1StayTime:Number;
      
      private var _son1MoveTime:Number;
      
      private var _son1MoveSpeed:Number;
      
      private var custom2:Object;
      
      private var _offsetY:int;
      
      private var _offsetX:int;
      
      private var __f:int;
      
      private var _skill4Time:Number = 0;
      
      public function E130701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         custom2 = this.getSkillByAc("skill2").custom;
         _son1StayTime = custom2.stayTime;
         _son1MoveTime = custom2.moveTime;
         _son1DeadTime = custom2.deadTime;
         _son1MoveSpeed = custom2.moveSpeed;
         _offsetY = custom2.offsetY;
         _offsetX = custom2.offsetY;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:IViewControl = null;
         var _loc2_:CharEntity = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         super.doInAdvance(param1);
         if(this._lasState == "skill4" && CurrentState != "skill4")
         {
            this.hide();
            this._lasState = null;
         }
         if(this._sons2 && this._sons2.length > 0 && !this._hided)
         {
            __f = __f + 1;
            if(__f >= 20)
            {
               this.hide();
            }
         }
         if(this._lasState == "skill3" && CurrentState != "skill3")
         {
            this._lasState = null;
            this.gameObject.setPosition(new Vector2D(this.gameObject.screenRangeConfigVo.x + 600,450));
         }
         if(this._lasState == "attack3" && CurrentState != "attack3")
         {
            this._lasState = null;
            this.gameObject.setPosition(new Vector2D(this.gameObject.screenRangeConfigVo.x + 600,450));
         }
         if(CurrentState == "skill4")
         {
            this._lasState = "skill4";
            this._skill4Time = 0;
         }
         if(CurrentState == "skill3")
         {
            this._lasState = "skill3";
         }
         else if(CurrentState == "attack3")
         {
            this._lasState = "attack3";
         }
         while(true)
         {
            if(this._son1)
            {
               if(_moving)
               {
                  _son1DeadTime -= param1;
                  if(_son1DeadTime <= 0)
                  {
                     this.ClearCurrentAI();
                     this.ToIdle();
                     this.ToAttack("skill5");
                     this._son1.GoToDie();
                     _son1 = null;
                     rest1();
                     return;
                  }
               }
               if(this._son1 && this._son1.isDie)
               {
                  this.ToIdle();
                  this._son1 = null;
                  rest1();
               }
               if(this._son1 && this._moving == false)
               {
                  _loc3_ = this._son1.gameObject.getComponent(IPatrolViewControl) as IViewControl;
                  if(_loc3_ && _loc3_ is ViewRecControl)
                  {
                     ViewRecControl(_loc3_).Refresh2();
                     _loc4_ = 0;
                     while(_loc4_ < _enableGravs.length)
                     {
                        if(_enableGravs[_loc4_])
                        {
                           if(_loc3_.views.indexOf(_enableGravs[_loc4_].gameObject) < 0)
                           {
                              this._enableGravs[_loc4_].body.enableGrav(true);
                              this._enableGravs[_loc4_].body.allowMove(true);
                              _enableGravs.splice(_loc4_,1);
                              break;
                           }
                        }
                        _loc4_++;
                     }
                     _loc5_ = 0;
                     while(_loc5_ < _loc3_.views.length)
                     {
                        _loc2_ = _loc3_.views[_loc5_].getComponent(CharEntity) as CharEntity;
                        if(_loc2_ && _loc2_.isWudi() == false)
                        {
                           _loc2_.body.enableGrav(false);
                           _loc2_.body.allowMove(false);
                           if(this._enableGravs.indexOf(_loc2_) < 0)
                           {
                              this._enableGravs.push(_loc2_);
                           }
                        }
                        _loc5_++;
                     }
                  }
               }
               this._time += param1;
               if(this._son1 && this._time >= _son1StayTime && this._moving == false)
               {
                  this.move();
                  this._moving = true;
               }
            }
            break;
         }
         if(_hided)
         {
            this._skill4Time += param1;
            if(this._skill4Time >= 5 && !this._sons2)
            {
               this._skill4Time = 0;
               this.show();
            }
            if(isDie)
            {
               this.show();
            }
         }
      }
      
      private function rest1() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this._enableGravs.length)
         {
            if(this._enableGravs[_loc1_].isDie == false)
            {
               this._enableGravs[_loc1_].body.enableGrav(true);
               this._enableGravs[_loc1_].body.allowMove(true);
               this._enableGravs[_loc1_].canManual = true;
            }
            _loc1_++;
         }
         this._enableGravs.length = 0;
      }
      
      private function move() : void
      {
         var _loc2_:CharEntity = null;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Vector2D = null;
         var _loc6_:XiYingEffect = null;
         var _loc4_:Array = [this._son1];
         var _loc3_:IViewControl = this._son1.gameObject.getComponent(IPatrolViewControl) as IViewControl;
         if(_loc3_)
         {
            _loc3_.Check();
            _loc7_ = 0;
            while(_loc7_ < _loc3_.views.length)
            {
               _loc2_ = _loc3_.views[_loc7_].getComponent(CharEntity) as CharEntity;
               if(_loc2_ && _loc2_.isDie == false && _loc2_.isWudi() == false)
               {
                  _loc2_.body.allowMove(true);
                  _loc2_.canManual = false;
               }
               _loc4_.push(_loc2_);
               _loc7_++;
            }
         }
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = Vector2D.weak(this.GetPosition().x + this._offsetX * this.GetDirection().x,this.GetPosition().y + this._offsetY);
            _loc6_ = new XiYingEffect(_loc4_[_loc5_],_loc1_,_son1MoveSpeed,null,_son1MoveTime);
            _loc6_.Awake();
            _son1DeadTime = custom2.deadTime;
            _loc5_++;
         }
      }
      
      override protected function doIn1Second() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ManEntity = null;
         super.doIn1Second();
         if(this._sons2)
         {
            _loc2_ = _sons2.length - 1;
            while(_loc2_ >= 0)
            {
               _loc1_ = _sons2[_loc2_];
               if(_loc1_.isDie)
               {
                  _sons2.splice(_loc2_,1);
               }
               _loc2_--;
            }
            if(this._sons2.length == 0)
            {
               this.show();
               this._sons2 = null;
            }
         }
      }
      
      private function show() : void
      {
         var _loc2_:int = 0;
         _hided = false;
         var _loc1_:AIControl = this.gameObject.getComponent(AIControl) as AIControl;
         if(_loc1_)
         {
            _loc1_.SetGetCDConNode(0);
         }
         this.CanAI = true;
         this.StartCurrentAI();
         this.needWudiEffect = true;
         _loc2_ = 0;
         while(_loc2_ < this.wudiObjec.length)
         {
            if(this.wudiObjec[_loc2_] == 1)
            {
               this.wudiObjec.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         this.gameObject.setPosition(Vector2D.weak(this.gameObject.screenRangeConfigVo.x + 600,500));
      }
      
      private function hide() : void
      {
         _hided = true;
         this.CanAI = false;
         this.PauseCurrentAI();
         this.needWudiEffect = false;
         this.wudiObjec.push(1);
         this.gameObject.setPosition(Vector2D.weak(this.gameObject.screenRangeConfigVo.x + 600,2000));
         BattleModelManager.getIns().removeMeHatredEntity(this.gameObject);
      }
      
      private function ttt1() : void
      {
         BuffManager.getIns().createBuffs(14,this,this);
      }
      
      override public function get isHide() : Boolean
      {
         if(_hided)
         {
            return true;
         }
         return super.isHide;
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         super.OnSummon(param1);
         var _loc2_:ManEntity = param1.getComponent(ManEntity) as ManEntity;
         if(_loc2_)
         {
            if(Sons2Ids.indexOf(_loc2_.manConfig.id) > -1)
            {
               if(!this._sons2)
               {
                  this._sons2 = new Vector.<ManEntity>();
               }
               this._sons2.push(_loc2_);
               __f = 0;
            }
            else if(Sons1Ids.indexOf(_loc2_.manConfig.id) > -1)
            {
               _time = 0;
               this._moving = false;
               this._son1 = _loc2_;
            }
         }
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         rest1();
      }
   }
}

