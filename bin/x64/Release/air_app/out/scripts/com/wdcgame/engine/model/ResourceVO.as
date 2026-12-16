package com.wdcgame.engine.model
{
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.VoBasic;
   
   public class ResourceVO extends VoBasic
   {
      
      private var _resourcesId:int;
      
      public var id:int;
      
      public var resourceType:int;
      
      public var battle:String;
      
      public var battle12:Array;
      
      public var battle2:Array;
      
      public var normal:String;
      
      public var sound:String;
      
      public var frame:int;
      
      public var icon1:String;
      
      public var icon2:String;
      
      public var icon3:String;
      
      public var icon4:String;
      
      public var scale:Number;
      
      public var otherRes:Array;
      
      public function ResourceVO()
      {
         super();
      }
      
      public function get resourcesId() : int
      {
         return id;
      }
      
      public function getManNormalURL() : String
      {
         return AssetsURL.getAssetsUrl("man/" + normal);
      }
      
      public function getManBattleURL() : String
      {
         return AssetsURL.getAssetsUrl("man/" + battle);
      }
      
      public function getManBattle2URLs() : Array
      {
         var _loc1_:Array = [];
         for each(var _loc2_:String in battle2)
         {
            _loc1_.push(AssetsURL.getAssetsUrl("man/" + _loc2_));
         }
         return _loc1_;
      }
      
      public function getManBattle12URLs() : Array
      {
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc1_:Array = [];
         for each(var _loc2_:String in battle12)
         {
            _loc5_ = _loc2_.split("|");
            _loc4_ = 0;
            while(_loc4_ < _loc5_.length)
            {
               _loc3_ = _loc5_[_loc4_];
               _loc1_.push(AssetsURL.getAssetsUrl("man/" + _loc3_));
               _loc4_++;
            }
         }
         return _loc1_;
      }
      
      public function getItemURL() : String
      {
         return AssetsURL.getAssetsUrl("item/" + normal);
      }
      
      public function getBuffBattleUrl() : String
      {
         return AssetsURL.getAssetsUrl("buff/" + battle);
      }
      
      public function getBuffIcon1Url() : String
      {
         return AssetsURL.getAssetsUrl("icon/" + icon1);
      }
      
      public function getBuffIcon2Url() : String
      {
         return AssetsURL.getAssetsUrl("icon/" + icon2);
      }
      
      public function getBuffIcon3Url() : String
      {
         return AssetsURL.getAssetsUrl("icon/" + icon3);
      }
      
      public function getEquipURL() : String
      {
         return AssetsURL.getPropUrl(this.normal);
      }
      
      public function getEquipDropURL() : String
      {
         return AssetsURL.getPropUrl(this.battle);
      }
      
      public function getSoundUrl() : String
      {
         return AssetsURL.getAssetsUrl("music/" + sound + "");
      }
      
      public function getIcon1Url() : String
      {
         return AssetsURL.getAssetsUrl("icon/" + icon1 + "");
      }
      
      public function getIcon2Url() : String
      {
         return AssetsURL.getAssetsUrl("icon/" + icon2 + "");
      }
      
      public function getIcon3Url() : String
      {
         return AssetsURL.getAssetsUrl("icon/" + icon3 + "");
      }
      
      public function clone() : ResourceVO
      {
         var _loc1_:ResourceVO = new ResourceVO();
         var _loc2_:Object = this.cloneToObject();
         _loc1_.buildFromObject(_loc2_);
         return _loc1_;
      }
      
      public function getItemBattleURL() : String
      {
         return AssetsURL.getAssetsUrl("item/" + battle);
      }
   }
}

