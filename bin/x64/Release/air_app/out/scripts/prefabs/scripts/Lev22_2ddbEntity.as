package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.utils.SimpleTextLog;
   
   public class Lev22_2ddbEntity extends ComponentBase
   {
      
      private var active_deactive_paramsArr:Array;
      
      private var att:BattleAttackItemEntity;
      
      private var skillTime:Number;
      
      public function Lev22_2ddbEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:String = this.gameObject.objectVo.properties.active_deactive_params;
         SimpleTextLog.getIns().log2("active_deactive_params",_loc1_);
         this.active_deactive_paramsArr = _loc1_.split(";");
         this.active_deactive_paramsArr[1] = Number(this.active_deactive_paramsArr[1]);
         this.active_deactive_paramsArr[2] = Number(this.active_deactive_paramsArr[2]);
         att = this.gameObject.getComponent(BattleAttackItemEntity) as BattleAttackItemEntity;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:GameObject = null;
         super.doInAdvance(param1);
         if(att && att.CurrentState == "skill1")
         {
            this.skillTime += param1;
            _loc2_ = GameObject.FindGameObjectByName(this.active_deactive_paramsArr[0]);
            if(this.skillTime >= this.active_deactive_paramsArr[1] && this.skillTime <= this.active_deactive_paramsArr[2])
            {
               if(_loc2_)
               {
                  _loc2_.active = true;
               }
            }
            else if(_loc2_)
            {
               _loc2_.active = false;
            }
         }
         else
         {
            this.skillTime = 0;
         }
      }
   }
}

