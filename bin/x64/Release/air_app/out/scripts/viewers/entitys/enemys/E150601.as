package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.AIControl;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import prefabs.scripts.BattleItemEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E150601 extends MonsterEntity
   {
      
      private var _sonsArr:Array = [];
      
      private var _lastt:int = 0;
      
      private var _hided:Boolean;
      
      private var battleItems:Vector.<BattleItemEntity>;
      
      private var hideInbattleItemsIndex:int = -1;
      
      private var bodySensorMask:int = 0;
      
      public function E150601(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc3_:int = 0;
         var _loc1_:GameObject = null;
         super.Awake();
         this.battleItems = new Vector.<BattleItemEntity>();
         var _loc2_:Array = ["树丛1","树丛2","草丛1","草丛2"];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = GameObject.FindGameObjectByName(_loc2_[_loc3_]);
            if(_loc1_)
            {
               this.battleItems.push(_loc1_.getComponent(BattleItemEntity) as BattleItemEntity);
            }
            else
            {
               SimpleTextLog.getIns().log("找不到",_loc2_[_loc3_]);
            }
            _loc3_++;
         }
         this.canAttackBattleItem(false,-1);
      }
      
      private function canAttackBattleItem(param1:Boolean, param2:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:BattleItemEntity = null;
         var _loc3_:RigidBody = null;
         _loc5_ = 0;
         while(_loc5_ < battleItems.length)
         {
            _loc4_ = this.battleItems[_loc5_];
            _loc3_ = _loc4_.gameObject.getComponent(RigidBody) as RigidBody;
            if(this.bodySensorMask == 0)
            {
               this.bodySensorMask = _loc3_.sensorMask;
            }
            if(!param1)
            {
               _loc3_.sensorMask = 0;
            }
            else if(param1 && _loc5_ == param2)
            {
               _loc3_.sensorMask = this.bodySensorMask;
            }
            _loc4_.objectVo.properties["canDestroy"] = param1;
            _loc5_++;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.doInAdvance(param1);
         if(this.CurrentState == "skill1")
         {
            _loc2_ = (this.GetPosition().x - this.gameObject.screenRangeConfigVo.x) / 100;
            if(!_sonsArr[_loc2_])
            {
               _sonsArr[_loc2_] = 1;
               this.summon(Vector2D.weak(_loc2_ * 100,this.GetPosition().y));
            }
         }
         if(_lastt > 0)
         {
            _lastt = _lastt - 1;
            if(_lastt == 0)
            {
               this.hide();
               this.hideInbattleItemsIndex = GameFrame.battleModelManager.getRandom("150601") * this.battleItems.length;
               SimpleTextLog.getIns().log2("hideInbattleItemsIndex",this.hideInbattleItemsIndex);
               this.battleItems[this.hideInbattleItemsIndex].ani.Play("idle0");
               this.canAttackBattleItem(true,this.hideInbattleItemsIndex);
            }
         }
      }
      
      private function show(param1:Vector2D) : void
      {
         var _loc3_:int = 0;
         _hided = false;
         var _loc2_:AIControl = this.gameObject.getComponent(AIControl) as AIControl;
         if(_loc2_)
         {
            _loc2_.SetGetCDConNode(0);
         }
         this.CanAI = true;
         this.StartCurrentAI();
         this.needWudiEffect = true;
         _loc3_ = 0;
         while(_loc3_ < this.wudiObjec.length)
         {
            if(this.wudiObjec[_loc3_] == 1)
            {
               this.wudiObjec.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
         if(!param1)
         {
            param1 = Vector2D.weak(this.gameObject.screenRangeConfigVo.x + 600,500);
         }
         this.gameObject.setPosition(param1);
         this.ToAttack("attack4");
      }
      
      private function hide() : void
      {
         _hided = true;
         this.CanAI = false;
         this.PauseCurrentAI();
         this.ClearCurrentAI();
         this.needWudiEffect = false;
         this.wudiObjec.push(1);
         this.gameObject.setPosition(Vector2D.weak(this.gameObject.screenRangeConfigVo.x + 600,-1000));
      }
      
      override public function get isHide() : Boolean
      {
         if(_hided)
         {
            return true;
         }
         return super.isHide;
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
         if(param1 == "skill4")
         {
            _lastt = 10;
         }
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:int = 0;
         super.doIn1Second();
         _loc1_ = 0;
         while(_loc1_ < _sonsArr.length)
         {
            if(_sonsArr[_loc1_])
            {
               if(_sonsArr[_loc1_] is GameObject)
               {
                  if(_sonsArr[_loc1_].deleted)
                  {
                     _sonsArr[_loc1_] = null;
                  }
               }
            }
            _loc1_++;
         }
      }
      
      private function summon(param1:Vector2D) : void
      {
         var _loc2_:SkillParam = new SkillParam();
         _loc2_.x = _loc2_.y = 0;
         _loc2_.type = 9;
         _loc2_.arrowNum = 1;
         _loc2_.shootFrame = 0;
         _loc2_.summonMonster = this.getSkillByAc("skill1").custom.mid;
         _loc2_.summonWuDi = true;
         _loc2_.summonCoord = new Rectangle(param1.x,param1.y,0,0);
         _loc2_.summonCoordType = 2;
         _loc2_.summonDeadWay_AttackAfter = true;
         _loc2_.campId = this.gameObject.campId;
         this.gameObject.campId = this.gameObject.campId;
         _loc2_.scaleX = 1;
         addSkillEntity(_loc2_,param1,Vector2D.right,null,0);
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         super.OnSummon(param1);
         var _loc2_:int = param1.Position.x / 100;
         _sonsArr[_loc2_] = param1;
      }
      
      public function OnHitBattleItem(param1:BattleItemEntity) : void
      {
         if(this.battleItems[this.hideInbattleItemsIndex] == param1)
         {
            param1.ani.Play("idle");
            this.show(param1.gameObject.Position.clone());
            this.canAttackBattleItem(false,-1);
         }
      }
   }
}

