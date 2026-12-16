package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E110701 extends MonsterEntity
   {
      
      private var _childs:Array = [];
      
      public function E110701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc2_:CharEntity = null;
         super.OnSummon(param1);
         if(param1)
         {
            _loc2_ = param1.getComponent(CharEntity) as CharEntity;
            if(_loc2_)
            {
               if(_loc2_.userVo.charId == 111001 || _loc2_.userVo.charId == 111002 || _loc2_.userVo.charId == 111101 || _loc2_.userVo.charId == 111102 || _loc2_.userVo.charId == 601105 || _loc2_.userVo.charId == 601106)
               {
                  this._childs.push(param1);
               }
            }
         }
      }
      
      override public function isWudi() : Boolean
      {
         if(this._childs.length > 0)
         {
            return true;
         }
         if(this.CurrentState == "protect")
         {
            return true;
         }
         return super.isWudi();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:GameObject = null;
         super.doInAdvance(param1);
         _loc3_ = 0;
         while(_loc3_ < this._childs.length)
         {
            _loc2_ = this._childs[_loc3_];
            if(_loc2_ && _loc2_.deleted)
            {
               this._childs.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
   }
}

