package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E960501 extends MonsterEntity
   {
      
      private var _hide:Boolean;
      
      private var _childs2:Array = [];
      
      private var _childs:Array = [];
      
      public function E960501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.gameObject.zSort = -1;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc6_:int = 0;
         var _loc2_:GameObject = null;
         var _loc4_:ManEntity = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         _loc2_ = null;
         super.doInAdvance(param1);
         if(!this._hide && this._childs.length > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < this._childs.length)
            {
               _loc2_ = this._childs[_loc6_];
               _loc4_ = _loc2_.getComponent(ManEntity) as ManEntity;
               if(_loc4_ && (_loc4_.userVo.charId == 960511 || _loc4_.userVo.charId == 960512))
               {
                  this._childs2.push(_loc2_);
                  if(this._childs2.length >= 2)
                  {
                     this.hide();
                  }
               }
               _loc6_++;
            }
         }
         if(this._hide && _childs2.length == 2)
         {
            _loc3_ = 0;
            _loc5_ = 0;
            while(_loc5_ < this._childs2.length)
            {
               _loc2_ = this._childs2[_loc5_];
               if(_loc2_.deleted)
               {
                  _loc3_++;
               }
               _loc5_++;
            }
            if(_loc3_ == this._childs2.length)
            {
               this._childs2.length = 0;
               this.show();
            }
         }
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         super.OnSummon(param1);
         if(param1)
         {
            this._childs.push(param1);
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
      }
      
      private function hide() : void
      {
         this._hide = true;
         this.wudiObjec.push(1);
      }
      
      private function show() : void
      {
         var _loc1_:int = 0;
         this._hide = false;
         _loc1_ = 0;
         while(_loc1_ < this.wudiObjec.length)
         {
            if(this.wudiObjec[_loc1_] == 1)
            {
               this.wudiObjec.splice(_loc1_,1);
               break;
            }
            _loc1_++;
         }
      }
   }
}

