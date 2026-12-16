package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.csv.CsvVo;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.utils.Dictionary;
   import models.managers.CGModelManager;
   
   public class SkillProxy extends BaseConfigProxy
   {
      
      public static const USE_NEW:Boolean = false;
      
      public static const NAME:String = "SkillProxy";
      
      private static var _skillJson:Object = [];
      
      private static var _needLoads:Array = [];
      
      private var _skillDic:Dictionary = new Dictionary();
      
      public function SkillProxy(param1:Object = null, param2:String = "json")
      {
         super("SkillProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int, param2:Object = null) : SkillConfigVO
      {
         var _loc7_:SkillConfigVO = null;
         var _loc5_:Object = null;
         var _loc4_:Object = null;
         var _loc11_:int = 0;
         var _loc3_:SkillConfigVO = null;
         var _loc10_:int = 0;
         var _loc9_:SkillConfigVO = null;
         var _loc6_:SkillProxy = ApplicationFacade.getInstance().retrieveProxy("SkillProxy") as SkillProxy;
         var _loc8_:Object = _loc6_.getData()[param1];
         if(param2)
         {
            _loc8_ = param2;
         }
         if(_loc8_)
         {
            _loc7_ = new SkillConfigVO();
            _loc7_.buildFromObject(_loc8_);
            resetDefault(_loc7_);
            _loc7_.cdRatio = 0;
            _loc7_.skillDefaultRatio = 0;
            _loc7_.subs = new Vector.<SkillConfigVO>();
            if(_loc8_.hasOwnProperty("param") == false || _loc8_.param == 0 || _loc8_.param == "" || _loc8_.param == null)
            {
               _loc5_ = {"s":[]};
            }
            else
            {
               try
               {
                  if(typeof _loc8_.param == "string")
                  {
                     _loc5_ = JSON.parse(_loc8_.param);
                  }
                  else
                  {
                     _loc5_ = _loc8_.param;
                  }
               }
               catch(error:Error)
               {
                  throw new NullError(param1.toString());
               }
            }
            _loc7_.data = _loc5_;
            if(_loc8_.hasOwnProperty("param1") == false || _loc8_.param1 == 0 || _loc8_.param1 == "" || _loc8_.param1 == null)
            {
               _loc4_ = {"s":[]};
            }
            else
            {
               try
               {
                  _loc4_ = JSON.parse(_loc8_.param1);
               }
               catch(error:Error)
               {
                  throw new NullError("param1" + param1.toString());
               }
            }
            _loc7_.datas = [_loc5_,_loc4_];
            if(_loc8_.custom != null)
            {
               _loc7_.custom = JSON.parse(_loc8_.custom).s;
            }
            if(_loc7_.subSkillID)
            {
               _loc11_ = 0;
               while(_loc11_ < _loc7_.subSkillID.length)
               {
                  if(_loc7_.subSkillID[_loc11_] == "")
                  {
                     _loc7_.subs.push(new SkillConfigVO());
                  }
                  else
                  {
                     _loc3_ = getsk(_loc7_.subSkillID[_loc11_]);
                     _loc7_.subs.push(_loc3_);
                     if(_loc3_.subSkillID)
                     {
                        _loc3_.subs = new Vector.<SkillConfigVO>();
                        _loc10_ = 0;
                        while(_loc10_ < _loc3_.subSkillID.length)
                        {
                           _loc9_ = getsk(_loc3_.subSkillID[_loc10_]);
                           _loc3_.subs.push(_loc9_);
                           _loc10_++;
                        }
                     }
                  }
                  _loc11_++;
               }
            }
         }
         return _loc7_;
      }
      
      private static function getsk(param1:int) : SkillConfigVO
      {
         var _loc5_:SkillConfigVO = null;
         var _loc3_:Object = null;
         var _loc2_:Object = null;
         var _loc4_:SkillProxy = ApplicationFacade.getInstance().retrieveProxy("SkillProxy") as SkillProxy;
         var _loc6_:Object = _loc4_.getData()[param1];
         if(CGModelManager.isUse)
         {
            _loc6_ = CGModelManager.getIns().getTableByName("Skill")[param1];
         }
         if(_loc6_)
         {
            _loc5_ = new SkillConfigVO();
            _loc5_.buildFromObject(_loc6_);
            resetDefault(_loc5_);
            _loc5_.cdRatio = 0;
            _loc5_.skillDefaultRatio = 0;
            if(_loc6_.hasOwnProperty("param") == false || _loc6_.param == 0 || _loc6_.param == "")
            {
               _loc3_ = {"s":[]};
            }
            else if(typeof _loc6_.param == "string")
            {
               _loc3_ = JSON.parse(_loc6_.param);
            }
            else
            {
               _loc3_ = _loc6_.param;
            }
            _loc5_.data = _loc3_;
            if(_loc6_.hasOwnProperty("param1") == false || _loc6_.param1 == 0 || _loc6_.param1 == "" || _loc6_.param1 == null)
            {
               _loc2_ = {"s":[]};
            }
            else
            {
               _loc2_ = JSON.parse(_loc6_.param1);
            }
            _loc5_.datas = [_loc3_,_loc2_];
            if(_loc6_.custom != null)
            {
               _loc5_.custom = JSON.parse(_loc6_.custom).s;
            }
         }
         return _loc5_;
      }
      
      private static function resetDefault(param1:SkillConfigVO) : void
      {
         if(!param1.cd)
         {
            param1.cd = new Vector.<Number>();
         }
         if(!param1.consumeHP)
         {
            param1.consumeHP = new Vector.<Number>();
            param1.consumeHP.push(0);
         }
         if(!param1.consumeMP)
         {
            param1.consumeMP = new Vector.<Number>();
            param1.consumeMP.push(0);
         }
         if(!param1.pkCD)
         {
            param1.pkCD = new Vector.<Number>();
         }
         if(!param1.worldBossCD)
         {
            param1.worldBossCD = new Vector.<Number>();
            param1.worldBossCD.push(0);
         }
         if(!param1.cd)
         {
            param1.cd = new Vector.<Number>();
            param1.cd.push(0);
         }
         if(!param1.skillCountAdd)
         {
            param1.skillCountAdd = [0];
         }
      }
      
      public static function BuildSKillParam(param1:SkillConfigVO) : Vector.<SkillParam>
      {
         var _loc3_:* = null;
         var _loc8_:int = 0;
         var _loc2_:Object = null;
         var _loc5_:SkillParam = null;
         var _loc4_:Boolean = false;
         var _loc7_:int = 0;
         var _loc6_:Vector.<SkillParam> = new Vector.<SkillParam>();
         if(param1.data)
         {
            _loc8_ = 0;
            while(_loc8_ < param1.data.s.length)
            {
               _loc2_ = param1.data.s[_loc8_];
               _loc5_ = new SkillParam();
               _loc5_.skillConfig = param1;
               _loc5_.buildFromObject(_loc2_);
               if(_loc5_.skillid > 0)
               {
                  _loc7_ = 0;
                  while(_loc7_ < param1.subs.length)
                  {
                     if(param1.subs[_loc7_].id == _loc5_.skillid)
                     {
                        _loc5_.skillConfig = param1.subs[_loc7_];
                        _loc5_.buildFromObject(_loc2_);
                        _loc4_ = true;
                        break;
                     }
                     _loc7_++;
                  }
               }
               if(!_loc4_)
               {
                  _loc5_.buildFromObject(_loc2_);
                  _loc4_ = true;
               }
               _loc5_.damage = param1.damage;
               _loc6_.push(_loc5_);
               _loc8_++;
            }
         }
         return _loc6_;
      }
      
      public static function hasSkillParamBySkid(param1:int) : Boolean
      {
         return _skillJson[param1];
      }
      
      public static function getSkillParam(param1:int) : Object
      {
         var func:*;
         var url:String;
         var assitem:AssetItem;
         var id:int = param1;
         var ar:Array = [];
         if(_skillJson[id])
         {
            return _skillJson[id];
         }
         func = function(... rest):void
         {
            var _loc2_:Object = JSON.parse(rest[0].data.toString());
            _skillJson[id] = _loc2_;
         };
         url = "skill/" + id + ".json";
         url = AssetsURL.getAssetsUrl(url);
         assitem = AssetManager.getIns().getAsset(url);
         if(assitem && assitem.data)
         {
            _skillJson[id] = JSON.parse(assitem.data.toString());
            return _skillJson[id];
         }
         AssetManager.getIns().loadAsset(url,"bytes",func);
         throw new NullError(id + "");
      }
      
      public static function addSkillParam(param1:String) : void
      {
         _needLoads.push(param1);
      }
      
      public static function getSkillParamIsAllReady() : Boolean
      {
         return _needLoads.length == 0;
      }
      
      public static function clearSkillParam() : void
      {
         _needLoads.length = 0;
      }
      
      protected function parseAll(param1:*) : void
      {
         var _loc5_:CsvVo = null;
         var _loc7_:SkillConfigVO = null;
         var _loc8_:int = 0;
         var _loc4_:SkillConfigVO = null;
         if(param1 is XML)
         {
            for each(var _loc6_:XML in param1.RECORD)
            {
               parse(_loc6_);
            }
         }
         else
         {
            _loc5_ = param1;
            for each(var _loc3_:Array in param1.filedDatas)
            {
               _loc7_ = new SkillConfigVO();
               _loc7_.buildFromCSV(_loc5_.fieldNames,_loc3_);
               _skillDic[_loc7_.id] = _loc7_;
            }
         }
         for each(var _loc2_:SkillConfigVO in _skillDic)
         {
            if(_loc2_.subSkillID)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc2_.subSkillID.length)
               {
                  if(_loc2_.subSkillID[_loc8_] > 0)
                  {
                     _loc2_.sub = _skillDic[_loc2_.subSkillID[_loc8_]];
                     _skillDic[_loc2_.subSkillID[_loc8_]].parent = _loc2_;
                  }
                  _loc8_++;
               }
            }
         }
         for each(_loc2_ in _skillDic)
         {
            _loc2_.subs = new Vector.<SkillConfigVO>();
            if(_loc2_.subSkillID)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc2_.subSkillID.length)
               {
                  _loc4_ = _skillDic[_loc2_.subSkillID[_loc8_]];
                  if(_loc4_)
                  {
                     _loc2_.subs.push(_loc4_);
                     _loc4_.parent = _loc2_;
                  }
                  _loc8_++;
               }
            }
         }
      }
      
      protected function parse(param1:XML) : void
      {
         var _loc2_:SkillConfigVO = new SkillConfigVO();
         _loc2_.buildFormXML(param1);
         _skillDic[_loc2_.id] = _loc2_;
      }
   }
}

