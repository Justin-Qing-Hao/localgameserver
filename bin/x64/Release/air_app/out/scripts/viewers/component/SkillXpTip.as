package viewers.component
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.SkillConfigVO;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.vo.UserVO;
   import modules.utils.MaterialManager;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.utils.Scale9Image;
   
   public class SkillXpTip extends Sprite implements IAnimatable
   {
      
      private var pxBd:BitmapData;
      
      private var starBd1:BitmapData;
      
      private var starBd2:BitmapData;
      
      private var background:Scale9Image;
      
      private var skill:SkillConfigVO;
      
      private var uvo:UserVO;
      
      private var _time:Number = 0;
      
      public function SkillXpTip(param1:Number, param2:Number, param3:SkillConfigVO, param4:UserVO)
      {
         super();
         this.uvo = param4;
         this.skill = param3;
         GameFrame.juggler.add(this);
         addEventListener("removedFromStage",onRemoveFromState);
         this.x = param1;
         this.y = param2;
         background = MaterialManager.getIns().getScale9Image("tips_background");
         background.width = 260;
         addChild(background);
         render();
      }
      
      public static function ShowTip(param1:SkillConfigVO, param2:DisplayObject, param3:UserVO) : void
      {
         var _loc4_:SkillXpTip = new SkillXpTip(0,0,param1,param3);
         TipsManager.getIns().showSimpleCustom(_loc4_,param2);
      }
      
      private function render() : void
      {
         this.removeChildren(1);
         var _loc6_:Number = 0;
         var _loc3_:String = skill.name;
         var _loc5_:uint = 0;
         var _loc1_:TextField = createTextField(20,16,200,"left",18,_loc5_);
         _loc1_.text = _loc3_;
         _loc1_.multiline = false;
         _loc1_.wordWrap = false;
         this.addChild(_loc1_);
         _loc6_ = 55;
         _loc5_ = 5251584;
         _loc1_ = createTextField(20,45,220,"left",16,_loc5_,4);
         _loc1_.multiline = true;
         _loc1_.wordWrap = true;
         var _loc4_:String = "无双";
         if(uvo.type == "horse")
         {
            _loc4_ = "奥义";
         }
         var _loc2_:String = "";
         _loc2_ += _loc4_ + "能量：" + uvo.xp + "/" + uvo.xpMax;
         _loc2_ += "\n" + skill.describe;
         _loc2_ += "\n按空格键释放" + _loc4_;
         _loc1_.text = _loc2_;
         this.addChild(_loc1_);
         _loc6_ += _loc1_.height;
         background.height = _loc6_ + 20;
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
         GameFrame.juggler.remove(this);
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
      
      public function advanceTime(param1:Number) : void
      {
         _time += param1;
         if(_time >= 1)
         {
            _time -= 1;
            doInAdvanceTime();
         }
      }
      
      private function doInAdvanceTime() : void
      {
         render();
      }
   }
}

