package modules.stove.model
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.StoveManager;
   import models.configs.CommonConfig;
   import models.proxys.RequestProxy;
   import models.vo.module.ComposeVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class StoveProxy extends RequestProxy
   {
      
      public static const NAME:String = "StoveProxy";
      
      private static var index:int;
      
      private static var itemUse:Array = [];
      
      private static var itemcommon:Array = [];
      
      private static var itemDan:Array = [];
      
      private static var gemStone:Array = [];
      private static var souls:Array = [];
      
      private static var _current:Array = [];
      
      public var isBatch:Boolean;
      
      public function StoveProxy(param1:String = null, param2:Object = null)
      {
         super("StoveProxy",param2);
         initData();
      }
      
      public static function getLabels() : Array
      {
         var _loc4_:int = 0;
         var _loc3_:ComposeVo = null;
         var _loc2_:Array = ItemVoManager.getIns().getConfigVosByKey("Compose");
         var _loc1_:Array = [];
         Unify.arraySortByParam(_loc2_,"tabOrder");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc1_.indexOf(_loc3_.labelType) == -1)
            {
               _loc1_.push(_loc3_.labelType);
            }
            _loc4_++;
         }
         return _loc1_;
      }
      
      public static function set type(param1:int) : void
      {
         index = param1 + 1;
         switch(index - 1)
         {
            case 0:
               _current = itemUse;
               break;
            case 1:
               _current = itemcommon;
               break;
            case 2:
               _current = itemDan;
               break;
            case 3:
               _current = gemStone;
               break;
            case 4:
               _current = souls;
         }
      }
      
      public static function xmlData() : XML
      {
         var _loc12_:ComposeVo = null;
         var _loc11_:int = 0;
         var _loc10_:String = null;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:String = null;
         var _loc1_:Boolean = false;
         var _loc8_:XML = <node label="Root Node">
								<node label="Work Documents" id="1">
									<node label="Project.doc" id="11"/>
								</node>
								<node label="Personal Docs" id="2">
									<node label="Taxes for 2006.pdf" id="21"/>
								</node>
							</node>;
         var _loc2_:Object = {};
         var _loc7_:Array = [];
         Unify.arraySortByParams(current,["label","order"]);
         _loc11_ = 0;
         while(_loc11_ < current.length)
         {
            _loc12_ = current[_loc11_];
            if(checkOpen(_loc12_) && _loc2_[index + "" + (int(_loc11_ + 1))] == null)
            {
               _loc2_[index + "" + _loc11_] = true;
               if(_loc7_.indexOf(_loc12_.labelName) == -1)
               {
                  _loc7_.push(_loc12_.labelName);
               }
            }
            _loc11_++;
         }
         var _loc4_:int = 1;
         var _loc6_:String = "<node label=\"Root Node\">";
         _loc11_ = 0;
         while(_loc11_ < _loc7_.length)
         {
            _loc10_ = _loc7_[_loc11_];
            _loc5_ = _loc11_ + 1;
            _loc6_ += "<node label=\"" + _loc10_ + "\" id=\"" + _loc5_ + "\">";
            _loc9_ = 0;
            while(_loc9_ < current.length)
            {
               _loc12_ = current[_loc9_];
               if(checkOpen(_loc12_) && _loc12_.labelName == _loc10_)
               {
                  _loc3_ = _loc5_ + "" + _loc4_++;
                  _loc1_ = ConsumeManager.getIns().checkNodeEnough(_loc12_);
                  _loc6_ += "<node label=\"" + _loc12_.name + "\" id=\"" + _loc3_ + "\" itemId=\"" + _loc12_.id + "\" hasCan=\"" + _loc1_ + "\">";
                  _loc6_ = _loc6_ + "</node>";
               }
               _loc9_++;
            }
            _loc4_ = 1;
            _loc6_ += "</node>";
            _loc11_++;
         }
         _loc6_ += "</node>";
         return new XML(_loc6_);
      }
      
      private static function checkOpen(param1:ComposeVo) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc4_:Boolean = false;
         if(param1.dungeonId == -1)
         {
            _loc2_ = true;
         }
         else if(LevelModelManager.getIns().getRecordById(param1.dungeonId))
         {
            if(LevelModelManager.getIns().getRecordById(param1.dungeonId).passNum > 0)
            {
               _loc2_ = true;
            }
            else
            {
               _loc2_ = false;
            }
         }
         else
         {
            _loc2_ = false;
         }
         var _loc3_:Boolean = composeLevelIsEnough(param1);
         if(param1.mifangId == -1)
         {
            _loc4_ = true;
         }
         else
         {
            _loc4_ = false;
         }
         if(_loc2_ && _loc3_ && _loc4_)
         {
            return true;
         }
         return false;
      }
      
      public static function composeLevelIsEnough(param1:ComposeVo) : Boolean
      {
         return param1.composeLevel <= StoveManager.getIns().level;
      }
      
      public static function get current() : Array
      {
         return _current;
      }
      
      private function initData() : void
      {
         var _loc3_:int = 0;
         var _loc2_:ComposeVo = null;
         var _loc1_:Array = ItemVoManager.getIns().getConfigVosByKey("Compose");
         itemUse.length = itemcommon.length = itemDan.length = gemStone.length = souls.length = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            switch(_loc2_.labelType)
            {
               case 1:
                  itemUse.push(_loc2_);
                  break;
               case 2:
                  itemcommon.push(_loc2_);
                  break;
               case 3:
                  itemDan.push(_loc2_);
                  break;
               case 4:
                  gemStone.push(_loc2_);
                  break;
               case 5:
                  souls.push(_loc2_);
            }
            _loc3_++;
         }
      }
      
      public function make(param1:Object, param2:Boolean = false) : void
      {
         this.isBatch = param2;
         sendMessage("scene.itemHandler.compose",makeBack,param1);
      }
      
      private function makeBack(param1:Object) : void
      {
         trace(param1);
         StoveManager.getIns().initData(param1.compose);
         if(StoveManager.getIns().level > CommonConfig.composeLevelMax)
         {
            this.updateSaveData(param1);
            facade.sendNotification("CLOSE_MODULE");
            this.alert(668);
            return;
         }
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("REFRESH_BAG");
         facade.sendNotification("CLEAR_ITEM");
         if(this.isBatch == false)
         {
            facade.sendNotification("OPEN_SHOW_MEDIATOR",param1);
         }
      }
      
      public function addExp(param1:Object) : void
      {
         sendMessage("scene.itemHandler.updateComposeByTicket",addExpBack,param1);
      }
      
      private function addExpBack(param1:Object) : void
      {
         StoveManager.getIns().initData(param1.compose);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("STOVE_ADD_EXP");
      }
      
      override public function onRemove() : void
      {
         _current = [];
      }
   }
}

