package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.tile.model.ObjectVO;
   import models.managers.BattleModelManager;
   import nape.callbacks.PreFlag;
   
   public class MedgeEntity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      public function MedgeEntity(param1:ObjectVO)
      {
         super();
         this._objectVo = param1;
      }
      
      override public function OnPreCallBack(param1:Collision2D) : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:GameObject = null;
         super.OnPreCallBack(param1);
         this.gameObject.preFlg = PreFlag.ACCEPT;
         if(param1.otherGameObject)
         {
            param1.otherGameObject.preFlg = PreFlag.ACCEPT;
         }
         if(param1.otherGameObject && this._objectVo.properties.collisionMids)
         {
            _loc3_ = this._objectVo.properties.collisionMids.split(";");
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = int(_loc3_[_loc5_]);
               _loc2_ = BattleModelManager.getIns().getEntityByCharId(_loc4_);
               if(_loc2_ != param1.otherGameObject)
               {
                  this.gameObject.preFlg = PreFlag.IGNORE;
                  param1.otherGameObject.preFlg = PreFlag.IGNORE;
               }
               _loc5_++;
            }
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         this.gameObject.active = !this.gameObject.active;
      }
   }
}

