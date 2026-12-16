package prefabs
{
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.prefabs.BattleItemBase;
   import com.wdcgame.tile.model.ObjectVO;
   import models.vo.UserVO;
   import prefabs.scripts.BattleAttackItemEntity;
   
   public class BattleAttackItem extends BattleItemBase
   {
      
      public function BattleAttackItem(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         super.beforeInit();
         if(this.objectVo.properties["campId"] == 2)
         {
            this.objectVo.properties["collisionGroup"] = 128;
            this.objectVo.properties["sensorGroup"] = 128;
         }
      }
      
      override protected function inInit() : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:String = null;
         super.inInit();
         var _loc3_:UserVO = new UserVO();
         _loc3_.configVo = new ManConfigVO();
         _loc3_.configVo.isHatredZero = true;
         _loc3_.campId = this.objectVo.properties["campId"];
         _loc3_.level = 1;
         _loc3_.type = "item";
         if(!this.objectVo.properties.hasOwnProperty("atk"))
         {
            this.objectVo.properties["atk"] = 100;
         }
         _loc3_.atk = this.objectVo.properties["atk"];
         if(this.objectVo.properties.hasOwnProperty("skillId"))
         {
            _loc3_.setTakeSkill(this.objectVo.properties["skillId"],-1,"skill1");
         }
         if(this.objectVo.properties.hasOwnProperty("skillIds"))
         {
            _loc2_ = this.objectVo.properties.skillIds.split(";");
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc3_.setTakeSkill(_loc2_[_loc5_],-1,"skill" + (_loc5_ + 1));
               _loc5_++;
            }
         }
         if(_resvo.resourceType == 31 && manres == null)
         {
            if(this._resvo.battle)
            {
               _loc4_ = this._resvo.getItemBattleURL();
               manres = ManResourceManager.getIns().getResourceByURL(_loc4_);
            }
         }
         var _loc1_:BattleAttackItemEntity = new BattleAttackItemEntity(this.objectVo,false,null,manres,false,false,this.objectVo.properties["campId"]);
         _loc1_.userVo = _loc3_;
         this.gameObject.addComponent(_loc1_);
      }
   }
}

