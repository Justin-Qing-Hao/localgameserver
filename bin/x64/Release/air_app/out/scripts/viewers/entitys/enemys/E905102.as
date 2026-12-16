package viewers.entitys.enemys
{
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E905102 extends MonsterEntity
   {
      
      private var _hided:Boolean;
      
      private var _lasState:String;
      
      private var _dis:Vector2D;
      
      private var _dragMans:Array = [];
      
      public function E905102(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:ManEntity = null;
         var _loc5_:int = 0;
         var _loc3_:ManEntity = null;
         _loc5_ = 0;
         _loc3_ = null;
         var _loc2_:Vector2D = null;
         super.doInAdvance(param1);
         if(this.gameObject.parentGameObject)
         {
            _loc4_ = this.gameObject.parentGameObject.getComponent(ManEntity) as ManEntity;
            if(_loc4_)
            {
               _loc4_.userVo.SetHp(this.userVo.hp);
            }
         }
         if(CurrentState == "attack3")
         {
            this._lasState = "attack3";
         }
         if(this._lasState == "attack3" && CurrentState != "attack3")
         {
            this._lasState = null;
            _loc5_ = 0;
            while(_loc5_ < this._dragMans.length)
            {
               _loc3_ = this._dragMans[_loc5_];
               if(_loc3_)
               {
                  _loc3_.canManual = true;
               }
               _loc5_++;
            }
            this._dragMans.length = 0;
         }
         if(CurrentState == "attack3")
         {
            _loc5_ = 0;
            while(_loc5_ < this._dragMans.length)
            {
               _loc3_ = this._dragMans[_loc5_];
               if(_loc3_ && _loc3_.isDie == false && _loc3_.deleted == false)
               {
                  _loc2_ = this.GetPosition().add(this._dis);
                  _loc3_.body.Velocity = this.body.Velocity.clone();
               }
               _loc5_++;
            }
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
         if(param1.shootAssetLink == "skill2_1")
         {
            ManEntity(param2).canManual = false;
            this._dis = param2.GetPosition().subtract(this.GetPosition());
            this._dragMans.push(param2);
         }
      }
      
      override public function Destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ManEntity = null;
         super.Destroy();
         _loc2_ = 0;
         while(_loc2_ < this._dragMans.length)
         {
            _loc1_ = this._dragMans[_loc2_];
            if(_loc1_)
            {
               _loc1_.canManual = true;
            }
            _loc2_++;
         }
         this._dragMans.length = 0;
      }
   }
}

