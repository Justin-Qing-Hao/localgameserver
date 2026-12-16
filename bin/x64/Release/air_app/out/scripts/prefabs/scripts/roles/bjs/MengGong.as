package prefabs.scripts.roles.bjs
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.SkillConfigVO;
   import models.vo.UserVO;
   
   public class MengGong extends ComponentBase
   {
      
      private var skc:SkillConfigVO;
      
      private var mgSubHp:int;
      
      private var mgAddAtk:int;
      
      private var mgAddAtkMax:int;
      
      private var _currentCount:int;
      
      private var _currentAddAtk:int;
      
      private var userVo:UserVO;
      
      private var updateProperty:String;
      
      private var _lastAdd:int = 0;
      
      public function MengGong(param1:SkillConfigVO, param2:UserVO)
      {
         super();
         this.userVo = param2;
         this.skc = param1;
         this._currentCount = 0;
         mgSubHp = this.skc.custom.mgSubHp;
         mgAddAtk = this.skc.custom.mgAddAtk;
         mgAddAtkMax = this.skc.custom.mgAddAtkMax;
         updateProperty = this.skc.custom.updateProperty;
         _currentAddAtk = 0;
         _currentCount = 0;
      }
      
      public function get currentCount() : int
      {
         return _currentCount;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         _currentAddAtk = (1 - this.userVo.hp / this.userVo.allhpMax) / (mgSubHp / 100);
         if(_currentAddAtk > mgAddAtkMax)
         {
            _currentAddAtk = mgAddAtkMax;
         }
         _currentCount = _currentAddAtk;
         _currentAddAtk *= mgAddAtk;
         if(_lastAdd != _currentAddAtk)
         {
            this.userVo.updatePropertyByBuff(-_lastAdd,updateProperty);
            this.userVo.updatePropertyByBuff(_currentAddAtk,updateProperty);
         }
         _lastAdd = _currentAddAtk;
      }
      
      override public function Destroy() : void
      {
         this.userVo.updatePropertyByBuff(-_currentAddAtk,updateProperty);
         super.Destroy();
      }
   }
}

