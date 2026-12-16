package com.wdcgame.engine.entitys
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.ywxgame.models.manager.EventManager;
   
   public class AIHpProtectControl extends ComponentBase
   {
      
      private var _entity:EntityBase;
      
      private var cfg:Object;
      
      private var ac:String;
      
      private var _hpArr:Array;
      
      private var _do:Boolean;
      
      private var _currSeq:Array;
      
      public function AIHpProtectControl(param1:EntityBase, param2:Object)
      {
         super();
         this.cfg = param2;
         this._entity = param1;
         _hpArr = [];
         for(var _loc3_ in param2)
         {
            _hpArr.push(Number(_loc3_));
         }
         _hpArr.sort(2);
         _hpArr;
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.deleted)
         {
            return;
         }
         if(_hpArr.length > 0 && !_currSeq)
         {
            if(this.GetHpPer() <= _hpArr[0])
            {
               _currSeq = cfg[_hpArr[0]];
            }
         }
         if(_currSeq && !_do)
         {
            if(!_entity.GetIsInAttackIng())
            {
               _do = true;
               EventManager.emit("evt_onHpProtectRelease",{
                  "userVo":this._entity.userVo,
                  "per":_hpArr[0]
               });
               start(_currSeq.shift());
               if(_currSeq.length == 0)
               {
                  _currSeq = null;
                  _hpArr.shift();
               }
            }
         }
         if(_do && this.ac && this.ac != _entity.GetCurrentActionState())
         {
            if(_currSeq)
            {
               _entity.ToIdle();
               _do = false;
               doInAdvance(0);
            }
            else
            {
               _do = false;
               this._entity.SetIsInHpProtect(false);
            }
            if(_hpArr.length == 0)
            {
               this.Destroy();
            }
         }
      }
      
      public function start(param1:String) : void
      {
         this.ac = param1;
         this._entity.SetIsInHpProtect(true);
         _entity.ClearCurrentAI();
         if(param1 == "skillXp1" || param1 == "skillXp2")
         {
            this._entity.GotoWushuan(param1);
         }
         else
         {
            this._entity.ToAttack(param1,param1);
            if(this._entity.isChangeActionState() != null)
            {
               this.ac = this._entity.isChangeActionState();
            }
         }
      }
      
      public function GetIsInAttackIng() : Boolean
      {
         return _do;
      }
      
      public function GetHpPer() : Number
      {
         return _entity.GetHpPer();
      }
      
      override public function Destroy() : void
      {
         _do = false;
         if(this._entity)
         {
            this._entity.SetIsInHpProtect(false);
         }
         this._entity = null;
         super.Destroy();
      }
   }
}

