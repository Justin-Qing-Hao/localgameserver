package viewers.component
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
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.DungeonGradeConfigVO;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.proxys.DungeonGradeProxy;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.utils.Scale9Image;
   
   public class LevelTip extends Sprite
   {
      
      private var pxBd:BitmapData;
      
      private var rv:LevelRecordVO;
      
      private var starBd1:BitmapData;
      
      private var starBd2:BitmapData;
      
      private var background:Scale9Image;
      
      public function LevelTip(param1:Number, param2:Number, param3:LevelConfigVO, param4:int, param5:Boolean, param6:LevelRecordVO)
      {
         var _loc20_:int = 0;
         var _loc10_:Number = Number(NaN);
         var _loc27_:Object = null;
         var _loc14_:Array = null;
         var _loc28_:* = null;
         var _loc11_:Bitmap = null;
         super();
         this.rv = param6;
         var _loc25_:Number = 0;
         var _loc13_:Vector.<Number> = param3.showItemIds;
         var _loc29_:int = param3.id;
         var _loc8_:int = param3.powerMin;
         addEventListener("removedFromStage",onRemoveFromState);
         this.x = param1;
         this.y = param2;
         var _loc18_:Class = AssetManager.getIns().getClass("ui","leveltipbg");
         background = new Scale9Image(new _loc18_());
         addChild(background);
         var _loc21_:String = param3.name;
         var _loc16_:* = 16777215;
         var _loc15_:TextField = createTextField(62,8,200,"center",20,_loc16_);
         _loc15_.text = _loc21_;
         _loc15_.multiline = false;
         _loc15_.wordWrap = false;
         _loc15_.x = background.width / 2 - _loc15_.width / 2;
         this.addChild(_loc15_);
         _loc25_ = 45;
         _loc16_ = 5251584;
         _loc15_ = createTextField(20,45,200,"left",18,_loc16_);
         _loc15_.multiline = true;
         _loc15_.wordWrap = true;
         var _loc22_:String = "";
         if(_loc8_ > 0)
         {
            _loc22_ += "推荐战力：" + _loc8_ + "+\n";
            _loc25_ += 27;
         }
         if(param3.powerMin2 > 0)
         {
            _loc22_ += "需要战力：" + param3.powerMin2 + "+\n";
            _loc25_ += 27;
         }
         if(param4 >= 0)
         {
            _loc22_ += "今日可挑战次数：" + param4 + " \n";
            _loc25_ += 27;
         }
         _loc22_ += "副本奖励：";
         _loc15_.text = _loc22_;
         this.addChild(_loc15_);
         _loc25_ += 27;
         _loc16_ = 15553536;
         _loc15_ = createTextField(20,_loc25_,212,"left",18,_loc16_);
         _loc15_.multiline = true;
         _loc15_.wordWrap = true;
         var _loc26_:String = "";
         var _loc17_:Array = [];
         if(!_loc13_)
         {
            return;
         }
         _loc20_ = 1;
         while(_loc20_ <= _loc13_.length)
         {
            _loc10_ = _loc13_[_loc20_ - 1];
            if(_loc10_ >= 0)
            {
               _loc27_ = ItemVoManager.getIns().getConfigVoById(_loc10_);
               if(_loc27_ is EquipmentVo)
               {
                  _loc14_ = [RoleConfigVO(UserModelManager.getIns().playerUserVo1.configVo).roleType];
                  if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
                  {
                     _loc14_.push(RoleConfigVO(UserModelManager.getIns().playerUserVo2.configVo).roleType);
                  }
                  var tipRoleCond:int = EquipmentVo(_loc27_).roleConditions;
                  var tipRoleIdx:int = 0;
                  var tipNewId:String = "";
                  var tipNewVo:Object = null;
                  if(tipRoleCond >= 1 && tipRoleCond <= 8 && _loc14_.indexOf(tipRoleCond) == -1)
                  {
                     tipNewId = String(_loc10_);
                     if(tipNewId.length == 9)
                     {
                        tipRoleIdx = 0;
                        while(tipRoleIdx < _loc14_.length)
                        {
                           tipNewId = String(_loc10_).substr(0,5) + String(_loc14_[tipRoleIdx]) + String(_loc10_).substr(6);
                           tipNewVo = ItemVoManager.getIns().getConfigVoById(Number(tipNewId));
                           if(tipNewVo is EquipmentVo && _loc14_.indexOf(EquipmentVo(tipNewVo).roleConditions) > -1 && _loc17_.indexOf(tipNewVo.name) == -1)
                           {
                              _loc17_.push(tipNewVo.name);
                           }
                           tipRoleIdx++;
                        }
                     }
                  }
                  else if(_loc14_.indexOf(tipRoleCond) > -1 && _loc17_.indexOf(_loc27_.name) == -1)
                  {
                     _loc17_.push(_loc27_.name);
                  }
               }
               else
               {
                  _loc17_.push(_loc27_.name);
               }
            }
            _loc20_++;
         }
         _loc26_ = _loc17_.join("、");
         _loc15_.text = _loc26_;
         this.addChild(_loc15_);
         var _loc23_:Class = AssetManager.getIns().getClass("ui","px");
         pxBd = new _loc23_();
         var _loc24_:Bitmap = new Bitmap(pxBd);
         _loc24_.x = 20;
         _loc25_ += _loc15_.height + 6;
         _loc24_.y = _loc25_;
         addChild(_loc24_);
         var _loc12_:DungeonGradeConfigVO = DungeonGradeProxy.getConfigById(_loc29_,true);
         var _loc19_:AssetItem = AssetManager.getIns().getAsset(ResourceManager.getIns().getAssetURLByName("ui"));
         _loc25_ += 27;
         var _loc30_:Number = 30;
         _loc16_ = 5251584;
         var _loc7_:Number = 20;
         var _loc9_:Class = _loc19_.getClass("star") as Class;
         starBd1 = new _loc9_();
         starBd2 = Filter.grayBitmapdata(starBd1);
         if(_loc12_.star_complete > 0)
         {
            _loc15_ = createTextField(50,_loc25_,200,"left",18,_loc16_);
            _loc15_.multiline = false;
            _loc15_.wordWrap = false;
            _loc15_.text = "通关关卡";
            this.addChild(_loc15_);
            _loc11_ = new Bitmap(param6.hasStar(1) ? starBd1 : starBd2);
            _loc11_.x = 20;
            _loc11_.y = _loc25_ - 2;
            addChild(_loc11_);
         }
         if(_loc12_.star_hitCombo > 0)
         {
            _loc25_ += _loc30_;
            _loc15_ = createTextField(50,_loc25_,200,"left",18,_loc16_);
            _loc15_.multiline = false;
            _loc15_.wordWrap = false;
            _loc15_.text = "连击数达到" + _loc12_.star_hitCombo;
            this.addChild(_loc15_);
            _loc11_ = new Bitmap(param6.hasStar(8) ? starBd1 : starBd2);
            _loc11_.x = 20;
            _loc11_.y = _loc25_ - 2;
            addChild(_loc11_);
         }
         if(_loc12_.star_time > 0)
         {
            _loc25_ += _loc30_;
            _loc15_ = createTextField(50,_loc25_,200,"left",18,_loc16_);
            _loc15_.multiline = false;
            _loc15_.wordWrap = false;
            _loc15_.text = _loc12_.star_time + "秒内通关";
            this.addChild(_loc15_);
            _loc11_ = new Bitmap(param6.hasStar(2) ? starBd1 : starBd2);
            _loc11_.x = 20;
            _loc11_.y = _loc25_ - 2;
            addChild(_loc11_);
         }
         if(_loc12_.star_hpPercent > 0)
         {
            _loc25_ += _loc30_;
            _loc15_ = createTextField(50,_loc25_,200,"left",18,_loc16_);
            _loc15_.multiline = false;
            _loc15_.wordWrap = false;
            _loc15_.text = "剩余血量大于" + _loc12_.star_hpPercent * 100 + "%";
            this.addChild(_loc15_);
            _loc11_ = new Bitmap(param6.hasStar(4) ? starBd1 : starBd2);
            _loc11_.x = 20;
            _loc11_.y = _loc25_ - 2;
            addChild(_loc11_);
         }
         background.height = _loc25_ + 40;
      }
      
      public static function ShowTip(param1:int, param2:DisplayObject) : void
      {
         var _loc5_:Array = null;
         var _loc8_:Point = null;
         var _loc6_:LevelRecordVO = LevelModelManager.getIns().getRecordById(param1);
         var _loc3_:int = _loc6_.dailyCountMax - _loc6_.dailyCount;
         if(_loc6_.dailyCountMax < 0)
         {
            _loc3_ = -1;
         }
         if(_loc6_.levelConfig.difficult == 2)
         {
            _loc3_ = ModelManager.getNightmareDailyCount(param1);
         }
         var _loc4_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(param1);
         var _loc7_:LevelTip = new LevelTip(0,0,_loc4_,_loc3_,_loc6_.passNum > 0 ? true : false,_loc6_);
         if(_loc4_.fixPos == "-1")
         {
            TipsManager.getIns().showSimpleCustom(_loc7_,param2);
         }
         else
         {
            _loc5_ = _loc4_.fixPos.split(";");
            _loc8_ = new Point(_loc5_[0],_loc5_[1]);
            TipsManager.getIns().showSimpleCustom(_loc7_,param2,"FIXATION",_loc8_);
         }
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

