package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.ui.Camera2;
   import com.wdcgame.utils.SimpleTextLog;
   import models.managers.CommandModelManager;
   import prefabs.scripts.MonsterEntity;
   
   public class E201101 extends MonsterEntity
   {
      
      private var started:Boolean;
      
      private var skills:Object;
      
      private var currSkills:Array = [];
      
      private var mids:Array = [];
      
      private var hurtDamagePer:Number;
      
      private var _readyCheckMids:Boolean;
      
      private var _childs:Array = [];
      
      private var _delay:Number = 2;
      
      public function E201101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.skills = manConfig.custom.skills.concat();
         this.skills;
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:Boolean = false;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:CharEntity = null;
         var _loc2_:Number = NaN;
         super.doIn1Second();
         if(this._readyCheckMids)
         {
            _loc1_ = true;
            _loc5_ = 0;
            while(_loc5_ < mids.length)
            {
               _loc4_ = 0;
               while(_loc4_ < this._childs.length)
               {
                  _loc3_ = this._childs[_loc4_];
                  if(_loc3_ && _loc3_.manConfig.id == mids[_loc5_] && _loc3_.gameObject.deleted == false)
                  {
                     _loc1_ = false;
                     SimpleTextLog.getIns().log2("mids[i]=" + mids[_loc5_]);
                     break;
                  }
                  _loc4_++;
               }
               _loc5_++;
            }
            SimpleTextLog.getIns().log2("allDie=" + _loc1_);
            if(_loc1_)
            {
               this._readyCheckMids = false;
               _loc2_ = this.userVo.allhpMax * this.hurtDamagePer;
               this.userVo.SetHp(this.userVo.hp - _loc2_);
               CommandModelManager.showAddHpNumber(this,-_loc2_,null);
               this.ToPlayHurt();
               Camera2.Ins.Shake();
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(GameFrame.current && !GameFrame.current.noAdvance)
         {
            this._delay -= param1;
            if(!started && this._delay <= 0)
            {
               started = true;
               start();
            }
         }
      }
      
      private function start() : void
      {
         SimpleTextLog.getIns().log2("E201101.start");
         this.startSkill();
      }
      
      private function startSkill() : void
      {
         this._readyCheckMids = false;
         this._childs = [];
         if(this.skills.length == 0)
         {
            SimpleTextLog.getIns().log2("E201101.skillend");
            return;
         }
         var _loc1_:Array = this.skills.shift();
         this.currSkills = _loc1_[0].concat();
         this.mids = _loc1_[1].concat();
         this.hurtDamagePer = _loc1_[2];
         ToAttack(this.currSkills.shift());
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(CurrentState == "hurtStand")
         {
            this.startSkill();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         super.onAnimationPlayCompleteAfter();
      }
      
      override protected function toNextAttack() : void
      {
         if(this.currSkills.length > 0)
         {
            ToPlayIdle();
            updateDirection();
            ToAttack(this.currSkills.shift());
         }
      }
      
      override protected function canNextAttack() : Boolean
      {
         return this.currSkills.length > 0;
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         super.OnSummon(param1);
         this._readyCheckMids = true;
         var _loc2_:CharEntity = param1.getComponent(CharEntity) as CharEntity;
         this._childs.push(_loc2_);
      }
   }
}

