package viewers.container
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.vo.AssetVO;
   import flash.display.MovieClip;
   import models.vo.TownParam;
   
   public class TownViewer extends ComponentBase
   {
      
      private var _ass:AssetManager;
      
      private var _mc:MovieClip;
      
      private var _map:TownMap;
      
      private var _lastTown:TownParam;
      
      private var _maps:Object;
      
      public function TownViewer()
      {
         super();
         _maps = {};
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _ass = AssetManager.getIns();
      }
      
      public function changeTownMap(param1:TownParam) : void
      {
         var _loc3_:Vector.<AssetVO> = undefined;
         var _loc5_:String = null;
         var _loc4_:TownMap = null;
         var _loc2_:AssetVO = null;
         ApplicationFacade.getInstance().removeMediator("TownMapMediator");
         if(param1.IsScene())
         {
            _loc3_ = new Vector.<AssetVO>();
            _loc5_ = ResourceManager.getIns().getAssetURLByName(param1.sceneConfig.assetName);
            if(!_loc5_)
            {
               return;
            }
            _loc4_ = null;
            _map = _loc4_ = this._maps[param1.Id];
            if(_map)
            {
               _map.visible = true;
            }
            if(!_loc4_)
            {
               _loc2_ = new AssetVO(_loc5_,"swf");
               _loc3_.push(_loc2_);
               _map = new TownMap(param1,_loc3_,Display,0,0);
               Display.addChild(_map);
               this._maps[param1.Id] = _map;
            }
            ApplicationFacade.getInstance().registerMediator(new TownMapMediator(_map));
            _map.SetLasTown(this._lastTown);
            _lastTown = param1;
         }
         else if(param1.IsTownCity())
         {
         }
      }
   }
}

