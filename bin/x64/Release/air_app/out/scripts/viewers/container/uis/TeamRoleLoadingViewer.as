package viewers.container.uis
{
   import com.greensock.TweenMax;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.wui.components.Component;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class TeamRoleLoadingViewer extends Component
   {
      
      private var _mcHp:MovieClip;
      
      private var _mc:MovieClip;
      
      private var _type:String;
      
      private var _userVo:Object;
      
      private var showHead:Boolean;
      
      private var _headBitmap:Bitmap;
      
      public function TeamRoleLoadingViewer(param1:DisplayObject, param2:Number, param3:Number, param4:MovieClip, param5:Boolean)
      {
         this._mc = param4;
         this.showHead = param5;
         this.addChild(param4);
         super(param1,param2,param3);
      }
      
      public function get userVo() : Object
      {
         return _userVo;
      }
      
      public function get ps() : int
      {
         return _userVo.ps;
      }
      
      public function getBtnRevive() : DisplayObject
      {
         return _mc.btn_revive.btn_revive;
      }
      
      override protected function init() : void
      {
         change();
         super.init();
      }
      
      public function change() : void
      {
         _mcHp = _mc.mcHp;
         reMask(_mcHp);
      }
      
      private function reMask(param1:MovieClip) : void
      {
         param1.mcBar.mask = param1.mcMask;
      }
      
      public function update() : void
      {
         updatePer(_mcHp,userVo.percent / 100);
         _mc.txt_per.text = int(userVo.percent) + "%";
         if(userVo.isDie)
         {
            _mc.filters = [Filter.grayFilter];
         }
         else
         {
            _mc.filters = null;
         }
      }
      
      private function updatePer(param1:MovieClip, param2:Number) : void
      {
         if(param2 > 1)
         {
            param2 = 1;
         }
         param1.mcMask.scaleX = param2;
         if(param1.mcBar2)
         {
            TweenMax.to(param1.mcBar2,1,{"scaleX":param2});
         }
      }
      
      public function getHeadMcPoint() : Point
      {
         return _mc.head.localToGlobal(new Point());
      }
      
      public function addBuff(param1:Object) : void
      {
      }
      
      public function delBuff(param1:Object) : void
      {
      }
      
      public function SetUserVo(param1:Object) : void
      {
         this._userVo = param1;
         update();
         _mc.txt_lev.text = userVo.level + "";
         if(!this.showHead)
         {
            _mc.txt_lev.text = "?";
         }
         createHead();
         var _loc2_:TextField = createTextField(12,84,122,"center",16,6233605);
         _loc2_.text = Unify.getSimpleString(param1.name);
         if(!this.showHead)
         {
            _loc2_.text = "?";
         }
         _mc.addChild(_loc2_);
      }
      
      private function createHead() : void
      {
         var _loc1_:ManConfigVO = ManModelManager.getIns().getManById(this.userVo.charId);
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourceByID(_loc1_.resourceId);
         var _loc2_:String = _loc3_.getIcon1Url();
         if(!this.showHead)
         {
            _loc2_ = AssetsURL.getAssetsUrl("icon/head/wehao.png");
         }
         AssetManager.getIns().loadAsset(_loc2_,"pic",onHeadLoadc);
      }
      
      private function onHeadLoadc(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         _headBitmap = new Bitmap(_loc2_.bitmap.bitmapData.clone());
         _headBitmap.x = -_headBitmap.width / 2;
         _headBitmap.y = -_headBitmap.height / 2;
         _mc.head.addChild(_headBitmap);
      }
      
      override public function Destroy() : void
      {
         this._userVo = null;
         if(_headBitmap)
         {
            _headBitmap.bitmapData.dispose();
            _headBitmap = null;
         }
         super.Destroy();
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6) : TextField
      {
         var _loc8_:TextField = new TextField();
         _loc8_.selectable = false;
         _loc8_.mouseEnabled = false;
         _loc8_.autoSize = "none";
         _loc8_.x = param1;
         _loc8_.y = param2;
         _loc8_.width = param3;
         var _loc9_:TextFormat = new TextFormat();
         _loc8_.embedFonts = true;
         _loc9_.leading = param7;
         _loc9_.font = TextManager.fonts[TextManager.fontName];
         _loc9_.size = param5;
         _loc9_.align = param4;
         _loc9_.color = param6;
         _loc8_.defaultTextFormat = _loc9_;
         return _loc8_;
      }
   }
}

