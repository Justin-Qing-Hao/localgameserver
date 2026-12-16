package modules.game45.view
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Linear;
   import com.ywxgame.models.manager.Game45Manager;
   import flash.display.MovieClip;
   import models.vo.module.DragonTreasureMap_1Vo;
   import modules.basic.BasicView;
   import modules.utils.ModuleRole;
   import modules.utils.Unify;
   
   public class GameCreateMapView extends BasicView
   {
      
      private var vos:Array;
      
      private var endIndex:int = 0;
      
      private var currIndex:int = 0;
      
      private var items:Array = [];
      
      private var roleDisplay:ModuleRole;
      
      private var roleScale:Number = 0.7;
      
      private var layerMap:MovieClip = new MovieClip();
      
      private var layerIcon:MovieClip = new MovieClip();
      
      private var layerRole:MovieClip = new MovieClip();
      
      public function GameCreateMapView(param1:String)
      {
         this.moduleName = param1;
         super();
         this.addChild(layerMap);
         this.addChild(layerIcon);
         this.addChild(layerRole);
         this.setData(Unify.vos(Game45Manager.getIns().currMapName));
      }
      
      public function setData(param1:Array) : void
      {
         this.vos = param1;
         this.createMap();
      }
      
      protected function createMap() : void
      {
         var _loc6_:int = 0;
         var _loc5_:DragonTreasureMap_1Vo = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         layerMap.removeChildren();
         layerIcon.removeChildren();
         items.length = 0;
         Unify.arraySortByParam(vos,"id");
         var _loc2_:int = int(vos.length);
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc5_ = vos[_loc6_];
            _loc4_ = int(_loc5_.pos.split("-")[1]);
            _loc3_ = int(_loc5_.pos.split("-")[0]);
            _loc1_ = new Item(this.moduleName);
            _loc1_.vo = _loc5_;
            layerMap.addChild(_loc1_);
            items.push(_loc1_);
            _loc1_.x += _loc1_.width / 2 * _loc4_ + _loc1_.width / 2 * _loc3_;
            _loc1_.y += _loc1_.height / 2 * _loc4_ - _loc1_.height / 2 * _loc3_;
            _loc6_++;
         }
         this.initIndex();
         if(roleDisplay == null)
         {
            roleDisplay = new ModuleRole();
            roleDisplay.scale = roleScale;
         }
         layerRole.addChild(roleDisplay);
         roleDisplay.position = currMap;
         this.updateRoleScaleX();
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc1_ = items[_loc6_];
            _loc1_.update(layerIcon);
            _loc6_++;
         }
      }
      
      public function initRole() : void
      {
         this.endIndex = 0;
         this.currIndex = 0;
         roleDisplay.position = currMap;
         this.updateRoleScaleX();
      }
      
      private function initIndex() : void
      {
         this.endIndex = Game45Manager.getIns().currPos;
         this.currIndex = Game45Manager.getIns().currPos;
      }
      
      private function updateRoleScaleX() : void
      {
         var _loc2_:Item = null;
         var _loc1_:int = 0;
         if(currIndex > 0)
         {
            _loc2_ = items[currIndex - 1];
            _loc1_ = _loc2_.x < currMap.x ? 1 : -1;
            roleDisplay.scaleX = roleScale * _loc1_;
         }
      }
      
      public function setIndex(param1:int) : void
      {
         this.endIndex += param1;
         this.endIndex = this.endIndex >= vos.length ? vos.length - 1 : this.endIndex;
         this.gotoNext();
      }
      
      public function getIndex() : int
      {
         return currIndex;
      }
      
      public function get currMap() : Item
      {
         return items[currIndex];
      }
      
      private function gotoNext() : void
      {
         var _loc1_:Number = NaN;
         if(this.currIndex < this.endIndex)
         {
            this.currIndex++;
            if(currIndex + 1 < vos.length)
            {
               this.updateRoleScaleX();
            }
            roleDisplay.walk();
            TweenMax.killAll();
            _loc1_ = Game45Manager.getIns().helpVo.speed;
            TweenMax.to(roleDisplay,_loc1_,{
               "x":currMap.x,
               "y":currMap.y,
               "ease":Linear.easeOut,
               "onComplete":gotoNext
            });
         }
         else
         {
            roleDisplay.idle();
            this.newDispatchEvent("complete",this.currMap.vo);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(this.roleDisplay)
         {
            this.roleDisplay.dispose();
            this.roleDisplay = null;
         }
      }
   }
}

import com.wdcgame.net.AssetItem;
import com.wdcgame.net.AssetManager;
import com.wdcgame.net.AssetsURL;
import flash.display.MovieClip;
import flash.display.Sprite;
import models.vo.module.DragonTreasureMap_1Vo;
import models.vo.module.RewardVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import modules.utils.prop.Prop;

class Item extends BasicView
{
   
   public var vo:DragonTreasureMap_1Vo;
   
   private var iconLoad:IconLoad;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = this.addMovieClip("mapItem");
      iconLoad = new IconLoad();
   }
   
   public function update(param1:Sprite) : void
   {
      var _loc2_:RewardVo = null;
      var _loc3_:Prop = null;
      var _loc4_:String = null;
      param1.addChild(iconLoad);
      iconLoad.x = this.x;
      iconLoad.y = this.y;
      if(vo.event == 0)
      {
         _loc2_ = Unify.vo(vo.param,"Reward");
         _loc3_ = new Prop(Number(_loc2_.itemIds[0]));
         iconLoad.addChild(_loc3_);
         iconLoad.x = this.x - 25;
         iconLoad.y = this.y - 50;
      }
      else if(vo.icon != "-1")
      {
         _loc4_ = AssetsURL.getIconUrl("dragonTreasure/" + vo.icon);
         AssetManager.getIns().loadAsset(_loc4_,"swf",onLoadComplete);
      }
   }
   
   private function onLoadComplete(... rest) : void
   {
      var _loc3_:AssetItem = rest[0];
      var _loc4_:Class = _loc3_.loaderInfo.applicationDomain.getDefinition("idel") as Class;
      var _loc2_:MovieClip = new _loc4_();
      iconLoad.addChild(_loc2_);
   }
}
