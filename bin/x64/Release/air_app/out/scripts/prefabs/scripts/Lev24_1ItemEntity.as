package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   
   public class Lev24_1ItemEntity extends ComponentBase
   {
      
      private var ide1ShowTime:Number;
      
      private var currShowTime:Number;
      
      private var objectVo:ObjectVO;
      
      private var randPosRange:Rectangle;
      
      private var startCd:Number;
      
      private var togetherItems:Array;
      
      private var hideTime:Number;
      
      private var currHideTime:Number;
      
      private var appearCanHitCd:Number;
      
      public function Lev24_1ItemEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc1_:Array = null;
         super.Awake();
         this.objectVo = this.gameObject.objectVo;
         ide1ShowTime = 1;
         if(objectVo.properties.hasOwnProperty("ide1ShowTime"))
         {
            ide1ShowTime = objectVo.properties.ide1ShowTime;
         }
         hideTime = 1;
         if(objectVo.properties.hasOwnProperty("hideTime"))
         {
            hideTime = objectVo.properties.hideTime;
         }
         startCd = 1;
         if(objectVo.properties.hasOwnProperty("startCd"))
         {
            startCd = objectVo.properties.startCd;
         }
         if(objectVo.properties.hasOwnProperty("randPosRange"))
         {
            _loc1_ = objectVo.properties.randPosRange.split(";");
            randPosRange = new Rectangle(_loc1_[0],_loc1_[1],_loc1_[2],_loc1_[3]);
         }
         if(objectVo.properties.hasOwnProperty("togetherItems"))
         {
            togetherItems = objectVo.properties.togetherItems.split(";");
         }
         togetherItems ||= [];
         EventManager.on("evt_onHit",this.onHit);
      }
      
      override public function Destroy() : void
      {
         EventManager.off("evt_onHit",this.onHit);
         super.Destroy();
      }
      
      private function onHit() : void
      {
         if(currShowTime > 0)
         {
            return;
         }
         currShowTime = ide1ShowTime;
         canHit(false);
         canBuff(true);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(startCd > 0)
         {
            startCd -= param1;
            if(startCd <= 0)
            {
               rePos();
            }
         }
         if(appearCanHitCd > 0)
         {
            appearCanHitCd -= param1;
            if(appearCanHitCd <= 0)
            {
               canHit(true);
               canBuff(false);
            }
         }
         if(currShowTime > 0)
         {
            currShowTime -= param1;
            if(currShowTime <= 0)
            {
               currShowTime = 0;
               canBuff(false);
               currHideTime = hideTime || 1;
            }
         }
         if(currHideTime > 0)
         {
            currHideTime -= param1;
            if(currHideTime <= 0)
            {
               rePos();
            }
         }
      }
      
      private function rePos() : void
      {
         this.canHit(true);
         this.randomPosition();
         this.canHit(false);
         appearCanHitCd = this.objectVo.properties.appearCanHitCd || 1;
         var _loc1_:Animator = this.gameObject.getComponent(Animator) as Animator;
         _loc1_.Play("appear");
      }
      
      private function canBuff(param1:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc3_:GameObject = null;
         _loc4_ = 0;
         while(_loc4_ < togetherItems.length)
         {
            _loc2_ = togetherItems[_loc4_];
            _loc3_ = GameObject.FindGameObjectByName(_loc2_);
            if(_loc3_)
            {
               _loc3_.active = param1;
            }
            _loc4_++;
         }
      }
      
      private function canHit(param1:Boolean) : void
      {
         var _loc2_:RigidBody = this.gameObject.getComponent(RigidBody) as RigidBody;
         if(_loc2_)
         {
            _loc2_.active = param1;
         }
      }
      
      private function randomPosition() : void
      {
         var _loc6_:int = 0;
         var _loc1_:String = null;
         var _loc4_:GameObject = null;
         var _loc2_:Vector2D = null;
         var _loc3_:Vector2D = this.gameObject.Position;
         var _loc5_:Number = BattleModelManager.getIns().getRandom("");
         _loc3_.x = randPosRange.x + randPosRange.width * _loc5_;
         _loc3_.y = randPosRange.y + randPosRange.height * _loc5_;
         this.gameObject.setPosition(_loc3_);
         _loc6_ = 0;
         while(_loc6_ < togetherItems.length)
         {
            _loc1_ = togetherItems[_loc6_];
            _loc4_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc4_)
            {
               _loc2_ = _loc4_.Position;
               _loc2_.setXY(_loc3_.x,_loc3_.y);
               _loc4_.setPosition(_loc2_);
            }
            _loc6_++;
         }
      }
   }
}

