package prefabs.scripts
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import models.vo.EnvTimeBuff;
   
   public class DelTimeBuffTriggerEntity extends TriggerEntity
   {
      
      private var _rangeBuffs:Array;
      
      private var _buffs:Array;
      
      private var whoTriggerTag:Array;
      
      private var _nowTime:int = 0;
      
      private var _delayTime:Number;
      
      private var _enters:Array = [];
      
      private var subtractTime:Number;
      
      public function DelTimeBuffTriggerEntity(param1:ObjectVO)
      {
         super(param1);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _rangeBuffs = [];
         if(this.objectVo.properties.hasOwnProperty("rangeBuffIds"))
         {
            _rangeBuffs = String(this.objectVo.properties.rangeBuffIds).split(";");
         }
         _buffs = [];
         if(this.objectVo.properties.hasOwnProperty("buffIds"))
         {
            _buffs = String(this.objectVo.properties.buffIds).split(";");
         }
         whoTriggerTag = String(this.objectVo.properties.whoTriggerTag).split(";");
         this._delayTime = 0;
         if(this.objectVo.properties.hasOwnProperty("delayTime"))
         {
            this._delayTime = this.objectVo.properties.delayTime;
         }
         this.subtractTime = 0;
         if(this.objectVo.properties.hasOwnProperty("subtractTime"))
         {
            this.subtractTime = this.objectVo.properties.subtractTime;
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc2_:int = 0;
         if(param1.body == this.body)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.otherGameObject.tags.length)
            {
               if(whoTriggerTag.indexOf(param1.otherGameObject.tags[_loc2_]) > -1)
               {
                  whoEnter(param1.otherGameObject);
                  break;
               }
               _loc2_++;
            }
         }
      }
      
      private function delBuffTime(param1:GameObject) : void
      {
         var _loc3_:CharEntity = null;
         var _loc6_:int = 0;
         var _loc4_:Vector.<EnvTimeBuff> = undefined;
         var _loc5_:int = 0;
         var _loc2_:EnvTimeBuff = null;
         _loc6_ = 0;
         while(_loc6_ < _rangeBuffs.length)
         {
            _loc3_ = param1.getComponent(CharEntity) as CharEntity;
            if(_loc3_)
            {
               _loc4_ = _loc3_.envTimeBuffs;
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  _loc2_ = _loc4_[_loc5_];
                  if(_loc2_.gameObject == param1)
                  {
                     _loc2_.subtract(this.subtractTime);
                  }
                  _loc5_++;
               }
            }
            _loc6_++;
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc2_:int = 0;
         if(param1.body == this.body)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.otherGameObject.tags.length)
            {
               if(whoTriggerTag.indexOf(param1.otherGameObject.tags[_loc2_]) > -1)
               {
                  whoExit(param1.otherGameObject);
                  break;
               }
               _loc2_++;
            }
         }
      }
      
      override protected function onDeleteByShowStageWin() : void
      {
         super.onDeleteByShowStageWin();
      }
      
      override protected function whoEnter(param1:GameObject) : void
      {
         super.whoEnter(param1);
         var _loc2_:Object = {
            "gameObject":param1,
            "time":0
         };
         _enters.push(_loc2_);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         super.doInAdvance(param1);
         _loc3_ = 0;
         while(_loc3_ < _enters.length)
         {
            _loc2_ = _enters[_loc3_];
            _loc2_.time += param1;
            if(_loc2_.time >= this._delayTime)
            {
               _loc2_.time -= this._delayTime;
               delBuffTime(_loc2_.gameObject);
            }
            _loc3_++;
         }
      }
      
      override protected function whoExit(param1:GameObject) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         super.whoExit(param1);
         _loc3_ = 0;
         while(_loc3_ < _enters.length)
         {
            _loc2_ = _enters[_loc3_];
            if(param1 == _loc2_.gameObject)
            {
               _enters.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
   }
}

