package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.MovieClipAni;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import viewers.container.layers.BattleTopLayer;
   import viewers.container.layers.BattleTopLayerMediator;
   import viewers.entitys.enemys.E500204;
   
   public class DropLuItemEntity extends ComponentBase
   {
      
      public var DropData:Object;
      
      public function DropLuItemEntity()
      {
         super();
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         var _loc12_:Number = NaN;
         var _loc11_:Point = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:BattleTopLayerMediator = null;
         var _loc2_:BattleTopLayer = null;
         var _loc5_:String = null;
         var _loc9_:AssetItem = null;
         var _loc4_:Class = null;
         var _loc10_:MovieClipAni = null;
         var _loc3_:E500204 = null;
         super.OnCollisionEnter(param1);
         if(param1.otherGameObject.tags.indexOf("player") > -1)
         {
            _loc12_ = 1;
            _loc12_ = _loc12_ + BattleModelManager.getIns().levelInfo.getScoreAdd();
            _loc11_ = this.gameObject.localToGlobal(new Point());
            this.gameObject.Destroy();
            _loc6_ = int(this.DropData.score);
            _loc8_ = _loc6_ * _loc12_;
            BattleModelManager.getIns().levelInfo.addScore(_loc6_ * _loc12_);
            _loc7_ = ApplicationFacade.getInstance().retrieveMediator("UIBattleTopLayer") as BattleTopLayerMediator;
            _loc2_ = _loc7_.getViewComponent() as BattleTopLayer;
            _loc5_ = GameFrame.battleModelManager.levelInfo.Config.mapURL;
            _loc5_ = AssetsURL.getMapURL(_loc5_) + ".swf";
            _loc9_ = AssetManager.getIns().getAsset(_loc5_);
            try
            {
               if(_loc8_ > 0)
               {
                  _loc4_ = _loc9_.getClass("mc_score") as Class;
                  if(_loc4_)
                  {
                     _loc10_ = new MovieClipAni(_loc4_,false);
                     _loc10_.display.mc_num.gotoAndStop(_loc8_);
                     _loc10_.display.x = _loc11_.x;
                     _loc10_.display.y = _loc11_.y;
                     _loc2_.addChild(_loc10_.display);
                  }
               }
            }
            catch(error:Error)
            {
            }
         }
         else if(param1.otherGameObject.tags.indexOf("monster") > -1)
         {
            _loc3_ = param1.otherGameObject.getComponent(E500204) as E500204;
            _loc3_.AddDrop(this.DropData);
            this.gameObject.Destroy();
         }
      }
   }
}

