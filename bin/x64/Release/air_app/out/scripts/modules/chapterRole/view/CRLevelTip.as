package modules.chapterRole.view
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.DungeonGradeConfigVO;
   import models.managers.ChapterRoleManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.proxys.DungeonGradeProxy;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.utils.Scale9Image;
   
   public class CRLevelTip extends Sprite
   {
      
      private var pxBd:BitmapData;
      
      private var rv:LevelRecordVO;
      
      private var starBd1:BitmapData;
      
      private var starBd2:BitmapData;
      
      private var background:Scale9Image;
      
      public function CRLevelTip(param1:Number, param2:Number, param3:LevelConfigVO, param4:int, param5:Boolean, param6:LevelRecordVO)
      {
         var _loc21_:int = 0;
         var _loc10_:Number = NaN;
         var _loc28_:Object = null;
         var _loc14_:Array = null;
         var _loc29_:* = null;
         var _loc11_:Bitmap = null;
         super();
         this.rv = param6;
         var _loc26_:Number = 0;
         var _loc13_:Vector.<Number> = param3.showItemIds;
         var _loc30_:int = param3.id;
         var _loc8_:int = param3.powerMin;
         addEventListener("removedFromStage",onRemoveFromState);
         this.x = param1;
         this.y = param2;
         var _loc19_:Class = AssetManager.getIns().getClass("ui","leveltipbg");
         background = new Scale9Image(new _loc19_());
         addChild(background);
         var _loc22_:String = param3.name;
         var _loc16_:* = 16777215;
         var _loc15_:TextField = createTextField(62,8,200,"center",20,_loc16_);
         _loc15_.text = _loc22_;
         _loc15_.multiline = false;
         _loc15_.wordWrap = false;
         _loc15_.x = background.width / 2 - _loc15_.width / 2;
         this.addChild(_loc15_);
         _loc26_ = 45;
         _loc16_ = 5251584;
         _loc15_ = createTextField(20,45,200,"left",18,_loc16_);
         _loc15_.multiline = true;
         _loc15_.wordWrap = true;
         var _loc23_:String = "";
         var _loc18_:String = Unify.tip(1052,param3.needLevel);
         _loc23_ += "消耗" + ChapterRoleManager.getIns().helperVo.energyName + "：" + ChapterRoleManager.getIns().helperVo.energyConsume + "\n" + _loc18_ + "\n";
         _loc23_ = _loc23_ + "副本奖励：";
         _loc26_ += 54;
         _loc15_.text = _loc23_;
         this.addChild(_loc15_);
         _loc26_ += 27;
         _loc16_ = 15553536;
         _loc15_ = createTextField(20,_loc26_,212,"left",18,_loc16_);
         _loc15_.multiline = true;
         _loc15_.wordWrap = true;
         var _loc27_:String = "";
         var _loc17_:Array = [];
         if(!_loc13_)
         {
            return;
         }
         _loc21_ = 1;
         while(_loc21_ <= _loc13_.length)
         {
            _loc10_ = _loc13_[_loc21_ - 1];
            if(_loc10_ >= 0)
            {
               _loc28_ = ItemVoManager.getIns().getConfigVoById(_loc10_);
               if(_loc28_ is EquipmentVo)
               {
                  _loc14_ = [RoleConfigVO(UserModelManager.getIns().playerUserVo1.configVo).roleType];
                  if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
                  {
                     _loc14_.push(RoleConfigVO(UserModelManager.getIns().playerUserVo2.configVo).roleType);
                  }
                  if(_loc14_.indexOf(EquipmentVo(_loc28_).roleConditions) > -1)
                  {
                     _loc17_.push(_loc28_.name);
                  }
               }
               else
               {
                  _loc17_.push(_loc28_.name);
               }
            }
            _loc21_++;
         }
         _loc27_ = _loc17_.join("、");
         _loc15_.text = _loc27_;
         this.addChild(_loc15_);
         var _loc24_:Class = AssetManager.getIns().getClass("ui","px");
         pxBd = new _loc24_();
         var _loc25_:Bitmap = new Bitmap(pxBd);
         _loc25_.x = 20;
         _loc26_ += _loc15_.height + 6;
         _loc25_.y = _loc26_;
         addChild(_loc25_);
         var _loc12_:DungeonGradeConfigVO = DungeonGradeProxy.getConfigById(_loc30_,true);
         var _loc20_:AssetItem = AssetManager.getIns().getAsset(ResourceManager.getIns().getAssetURLByName("ui"));
         _loc26_ += 27;
         var _loc31_:Number = 30;
         _loc16_ = 5251584;
         var _loc7_:Number = 20;
         var _loc9_:Class = _loc20_.getClass("star") as Class;
         starBd1 = new _loc9_();
         starBd2 = Filter.grayBitmapdata(starBd1);
         if(_loc12_.star_complete > 0)
         {
            _loc15_ = createTextField(50,_loc26_,200,"left",18,_loc16_);
            _loc15_.multiline = false;
            _loc15_.wordWrap = false;
            _loc15_.text = "通关关卡";
            this.addChild(_loc15_);
            _loc11_ = new Bitmap(param6.hasStar(1) ? starBd1 : starBd2);
            _loc11_.x = 20;
            _loc11_.y = _loc26_ - 2;
            addChild(_loc11_);
         }
         if(_loc12_.star_hitCombo > 0)
         {
            _loc26_ += _loc31_;
            _loc15_ = createTextField(50,_loc26_,200,"left",18,_loc16_);
            _loc15_.multiline = false;
            _loc15_.wordWrap = false;
            _loc15_.text = "连击数达到" + _loc12_.star_hitCombo;
            this.addChild(_loc15_);
            _loc11_ = new Bitmap(param6.hasStar(8) ? starBd1 : starBd2);
            _loc11_.x = 20;
            _loc11_.y = _loc26_ - 2;
            addChild(_loc11_);
         }
         if(_loc12_.star_time > 0)
         {
            _loc26_ += _loc31_;
            _loc15_ = createTextField(50,_loc26_,200,"left",18,_loc16_);
            _loc15_.multiline = false;
            _loc15_.wordWrap = false;
            _loc15_.text = _loc12_.star_time + "秒内通关";
            this.addChild(_loc15_);
            _loc11_ = new Bitmap(param6.hasStar(2) ? starBd1 : starBd2);
            _loc11_.x = 20;
            _loc11_.y = _loc26_ - 2;
            addChild(_loc11_);
         }
         if(_loc12_.star_hpPercent > 0)
         {
            _loc26_ += _loc31_;
            _loc15_ = createTextField(50,_loc26_,200,"left",18,_loc16_);
            _loc15_.multiline = false;
            _loc15_.wordWrap = false;
            _loc15_.text = "剩余血量大于" + _loc12_.star_hpPercent * 100 + "%";
            this.addChild(_loc15_);
            _loc11_ = new Bitmap(param6.hasStar(4) ? starBd1 : starBd2);
            _loc11_.x = 20;
            _loc11_.y = _loc26_ - 2;
            addChild(_loc11_);
         }
         background.height = _loc26_ + 40;
      }
      
      public static function ShowTip(param1:int, param2:DisplayObject) : void
      {
         var _loc5_:LevelRecordVO = LevelModelManager.getIns().getRecordById(param1);
         var _loc3_:int = _loc5_.dailyCountMax - _loc5_.dailyCount;
         if(_loc5_.dailyCountMax < 0)
         {
            _loc3_ = -1;
         }
         if(_loc5_.levelConfig.difficult == 2)
         {
            _loc3_ = ModelManager.getNightmareDailyCount(param1);
         }
         var _loc4_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(param1);
         var _loc6_:CRLevelTip = new CRLevelTip(0,0,_loc4_,_loc3_,_loc5_.passNum > 0 ? true : false,_loc5_);
         TipsManager.getIns().showSimpleCustom(_loc6_,param2);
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

