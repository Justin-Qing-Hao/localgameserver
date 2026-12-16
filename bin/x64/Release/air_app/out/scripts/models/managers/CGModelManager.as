package models.managers
{
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.proxy.BuffProxy;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.engine.res.ResBundle;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import flash.utils.Dictionary;
   import models.GameData;
   import models.vo.PetConfigVO;
   
   public class CGModelManager extends Singleton
   {
      
      public static var isUse:Boolean = false;
      
      private var cg:Object = {};
      
      private var cgurl:String;
      
      private var cb:Function;
      
      private var json:Object = {};
      
      private var cgVer:int;
      
      public function CGModelManager()
      {
         super();
      }
      
      public static function getIns() : CGModelManager
      {
         return Singleton.getIns(CGModelManager);
      }
      
      public function hasCg(param1:String) : Boolean
      {
         this.cgurl = param1;
         return this.cg[param1];
      }
      
      public function loadCg(param1:String, param2:Function) : void
      {
         var _loc3_:ResBundle = null;
         this.cb = param2;
         this.cgurl = param1;
         if(!this.cg[param1])
         {
            param1 = AssetsURL.PATH + param1;
            SimpleTextLog.getIns().log("loadCg cgurl=" + param1);
            _loc3_ = new ResBundle(onLoadC,onLoadProgress,onIoError);
            _loc3_.Add(param1,"fz");
            _loc3_.start();
         }
      }
      
      private function onLoadProgress(... rest) : void
      {
         ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",rest[0]);
      }
      
      private function onIoError(param1:String) : void
      {
         ApplicationFacade.getInstance().sendNotification("NF_LOADING_ASSETS_ERROR","找不到=" + param1);
         ApplicationFacade.getInstance().sendNotification("nfLoadingAssetscomplete");
      }
      
      private function onLoadC(param1:*) : void
      {
         this.cg[this.cgurl] = param1[0].fzDict;
         this.cgVer = param1[0].fzDict.version;
         ApplicationFacade.getInstance().sendNotification("nfLoadingAssetscomplete");
         cb && cb();
      }
      
      public function getConfigVoById(param1:*, param2:String, param3:String = null) : *
      {
         var _loc4_:Dictionary = null;
         var _loc7_:PetConfigVO = null;
         var _loc5_:SkillConfigVO = null;
         var _loc6_:ResourceVO = null;
         if(!param3)
         {
            param3 = this.cgurl;
         }
         if(!this.json[param2])
         {
            _loc4_ = this.cg[param3];
            if(cgVer != 2)
            {
               this.json[param2] = JSON.parse(_loc4_[param2]);
            }
            else
            {
               this.json[param2] = _loc4_[param2];
            }
            json;
         }
         if(param2 == "Pet")
         {
            _loc7_ = new PetConfigVO();
            _loc7_.buildFromObject(this.json[param2][param1]);
            return _loc7_;
         }
         if(param2 == "Skill")
         {
            _loc5_ = SkillProxy.getConfigById(param1,this.json[param2][param1]);
            if(_loc5_ && _loc5_.level < 1)
            {
               _loc5_.level = 1;
            }
            return _loc5_;
         }
         if(param2 == "Buff")
         {
            return BuffProxy.getConfigById(param1,this.json[param2][param1]);
         }
         if(param2 == "Monster")
         {
            return this.json[param2][param1];
         }
         if(param2 == "Resource")
         {
            if(!this.json[param2][param1])
            {
               SimpleTextLog.getIns().log("找不到资源id=" + param1);
               if(GameData.isRelease == false)
               {
                  throw new Error("找不到资源id=" + param1);
               }
            }
            else
            {
               _loc6_ = new ResourceVO();
               _loc6_.buildFromObject(this.json[param2][param1]);
               if(param1 == 69)
               {
                  param1;
               }
            }
            return _loc6_;
         }
         if(param2 == "CyclicTrial")
         {
            return this.json[param2][param1];
         }
         if(param2 == "MonsterCyclicTrial")
         {
            return this.json[param2][param1];
         }
         if(param2 == "MonsterCyclicTrial1")
         {
            return this.json[param2][param1];
         }
         return this.json[param2];
      }
      
      public function add(param1:Dictionary) : void
      {
         this.cg["1"] = param1;
      }
      
      public function getConfigVoByIdLocal(param1:*, param2:String, param3:String = null) : *
      {
         if(isUse)
         {
            return this.getConfigVoById(param1,param2,param3);
         }
         var _loc4_:Object = this.cg["1"][param2];
         return _loc4_[param1];
      }
      
      public function getTableByName(param1:String, param2:String = null) : *
      {
         var _loc3_:Dictionary = null;
         if(isUse)
         {
            if(!param2)
            {
               param2 = this.cgurl;
            }
            if(!this.json[param1])
            {
               _loc3_ = this.cg[param2];
               if(cgVer != 2)
               {
                  this.json[param1] = JSON.parse(_loc3_[param1]);
               }
               else
               {
                  this.json[param1] = _loc3_[param1];
               }
            }
            return this.json[param1];
         }
         return this.cg["1"][param1];
      }
   }
}

