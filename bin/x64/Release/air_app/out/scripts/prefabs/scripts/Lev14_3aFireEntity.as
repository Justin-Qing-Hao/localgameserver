package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.model.Collision2D;
   
   public class Lev14_3aFireEntity extends ComponentBase
   {
      
      private var mids:Array;
      
      private var _mans:Array;
      
      private var _cd:Number = 0;
      
      private var _opens:Object;
      
      private var _closes:Object;
      
      private var skillTriggerNames:Array;
      
      private var _rainGa:GameObject;
      
      private var closeCd:int;
      
      private var _tempCd:Number;
      
      public function Lev14_3aFireEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         _loc5_ = 0;
         _loc1_ = null;
         super.Awake();
         var _loc3_:String = this.gameObject.objectVo.properties.opens;
         _loc2_ = _loc3_.split(";");
         this._opens = {};
         this._closes = {};
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc5_].split(",");
            this._opens[_loc1_[0]] = _loc1_.slice(1,_loc1_.length);
            _loc5_++;
         }
         var _loc4_:String = this.gameObject.objectVo.properties.closes;
         if(_loc4_)
         {
            _loc2_ = _loc4_.split(";");
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc1_ = _loc2_[_loc5_].split(",");
               this._closes[_loc1_[0]] = _loc1_.slice(1,_loc1_.length);
               _loc5_++;
            }
         }
         this.closeCd = this.gameObject.objectVo.properties.closeCd;
         skillTriggerNames = this.gameObject.objectVo.properties.triggerNames.split(";");
         _opens;
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc3_:GameObject = null;
         var _loc5_:ManEntity = null;
         var _loc4_:SkillControl = null;
         var _loc7_:int = 0;
         var _loc6_:GameObject = null;
         _loc4_ = null;
         _loc7_ = 0;
         _loc6_ = null;
         super.OnSensorEnter(param1);
         if(this._rainGa && this._rainGa.deleted)
         {
            this._rainGa = null;
         }
         if(this._rainGa)
         {
            return;
         }
         if(param1.otherGameObject.tags.indexOf("skill") > -1)
         {
            _loc3_ = param1.otherGameObject.parentGameObject;
            if(_loc3_)
            {
               _loc5_ = _loc3_.getComponent(ManEntity) as ManEntity;
               for(var _loc2_:String in this._opens)
               {
                  if(_loc5_ && _loc5_.userVo.charId == int(_loc2_))
                  {
                     _loc4_ = param1.otherGameObject.getComponent(SkillControl) as SkillControl;
                     if(_loc4_ && _opens[_loc2_].indexOf(_loc4_.effLink) > -1)
                     {
                        _loc7_ = 0;
                        while(_loc7_ < skillTriggerNames.length)
                        {
                           _loc6_ = GameObject.FindGameObjectByName(skillTriggerNames[_loc7_]);
                           if(_loc6_)
                           {
                              _loc6_.active = true;
                              this._tempCd = this.closeCd;
                           }
                           _loc7_++;
                        }
                     }
                  }
               }
               for(_loc2_ in this._closes)
               {
                  if(_loc5_ && _loc5_.userVo.charId == int(_loc2_))
                  {
                     if(int(_loc2_) == 141201 || int(_loc2_) == 141202 || int(_loc2_) == 601406 || int(_loc2_) == 1800828)
                     {
                        this._rainGa = param1.otherGameObject;
                     }
                     _loc4_ = param1.otherGameObject.getComponent(SkillControl) as SkillControl;
                     if(_loc4_ && _closes[_loc2_].indexOf(_loc4_.effLink) > -1)
                     {
                        _loc7_ = 0;
                        while(_loc7_ < skillTriggerNames.length)
                        {
                           _loc6_ = GameObject.FindGameObjectByName(skillTriggerNames[_loc7_]);
                           if(_loc6_)
                           {
                              _loc6_.active = false;
                           }
                           _loc7_++;
                        }
                     }
                  }
               }
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:GameObject = null;
         super.doInAdvance(param1);
         if(this.closeCd > 0)
         {
            this._tempCd -= param1;
            if(this._tempCd <= 0 && this._tempCd > -10)
            {
               this._tempCd = -10;
               _loc3_ = 0;
               while(_loc3_ < skillTriggerNames.length)
               {
                  _loc2_ = GameObject.FindGameObjectByName(skillTriggerNames[_loc3_]);
                  if(_loc2_)
                  {
                     _loc2_.active = false;
                  }
                  _loc3_++;
               }
            }
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         super.OnSensorExit(param1);
      }
   }
}

