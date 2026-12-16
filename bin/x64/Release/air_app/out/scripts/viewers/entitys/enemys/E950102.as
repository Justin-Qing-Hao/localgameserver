package viewers.entitys.enemys
{
   import com.wdcgame.engine.ai.actions.XiYingEffect;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E950102 extends MonsterEntity
   {
      
      private var _offsetX:Number = 0;
      
      private var _offsetY:Number = 0;
      
      private var _currXiChar:CharEntity;
      
      private var xiyingai:XiYingEffect;
      
      public function E950102(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         DragonBoneAnimator(this._animator).armature.addEventListener("animationFrameEvent",aniFrameEvent);
      }
      
      protected function aniFrameEvent(param1:FrameEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         trace("event=",param1);
         if(param1.frameLabel == "skill_xiying")
         {
            this.move();
         }
         else if(param1.frameLabel == "skill_damage")
         {
            if(this._currXiChar && this._currXiChar.isDie == false)
            {
               this._currXiChar.canManual = true;
               _loc3_ = this.manConfig.custom;
               if(_loc3_ && _loc3_.hasOwnProperty("damageBuffId"))
               {
                  _loc4_ = int(_loc3_.damageBuffId);
                  BuffManager.getIns().createBuffs(_loc4_,this,this._currXiChar);
               }
               _loc2_ = 0;
               if(_loc3_ && _loc3_.hasOwnProperty("batiBuffId"))
               {
                  _loc2_ = int(_loc3_.batiBuffId);
               }
               if(_loc2_ > 0)
               {
                  BuffManager.getIns().removeEntityBuffByBuffId(this._currXiChar,[_loc2_]);
               }
            }
         }
      }
      
      private function move() : void
      {
         var _loc10_:GameObject = null;
         var _loc12_:int = 0;
         var _loc8_:UserVO = null;
         var _loc11_:int = 0;
         var _loc6_:CharEntity = null;
         var _loc3_:Vector2D = null;
         var _loc1_:Number = NaN;
         var _loc2_:Number = 2;
         var _loc5_:int = 0;
         var _loc9_:Object = this.manConfig.custom;
         if(_loc9_ && _loc9_.hasOwnProperty("xiyingTime"))
         {
            _loc2_ = Number(_loc9_.xiyingTime);
         }
         if(_loc9_ && _loc9_.hasOwnProperty("batiBuffId"))
         {
            _loc5_ = int(_loc9_.batiBuffId);
         }
         var _loc4_:Vector.<GameObject> = new Vector.<GameObject>();
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc12_ = 0;
            while(_loc12_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc8_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc12_]);
               if(_loc8_ && _loc8_.isDie == false && _loc8_.isNotJoinBattle == false)
               {
                  _loc10_ = GameFrame.battleModelManager.getEntityByUserVo(_loc8_);
                  if(_loc10_)
                  {
                     _loc4_.push(_loc10_);
                  }
               }
               _loc12_++;
            }
         }
         _loc10_ = null;
         var _loc7_:int = GameFrame.battleModelManager.getRandom("e950102") * _loc4_.length;
         _loc11_ = 0;
         while(_loc11_ < _loc4_.length)
         {
            if(_loc11_ == _loc7_)
            {
               _loc10_ = _loc4_[_loc11_];
            }
            _loc11_++;
         }
         if(_loc10_)
         {
            _loc6_ = _loc10_.getComponent(CharEntity) as CharEntity;
            _loc6_.canManual = false;
            _loc3_ = Vector2D.weak(this.GetPosition().x + this._offsetX * this.GetDirection().x,this.GetPosition().y + this._offsetY);
            _loc1_ = _loc3_.subtract(_loc10_.Position.clone()).length / _loc2_;
            xiyingai = new XiYingEffect(_loc6_,_loc3_,_loc1_,null,_loc2_);
            xiyingai.Awake();
            this._currXiChar = _loc6_;
            if(_loc5_ > 0)
            {
               BuffManager.getIns().createBuffs(_loc5_,this,_loc6_);
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Vector2D = null;
         super.doInAdvance(param1);
         if(this.xiyingai && this._currXiChar)
         {
            if(this.xiyingai.deleted)
            {
               _loc2_ = this.GetPosition().clone();
               this._currXiChar.gameObject.setPosition(_loc2_);
               this._currXiChar.ToPlay("hurtStand");
               this._currXiChar.body.allowMove(false);
            }
         }
      }
      
      override public function OnDestroy() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Object = null;
         if(this._currXiChar)
         {
            this._currXiChar.canManual = true;
            this._currXiChar.ToPlay("idle");
            this._currXiChar.body.allowMove(true);
            _loc1_ = 0;
            _loc2_ = this.manConfig.custom;
            if(_loc2_ && _loc2_.hasOwnProperty("batiBuffId"))
            {
               _loc1_ = int(_loc2_.batiBuffId);
            }
            if(_loc1_ > 0)
            {
               BuffManager.getIns().removeEntityBuffByBuffId(this._currXiChar,[_loc1_]);
            }
            this._currXiChar = null;
         }
         super.OnDestroy();
      }
   }
}

