package modules.newPlayerTask.model
{
   import com.ywxgame.models.manager.FunctionOpenManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.manager.UnionManager;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.GrowthNewPlayerTaskVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import models.vo.module.NewPlayerTaskVo;
   import modules.growthChallenge.model.GrowthChallengeProxy;
   import modules.task.model.TaskProxy;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class NewPlayerTaskProxy extends TaskProxy
   {
      
      public static const NAME:String = "NewPlayerTaskProxy";
      
      public static var dataType:Object;
      
      public static var datas:Object = {};
      
      public function NewPlayerTaskProxy(param1:String = null, param2:Object = null)
      {
         super("NewPlayerTaskProxy",param2);
         dataType = param2;
         this.initData();
      }
      
      public static function get totalDay() : Number
      {
         return CommonConfig.newPlayerTask + CommonConfig.newPlayerTaskAdd + 1;
      }
      
      public static function getOverMinScoend() : Number
      {
         var _loc2_:Number = DateModelManager.getIns().oneDayMillisecond;
         var _loc4_:Number = GameData.serverTime;
         var _loc3_:int = TaskManager.getIns().getNewPlayerCurrDay();
         return _loc4_ + (totalDay - _loc3_) * _loc2_;
      }
      
      public static function getOverTime() : String
      {
         var _loc2_:Number = getOverMinScoend();
         var _loc4_:String = DateModelManager.getIns().getFullDatetimeOther(_loc2_);
         var _loc3_:Object = ItemVoManager.getIns().getConfigVoById(173,"Activity");
         var _loc1_:String = _loc3_.showUnderTime;
         var _loc5_:Date = new Date(_loc1_);
         if(_loc5_.getTime() > _loc2_)
         {
            _loc4_ = _loc1_;
         }
         return DateModelManager.getIns().getDateFormat(_loc4_,0,2);
      }
      
      private function initData() : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:NewPlayerTaskVo = null;
         var _loc2_:GrowthNewPlayerTaskVo = null;
         datas = {};
         var _loc7_:Array = ItemVoManager.getIns().getConfigVosByKey("NewPlayerTask");
         var _loc1_:int = CommonConfig.newPlayerTask;
         var _loc3_:int = int(_loc7_.length);
         _loc6_ = 1;
         while(_loc6_ <= _loc1_)
         {
            datas[_loc6_] = [];
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc5_ = _loc7_[_loc4_];
               if(_loc5_.belongDay == _loc6_)
               {
                  datas[_loc6_].push(_loc5_);
               }
               _loc4_++;
            }
            _loc6_++;
         }
         if(dataType)
         {
            _loc7_ = Unify.vos("GrowthNewPlayerTask");
            _loc1_ = GrowthChallengeProxy.helpVo.growthNewPlayerTask;
            _loc3_ = int(_loc7_.length);
            _loc6_ = 1;
            while(_loc6_ <= _loc1_)
            {
               datas[_loc6_] = [];
               _loc4_ = 0;
               while(_loc4_ < _loc3_)
               {
                  _loc2_ = _loc7_[_loc4_];
                  if(_loc2_.belongDay == _loc6_)
                  {
                     datas[_loc6_].push(_loc2_);
                  }
                  _loc4_++;
               }
               _loc6_++;
            }
         }
      }
      
      public function getDataByDay(param1:int) : Object
      {
         var _loc5_:int = 0;
         var _loc6_:NewPlayerTaskVo = null;
         var _loc3_:Object = {
            "vos":[],
            "reward":null,
            "day":param1
         };
         var _loc2_:int = UserModelManager.getIns().playerUserVo1.level;
         var _loc7_:Array = datas[param1];
         var _loc4_:int = int(_loc7_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc7_[_loc5_];
            if(_loc6_.shopId == -1)
            {
               if(_loc2_ >= _loc6_.level)
               {
                  _loc3_.vos.push(_loc6_);
               }
            }
            else
            {
               _loc3_.reward = _loc6_;
            }
            _loc5_++;
         }
         Unify.arraySortByParam(_loc3_.vos,"order");
         return _loc3_;
      }
      
      public function buy(param1:Object) : void
      {
         var tip:String;
         var unit:String;
         var data:Object = param1;
         var needNum:int = 0;
         var ownNum:Number = 0;
         var vo:MallVo = data.vo;
         var count:int = int(data.count);
         var shopId:int = vo.id;
         if(vo.consume_subType == "ticket")
         {
            needNum = int(vo.consume_count) * count;
            ownNum = Unify.ticket;
            tip = "点券不足";
            unit = "点券";
         }
         else if(vo.consume_subType == "spirit")
         {
            needNum = int(vo.consume_count) * count;
            ownNum = Unify.spirit;
            tip = "灵魂不足";
            unit = "灵魂";
         }
         else if(vo.consume_subType == "yuanbao")
         {
            needNum = int(vo.consume_count) * count;
            ownNum = Unify.yuanbao;
            tip = "元宝不足";
            unit = "元宝";
         }
         if(ownNum >= needNum)
         {
            tip = TipsManager.buy(needNum,unit,count,vo.name);
            againSure(0,tip,true).backFunction = (function():*
            {
               var callFun:Function;
               return callFun = function():void
               {
                  buyShop({
                     "shopId":shopId,
                     "count":count
                  });
               };
            })();
         }
         else
         {
            alert(0,tip);
         }
      }
      
      override public function openModule(param1:String, param2:Object = null, param3:Boolean = false) : void
      {
         var _loc5_:Boolean = true;
         var _loc4_:int = 0;
         switch(param1)
         {
            case "createTeam":
               _loc5_ = FunctionOpenManager.getIns().isOpenByName(param1);
               _loc4_ = 431;
               break;
            case "arena":
               _loc5_ = FunctionOpenManager.getIns().isOpenByName(param1);
               _loc4_ = 432;
               break;
            case "arenaPet":
               _loc5_ = FunctionOpenManager.getIns().isOpenByName(param1);
               _loc4_ = 433;
               break;
            case "union":
               _loc5_ = UnionManager.getIns().hasUnion;
               _loc4_ = 536;
         }
         if(_loc5_ == false)
         {
            alert(_loc4_);
         }
         else
         {
            super.openModule(param1,param2,param3);
         }
      }
   }
}

