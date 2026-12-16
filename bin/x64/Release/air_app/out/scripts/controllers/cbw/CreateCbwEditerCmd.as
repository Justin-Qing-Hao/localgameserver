package controllers.cbw
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.net.vo.AssetVO;
   import com.wdcgame.utils.SimpleTextLog;
   import controllers.ModuleCommand;
   import flash.display.Sprite;
   import models.configs.LandformConfigVo;
   import models.proxys.LandFormProxy;
   import modules.cbw.CbwEditerViewer;
   import modules.cbw.CbwEditerViewerMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateCbwEditerCmd extends ModuleCommand
   {
      
      public function CreateCbwEditerCmd()
      {
         super();
         "CMD_CreateCbwEditer";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:Vector.<AssetVO> = undefined;
         var _loc9_:int = 0;
         var _loc2_:Array = null;
         var _loc7_:int = 0;
         var _loc3_:AssetVO = null;
         SimpleTextLog.getIns().log("CMD_CreateCbwEditer");
         _loc6_ = new <AssetVO>[ResourceManager.getIns().getAssetVO("cbw")];
         var _loc4_:Object = {
            "boothId":param1.getBody().boothId,
            "landformId":param1.getBody().landformId,
            "layout":{
               "waveLayout":[[1,1,1,3,3,1,1,1],[1,1,1,3,3,1,1,1],[1,1,1,3,3,1,1,1],[1,1,1,3,3,1,1,1],[1,1,1,3,3,1,1,1]],
               "left":{
                  "sx":250,
                  "sy":102,
                  "hgap":70,
                  "vgap":78,
                  "count":4
               },
               "right":{
                  "sx":604,
                  "sy":102,
                  "hgap":70,
                  "vgap":78,
                  "count":4
               }
            },
            "userLayout":[]
         };
         if(param1.getBody().userdata)
         {
            _loc4_.userdata = param1.getBody().userdata;
         }
         var _loc8_:LandformConfigVo = LandFormProxy.getConfigById(_loc4_.landformId);
         _loc4_.name = "我的关卡";
         if(param1.getBody().userdata && param1.getBody().userdata.ul)
         {
            _loc4_.name = param1.getBody().userdata.name;
            _loc9_ = 0;
            while(_loc9_ < param1.getBody().userdata.ul.length)
            {
               _loc2_ = param1.getBody().userdata.ul[_loc9_];
               _loc7_ = 0;
               while(_loc7_ < _loc2_.length)
               {
                  _loc4_.userLayout.push({
                     "id":_loc2_[_loc7_][0],
                     "card":_loc2_[_loc7_][1],
                     "entityId":_loc2_[_loc7_][2]
                  });
                  _loc7_++;
               }
               _loc9_++;
            }
         }
         var _loc5_:String = AssetsURL.getMapURL(LevelModelManager.getIns().getLevelByID(_loc8_.dungeon).mapURL + ".swf");
         _loc3_ = new AssetVO(_loc5_,"swf");
         _loc6_.push(_loc3_);
         facade.registerMediator(new CbwEditerViewerMediator(new CbwEditerViewer(_loc6_,getUILayer() as Sprite,0,0,_loc4_)));
      }
   }
}

