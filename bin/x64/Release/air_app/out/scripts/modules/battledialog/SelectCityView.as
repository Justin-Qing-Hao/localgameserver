package modules.battledialog
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.SceneConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.vo.AssetVO;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import modules.ModulesBase;
   import org.moon.TextManager;
   
   public class SelectCityView extends ModulesBase
   {
      
      private var _mc:MovieClip;
      
      private var _datas:Vector.<SceneConfigVO>;
      
      private var _serverStatus:Object;
      
      private var _items:Array = [];
      
      private var enterType:String;
      
      private var objectVo:ObjectVO;
      
      public function SelectCityView(param1:Vector.<AssetVO>, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0, param5:String = null, param6:Object = null)
      {
         this.enterType = param5;
         this.objectVo = param6 as ObjectVO;
         super(param1,param2,param3,param4);
         if(param2)
         {
            param2.addChildAt(this,0);
         }
      }
      
      override protected function loadAsset(param1:Vector.<AssetVO>) : void
      {
         this.addLoadingBar();
         super.loadAsset(param1);
      }
      
      override protected function drawUI() : void
      {
         super.drawUI();
         this._datas = new Vector.<SceneConfigVO>();
         var _loc1_:Dictionary = LevelModelManager.getIns().getAllSecenConfig();
         var _loc3_:int = int(this.objectVo.properties.group);
         this.objectVo;
         SimpleTextLog.getIns().log2("group",_loc3_);
         for each(var _loc2_:SceneConfigVO in _loc1_)
         {
            if(_loc2_.group == _loc3_)
            {
               _datas.push(_loc2_);
            }
         }
         addLoadingBar();
         ModelManager.getIns().getMapStatus(onGetMapStatus);
      }
      
      private function draw() : void
      {
         var _loc10_:SceneConfigVO = null;
         var _loc8_:MovieClip = null;
         var _loc11_:MovieClip = null;
         var _loc9_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:String = "main";
         var _loc3_:Class = _ass.getClass(_loc6_) as Class;
         _mc = new _loc3_();
         addChild(_mc);
         var _loc14_:int = 147;
         var _loc13_:int = 284;
         var _loc1_:int = 218;
         var _loc7_:int = 56;
         var _loc2_:int = 2;
         var _loc4_:int = 0;
         var _loc15_:int = 0;
         var _loc12_:Class = _ass.getClass("mc_item") as Class;
         _loc9_ = 0;
         while(_loc9_ < this._datas.length)
         {
            _loc10_ = this._datas[_loc9_];
            _loc11_ = new _loc12_();
            _loc11_.mc_stats.mouseEnabled = _loc11_.mc_stats.mouseChildren = false;
            _loc11_.x = _loc14_ + _loc4_ * _loc1_;
            _loc11_.y = _loc13_ + _loc15_ * _loc7_;
            _loc11_["data"] = _loc10_;
            _loc11_.addChild(createTextField(42,7,200,"left",20,6233605,6,_loc10_.name));
            addChild(_loc11_);
            _loc11_.mc_stats.gotoAndStop(0);
            _items.push(_loc11_);
            if(_serverStatus.hasOwnProperty(_loc10_.dungeonId))
            {
               _loc5_ = _serverStatus[_loc10_.dungeonId];
               _loc11_.mc_stats.gotoAndStop(_loc5_ + 1);
            }
            if(_loc11_.mc_stats.currentFrame < 3)
            {
               _loc11_.btn.addEventListener("click",on3);
            }
            if(!_loc8_)
            {
               _loc8_ = _loc11_;
            }
            else if(_loc11_.mc_stats.currentFrame < _loc8_.mc_stats.currentFrame)
            {
               _loc8_ = _loc11_;
            }
            if(++_loc4_ > _loc2_)
            {
               _loc4_ = 0;
               _loc15_++;
            }
            _loc9_++;
         }
         if(_loc8_)
         {
            _loc10_ = _loc8_["data"];
            _loc11_ = new _loc12_();
            _loc11_.mc_stats.mouseEnabled = _loc11_.mc_stats.mouseChildren = false;
            _loc11_.x = _loc14_;
            _loc11_.y = 178;
            _loc11_["data"] = _loc10_;
            _loc11_.addChild(createTextField(42,7,200,"left",20,6233605,6,_loc10_.name));
            addChild(_loc11_);
            _loc11_.mc_stats.gotoAndStop(_loc8_.mc_stats.currentFrame);
            if(_loc11_.mc_stats.currentFrame < 3)
            {
               _loc11_.btn.addEventListener("click",on3);
            }
            _items.push(_loc11_);
            if(enterType == "randomEnter")
            {
               enter(_loc11_);
            }
         }
         if(_mc.btn_close)
         {
            _mc.btn_close.addEventListener("click",onCloseClick);
         }
      }
      
      protected function onCloseClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().removeMediator("SelectCityViewMediator");
      }
      
      private function onGetMapStatus(param1:Object) : void
      {
         if(Deleted)
         {
            return;
         }
         if(param1.code == 200)
         {
            _serverStatus = param1.status;
         }
         removeLoadingBar();
         if(Deleted)
         {
            return;
         }
         draw();
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6, param8:String = "") : TextField
      {
         var _loc9_:TextField = new TextField();
         _loc9_.selectable = false;
         _loc9_.mouseEnabled = false;
         _loc9_.autoSize = "left";
         _loc9_.x = param1;
         _loc9_.y = param2;
         _loc9_.width = param3;
         var _loc10_:TextFormat = new TextFormat();
         _loc9_.embedFonts = true;
         _loc10_.leading = param7;
         _loc10_.font = TextManager.fonts[TextManager.fontName];
         _loc10_.size = param5;
         _loc10_.align = param4;
         _loc10_.color = param6;
         _loc9_.defaultTextFormat = _loc10_;
         _loc9_.text = param8;
         return _loc9_;
      }
      
      protected function on3(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.target.parent;
         enter(_loc2_);
      }
      
      private function enter(param1:MovieClip) : void
      {
         var _loc2_:SceneConfigVO = param1["data"];
         CommandModelManager.exitBattle();
         CommandModelManager.goToTown(_loc2_.id,100);
         ApplicationFacade.getInstance().removeMediator("SelectCityViewMediator");
      }
      
      override public function Destroy() : void
      {
         var _loc1_:int = 0;
         if(_items)
         {
            _loc1_ = 0;
            while(_loc1_ < _items.length)
            {
               _items[_loc1_].btn.removeEventListener("click",on3);
               _loc1_++;
            }
            _items.length = 0;
            _items = null;
         }
         if(_mc.btn_close)
         {
            _mc.btn_close.removeEventListener("click",onCloseClick);
         }
         ApplicationFacade.getInstance().removeMediator("SelectCityViewMediator");
         super.Destroy();
      }
   }
}

