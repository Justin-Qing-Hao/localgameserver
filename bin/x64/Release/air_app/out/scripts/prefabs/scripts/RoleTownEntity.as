package prefabs.scripts
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import dragonBones.Bone;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   
   public class RoleTownEntity extends ManEntity
   {
      
      public function RoleTownEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._animator.Display.scaleX = this._animator.Display.scaleY = 0.765;
         if(this.userVo.isMe)
         {
            this.gameObject.removeEventListener("click",onClick);
         }
      }
      
      override protected function onAddHaloMc(param1:MovieClip) : void
      {
         super.onAddHaloMc(param1);
         param1.scaleX = param1.scaleY = 0.765;
      }
      
      override protected function onAddFashionEffect(param1:GameObject) : void
      {
         super.onAddFashionEffect(param1);
         if(param1)
         {
            param1.scaleX = param1.scaleY = 0.765;
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         var _loc3_:Point = new Point(this.gameObject.Position.x,this.gameObject.Position.y);
         var _loc2_:Point = this.gameObject.localToGlobal(new Point(0,0));
         if(_loc2_.x + 150 > 940)
         {
            _loc3_.x -= 150;
         }
         if(this.gameObject.tags.indexOf("horse") > -1)
         {
            CommandModelManager.ShowFriendOption(PetUserVO(this.userVo).playerUserVo,GameFrame.scene,_loc3_.x,_loc3_.y);
         }
         else
         {
            CommandModelManager.ShowFriendOption(this.userVo as UserVO,GameFrame.scene,_loc3_.x,_loc3_.y);
         }
         param1.stopImmediatePropagation();
      }
      
      override public function GetRunSpeed() : Number
      {
         if(isNaN(this._runSpeed))
         {
            this._runSpeed = this.GetWalkSpeed();
         }
         return super.GetRunSpeed();
      }
      
      override public function Destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(this.userVo.isMe)
         {
            _loc2_ = this.GetPosition().x;
            _loc1_ = this.GetPosition().y;
            if(_loc2_ > 2500)
            {
               _loc2_ = 2500;
            }
            _loc1_ = 482;
            ModelManager.getIns().lastTownPostion.setXY(_loc2_,_loc1_);
         }
         super.Destroy();
      }
      
      override protected function createWuDiEffect(param1:Number) : void
      {
      }
      
      override protected function createWuShuanEffect(param1:Number) : void
      {
      }
      
      override protected function createWuShuanEffect2() : void
      {
      }
      
      override protected function createBaiTiEffect(param1:Number) : void
      {
      }
      
      override protected function createHideEffect(param1:Number) : void
      {
      }
      
      override protected function createZhaoHuanEffect(param1:Number) : void
      {
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Bone = null;
         super.doInAdvance(param1);
         if(this.userVo && this.userVo.type == "horse")
         {
            if(this.manConfig.classType == 170332301)
            {
               _loc2_ = DragonBoneAnimator(this._animator).armature.getBone("要翻转的图层");
               if(_loc2_)
               {
                  _loc2_.display.scaleX = this.GetDirection().x;
                  if(_loc2_.display.scaleX < 0)
                  {
                     _loc2_.display.rotation = -66;
                  }
                  else
                  {
                     _loc2_.display.rotation = 0;
                  }
               }
            }
         }
      }
      
      override protected function AnimatorPlay(param1:String) : void
      {
         if(_animator.hasAnimation(param1) == false)
         {
            if(param1 == "runNormal")
            {
               param1 = "walk";
            }
            else
            {
               param1 = "idle";
            }
         }
         if(this.summonSkill && summonSkill.isSummonItem)
         {
            if(param1 == "idle")
            {
            }
         }
         _animator.Play(param1);
      }
   }
}

