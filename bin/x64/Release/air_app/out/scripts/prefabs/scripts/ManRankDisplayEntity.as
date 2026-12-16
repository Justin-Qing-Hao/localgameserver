package prefabs.scripts
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import models.managers.ModelManager;
   import models.vo.PetUserVO;
   import modules.utils.MenuManager;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import prefabs.ManRank;
   
   public class ManRankDisplayEntity extends ManEntity
   {
      
      public var manRank:ManRank;
      
      private var clickDisplay:Sprite;
      
      public function ManRankDisplayEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         if(_fashionEff0)
         {
            _fashionEff0.advanceTime(param1);
         }
         if(_fashionEff1)
         {
            _fashionEff1.advanceTime(param1);
         }
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.gameObject.removeEventListener("click",onClick);
         this.gameObject.removeEventListener("mouseOver",onMouserOver);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(!(this.userVo is PetUserVO))
         {
            createMenu();
         }
      }
      
      protected function createMenu() : void
      {
         var uid:*;
         var rid:*;
         var index:Number;
         var self:*;
         MenuManager.getIns().lookPersonMenu(this.Display,["个人资料","个人展示","给TA点赞"]);
         uid = this.userVo.userId;
         rid = this.userVo.rid;
         index = Number(this.userVo.id.split("_c")[1]);
         self = this;
         MenuManager.getIns().backFunction = (function():*
         {
            var callBack:Function;
            return callBack = function(param1:Object):void
            {
               if(param1 == 0)
               {
                  Unify.sendNotification("CMD_PERSON_SHOW",{
                     "uid":uid,
                     "rid":rid,
                     "index":index
                  },"person");
               }
               else if(param1 == 1)
               {
                  Unify.sendNotification("CMD_PERSON_SHOW",{
                     "uid":uid,
                     "rid":rid,
                     "index":index
                  },"personalShow");
               }
               else if(param1 == 2)
               {
                  self.like({
                     "uid":uid,
                     "rid":rid
                  });
               }
            };
         })();
         TipsManager.getIns().removeTips();
      }
      
      protected function like(param1:Object) : void
      {
         if(this.manRank)
         {
            this.manRank.Like(param1);
         }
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
         if(clickDisplay)
         {
            clickDisplay.graphics.clear();
            clickDisplay.removeEventListener("click",this.onClick);
         }
         clickDisplay = null;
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
      
      public function setClickRange(param1:Rectangle) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Sprite = null;
         if(!param1)
         {
            return;
         }
         clickDisplay = new Sprite();
         _loc3_ = 0;
         while(_loc3_ < this.gameObject.numChildren)
         {
            _loc2_ = this.gameObject.getChildAt(_loc3_) as Sprite;
            if(_loc2_)
            {
               _loc2_.mouseEnabled = _loc2_.mouseChildren = false;
            }
            _loc3_++;
         }
         this.gameObject.mouseEnabled = false;
         this.gameObject.Display.addChild(clickDisplay);
         clickDisplay.graphics.lineStyle(1,0,0);
         clickDisplay.graphics.beginFill(0,0);
         clickDisplay.graphics.drawRect(-param1.width / 2,-param1.height / 2 - 30,param1.width,param1.height);
         clickDisplay.graphics.endFill();
         clickDisplay.addEventListener("click",onClick);
      }
   }
}

