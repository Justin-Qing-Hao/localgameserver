package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.ArrayUtils;
   import prefabs.DropLuItem;
   import prefabs.scripts.MonsterEntity;
   
   public class E500201 extends MonsterEntity
   {
      
      private var dropData:Object;
      
      private var _drops:Array;
      
      private var killByRole:Boolean;
      
      public function E500201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function GoToDie() : void
      {
         super.GoToDie();
         GameFrame.juggler.delayCall(drop,dropData.delayTimeDrop);
      }
      
      override public function setOther(param1:Object) : void
      {
         dropData = param1;
         var _loc2_:Array = ArrayUtils.randArray(dropData.items);
         _loc2_.length = dropData.total;
         this._drops = _loc2_;
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         super.onHurted(param1,param2,param3);
         if(this.userVo.isDie)
         {
            if(param1.userVo.campId == 1)
            {
               this.killByRole = true;
               param1;
            }
            else if(param1.userVo.campId == 2)
            {
               this.killByRole = false;
               param1;
            }
         }
      }
      
      private function drop() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isLu())
         {
            _loc3_ = 0;
            while(_loc3_ < this._drops.length)
            {
               _loc2_ = int(this._drops[_loc3_]);
               _loc1_ = int(this.dropData.score[_loc2_]);
               new DropLuItem({
                  "itemid":_loc2_,
                  "score":_loc1_,
                  "dropMode":(this.killByRole ? 1 : 2)
               },this.GetPosition().x,this.GetPosition().y - 60);
               _loc3_++;
            }
         }
      }
   }
}

