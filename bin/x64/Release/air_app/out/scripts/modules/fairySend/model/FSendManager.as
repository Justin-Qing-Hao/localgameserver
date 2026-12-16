package modules.fairySend.model
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.FairyManager;
   import models.vo.module.FairySendHelpVo;
   import models.vo.module.FairySendVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class FSendManager extends Singleton
   {
      
      public var helpVo:FairySendHelpVo;
      
      public var data:Object;
      
      public var _index:int = 0;
      
      public function FSendManager()
      {
         super();
      }
      
      public static function getIns() : FSendManager
      {
         return Singleton.getIns(FSendManager);
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function set index(param1:int) : void
      {
         _index = param1;
      }
      
      public function initData(param1:Object) : void
      {
         this.data = param1.fairyCollectData || {};
         if(!helpVo)
         {
            helpVo = Unify.vo(1,"FairySendHelp");
         }
      }
      
      public function getSData(param1:int) : Object
      {
         return this.data[param1];
      }
      
      public function select1(param1:FairySendVo) : ItemVo
      {
         var _loc7_:int = 0;
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:Array = param1.condition_1;
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc6_ = String(_loc2_[_loc7_]).split("_");
            _loc5_ = int(_loc6_[0]);
            _loc4_ = int(_loc6_[1] || 1);
            _loc3_ = FairyManager.getIns().getItemVo(_loc5_,index);
            if(_loc3_)
            {
               if(_loc3_.step >= _loc4_)
               {
                  return _loc3_;
               }
            }
            _loc7_++;
         }
         return null;
      }
      
      public function getNoFairy(param1:FairySendVo) : ItemVo
      {
         var _loc7_:int = 0;
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:* = null;
         var _loc2_:Array = param1.condition_1;
         _loc7_ = 0;
         if(_loc7_ >= _loc2_.length)
         {
            return null;
         }
         _loc6_ = String(_loc2_[_loc7_]).split("_");
         _loc5_ = int(_loc6_[0]);
         _loc4_ = int(_loc6_[1] || 1);
         return new ItemVo(_loc5_,0);
      }
      
      public function select2(param1:FairySendVo) : Array
      {
         var _loc5_:ItemVo = select1(param1);
         var _loc2_:Array = FairyManager.getIns().getAllActiveFairy();
         var _loc6_:Array = [];
         loop0:
         for each(var _loc4_:Object in _loc2_)
         {
            if(_loc4_.id != _loc5_.id)
            {
               for each(var _loc3_:Object in data)
               {
                  if(_loc3_.fairy.indexOf(_loc4_.entityId) < 0)
                  {
                     continue;
                  }
                  continue loop0;
               }
               _loc6_.push(_loc4_);
            }
         }
         return _loc6_;
      }
      
      public function get refreshDayNum() : int
      {
         return helpVo.refreshDayNum - EveryDaySetting.getIns().fairyRefreshDayNum;
      }
      
      public function get refreshTicketDayNum() : int
      {
         return helpVo.refreshTicketMaxNum - EveryDaySetting.getIns().fairyRefreshTicketDayNum;
      }
      
      public function get sendDayNum() : int
      {
         return helpVo.sendDayNum - EveryDaySetting.getIns().fairySendDayNum;
      }
   }
}

