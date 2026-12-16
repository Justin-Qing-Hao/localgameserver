package viewers.component
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.MathUtils;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.CommonConfig;
   import models.managers.ModelManager;
   import models.vo.UserVO;
   import modules.utils.MaterialManager;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.utils.Scale9Image;
   import prefabs.scripts.ManEntity;
   
   public class SkillTip extends Sprite
   {
      
      private var pxBd:BitmapData;
      
      private var rv:LevelRecordVO;
      
      private var starBd1:BitmapData;
      
      private var starBd2:BitmapData;
      
      private var background:Scale9Image;
      
      private var userVo:UserVO;
      
      public function SkillTip(param1:Number, param2:Number, param3:SkillConfigVO, param4:Vector.<Number>, param5:UserVO)
      {
         var _loc19_:String = null;
         var _loc17_:int = 0;
         var _loc16_:ManEntity = null;
         var _loc11_:SkillConfigVO = null;
         var _loc8_:SkillConfigVO = null;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         super();
         this.rv = rv;
         this.userVo = param5;
         var _loc20_:Number = 0;
         addEventListener("removedFromStage",onRemoveFromState);
         this.x = param1;
         this.y = param2;
         background = MaterialManager.getIns().getScale9Image("tips_background");
         background.width = 260;
         addChild(background);
         var _loc18_:String = param3.name;
         var _loc13_:uint = 0;
         var _loc9_:TextField = createTextField(20,16,200,"left",18,_loc13_);
         _loc9_.text = _loc18_;
         _loc9_.multiline = false;
         _loc9_.wordWrap = false;
         this.addChild(_loc9_);
         var _loc12_:int = param3.level;
         _loc13_ = 5251584;
         _loc20_ = 45;
         _loc9_ = createTextField(20,_loc20_,220,"left",16,_loc13_,4);
         _loc9_.multiline = false;
         _loc9_.wordWrap = false;
         _loc19_ = "";
         _loc19_ = _loc19_ + ("技能等级：Lv." + _loc12_);
         _loc9_.text = _loc19_;
         this.addChild(_loc9_);
         if(param3.buffLevel > 0)
         {
            _loc13_ = 25600;
            _loc20_ = 45;
            _loc9_ = createTextField(_loc9_.x + _loc9_.textWidth + 10,_loc20_,220,"left",16,_loc13_,4);
            _loc9_.multiline = false;
            _loc9_.wordWrap = false;
            _loc19_ = "";
            _loc17_ = param3.buffLevel;
            if(_loc17_ + _loc12_ > CommonConfig.maxSkillLevel)
            {
               _loc17_ = CommonConfig.maxSkillLevel - _loc12_;
            }
            _loc19_ += "+(" + _loc17_ + ")";
            _loc9_.text = _loc19_;
            this.addChild(_loc9_);
         }
         _loc13_ = 5251584;
         _loc20_ += 25;
         _loc9_ = createTextField(20,_loc20_,220,"left",16,_loc13_,4);
         _loc9_.multiline = false;
         _loc9_.wordWrap = false;
         if(param4.length <= param3.level)
         {
            _loc19_ = "冷却时间：" + MathUtils.decimal(param4[0] * (1 + param3.cdRatio),2,true);
         }
         else
         {
            _loc19_ = "冷却时间：" + MathUtils.decimal(param4[param3.level] * (1 + param3.cdRatio),2,true);
         }
         _loc9_.text = _loc19_;
         this.addChild(_loc9_);
         _loc20_ += 25;
         _loc9_ = createTextField(20,_loc20_,220,"left",16,_loc13_,4);
         _loc9_.multiline = false;
         _loc9_.wordWrap = false;
         var _loc10_:int = ModelManager.getMpBySkillConfig(param3);
         var _loc6_:GameObject = GameFrame.battleModelManager.getEntityByUserVo(this.userVo);
         if(_loc6_)
         {
            _loc16_ = _loc6_.getComponent(ManEntity) as ManEntity;
            if(_loc16_)
            {
               _loc10_ = _loc16_.getNeedMp(param3);
            }
         }
         var _loc21_:String = "";
         if(param3.id == 1104120)
         {
            _loc11_ = SkillModelManager.getIns().getSkillConfigVOByID(1104311);
            _loc11_.level = param3.level;
            _loc11_.buffLevel = param3.buffLevel;
            _loc8_ = SkillModelManager.getIns().getSkillConfigVOByID(1104312);
            _loc8_.level = param3.level;
            _loc8_.buffLevel = param3.buffLevel;
            _loc14_ = ModelManager.getMpBySkillConfig(_loc11_);
            if(_loc16_)
            {
               _loc14_ = _loc16_.getNeedMp(_loc11_);
            }
            _loc15_ = ModelManager.getMpBySkillConfig(_loc8_);
            if(_loc16_)
            {
               _loc15_ = _loc16_.getNeedMp(_loc8_);
            }
            _loc21_ = "（" + _loc14_ + " | " + _loc15_ + "）";
         }
         _loc19_ = "消耗魔法：" + _loc10_ + _loc21_;
         _loc9_.text = _loc19_;
         this.addChild(_loc9_);
         var _loc7_:int = ModelManager.getHpBySkillConfig(param3);
         if(_loc7_ > 0)
         {
            if(_loc6_ && _loc16_)
            {
               _loc7_ = _loc16_.getNeedHp(param3);
            }
            if(_loc7_ > 0)
            {
               _loc20_ += 25;
               _loc9_ = createTextField(20,_loc20_,220,"left",16,_loc13_,4);
               _loc9_.multiline = false;
               _loc9_.wordWrap = false;
               _loc19_ = "消耗生命：" + _loc7_;
               _loc9_.text = _loc19_;
               this.addChild(_loc9_);
            }
         }
         _loc20_ += 30;
         _loc9_ = createTextField(20,_loc20_,220,"left",16,_loc13_,4);
         _loc9_.multiline = true;
         _loc9_.wordWrap = true;
         _loc19_ = "" + param3.describe;
         _loc9_.text = _loc19_;
         this.addChild(_loc9_);
         _loc20_ += _loc9_.height;
         background.height = _loc20_ + 20;
      }
      
      public static function ShowTip(param1:SkillConfigVO, param2:DisplayObject, param3:Vector.<Number>, param4:UserVO = null) : void
      {
         var _loc5_:SkillTip = new SkillTip(0,0,param1,param3,param4);
         TipsManager.getIns().showSimpleCustom(_loc5_,param2);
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

