package modules.changeStrong.utils
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.manager.FairyManager;
   import com.ywxgame.models.manager.FormationsManager;
   import com.ywxgame.models.manager.HaloManager;
   import com.ywxgame.models.manager.HeartMedicalManager;
   import com.ywxgame.models.manager.WingManager;
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import localfix.LocalStrongUI;
   import models.vo.module.FashionGradeVo;
   import models.vo.module.FormationFlagVo;
   import models.vo.module.FormationVo;
   import models.vo.module.HaloFacadeVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MedicalVo;
   import models.vo.module.PropVo;
   import models.vo.module.StrongerScoreVo;
   import models.vo.module.StrongerShowVo;
   import models.vo.players.ItemVo;
   import modules.changeStrong.view.ACSBasicView;
   import modules.utils.Unify;
   import org.moon.sun.McProgressBar;
   
   public class CSExpManager extends Singleton
   {
      
      public static var everyData:Object = {};
      
      private var _type:String;
      
      private var pj:Array = ["","C: ","B: ","A: ","S: ","SS: "];
      
      public function CSExpManager()
      {
         super();
      }
      
      public static function getIns() : CSExpManager
      {
         return Singleton.getIns(CSExpManager);
      }
      
      public function get type() : String
      {
         return _type;
      }
      
      public function set type(param1:String) : void
      {
         _type = param1;
      }
      
      public function get hasMain() : Boolean
      {
         if(LocalStrongUI.scoring())
         {
            return false;
         }
         return ApplicationFacade.getInstance().hasMediator("changeStrong");
      }
      
      public function calcLevels(param1:int) : Array
      {
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:Array = null;
         var _loc4_:Array = [];
         var _loc3_:int = 5;
         var _loc6_:int = Math.floor(param1 / _loc3_);
         var _loc8_:int = param1 % _loc3_ != 0 ? param1 - (_loc3_ - 1) * _loc6_ : _loc6_;
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            _loc2_ = _loc7_ < _loc3_ - 1 ? _loc6_ : _loc8_;
            _loc5_ = [_loc7_ * _loc6_,_loc7_ * _loc6_ + _loc2_];
            _loc4_.push(_loc5_);
            _loc7_++;
         }
         return _loc4_;
      }
      
      public function setTotal(param1:Object) : void
      {
         var _loc20_:ItemVo = null;
         var _loc26_:LeftItem = null;
         var _loc6_:Object = null;
         var _loc18_:StrongerShowVo = null;
         var _loc9_:StrongerScoreVo = null;
         var _loc21_:Function = null;
         var _loc4_:Object = null;
         var _loc16_:String = null;
         var _loc15_:Object = null;
         var _loc10_:TextField = param1.txt;
         var _loc2_:McProgressBar = param1.progress;
         var _loc5_:MovieClip = param1.scoreIcon;
         var _loc13_:ACSBasicView = param1.thisObj;
         var _loc22_:int = 0;
         var _loc7_:int = 0;
         var _loc19_:int = 0;
         var _loc23_:Number = 1;
         var _loc24_:Array = [];
         var _loc8_:Array = [];
         _loc22_ = 0;
         while(_loc22_ < _loc13_.datas.length)
         {
            _loc20_ = _loc13_.datas[_loc22_];
            _loc26_ = new LeftItem("changeStrong");
            _loc26_.setData(_loc20_);
            _loc26_.setVo(_loc22_);
            _loc24_.push(_loc26_);
            _loc22_++;
         }
         _loc22_ = 0;
         while(_loc22_ < _loc24_.length)
         {
            _loc26_ = _loc24_[_loc22_];
            _loc6_ = _loc26_.param;
            _loc18_ = _loc6_.vo;
            _loc20_ = _loc6_.itemVo;
            _loc9_ = Unify.vo(_loc18_.resourcesType,"StrongerScore");
            _loc21_ = this["calc" + _loc9_.id];
            _loc4_ = _loc21_(_loc20_,_loc9_,_loc18_);
            _loc7_ += _loc4_.curr;
            _loc19_ += _loc4_.scoreMax;
            _loc16_ = "";
            if(_loc9_.isGrade == 0)
            {
               if(_loc4_.curr == _loc4_.scoreMax)
               {
                  _loc4_.i = pj.length - 1;
               }
            }
            _loc16_ = pj[_loc4_.i].split(":")[0];
            CSExpManager.everyData[_loc18_.name] = _loc16_;
            _loc22_++;
         }
         var _loc11_:Array = calcLevels(_loc19_);
         var _loc17_:Object = getLevel(_loc11_,_loc7_);
         _loc23_ = Number(_loc17_.i);
         var _loc12_:Number = _loc7_;
         var _loc3_:Number = Number(_loc17_.vs[1]);
         _loc3_ = _loc12_ > _loc3_ ? _loc12_ : _loc3_;
         _loc2_.value = _loc12_ / _loc3_;
         var _loc25_:Number = Math.floor(_loc12_ / _loc3_ * 100);
         var _loc14_:String = pj[_loc23_];
         _loc5_.gotoAndStop(_loc23_);
         _loc2_.dataObj = pj[_loc23_] + _loc12_ + "/" + _loc3_;
         if(_loc19_ == 0)
         {
            _loc5_.gotoAndStop(1);
            _loc25_ = 0;
            _loc14_ = pj[1];
         }
         _loc10_.text = _loc14_ + _loc25_ + "%";
         if(param1.callBack)
         {
            _loc14_ += _loc25_;
            _loc15_ = {
               "key":param1.key,
               "value":_loc14_
            };
            param1.callBack(_loc15_);
         }
      }
      
      public function setSingle(param1:Object) : void
      {
         var _loc2_:Object = param1.showData;
         var _loc8_:Object = param1.param;
         var _loc7_:StrongerShowVo = _loc8_.vo;
         var _loc9_:ItemVo = _loc8_.itemVo;
         var _loc11_:StrongerScoreVo = Unify.vo(_loc7_.resourcesType,"StrongerScore");
         var _loc12_:TextField = _loc2_.txt;
         var _loc3_:McProgressBar = _loc2_.progress;
         var _loc6_:MovieClip = _loc2_.scoreIcon;
         var _loc5_:Object = {};
         var _loc10_:Function = this["calc" + _loc11_.id];
         _loc5_ = _loc10_(_loc9_,_loc11_,_loc7_);
         var _loc14_:Number = Number(_loc5_.curr || 0);
         var _loc4_:Number = Number(_loc5_.total || 1);
         _loc4_ = _loc14_ > _loc4_ ? _loc14_ : _loc4_;
         var _loc13_:Number = Number(_loc5_.i || 1);
         _loc3_.value = _loc14_ / _loc4_;
         if(_loc11_.isGrade == 0)
         {
            _loc13_ = _loc14_ == _loc4_ ? _loc6_.totalFrames : 1;
            _loc6_.gotoAndStop(_loc13_);
         }
         _loc12_.text = pj[_loc13_] + Math.floor(_loc14_ / _loc4_ * 100) + "%";
         _loc6_.gotoAndStop(_loc13_);
         _loc3_.dataObj = pj[_loc13_] + _loc14_ + "/" + _loc4_;
      }
      
      private function getLevel(param1:Array, param2:int) : Object
      {
         var _loc5_:int = 0;
         var _loc4_:Array = [0,1];
         var _loc3_:int = int(param1.length);
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = param1[_loc5_];
            if(param2 >= _loc4_[0] && param2 < _loc4_[1])
            {
               _loc3_ = _loc5_ + 1;
               break;
            }
            _loc5_++;
         }
         return {
            "vs":_loc4_,
            "i":_loc3_
         };
      }
      
      private function calc101(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc6_:int = param1.level * param2.score;
         var _loc5_:Object = getLevel(param2.levels,_loc6_);
         return {
            "curr":_loc6_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc102(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc6_:int = Math.max((param1.configVo.refineMax / 6 - 1) * param2.score,0);
         var _loc5_:Object = getLevel(param2.levels,_loc6_);
         return {
            "curr":_loc6_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc103(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc8_:int = 0;
         var _loc6_:ItemVo = null;
         var _loc7_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < param1.inlayInfo.length)
         {
            _loc6_ = param1.inlayInfo[_loc8_];
            _loc7_ += _loc6_.configVo.quality * param2.score;
            _loc8_++;
         }
         var _loc5_:Object = getLevel(param2.levels,_loc7_);
         return {
            "curr":_loc7_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc104(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc6_:int = param1.extract.level * param2.score;
         var _loc5_:Object = getLevel(param2.levels,_loc6_);
         return {
            "curr":_loc6_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc105(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc7_:Object = null;
         var _loc6_:int = 0;
         for(var _loc8_:String in param1.recast)
         {
            _loc7_ = param1.recast[_loc8_];
            _loc6_ += (_loc7_ ? _loc7_.level : 0) * param2.score;
         }
         var _loc5_:Object = getLevel(param2.levels,_loc6_);
         var _loc4_:Object = {
            "curr":_loc6_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
         if(param1.part == "ornament")
         {
            return {
               "curr":0,
               "total":0,
               "i":_loc5_.i,
               "scoreMax":0
            };
         }
         return _loc4_;
      }
      
      private function calc201(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc6_:int = param1.level * param2.score;
         var _loc5_:Object = getLevel(param2.levels,_loc6_);
         return {
            "curr":_loc6_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc202(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc6_:int = param1.configVo.quality * param2.score;
         var _loc5_:Object = getLevel(param2.levels,_loc6_);
         return {
            "curr":_loc6_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc203(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc6_:int = param1.growthRate * param2.score;
         var _loc5_:Object = getLevel(param2.levels,_loc6_);
         return {
            "curr":_loc6_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc204(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc8_:int = 0;
         var _loc6_:ItemVo = null;
         var _loc7_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < param1.inlayInfo.length)
         {
            _loc6_ = param1.inlayInfo[_loc8_];
            _loc7_ += (_loc6_.configVo.quality + 1) * param2.score;
            _loc8_++;
         }
         var _loc5_:Object = getLevel(param2.levels,_loc7_);
         return {
            "curr":_loc7_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc205(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc6_:Array = param1.fiveElements == "" ? [] : param1.fiveElements.split(",");
         var _loc7_:int = _loc6_.length * param2.score;
         var _loc5_:Object = getLevel(param2.levels,_loc7_);
         return {
            "curr":_loc7_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc301(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc7_:int = FairyManager.getIns().getItemVo(param1.id) ? param1.step : 0;
         var _loc6_:int = _loc7_ * param2.score;
         var _loc5_:Object = getLevel(param2.levels,_loc6_);
         return {
            "curr":_loc6_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc302(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc6_:int = param1.haloLevel * param2.score;
         var _loc5_:Object = getLevel(param2.levels,_loc6_);
         return {
            "curr":_loc6_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc401(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc8_:int = 0;
         var _loc6_:ItemVo = null;
         var _loc5_:Object = null;
         var _loc7_:int = 0;
         param1 = ClickRoleHead.userVo.equipments.wing;
         var _loc4_:Object = {
            "curr":0,
            "total":1,
            "i":1
         };
         if(param1)
         {
            _loc8_ = 0;
            while(_loc8_ < param1.inlayInfo.length)
            {
               _loc6_ = param1.inlayInfo[_loc8_];
               _loc7_ += _loc6_.configVo.quality * param2.score;
               _loc8_++;
            }
            _loc5_ = getLevel(param2.levels,_loc7_);
            _loc4_ = {
               "curr":_loc7_,
               "total":_loc5_.vs[1],
               "i":_loc5_.i,
               "scoreMax":param2.scoreMax
            };
         }
         return _loc4_;
      }
      
      private function calc402(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc6_:int = WingManager.getIns().getWingItemVo(param1.id) ? param1.level : 0;
         var _loc7_:int = _loc6_ * param2.score;
         var _loc5_:Object = getLevel(param2.levels,_loc7_);
         return {
            "curr":_loc7_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc501(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc11_:int = 0;
         var _loc4_:String = null;
         var _loc9_:Object = null;
         var _loc10_:FormationFlagVo = null;
         var _loc8_:int = 0;
         var _loc7_:FormationVo = Unify.vo(param3.targetId,"Formation");
         var _loc12_:Object = FormationsManager.getIns().getDataById(_loc7_.id);
         _loc11_ = 0;
         while(_loc11_ < _loc7_.pos.length)
         {
            _loc4_ = _loc7_.pos[_loc11_];
            if(_loc12_ && _loc12_.hasOwnProperty(_loc4_))
            {
               _loc9_ = _loc12_[_loc4_];
               _loc10_ = Unify.vo(_loc9_.id,"FormationFlag");
               _loc8_ += _loc10_.quality * param2.score;
            }
            _loc11_++;
         }
         var _loc6_:Object = getLevel(param2.levels,_loc8_);
         return {
            "curr":_loc8_,
            "total":_loc6_.vs[1],
            "i":_loc6_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc601(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc4_:Boolean = Boolean(HaloManager.getIns().getActiveHalo(param3.targetId));
         var _loc7_:int = param2.score;
         var _loc6_:int = _loc4_ ? _loc7_ : 0;
         return {
            "curr":_loc6_,
            "total":_loc7_,
            "i":1,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc602(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc7_:int = 0;
         var _loc6_:Object = HaloManager.getIns().getActiveHalo(param3.targetId);
         if(_loc6_ && _loc6_.train)
         {
            for(var _loc8_:String in _loc6_.train)
            {
               _loc7_ += param2.score;
            }
         }
         var _loc5_:Object = getLevel(param2.levels,_loc7_);
         return {
            "curr":_loc7_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc603(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc4_:Boolean = false;
         var _loc9_:HaloFacadeVo = Unify.vo(param3.targetId,"HaloFacade");
         var _loc8_:Object = HaloManager.getIns().getActiveHalo(_loc9_.haloId);
         if(_loc8_ && _loc8_.facades)
         {
            _loc4_ = Boolean(_loc8_.facades[param3.targetId]);
         }
         var _loc7_:int = param2.score;
         var _loc6_:int = _loc4_ ? _loc7_ : 0;
         return {
            "curr":_loc6_,
            "total":_loc7_,
            "i":1,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc701(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         HeartMedicalManager.getIns().setType(ClickRoleHead.index,1);
         var _loc7_:Object = HeartMedicalManager.getIns().data;
         var _loc6_:int = 0;
         for(var _loc8_:String in _loc7_)
         {
            _loc6_ += Number(_loc7_[_loc8_]) * param2.score;
         }
         var _loc5_:Object = getLevel(param2.levels,_loc6_);
         return {
            "curr":_loc6_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc702(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc9_:Number = NaN;
         var _loc12_:MedicalVo = null;
         var _loc11_:Number = NaN;
         var _loc13_:PropVo = null;
         HeartMedicalManager.getIns().setType(ClickRoleHead.index,2);
         var _loc6_:Object = HeartMedicalManager.getIns().data;
         var _loc10_:MedicalVo = Unify.vo(param1.id,"Medical");
         var _loc7_:int = 0;
         for(var _loc8_:String in _loc6_)
         {
            _loc9_ = Number(_loc8_);
            _loc12_ = Unify.vo(_loc9_,"Medical");
            if(_loc10_.heartId == _loc12_.heartId)
            {
               _loc11_ = Number(_loc6_[_loc8_]);
               _loc13_ = Unify.vo(_loc9_,"Prop");
               _loc7_ += _loc11_ * _loc13_.quality * param2.score;
            }
         }
         var _loc5_:Object = getLevel(param2.levels,_loc7_);
         return {
            "curr":_loc7_,
            "total":_loc5_.vs[1],
            "i":_loc5_.i,
            "scoreMax":param2.scoreMax
         };
      }
      
      private function calc801(param1:ItemVo, param2:StrongerScoreVo, param3:StrongerShowVo) : Object
      {
         var _loc8_:FashionGradeVo = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:Object = {
            "curr":0,
            "total":1,
            "i":1,
            "scoreMax":0
         };
         if(param1.id > 0)
         {
            _loc8_ = ItemVoManager.getIns().getConfigVoById(param1.level,"FashionGrade") as FashionGradeVo;
            _loc6_ = int(_loc8_.describe.split("+")[1]);
            _loc7_ = (param1.quality * 6 + _loc6_ + 1) * param2.score;
            _loc5_ = getLevel(param2.levels,_loc7_);
            _loc4_ = {
               "curr":_loc7_,
               "total":_loc5_.vs[1],
               "i":_loc5_.i,
               "scoreMax":param2.scoreMax
            };
         }
         return _loc4_;
      }
   }
}

