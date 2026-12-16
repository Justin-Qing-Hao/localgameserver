package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.csv.CsvVo;
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import models.GameData;
   
   public class ResourceProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "ResourceProxy";
      
      private var _mansVec:Vector.<ManConfigVO> = new Vector.<ManConfigVO>();
      
      private var _initSkilled:Boolean;
      
      private var _data:*;
      
      public function ResourceProxy(param1:* = null, param2:String = "json")
      {
         super("ResourceProxy",param1);
      }
      
      public static function getConfigById(param1:int) : ResourceVO
      {
         var _loc2_:ResourceVO = null;
         var _loc3_:ResourceProxy = ApplicationFacade.getInstance().retrieveProxy("ResourceProxy") as ResourceProxy;
         if(!_loc3_.getData()[param1])
         {
            SimpleTextLog.getIns().log("找不到资源id=" + param1);
            if(GameData.isRelease == false)
            {
               throw new Error("找不到资源id=" + param1);
            }
         }
         else
         {
            _loc2_ = new ResourceVO();
            _loc2_.buildFromObject(_loc3_.getData()[param1]);
         }
         return _loc2_;
      }
      
      protected function parseAll(param1:*) : void
      {
         if(param1 is XML)
         {
            for each(var _loc2_:XML in param1.RECORD)
            {
               parse(_loc2_);
            }
         }
         else
         {
            parseCsv(param1);
         }
      }
      
      override public function parseCsv(param1:CsvVo) : void
      {
         var _loc3_:RoleConfigVO = null;
         for each(var _loc2_:Array in param1.filedDatas)
         {
            _loc3_ = new RoleConfigVO();
            _loc3_.buildFromCSV(param1.fieldNames,_loc2_);
            _loc3_.isBoos;
            buildSkill(_loc3_);
            ManModelManager.getIns().addManConfig(_loc3_,"monster");
         }
      }
      
      protected function parse(param1:XML) : void
      {
         var _loc2_:RoleConfigVO = new RoleConfigVO();
         _loc2_.buildFormXML(param1);
         buildSkill(_loc2_);
         ManModelManager.getIns().addManConfig(_loc2_,"monster");
      }
      
      protected function buildSkill(param1:RoleConfigVO) : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc4_:SkillConfigVO = null;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:String = null;
         _loc6_ = 0;
         while(_loc6_ < ActionState.SKILL_NAMES.length)
         {
            _loc5_ = ActionState.SKILL_NAMES[_loc6_];
            _loc2_ = int(param1[_loc5_]);
            if(_loc2_ > 0)
            {
               _loc3_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc2_);
               if(!_loc3_)
               {
                  throw new Error("找不到技能:" + _loc2_ + "_" + param1.name);
               }
               RoleConfigVO(param1).buildSkills(_loc3_,_loc5_);
               if(_loc3_.subSkillID && _loc3_.subSkillID[0] > 0)
               {
                  _loc2_ = int(_loc3_.subSkillID[0]);
                  _loc4_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc2_);
                  if(!_loc4_)
                  {
                     throw new Error("找不到技能:" + _loc2_ + "_" + param1.name);
                  }
                  _loc3_.sub = _loc4_;
                  _loc4_.parent = _loc3_;
                  RoleConfigVO(param1).buildSkills(_loc4_,_loc5_ + "_sub");
               }
            }
            _loc6_++;
         }
      }
   }
}

