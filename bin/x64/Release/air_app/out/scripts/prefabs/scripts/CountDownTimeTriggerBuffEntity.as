package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   
   public class CountDownTimeTriggerBuffEntity extends TriggerEntity
   {
      
      private var _buffs:Array;
      
      private var whoTriggerTag:Array;
      
      private var _nowTime:int = 0;
      
      private var delayTime:Number;
      
      private var _time:Number;
      
      private var _repeat:int;
      
      private var repeat:int;
      
      public function CountDownTimeTriggerBuffEntity()
      {
         super(null);
      }
      
      override public function Awake() : void
      {
         this._objectVo = this.gameObject.objectVo;
         super.Awake();
         _buffs = [];
         if(this.objectVo.properties.hasOwnProperty("buffIds"))
         {
            _buffs = String(this.objectVo.properties.buffIds).split(";");
         }
         whoTriggerTag = String(this.objectVo.properties.whoTriggerTag).split(";");
         this.delayTime = 1;
         if(this.objectVo.properties.hasOwnProperty("delayTime"))
         {
            this.delayTime = this.objectVo.properties.delayTime;
         }
         this._repeat = 0;
         if(this.objectVo.properties.hasOwnProperty("repeat"))
         {
            this.repeat = this.objectVo.properties.repeat;
         }
         this._repeat = this.repeat;
         this._time = this.delayTime;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:CharEntity = null;
         var _loc7_:int = 0;
         var _loc2_:GameObject = null;
         var _loc6_:int = 0;
         super.doInAdvance(param1);
         _time -= param1;
         if(_time > 0)
         {
            return;
         }
         if(this._repeat == 0 && this.repeat > 0)
         {
            return;
         }
         if(this._repeat > 0)
         {
            this._repeat--;
         }
         _time += delayTime;
         var _loc4_:Object = GameFrame.battleModelManager.levelInfo.users;
         var _loc5_:Vector.<UserVOBase> = GameFrame.battleModelManager.levelInfo.users;
         if(whoTriggerTag.indexOf("player") > -1)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length)
            {
               if(!(!_loc5_[_loc7_] || _loc5_[_loc7_].isNotJoinBattle))
               {
                  _loc2_ = GameFrame.battleModelManager.getEntityByUservoId(_loc5_[_loc7_].Id);
                  if(_loc2_)
                  {
                     _loc3_ = _loc2_.getComponent(CharEntity) as CharEntity;
                     _loc6_ = 0;
                     while(_loc6_ < this._buffs.length)
                     {
                        BuffManager.getIns().createBuffs(_buffs[_loc6_],this.gameObject,_loc3_);
                        _loc6_++;
                     }
                  }
               }
               _loc7_++;
            }
         }
      }
   }
}

