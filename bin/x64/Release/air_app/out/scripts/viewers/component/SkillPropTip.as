package viewers.component
{
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.wdcgame.engine.model.proxy.MonsterRoleProxy;
   import com.ywxgame.models.manager.MCardManager;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.vo.module.ItemVoManager;
   import modules.utils.MaterialManager;
   import modules.utils.prop.ItemClass;
   import modules.utils.prop.PropColor;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.utils.Scale9Image;
   
   public class SkillPropTip extends Sprite
   {
      
      private var pxBd:BitmapData;
      
      private var rv:LevelRecordVO;
      
      private var starBd1:BitmapData;
      
      private var starBd2:BitmapData;
      
      private var background:Scale9Image;
      
      public function SkillPropTip(param1:Number, param2:Number, param3:Object)
      {
         var _loc6_:Array = null;
         var _loc8_:int = 0;
         super();
         this.rv = rv;
         var _loc11_:Number = 0;
         addEventListener("removedFromStage",onRemoveFromState);
         this.x = param1;
         this.y = param2;
         background = MaterialManager.getIns().getScale9Image("tips_background");
         background.width = 260;
         addChild(background);
         var _loc9_:String = param3.name;
         var _loc12_:Object = PropColor.getColorType(param3.quality);
         var _loc5_:uint = uint(_loc12_.color);
         var _loc4_:TextField = createTextField(20,16,200,"left",18,_loc5_);
         _loc4_.text = _loc9_;
         _loc4_.multiline = false;
         _loc4_.wordWrap = false;
         _loc4_.filters = [new GlowFilter(0,1,3,3,4)];
         this.addChild(_loc4_);
         var _loc13_:MovieClip = MaterialManager.getIns().getMovieClip("tips_quality");
         var _loc7_:MovieClip = MaterialManager.getIns().getMovieClip("tips_type");
         this.addChild(_loc13_);
         _loc13_.x = 10;
         _loc13_.y = 40;
         this.addChild(_loc7_);
         _loc7_.x = 10;
         _loc7_.y = 65;
         _loc9_ = _loc12_.text;
         _loc4_ = createTextField(70,_loc13_.y,200,"left",16,_loc5_);
         _loc4_.text = _loc9_;
         _loc4_.multiline = false;
         _loc4_.wordWrap = false;
         this.addChild(_loc4_);
         _loc5_ = 16777215;
         _loc9_ = param3.nameType;
         _loc4_ = createTextField(70,_loc7_.y,200,"left",16,_loc5_);
         _loc4_.text = _loc9_;
         _loc4_.multiline = false;
         _loc4_.wordWrap = false;
         this.addChild(_loc4_);
         _loc11_ = 95;
         _loc5_ = 5251584;
         _loc4_ = createTextField(20,_loc11_,200,"left",16,_loc5_,4);
         _loc4_.multiline = true;
         _loc4_.wordWrap = true;
         var _loc10_:String = param3.describe;
         if(ItemClass.isCardYw(param3.id))
         {
            _loc6_ = String(MonsterRoleProxy.getConfigObjectById(param3.id).cardTime).split(";");
            _loc8_ = MCardManager.getIns().getBossLevel(param3.id);
            _loc10_ = _loc10_.replace("num",_loc6_[_loc8_ - 1]);
         }
         _loc4_.text = _loc10_;
         this.addChild(_loc4_);
         _loc11_ += _loc4_.height;
         background.height = _loc11_ + 20;
      }
      
      public static function ShowTip(param1:Number, param2:DisplayObject) : void
      {
         var _loc3_:Object = ItemVoManager.getIns().getConfigVoById(param1);
         var _loc4_:SkillPropTip = new SkillPropTip(0,0,_loc3_);
         TipsManager.getIns().showSimpleCustom(_loc4_,param2);
      }
      
      protected function onRemoveFromState(param1:Event) : void
      {
         this.removeEventListener("removedFromStage",onRemoveFromState);
         if(pxBd)
         {
            pxBd.dispose();
            pxBd = null;
         }
         if(starBd1)
         {
            starBd1.dispose();
            starBd1 = null;
         }
         if(starBd2)
         {
            starBd2.dispose();
            starBd2 = null;
         }
         if(background)
         {
            background.bitmapData.dispose();
            background = null;
         }
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6) : TextField
      {
         var _loc8_:TextField = new TextField();
         _loc8_.selectable = false;
         _loc8_.mouseEnabled = false;
         _loc8_.autoSize = "left";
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

