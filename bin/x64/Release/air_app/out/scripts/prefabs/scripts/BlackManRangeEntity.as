package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import viewers.container.BattleMapBase;
   
   public class BlackManRangeEntity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var body:RigidBody;
      
      private var whoTriggerTags:Array;
      
      private var _enters:Vector.<GameObject> = new Vector.<GameObject>();
      
      public function BlackManRangeEntity(param1:ObjectVO)
      {
         super();
         this._objectVo = param1;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         this.whoTriggerTags = String(this._objectVo.properties.whoTriggerTag).split(";");
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc6_:int = 0;
         var _loc3_:Boolean = false;
         var _loc5_:int = 0;
         var _loc4_:Vector.<UserVOBase> = undefined;
         var _loc2_:GameObject = null;
         super.OnSensorEnter(param1);
         if(param1.body == this.body)
         {
            _loc6_ = 0;
            _loc3_ = false;
            _loc5_ = 0;
            while(_loc5_ < whoTriggerTags.length)
            {
               if(param1.otherGameObject.tags.indexOf(whoTriggerTags[_loc5_]) > -1)
               {
                  _loc3_ = true;
               }
               _loc5_++;
            }
            if(_loc3_)
            {
               _enters.push(param1.otherGameObject);
               if(this._objectVo.properties.hasOwnProperty("allIn"))
               {
                  if(this._objectVo.properties["allIn"])
                  {
                     _loc4_ = GameFrame.battleModelManager.levelInfo.users;
                     _loc6_ = 0;
                     while(_loc6_ < _loc4_.length)
                     {
                        if(!(!_loc4_[_loc6_] || _loc4_[_loc6_].isNotJoinBattle))
                        {
                           _loc2_ = GameFrame.battleModelManager.getEntityByUservoId(_loc4_[_loc6_].Id);
                           if(_enters.indexOf(_loc2_) < 0)
                           {
                              return;
                           }
                        }
                        _loc6_++;
                     }
                  }
               }
               this.onEnter();
            }
         }
      }
      
      private function onEnter() : void
      {
         var _loc1_:String = this._objectVo.properties.color;
         _loc1_ = _loc1_.slice(3);
         _loc1_ = "0x" + _loc1_;
         if(this._objectVo.properties.toBlack)
         {
            trace("(this._objectVo.properties.toBlack");
            BattleMapBase.Ins.ShowBlackScene(_loc1_,this._objectVo.properties.amount);
         }
         else if(this._objectVo.properties.toColor)
         {
            trace("(this._objectVo.properties.toColor");
            BattleMapBase.Ins.ClearBlackScene();
         }
         if(this._objectVo.properties.hasOwnProperty("deleteAfterEnter"))
         {
            if(this._objectVo.properties["deleteAfterEnter"])
            {
               this.gameObject.Destroy();
            }
         }
      }
      
      private function onExit() : void
      {
         var _loc1_:Boolean = true;
         if(this._objectVo.properties.hasOwnProperty("exitClear"))
         {
            _loc1_ = Boolean(this._objectVo.properties.exitClear);
         }
         if(_loc1_)
         {
            if(_enters.length == 0)
            {
               BattleMapBase.Ins.ClearBlackScene();
            }
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc2_:Boolean = false;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         super.OnSensorExit(param1);
         if(param1.body == this.body)
         {
            _loc2_ = false;
            _loc4_ = 0;
            while(_loc4_ < whoTriggerTags.length)
            {
               if(param1.otherGameObject.tags.indexOf(whoTriggerTags[_loc4_]) > -1)
               {
                  _loc2_ = true;
               }
               _loc4_++;
            }
            if(_loc2_)
            {
               _loc3_ = _enters.indexOf(param1.otherGameObject);
               _enters.splice(_loc3_,1);
               this.onExit();
            }
         }
      }
   }
}

