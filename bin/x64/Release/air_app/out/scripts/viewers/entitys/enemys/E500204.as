package viewers.entitys.enemys
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.entitys.IAttackControl;
   import com.wdcgame.engine.entitys.IViewControl;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.prefabs.scripts.DeadEntity;
   import prefabs.DropLuItem;
   import prefabs.scripts.MonsterEntity;
   
   public class E500204 extends MonsterEntity
   {
      
      private var dropData:Object;
      
      private var _drops:Array = [];
      
      public function E500204(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function GoToDie() : void
      {
         super.GoToDie();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         var _loc2_:Vector.<IAIUnit> = this.GetManInAttackRangeView("skill1");
         if(_loc2_.length > 0)
         {
            this.ToAttack("skill1");
         }
      }
      
      override public function GetManInAttackRangeView(param1:String) : Vector.<IAIUnit>
      {
         var _loc6_:int = 0;
         var _loc5_:IViewControl = null;
         var _loc7_:int = 0;
         var _loc4_:IComponent = null;
         var _loc2_:Vector.<IAIUnit> = new Vector.<IAIUnit>();
         var _loc3_:Vector.<IComponent> = this.gameObject.getComponents(IAttackControl);
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc6_] as IViewControl;
            if(_loc5_ && IAttackControl(_loc5_).GetAcName() == param1)
            {
               _loc5_.Check();
               _loc7_ = 0;
               while(_loc7_ < _loc5_.views.length)
               {
                  if(_loc5_.views[_loc7_].campId == 3)
                  {
                     _loc4_ = _loc5_.views[_loc7_].getComponent(CharEntity);
                     if(_loc4_)
                     {
                        _loc2_.push(_loc4_);
                     }
                  }
                  _loc7_++;
               }
            }
            _loc6_++;
         }
         return _loc2_;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._body.addCollisionMask(4096);
         this.ToWalk(this.GetDirection());
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         var _loc2_:DeadEntity = null;
         super.OnCollisionEnter(param1);
         if(param1.body == this._body)
         {
            if(param1.otherGameObject)
            {
               _loc2_ = param1.otherGameObject.getComponent(DeadEntity) as DeadEntity;
               if(_loc2_)
               {
                  this.userVo.SetHp(0);
               }
            }
         }
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         super.onHurted(param1,param2,param3);
         if(this.userVo.isDie)
         {
            if(this.body)
            {
               this.body.removeCollisionMask(4096);
            }
            if(param1.userVo.campId == 1)
            {
               this.drop();
            }
         }
      }
      
      private function drop() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this._drops.length)
         {
            this._drops[_loc1_].dropMode = 1;
            new DropLuItem(this._drops[_loc1_],this.GetPosition().x,this.GetPosition().y - 60);
            _loc1_++;
         }
      }
      
      public function AddDrop(param1:Object) : void
      {
         _drops.push(param1);
      }
   }
}

