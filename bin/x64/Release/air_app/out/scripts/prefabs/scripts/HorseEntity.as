package prefabs.scripts
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import models.vo.PetUserVO;
   import viewers.container.BattleMapBase;
   
   public class HorseEntity extends ManEntity
   {
      
      public function HorseEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(this.userVo && this.userVo.endurance <= 0)
         {
            this.exit(param1);
            return;
         }
         super.advanceTime(param1);
      }
      
      public function exit(param1:Number) : void
      {
         BattleMapBase.Ins.exitHorse(PetUserVO(this.userVo).petUserVo,this.GetPosition().x,this.GetPosition().y,true);
         this.gameObject.Destroy();
      }
      
      override public function GoToDie() : void
      {
         if(!PetUserVO(this.userVo)._isHeTi)
         {
            BattleMapBase.Ins.exitHorse(PetUserVO(this.userVo).petUserVo,this.GetPosition().x,this.GetPosition().y,true);
         }
         super.GoToDie();
      }
      
      override public function OnDestroy() : void
      {
         if(PetUserVO(this.userVo))
         {
            PetUserVO(this.userVo).isInHeti = false;
         }
         super.OnDestroy();
      }
   }
}

