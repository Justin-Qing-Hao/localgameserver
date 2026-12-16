package models.vo
{
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import models.constants.ResistType;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PowerAttributeVo;
   
   public class MazeUserVO extends UserVO
   {
      
      public function MazeUserVO()
      {
         super();
      }
      
      override public function Init() : void
      {
         super.Init();
      }
      
      override public function get allhpMax() : Number
      {
         return super.allhpMax + GetPropertyByFixed("hpMax");
      }
      
      override public function get allreHP() : Number
      {
         return super.allreHP + GetPropertyByFixed("reHP");
      }
      
      override public function get allmpMax() : Number
      {
         return Math.round(super.allmpMax + GetPropertyByFixed("mpMax"));
      }
      
      override public function get allatk() : Number
      {
         return super.allatk + GetPropertyByFixed("atk");
      }
      
      override public function get allphyDef() : Number
      {
         return super.allphyDef + GetPropertyByFixed("phyDef");
      }
      
      override public function get allhit() : Number
      {
         return super.allhit + GetPropertyByFixed("hit");
      }
      
      override public function get alldodge() : Number
      {
         return super.alldodge + GetPropertyByFixed("dodge");
      }
      
      override public function get allcritical() : Number
      {
         return super.allcritical + GetPropertyByFixed("critical");
      }
      
      override public function get alltoughness() : Number
      {
         return super.alltoughness + GetPropertyByFixed("toughness");
      }
      
      override public function get alllucky() : Number
      {
         return super.alllucky + GetPropertyByFixed("lucky");
      }
      
      override public function get allguardian() : Number
      {
         return super.allguardian + GetPropertyByFixed("guardian");
      }
      
      override public function get allreMP() : Number
      {
         return super.allreMP + GetPropertyByFixed("reMP");
      }
      
      override public function get alllightResist() : Number
      {
         return lightResist + GetPropertyByFixed(ResistType.Types[1]);
      }
      
      override public function get alldarkResist() : Number
      {
         return darkResist + GetPropertyByFixed(ResistType.Types[2]);
      }
      
      override public function get allwaterResist() : Number
      {
         return waterResist + GetPropertyByFixed(ResistType.Types[3]);
      }
      
      override public function get allfireResist() : Number
      {
         return fireResist + GetPropertyByFixed(ResistType.Types[4]);
      }
      
      override public function get allwoodResist() : Number
      {
         return woodResist + GetPropertyByFixed(ResistType.Types[5]);
      }
      
      override public function get allsoilResist() : Number
      {
         return soilResist + GetPropertyByFixed(ResistType.Types[6]);
      }
      
      override public function get allwindResist() : Number
      {
         return windResist + GetPropertyByFixed(ResistType.Types[7]);
      }
      
      override public function get allrayResist() : Number
      {
         return rayResist + GetPropertyByFixed(ResistType.Types[8]);
      }
      
      override public function UpdateFightPower() : void
      {
         var _loc2_:Number = NaN;
         this.fightPower = 0;
         var _loc4_:PowerAttributeVo = ItemVoManager.getIns().getConfigVoById(1,"PowerAttribute") as PowerAttributeVo;
         var _loc1_:Object = _loc4_.cloneToObject();
         for(var _loc3_:String in _loc1_)
         {
            _loc2_ = 0;
            try
            {
               _loc2_ = this["all" + _loc3_] * _loc4_[_loc3_];
            }
            catch(error:Error)
            {
               _loc2_ = 0;
            }
            this.fightPower += _loc2_;
         }
         SimpleTextLog.getIns().log2("this.fightPower=" + this.fightPower);
      }
      
      override public function ClearPropertyByFixed() : void
      {
         for(var _loc1_:String in _fixedProperty)
         {
            _fixedProperty[_loc1_] = 0;
         }
      }
      
      override public function UpdatePropertyByFixed(param1:Number, param2:String) : void
      {
         if(!_fixedProperty.hasOwnProperty(param2))
         {
            _fixedProperty[param2] = 0;
         }
         param1 = MathUtils.decimal(param1,2);
         _fixedProperty[param2] += param1;
         SimpleTextLog.getIns().log2("UpdatePropertyByFixed=",param1,param2,this[param2],"all=" + this["all" + param2]);
      }
      
      override public function GetPropertyByFixed(param1:String) : Number
      {
         if(!_fixedProperty.hasOwnProperty(param1))
         {
            _fixedProperty[param1] = 0;
         }
         return _fixedProperty[param1];
      }
   }
}

