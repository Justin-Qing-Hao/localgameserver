package viewers.entitys.weapons
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.BuildAnimator;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import flash.geom.Point;
   import models.vo.players.ItemVo;
   import prefabs.scripts.MagicWeaponEntity;
   import prefabs.scripts.ManEntity;
   
   public class Shenxingbaozhu extends MagicWeaponEntity
   {
      
      private var _balls:Vector.<Object>;
      
      private var _canReleaseBall:Boolean;
      
      private var _listCD:Array;
      
      public function Shenxingbaozhu(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int, param7:ItemVo, param8:LevelParam = null)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8);
      }
      
      override public function Awake() : void
      {
         var _loc7_:int = 0;
         var _loc4_:Animator = null;
         var _loc3_:BuildAnimator = null;
         var _loc5_:Object = null;
         super.Awake();
         _listCD = [];
         _balls = new Vector.<Object>();
         var _loc9_:Array = [new Point(60,-100),new Point(50,-60),new Point(60,-20)];
         var _loc8_:int = 30;
         var _loc6_:int = 30;
         if(magicItemVo.fiveElements.indexOf("2") > -1)
         {
            _loc6_ = _loc8_ = 20;
         }
         var _loc1_:Number = 1;
         var _loc2_:Number = 1;
         if(this._isInTown)
         {
            _loc1_ = 0.3;
            _loc2_ = 0.765;
         }
         _loc7_ = 0;
         while(_loc7_ < 3)
         {
            _loc4_ = new Animator();
            _loc3_ = new BuildAnimator(_loc4_,this.manRes,null,null);
            this.Display.addChild(_loc4_.Display);
            _loc4_.Display.y = _loc9_[_loc7_].y * _loc2_;
            _loc4_.Display.x = _loc9_[_loc7_].x * _loc1_;
            if(_loc7_ == 0)
            {
               _loc8_ = 0;
               _loc4_.GodAndPlay("ball_idle",1);
            }
            else
            {
               _loc8_ = _loc6_;
               _loc4_.GodAndPlay("idle",1);
            }
            if(this._isInTown)
            {
               _loc8_ = 0;
               _loc4_.Display.scaleX = _loc4_.Display.scaleY = _loc2_;
            }
            _loc5_ = {
               "ani":_loc4_,
               "cd":_loc8_,
               "tcd":_loc6_
            };
            this._balls.push(_loc5_);
            if(_loc8_ > 0)
            {
               _listCD.push(_loc5_);
            }
            _loc7_++;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:String = null;
         var _loc2_:GameObject = null;
         super.doInAdvance(param1);
         if(_listCD.length > 0)
         {
            _listCD[0].cd -= param1;
            if(_listCD[0].cd <= 0)
            {
               _listCD.shift();
            }
         }
         var _loc6_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _balls.length)
         {
            if(_balls[_loc6_].cd <= 0)
            {
               _balls[_loc6_].cd = 0;
               if(_balls[_loc6_].ani.currentAnimationName != "ball_idle")
               {
                  _balls[_loc6_].ani.Play("ball_idle");
               }
            }
            _balls[_loc6_].ani.advanceTime(param1);
            _loc6_++;
         }
         var _loc5_:int = 0;
         var _loc3_:int = 5;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = this.userVo.Id + "_" + 1 + "_+skillid=" + (3033001 + _loc5_) + "_" + "skill1_10";
            _loc2_ = GameObject.FindGameObjectByName(_loc4_);
            if(_loc2_)
            {
               _loc2_.visible = false;
            }
            _loc5_++;
         }
         this.gameObject.visible = true;
         if(hided)
         {
            this.gameObject.visible = false;
         }
      }
      
      override protected function onRleaseSkill(param1:SkillConfigVO) : void
      {
         var _loc2_:ManEntity = null;
         super.onRleaseSkill(param1);
         releaseBall();
         this.isPause = true;
         if(this._par)
         {
            _loc2_ = this._par.getComponent(ManEntity) as ManEntity;
            if(_loc2_)
            {
               param1.owner = "magicWeapon";
               _loc2_.manRes.AddManResourceVo(this.manRes);
               _loc2_.RelaseSkill(param1,_par.Position.clone(),_par.Direction.clone());
               _loc2_.gameObject.visible = false;
               _loc2_.wudiObjec.push(this.gameObject.Id);
            }
         }
      }
      
      override public function OnSkillControlBaseDestroy(param1:SkillParam, param2:GameObject) : void
      {
         var _loc4_:ManEntity = null;
         var _loc3_:int = 0;
         super.OnSkillControlBaseDestroy(param1,param2);
         _car.Position = this.gameObject.Position.clone();
         this.isPause = false;
         if(this._par)
         {
            _loc4_ = this._par.getComponent(ManEntity) as ManEntity;
            if(_loc4_)
            {
               _loc3_ = _loc4_.wudiObjec.indexOf(this.gameObject.Id);
               if(_loc3_ > -1)
               {
                  _loc4_.wudiObjec.splice(_loc3_,1);
               }
               if(!hided)
               {
                  _loc4_.gameObject.visible = true;
               }
            }
         }
      }
      
      override public function canRelease() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         var _loc1_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc1_ = this._balls[_loc3_];
            if(_loc1_.cd == 0)
            {
               _loc2_ = true;
               break;
            }
            _loc3_++;
         }
         return _loc2_ && this.isPause == false;
      }
      
      private function releaseBall() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = this._balls[_loc2_];
            if(_loc1_.cd == 0)
            {
               _loc1_.cd = _loc1_.tcd;
               _listCD.push(_loc1_);
               _loc1_.ani.GodAndPlay("ball_skill1",2);
               break;
            }
            _loc2_++;
         }
      }
   }
}

