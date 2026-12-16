package viewers.entitys.enemys
{
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.net.AssetManager;
   import flash.display.MovieClip;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E100501 extends MonsterEntity
   {
      
      private var _addpowerlink:MovieClip;
      
      private var _fullpowerlink:MovieClip;
      
      private var _perTime:Number;
      
      private var _perTimeAddPower:int;
      
      private var _subPowSkills:Array;
      
      private var _addTime:Number;
      
      private var _fullpowerCount:int = 3;
      
      private var _hasReleaseBuff:Boolean = false;
      
      private var _buffId:Number;
      
      public function E100501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc2_:Object = null;
         var _loc1_:Class = null;
         var _loc4_:int = 0;
         super.Awake();
         var _loc3_:SkillConfigVO = this.getSkillByAc("skill1");
         if(_loc3_)
         {
            _loc2_ = _loc3_.custom;
            _loc1_ = AssetManager.getIns().getClass("mission",_loc2_.addpowerlink) as Class;
            this._addpowerlink = new _loc1_();
            this._addpowerlink.y = _loc2_.y;
            this._addpowerlink.x = _loc2_.x;
            _loc1_ = AssetManager.getIns().getClass("mission",_loc2_.fullpowerlink) as Class;
            this._fullpowerlink = new _loc1_();
            this._fullpowerlink.x = _loc2_.x;
            this._fullpowerlink.y = _loc2_.y;
            this._perTime = _loc2_.perTime;
            this._perTimeAddPower = _loc2_.perTimeAddPower;
            this._buffId = _loc2_.buffId;
            this._addTime = 0;
            this._subPowSkills = _loc2_.subPowSkills.split(";");
            _loc4_ = 0;
            while(_loc4_ < _subPowSkills.length)
            {
               this._subPowSkills[_loc4_] = Number(_subPowSkills[_loc4_]);
               _loc4_++;
            }
            this.showAddPow();
            UserVO(this.userVo).UpdatePower(this.userVo.configVo.powerMax);
         }
      }
      
      private function showAddPow() : void
      {
         this._addpowerlink.mc_mask.scaleX = 0;
         this.Display.addChild(this._addpowerlink);
      }
      
      private function showFullPow() : void
      {
         this._fullpowerCount = 3;
         this._fullpowerlink.gotoAndStop("s" + this._fullpowerCount);
         this.Display.addChild(this._fullpowerlink);
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         super.onHurted(param1,param2,param3);
         var _loc4_:SkillConfigVO = param2.skillConfig;
         if(this._hasReleaseBuff && _loc4_ && this._subPowSkills.indexOf(_loc4_.id) > -1)
         {
            this._fullpowerCount--;
            if(this._fullpowerCount <= 0)
            {
               this._hasReleaseBuff = false;
               this._fullpowerCount = 0;
               if(this._fullpowerlink && this._fullpowerlink.parent.contains(this._fullpowerlink))
               {
                  this._fullpowerlink.parent.removeChild(this._fullpowerlink);
               }
               BuffManager.getIns().removeEntityBuffByBuffId(this,[this._buffId]);
               this.showAddPow();
            }
            this._fullpowerlink.gotoAndStop("s" + this._fullpowerCount);
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this._hasReleaseBuff == false)
         {
            this._addTime += param1;
            if(this._addTime >= this._perTime)
            {
               this._addTime -= this._perTime;
               UserVO(this.userVo).UpdatePower(this._perTimeAddPower);
               if(this.GetPowerFull())
               {
                  this._hasReleaseBuff = true;
                  this._addTime = 0;
                  if(this._addpowerlink && this._addpowerlink.parent.contains(this._addpowerlink))
                  {
                     this._addpowerlink.parent.removeChild(this._addpowerlink);
                  }
                  UserVO(this.userVo).currPowerNum = 0;
                  this.showFullPow();
                  BuffManager.getIns().createBuffs(this._buffId,this,this,null,null);
               }
            }
            this._addpowerlink.mc_mask.scaleX = this.currPowerNum() / this.maxPowerNum();
         }
      }
      
      private function currPowerNum() : int
      {
         return UserVO(this.userVo).currPowerNum;
      }
      
      private function maxPowerNum() : int
      {
         return UserVO(this.userVo).configVo.powerMax;
      }
   }
}

