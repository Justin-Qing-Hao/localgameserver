package org.moon
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetInfoVo;
   import models.vo.players.ItemVo;
   import modules.utils.prop.Prop;
   
   public class TipsManager
   {
      
      private static var instance:TipsManager;
      
      public static const FOLLOW:String = "follow";
      
      public static const UP:String = "up";
      
      public static const DOWN:String = "donw";
      
      public static const LEFT:String = "left";
      
      public static const RIGHT:String = "right";
      
      public static const UP2:String = "up2";
      
      public static const FIXATION:String = "FIXATION";
      
      public static const BACKPACK:String = "backpack";
      
      public static const BODY:String = "body";
      
      public static const MALL:String = "mall";
      
      public static var PROP_ID:String = "";
      
      public static var PROP_DATA:Object = {};
      
      private var host:DisplayObject;
      
      private var basicTips:*;
      
      private var str:String;
      
      private var type:String;
      
      private var fixPos:Object;
      
      public function TipsManager()
      {
         super();
      }
      
      public static function getIns() : TipsManager
      {
         if(instance == null)
         {
            instance = new TipsManager();
         }
         return instance;
      }
      
      public static function white(param1:String) : String
      {
         return "<font color=\'#ffffff\'>" + param1 + "</font>";
      }
      
      public static function common(param1:String) : String
      {
         return "<font color=\'#5F1E05\'>" + param1 + "</font>";
      }
      
      public static function red(param1:String) : String
      {
         return "<font color=\'#ff0000\'>" + param1 + "</font>";
      }
      
      public static function green(param1:String) : String
      {
         return "<font color=\'#009900\'>" + param1 + "</font>";
      }
      
      public static function bule(param1:String) : String
      {
         return "<font color=\'#0099FF\'>" + param1 + "</font>";
      }
      
      public static function purple(param1:String) : String
      {
         return "<font color=\'#9933CC\'>" + param1 + "</font>";
      }
      
      public static function yellow(param1:String) : String
      {
         return "<font color=\'#ffff00\'>" + param1 + "</font>";
      }
      
      public static function black(param1:String) : String
      {
         return "<font color=\'#000000\'>" + param1 + "</font>";
      }
      
      public static function gray(param1:String) : String
      {
         return "<font color=\'#999999\'>" + param1 + "</font>";
      }
      
      public static function rank1(param1:String) : String
      {
         return "<font color=\'#FFFF00\'>" + param1 + "</font>";
      }
      
      public static function rank2(param1:String) : String
      {
         return "<font color=\'#FFFFFF\'>" + param1 + "</font>";
      }
      
      public static function rank3(param1:String) : String
      {
         return "<font color=\'#E6A269\'>" + param1 + "</font>";
      }
      
      public static function size(param1:String, param2:int = 10) : String
      {
         return "<font size=\'" + param2 + "\'>" + param1 + "</font>";
      }
      
      public static function selectColor(param1:String, param2:String) : String
      {
         return "<font color=\'" + param2 + "\'>" + param1 + "</font>";
      }
      
      public static function line(param1:String, param2:int = 0) : String
      {
         return "<textformat leading=\'" + param2 + "\'>" + param1 + "</textformat>";
      }
      
      public static function link(param1:String, param2:Object) : String
      {
         return "<a href=\'event:" + param2 + "\'><u>" + param1 + "</u></a>";
      }
      
      public static function align(param1:String, param2:Object = "center") : String
      {
         return "<p align=\'" + param2 + "\'>" + param1 + "</p>";
      }
      
      public static function buy(param1:*, param2:String, param3:int, param4:String, param5:String = "") : String
      {
         var _loc6_:String = TipsManager.common("你确定花费");
         _loc6_ = _loc6_ + TipsManager.selectColor(String(param1),"#ed5400");
         _loc6_ = _loc6_ + TipsManager.common(param2 + "购买");
         _loc6_ = _loc6_ + TipsManager.selectColor(String(param3),"#ed5400");
         _loc6_ = _loc6_ + TipsManager.common("个");
         _loc6_ = _loc6_ + TipsManager.selectColor(param4,"#000000");
         return _loc6_ + TipsManager.common("吗？" + param5);
      }
      
      public static function selectColors(param1:Array, param2:Array, param3:Boolean = false) : String
      {
         var _loc6_:int = 0;
         var _loc4_:String = "";
         var _loc5_:String = param3 ? "<br>" : "";
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ += selectColor(param1[_loc6_],param2[_loc6_]) + _loc5_;
            _loc6_++;
         }
         return _loc4_;
      }
      
      public function removeTips() : void
      {
         if(host && host.stage)
         {
            host.stage.removeEventListener("mouseMove",onFollowMouse);
         }
         if(basicTips)
         {
            try
            {
               basicTips.removeFromParent(true);
            }
            catch(error:Error)
            {
               if(basicTips.parent)
               {
                  basicTips.parent.removeChild(basicTips);
               }
            }
         }
         basicTips = null;
      }
      
      private function addStageAndAddEvent() : void
      {
         if(basicTips)
         {
            host.stage.addChild(basicTips);
            setTipsSeat();
            host.stage.addEventListener("mouseMove",onFollowMouse);
            host.addEventListener("removedFromStage",onHostRemove);
         }
      }
      
      protected function onHostRemove(param1:Event) : void
      {
         if(this.host == param1.target)
         {
            this.removeTips();
         }
      }
      
      public function showSimpleById(param1:int, param2:DisplayObject, param3:String = "follow") : void
      {
         str = ItemVoManager.getIns().getTipsContentById(param1);
         this.showSimple(str,param2,param3);
      }
      
      public function showSimple(param1:String, param2:DisplayObject, param3:String = "follow") : void
      {
         this.host = param2;
         this.type = param3;
         removeTips();
         basicTips = new SimpleTips(param1);
         addStageAndAddEvent();
      }
      
      public function getshowSimple(param1:String) : SimpleTips
      {
         return new SimpleTips(param1);
      }
      
      public function showSimpleCustom(param1:DisplayObject, param2:DisplayObject, param3:String = "follow", param4:Object = null) : void
      {
         this.host = param2;
         this.type = param3;
         this.fixPos = param4;
         removeTips();
         basicTips = new SimpleCustomTips(param1);
         addStageAndAddEvent();
      }
      
      public function showPetTips(param1:PetInfoVo, param2:DisplayObject, param3:String = "follow") : void
      {
         this.host = param2;
         this.type = param3;
         removeTips();
         basicTips = new PetTips(param1);
         addStageAndAddEvent();
      }
      
      public function showPetTwoTips(param1:PetInfoVo, param2:PetInfoVo, param3:Object, param4:DisplayObject, param5:String = "follow") : void
      {
         this.host = param4;
         this.type = param5;
         removeTips();
         basicTips = new PetTwoTips(param1,param2,param3);
         addStageAndAddEvent();
      }
      
      public function ShowPropTips(param1:Prop, param2:DisplayObject, param3:String = "backpack", param4:UserVO = null) : void
      {
         this.host = param2;
         this.type = "follow";
         removeTips();
         basicTips = new BackpackTips(param1,param3,param4);
         addStageAndAddEvent();
      }
      
      public function ShowPropTwoTips(param1:Prop, param2:DisplayObject, param3:ItemVo) : void
      {
         this.host = param2;
         this.type = "follow";
         removeTips();
         basicTips = new BackpackTwoTips(param1,param3);
         addStageAndAddEvent();
      }
      
      public function ShowObjectTips(param1:Object, param2:DisplayObject, param3:String = "backpack") : void
      {
         this.host = param2;
         this.type = "follow";
         removeTips();
         basicTips = new ObjectTips(param1,param3);
         addStageAndAddEvent();
      }
      
      public function ShowCommonTips(param1:*, param2:DisplayObject) : void
      {
         this.host = param2;
         this.type = "follow";
         removeTips();
         basicTips = param1;
         addStageAndAddEvent();
      }
      
      protected function setTipsSeat() : void
      {
         if(basicTips == null)
         {
            return;
         }
         var _loc2_:int = 5;
         var _loc1_:Point = host.parent.localToGlobal(new Point(host.x,host.y));
         switch(type)
         {
            case "follow":
               basicTips.x = host.stage.mouseX + _loc2_ * 3;
               basicTips.y = host.stage.mouseY + _loc2_ * 3;
               if(host.stage.mouseX + basicTips.width > 940)
               {
                  basicTips.x = host.stage.mouseX - basicTips.width - _loc2_;
               }
               if(host.stage.mouseY + basicTips.height > 590)
               {
                  basicTips.y = 590 - basicTips.height;
               }
               break;
            case "up":
               basicTips.x = _loc1_.x + (host.width - basicTips.width >> 1);
               basicTips.y = _loc1_.y - basicTips.height - _loc2_;
               break;
            case "donw":
               basicTips.x = _loc1_.x + (host.width - basicTips.width >> 1);
               basicTips.y = _loc1_.y + host.height + _loc2_;
               break;
            case "left":
               basicTips.x = _loc1_.x - basicTips.width;
               basicTips.y = _loc1_.y;
               break;
            case "right":
               basicTips.x = _loc1_.x + host.width;
               basicTips.y = _loc1_.y;
               break;
            case "up2":
               _loc1_ = host.localToGlobal(new Point());
               basicTips.x = _loc1_.x;
               basicTips.y = _loc1_.y;
               break;
            case "FIXATION":
               basicTips.x = fixPos.x;
               basicTips.y = fixPos.y;
         }
      }
      
      protected function onFollowMouse(param1:MouseEvent) : void
      {
         if(host)
         {
            if(!host.parent || !host.stage)
            {
               return;
            }
         }
         if(checkIsOutSide(host))
         {
            setTipsSeat();
         }
         else
         {
            if(host.stage)
            {
               host.stage.removeEventListener("mouseMove",onFollowMouse);
            }
            if(basicTips)
            {
               try
               {
                  basicTips.removeFromParent(true);
               }
               catch(error:Error)
               {
                  basicTips.parent.removeChild(basicTips);
               }
               basicTips = null;
            }
         }
      }
      
      private function checkIsOutSide(param1:DisplayObject) : Boolean
      {
         var _loc2_:Rectangle = param1.getBounds(null);
         if(_loc2_.containsPoint(new Point(param1.mouseX,param1.mouseY)))
         {
            return true;
         }
         return false;
      }
   }
}

import com.wdcgame.engine.managers.SkillModelManager;
import com.wdcgame.engine.model.SkillConfigVO;
import com.wdcgame.engine.model.proxy.MonsterRoleProxy;
import com.ywxgame.models.manager.FightPowerManager;
import com.ywxgame.utils.ColorConst;
import flash.display.Bitmap;
import flash.display.BitmapData;
import flash.display.DisplayObject;
import flash.display.MovieClip;
import flash.geom.Rectangle;
import flash.text.Font;
import flash.text.TextField;
import models.GameData;
import models.configs.CommonConfig;
import models.managers.UserModelManager;
import models.vo.ExpConfigVO;
import models.vo.UserVO;
import models.vo.module.CardVo;
import models.vo.module.FashionGradeVo;
import models.vo.module.FashionVo;
import models.vo.module.ItemVoManager;
import models.vo.module.MonsterCardLevelVo;
import models.vo.module.PropVo;
import models.vo.pet.PetElfAttVo;
import models.vo.pet.PetElfRefineVo;
import models.vo.pet.PetElfVo;
import models.vo.pet.PetExpFeedVo;
import models.vo.pet.PetInfoVo;
import models.vo.pet.PetItemVo;
import models.vo.players.ItemVo;
import models.vo.refine.EquRefineVo;
import modules.abc.AttrManager;
import modules.cardHouse.model.CardItemVo;
import modules.mall.utils.MallConst;
import modules.utils.AttributeValue;
import modules.utils.FashionSuitProperty;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.ItemPart;
import modules.utils.prop.Prop;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropColor;
import modules.utils.prop.PropMessage;
import modules.utils.prop.PropType;
import modules.utils.prop.TipsGemStone;
import org.moon.TextManager;
import org.moon.TipsManager;
import org.moon.basic.BasicContent;
import org.moon.event.MoonEvent;
import org.moon.utils.Scale9Image;
import xingdou.MazeDungeonManager;
import xingdou.MazePropVO;

class BasicTips extends BasicContent
{
   
   protected var background:Scale9Image;
   
   public function BasicTips()
   {
      super();
      background = MaterialManager.getIns().getScale9Image("tips_background");
      background.scale9Grid = new Rectangle(45,30,1,1);
      var _loc1_:Class = MaterialManager.getIns().getClass("Font1");
      Font.registerFont(_loc1_);
      this.mouseEnabled = false;
      this.mouseChildren = false;
   }
   
   protected function setTextField(param1:String, param2:Number = 0, param3:Number = 0, param4:uint = 6233605, param5:int = 16, param6:Boolean = true, param7:Boolean = false) : TextField
   {
      var _loc8_:TextField = TextManager.createTextField(param2,param3,100,20,"left",param5,param4,param7);
      _loc8_.text = param1;
      if(param1 != "")
      {
         _loc8_.width = background.width - 30;
      }
      _loc8_.multiline = true;
      _loc8_.wordWrap = param6;
      var _loc9_:RegExp = /\\n/g;
      _loc8_.text = _loc8_.text.replace(_loc9_,"\n");
      if(param1.split("font").length > 1)
      {
         _loc8_.htmlText = param1;
      }
      if(param1.indexOf("羬") > -1)
      {
         _loc8_.embedFonts = false;
      }
      this.addChild(_loc8_);
      return _loc8_;
   }
}

class SimpleCustomTips extends BasicTips
{
   
   private var view:DisplayObject;
   
   public function SimpleCustomTips(param1:DisplayObject)
   {
      super();
      this.view = param1;
      this.addChild(param1);
   }
   
   override public function dispose() : void
   {
      if(this.contains(view))
      {
         this.removeChild(view);
         view = null;
      }
   }
}

class PetTips extends BasicTips
{
   
   protected var petInfoVo:PetInfoVo;
   
   protected var leftWidth:int;
   
   protected var cond:Object;
   
   public function PetTips(param1:PetInfoVo)
   {
      super();
      this.petInfoVo = param1;
   }
   
   protected function showArray(param1:PetItemVo) : Array
   {
      var _loc2_:* = param1.physical - param1.physicalMin;
      var _loc3_:* = param1.bone - param1.boneMin;
      var _loc4_:* = param1.capacity - param1.capacityMin;
      if(_loc2_ == 0)
      {
         _loc2_ = param1.physical;
      }
      else
      {
         _loc2_ = param1.physicalMin + param1.getFosterByIndex(0);
      }
      if(_loc3_ == 0)
      {
         _loc3_ = param1.bone;
      }
      else
      {
         _loc3_ = param1.boneMin + param1.getFosterByIndex(1);
      }
      if(_loc4_ == 0)
      {
         _loc4_ = param1.capacity;
      }
      else
      {
         _loc4_ = param1.capacityMin + param1.getFosterByIndex(2);
      }
      return ["等级：" + param1.level,"体质：" + _loc2_,"根骨：" + _loc3_,"潜力：" + _loc4_,"生命资质：" + param1.hpQualification,"回血资质：" + param1.reHpQualification,"攻击资质：" + param1.atkQualification,"防御资质：" + param1.defQualification];
   }
   
   override protected function render() : void
   {
      var _loc2_:String = null;
      var _loc9_:int = 0;
      var _loc6_:MovieClip = MaterialManager.getIns().getMovieClip("petTip");
      this.addChild(_loc6_);
      _loc6_.addChildAt(setBackground(_loc6_.bg),0);
      _loc6_.bg.visible = false;
      var _loc5_:PetItemVo = petInfoVo.petItemVo;
      _loc6_.sex.gotoAndStop(_loc5_.sex);
      _loc6_.star.gotoAndStop(_loc5_.quality);
      var _loc1_:TextField = this.setTextField(_loc5_.petName,14,18,0,20,false);
      _loc6_.addChild(_loc1_);
      var _loc4_:TextField = TextManager.createTextMultiline(15,69,170,245,16,15553536,false,0,8);
      _loc6_.addChild(_loc4_);
      var _loc10_:Array = showArray(_loc5_);
      if(cond)
      {
         if(cond.hasOwnProperty("id"))
         {
            if(Unify.vo(cond.id))
            {
               _loc2_ = Unify.vo(cond.id).name;
               _loc10_.push("配对对象：" + _loc2_);
               _loc4_.height = 270;
            }
         }
      }
      _loc9_ = 0;
      while(_loc9_ < _loc10_.length)
      {
         _loc4_.appendText(_loc10_[_loc9_] + "\n");
         _loc9_++;
      }
      var _loc3_:int = _loc4_.x + _loc4_.height + 25;
      if(!isNaN(_loc5_.fightPower))
      {
         _loc6_.addChild(setTextField("战力：" + _loc5_.fightPower,15,_loc3_,16711680,16,false));
         _loc3_ += 30;
      }
      var _loc8_:String = _loc5_.userName || Unify.userName;
      var _loc7_:TextField = setTextField("拥有者：" + Unify.getSimpleString(_loc8_),15,_loc3_,6233605,16,false);
      _loc6_.addChild(_loc7_);
      background.height = _loc3_ + 40;
      if(_loc7_.width > background.width - 20)
      {
         background.width = _loc7_.width + 40;
      }
      leftWidth = background.width;
   }
   
   protected function setBackground(param1:MovieClip) : Scale9Image
   {
      var _loc2_:BitmapData = new BitmapData(param1.width,param1.height,true,0);
      _loc2_.draw(param1);
      var _loc3_:Scale9Image = new Scale9Image(_loc2_.clone());
      background = MaterialManager.getIns().getScale9Image("petTip");
      return background;
   }
}

class PetTwoTips extends PetTips
{
   
   private var myPetInfoVo:PetInfoVo;
   
   public function PetTwoTips(param1:PetInfoVo, param2:PetInfoVo, param3:Object)
   {
      super(param1);
      this.myPetInfoVo = param2;
      this.cond = param3;
   }
   
   override protected function render() : void
   {
      var _loc15_:String = null;
      var _loc9_:String = null;
      var _loc7_:int = 0;
      var _loc8_:String = null;
      var _loc6_:* = undefined;
      var _loc5_:* = undefined;
      var _loc11_:String = null;
      super.render();
      var _loc12_:MovieClip = MaterialManager.getIns().getMovieClip("petTip");
      _loc12_.x = leftWidth + 2;
      this.addChild(_loc12_);
      _loc12_.addChildAt(setBackground(_loc12_.bg),0);
      _loc12_.bg.visible = false;
      var _loc13_:PetItemVo = myPetInfoVo.petItemVo;
      _loc12_.sex.gotoAndStop(_loc13_.sex);
      _loc12_.star.gotoAndStop(_loc13_.quality);
      var _loc1_:TextField = this.setTextField(_loc13_.petName + " | 配对条件",14,18,0,20,false);
      _loc12_.addChild(_loc1_);
      var _loc3_:TextField = TextManager.createTextMultiline(15,69,200,270,16,15553536,false,0,8);
      _loc12_.addChild(_loc3_);
      var _loc17_:Array = showArray(_loc13_);
      var _loc16_:Array = ["",cond.physical,cond.bone,cond.capacity,cond.hpQualification,cond.reHpQualification,cond.atkQualification,cond.defQualification];
      if(cond)
      {
         if(cond.hasOwnProperty("id"))
         {
            if(Unify.vo(cond.id))
            {
               _loc15_ = Unify.vo(_loc13_.id).name;
               _loc17_.push(_loc15_);
               _loc9_ = Unify.vo(cond.id).name;
               _loc16_.push(_loc9_);
               _loc3_.height = 270;
               _loc3_.width = 235;
            }
         }
      }
      _loc7_ = 0;
      while(_loc7_ < _loc17_.length)
      {
         _loc8_ = _loc7_ > 0 ? " | " : "";
         _loc6_ = _loc17_[_loc7_];
         _loc5_ = _loc16_[_loc7_];
         if(_loc7_ == 0)
         {
            _loc3_.appendText(_loc6_);
         }
         else
         {
            _loc11_ = _loc6_ + _loc8_ + _loc5_ + "\n";
            if(String(_loc6_).indexOf("：") > 0)
            {
               _loc6_ = String(_loc6_).split("：")[1];
               _loc6_ = _loc6_.split("（")[0];
               if((Number(_loc6_)) >= _loc5_)
               {
                  _loc3_.htmlText += _loc11_;
               }
               else
               {
                  _loc3_.htmlText += TipsManager.selectColor(_loc11_,ColorConst.string(7829367));
               }
            }
            else
            {
               _loc11_ = "配对对象：" + _loc6_ + _loc8_ + _loc5_ + "\n";
               if(_loc6_ == _loc5_)
               {
                  _loc3_.htmlText += _loc11_;
               }
               else
               {
                  _loc3_.htmlText += TipsManager.selectColor(_loc11_,ColorConst.string(7829367));
               }
            }
         }
         _loc7_++;
      }
      var _loc10_:int = _loc3_.x + _loc3_.height + 25;
      if(isNaN(_loc13_.fightPower))
      {
      }
      var _loc14_:String = _loc13_.userName || Unify.userName;
      var _loc4_:TextField = setTextField("拥有者：" + Unify.getSimpleString(_loc14_),15,_loc10_,6233605,16,false);
      _loc12_.addChild(_loc4_);
      background.height = _loc10_ + 40;
      var _loc2_:int = Math.max(_loc1_.width,_loc4_.width);
      _loc2_ = Math.max(_loc2_,_loc3_.width);
      if(_loc2_ > background.width - 20)
      {
         background.width = _loc2_ + 40;
      }
   }
}

class SimpleTips extends BasicTips
{
   
   private var simpleText:TextField;
   
   private var str:String;
   
   public function SimpleTips(param1:String)
   {
      super();
      this.str = param1;
   }
   
   override protected function render() : void
   {
      var _loc4_:Object = null;
      var _loc3_:int = 0;
      var _loc12_:int = 0;
      var _loc11_:TextField = null;
      var _loc2_:int = 0;
      var _loc10_:int = 0;
      var _loc5_:Object = null;
      var _loc1_:Array = null;
      var _loc7_:Array = null;
      var _loc6_:int = 0;
      var _loc9_:PropMessage = null;
      var _loc8_:int = 0;
      try
      {
         _loc4_ = JSON.parse(this.str);
         this.addChild(background);
         _loc3_ = 20;
         _loc12_ = 20;
         _loc11_ = setTextField(_loc4_.title,_loc12_,_loc3_,6233605,15,false);
         _loc3_ += 25;
         _loc2_ = _loc11_.width;
         _loc10_ = 1;
         while(_loc10_ <= 10)
         {
            _loc5_ = _loc4_["layer" + _loc10_];
            if(_loc5_ != null)
            {
               setTextField(_loc5_.title,_loc12_,_loc3_,6233605,15,false);
               _loc3_ += 25;
               _loc1_ = _loc5_.itemId.split(",");
               _loc7_ = _loc5_.count.split(",");
               _loc6_ = int(_loc1_.length);
               _loc9_ = new PropMessage(MaterialManager.getIns().getClass("min_body"),_loc6_,_loc6_,10);
               _loc9_.y = _loc3_;
               _loc9_.x = _loc12_;
               this.addChild(_loc9_);
               _loc2_ = Math.max(_loc2_,_loc6_ * 70);
               _loc8_ = 0;
               while(_loc8_ < _loc6_)
               {
                  _loc9_.propBodys[_loc8_].addPropByItemVo(new ItemVo(_loc1_[_loc8_],_loc7_[_loc8_]));
                  _loc8_++;
               }
               _loc3_ += 70;
            }
            background.width = _loc2_ + 30;
            background.height = _loc3_ + 10;
            _loc10_++;
         }
      }
      catch(e:*)
      {
         simpleText = setTextField("",0,0,6233605,15,false);
         simpleText.htmlText = this.str;
         this.addChild(background);
         this.addChild(simpleText);
         background.width = simpleText.width + 30;
         background.height = simpleText.height + 30;
         simpleText.x = background.width - simpleText.width >> 1;
         simpleText.y = background.height - simpleText.textHeight >> 1;
      }
   }
   
   override public function dispose() : void
   {
      this.removeChildAll(true);
      background = null;
      simpleText = null;
      super.dispose();
   }
}

class ObjectTips extends BasicTips
{
   
   protected var data:Object;
   
   protected var position:String;
   
   protected var sign:String = "：";
   
   protected var dis:int = 5;
   
   public function ObjectTips(param1:Object, param2:String)
   {
      super();
      this.position = param2;
      this.data = param1;
   }
   
   override protected function render() : void
   {
      var _loc9_:uint = 0;
      var _loc13_:Array = null;
      var _loc12_:CardVo = null;
      var _loc1_:Object = null;
      var _loc11_:TextField = null;
      var _loc6_:MovieClip = null;
      var _loc8_:String = null;
      var _loc10_:TextField = null;
      background = MaterialManager.getIns().getScale9Image("tips_background");
      background.width = 260;
      background.height = 200;
      this.addChild(background);
      var _loc4_:int = 15;
      var _loc5_:int = 20;
      var _loc3_:int = 0;
      var _loc7_:int = 0;
      var _loc2_:Array = ["品质","类型"];
      var _loc14_:Array = [];
      if(data is CardItemVo)
      {
         _loc13_ = ["","妖王","小妖","机关"];
         _loc2_.push("阶数","令牌","可出阵数");
         _loc12_ = data.cardVo;
         _loc1_ = PropColor.getColorType(_loc12_.quality);
         _loc7_ = int(data.cardItemVo ? data.cardItemVo.level : 0);
         _loc14_.push(_loc1_.text,"招妖幡·" + _loc13_[_loc12_.cardType],_loc7_,_loc12_.token,_loc12_.battleNum);
         _loc11_ = setTextField(_loc12_.name,_loc5_,_loc4_,_loc1_.color,18,true,true);
         _loc4_ += _loc11_.height;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc6_ = MaterialManager.getIns().getMovieClip("tips_line_bg");
            _loc6_.x = _loc5_ - 8;
            _loc6_.y = _loc4_;
            _loc4_ += _loc6_.height + dis;
            this.addChild(_loc6_);
            _loc8_ = _loc2_[_loc3_] + sign + _loc14_[_loc3_];
            _loc9_ = uint(_loc3_ == 0 ? _loc1_.color : 16777215);
            setTextField(_loc8_,_loc5_,_loc6_.y,_loc9_);
            _loc3_++;
         }
         _loc10_ = setTextField(_loc12_.describe,_loc5_,_loc4_,6233605);
         background.height = _loc4_ + _loc10_.height + 20;
      }
   }
}

class BackpackTips extends BasicTips
{
   
   protected var prop:Prop;
   
   protected var position:String;
   
   protected var userVo:UserVO;
   
   public function BackpackTips(param1:Prop, param2:String, param3:UserVO)
   {
      super();
      position = param2;
      prop = param1;
      userVo = param3;
   }
   
   override protected function render() : void
   {
      var _loc33_:int = 0;
      var _loc43_:Array = null;
      var _loc50_:TextField = null;
      var _loc74_:int = 0;
      var _loc85_:Object = null;
      var _loc78_:PropBody = null;
      var _loc82_:Array = null;
      var _loc14_:String = null;
      var _loc4_:MovieClip = null;
      var _loc76_:int = 0;
      var _loc11_:int = 0;
      var _loc54_:PetExpFeedVo = null;
      var _loc77_:int = 0;
      var _loc18_:String = null;
      var _loc75_:ExpConfigVO = null;
      var _loc87_:MovieClip = null;
      var _loc51_:String = null;
      var _loc16_:EquRefineVo = null;
      var _loc35_:TextField = null;
      var _loc46_:int = 0;
      var _loc24_:TextField = null;
      var _loc6_:Object = null;
      var _loc10_:PropVo = null;
      var _loc34_:String = null;
      var _loc71_:int = 0;
      var _loc23_:TipsGemStone = null;
      var _loc20_:Array = null;
      var _loc69_:int = 0;
      var _loc17_:Object = null;
      var _loc49_:TextField = null;
      var _loc68_:Object = null;
      var _loc61_:Array = null;
      var _loc32_:int = 0;
      var _loc31_:int = 0;
      var _loc83_:SkillConfigVO = null;
      var _loc52_:TextField = null;
      var _loc36_:FashionVo = null;
      var _loc19_:FashionGradeVo = null;
      var _loc45_:FashionGradeVo = null;
      var _loc56_:String = null;
      var _loc80_:int = 0;
      var _loc73_:int = 0;
      var _loc9_:int = 0;
      var _loc48_:int = 0;
      var _loc42_:int = 0;
      var _loc79_:FashionSuitProperty = null;
      var _loc65_:String = null;
      var _loc29_:Object = null;
      var _loc13_:MovieClip = null;
      var _loc39_:MovieClip = null;
      var _loc5_:MovieClip = null;
      var _loc38_:Number = NaN;
      var _loc3_:String = null;
      var _loc22_:Object = null;
      var _loc57_:int = 0;
      var _loc2_:String = null;
      var _loc37_:MazePropVO = null;
      var _loc21_:MonsterCardLevelVo = null;
      var _loc25_:Array = null;
      _loc82_ = null;
      var _loc59_:ItemVo = null;
      var _loc1_:Array = null;
      var _loc66_:PetElfRefineVo = null;
      var _loc28_:PetElfVo = null;
      var _loc26_:PetElfAttVo = null;
      var _loc70_:ItemVo = null;
      var _loc86_:Array = null;
      var _loc47_:Array = null;
      var _loc72_:int = 0;
      var _loc44_:String = null;
      var _loc58_:ItemVo = null;
      var _loc81_:* = 0;
      var _loc53_:PetElfAttVo = null;
      var _loc88_:String = null;
      background = MaterialManager.getIns().getScale9Image("tips_background");
      background.width = 260;
      background.height = 160;
      var _loc63_:int = 21;
      var _loc64_:int = 13;
      var _loc67_:int = 70;
      var _loc55_:int = 20;
      this.addChild(background);
      var _loc41_:MovieClip = MaterialManager.getIns().getMovieClip("tips_quality");
      var _loc7_:MovieClip = MaterialManager.getIns().getMovieClip("tips_type");
      this.addChild(_loc41_);
      _loc41_.x = _loc64_;
      _loc41_.y = 40;
      this.addChild(_loc7_);
      _loc7_.x = _loc64_;
      _loc7_.y = 65;
      var _loc40_:TextField = setTextField(prop.Name,_loc55_,15,prop.Quality.color,18,true,true);
      _loc40_.width = 200;
      var _loc60_:TextField = setTextField(prop.Quality.text,_loc67_,40,prop.Quality.color);
      var _loc84_:TextField = setTextField(PropType.getText(prop.propType),_loc67_,65,16777215);
      var _loc12_:int = 90;
      var _loc15_:int = 90;
      var _loc8_:Number = 6233605;
      var _loc27_:ItemVo = prop.itemVo;
      var _loc62_:int = _loc27_ != null ? _loc27_.level : 0;
      if(GameData.isDevelopLocal)
      {
         if(prop)
         {
            TipsManager.PROP_ID = String(prop.ID);
            _loc78_ = prop.parent as PropBody;
            if(_loc78_)
            {
               TipsManager.PROP_DATA = {
                  "type":prop.itemType,
                  "subType":prop.ID,
                  "count":1
               };
               _loc82_ = _loc78_.getNumTxtString().split("/");
               if(_loc82_.length == 2)
               {
                  TipsManager.PROP_DATA.count = Number(_loc82_[1]) - Number(_loc82_[0]);
               }
            }
         }
      }
      if(prop.propVo)
      {
         _loc84_.text = prop.propVo.nameType;
         _loc14_ = prop.propVo.tooltipDescription(prop.data);
         if(prop.propType == 1000)
         {
            setTextField(_loc40_.text + "：" + _loc27_.count,_loc55_,_loc12_,6233605);
            _loc12_ += 25;
            if(_loc14_ != "-1")
            {
               _loc50_ = setTextField(_loc14_,_loc55_,_loc12_,6233605);
               _loc12_ = _loc50_.y + _loc50_.height;
            }
            background.height = _loc12_ + 25;
            return;
         }
         if(prop.propVo.cd > 0)
         {
            _loc4_ = MaterialManager.getIns().getMovieClip("tips_cd_time");
            this.addChild(_loc4_);
            _loc4_.x = _loc64_;
            _loc4_.y = _loc12_;
            setTextField(prop.propVo.cd + "秒",_loc67_,_loc12_,16777215);
            _loc12_ += 25;
            _loc15_ += 25;
         }
         _loc76_ = _loc27_ == null ? 1 : _loc27_.count;
         _loc76_ = _loc76_ == 0 ? 1 : _loc76_;
         if(prop.propVo.propSubType == 1)
         {
            _loc43_ = AttributeValue.getPropVoConfigValues(_loc27_.id);
            _loc74_ = 0;
            while(_loc74_ < _loc43_.length)
            {
               _loc85_ = _loc43_[_loc74_];
               if(_loc85_.name)
               {
                  if(_loc85_.num < 1)
                  {
                     _loc85_.num = _loc85_.num * 100 + "%";
                  }
                  _loc14_ = _loc85_.name + "+" + _loc85_.num;
               }
               _loc74_++;
            }
         }
         if(prop.propVo.attributeV2 == "PetExpFeed")
         {
            _loc11_ = UserModelManager.getIns().playerUserVo1.level;
            _loc54_ = Unify.vo(_loc11_,"PetExpFeed") as PetExpFeedVo;
            _loc77_ = int(_loc54_.cloneToObject()["item_" + prop.ID]);
            _loc18_ = _loc77_ / 10000 + "万";
            _loc14_ = prop.propVo.describe.replace("num",_loc18_);
         }
         else if(prop.propVo.attributeV2 == "EXP")
         {
            _loc11_ = UserModelManager.getIns().playerUserVo1.level;
            _loc75_ = Unify.vo(_loc11_,"EXP");
            _loc77_ = int(_loc75_.cloneToObject()["item_" + prop.ID]);
            _loc18_ = _loc77_ / 10000 + "万";
            _loc14_ = prop.propVo.describe.replace("num",_loc18_);
         }
         _loc33_ = Unify.sellPrice(prop.propVo.price * _loc76_,position);
         _loc50_ = setTextField(_loc14_,_loc55_,_loc12_,6233605);
         _loc12_ = _loc50_.y + _loc50_.height + 10;
         showPrice(prop,_loc33_,_loc12_,_loc8_);
         if(_loc12_ > background.height - 40)
         {
            background.height = _loc12_ + 50;
         }
      }
      else if(prop.equipmentVo)
      {
         _loc87_ = MaterialManager.getIns().getMovieClip("tips_level");
         _loc51_ = ItemVoManager.getIns().getConfigVoById(_loc27_.id).series + "00" + _loc27_.level;
         _loc16_ = ItemVoManager.getIns().getConfigVoById(int(_loc51_),"EquRefine") as EquRefineVo;
         this.addChild(_loc87_);
         _loc87_.x = _loc64_;
         _loc87_.y = 90;
         _loc35_ = setTextField(_loc27_.refineLabel(_loc16_),_loc67_,90,16777215);
         _loc84_.text = ItemPart.getPartName(prop.equipmentVo.part) + "·" + ItemPart.getRoleName(prop.equipmentVo.roleConditions);
         if(_loc62_ > 0)
         {
            _loc40_.appendText("(+" + _loc62_ + ")");
         }
         _loc33_ = Unify.sellPrice(prop.equipmentVo.price,position);
         _loc43_ = AttributeValue.getNameValues(_loc27_.tooltipGear());
         if(_loc43_.length == 0)
         {
            _loc43_ = AttributeValue.getNameValuesRange(_loc27_);
         }
         _loc74_ = 0;
         while(_loc74_ < _loc43_.length)
         {
            _loc85_ = _loc43_[_loc74_];
            _loc12_ = _loc15_ + 23 * (int(_loc74_ + 1));
            setTextField(_loc85_.name + _loc85_.sign + _loc85_.num,_loc55_,_loc12_,_loc8_);
            _loc74_++;
         }
         _loc46_ = _loc55_ + 23;
         _loc12_ = _loc27_.appendSpiritOrbs(setTextField,_loc55_,_loc12_);
         if(_loc27_.hasGemTooltip())
         {
            _loc12_ += 23;
            _loc24_ = setTextField("宝石加成",_loc55_,_loc12_,15553536);
            if(_loc27_.injectLevel > 0)
            {
               _loc24_.appendText("(淬灵" + _loc27_.injectLevel + ")");
            }
            if(_loc27_.extract.hasOwnProperty("level") && _loc27_.extract.level > 0)
            {
               _loc24_.appendText("(精炼" + _loc27_.extract.level + ")");
            }
            _loc74_ = 0;
            while(_loc74_ < _loc27_.inlayInfo.length)
            {
               _loc6_ = _loc27_.inlayInfo[_loc74_];
               _loc10_ = ItemVoManager.getIns().getPropVoById(_loc6_.id);
               if(_loc10_)
               {
                  _loc43_ = AttributeValue.getPropVoConfigValues(_loc6_.id);
                  _loc12_ += 23;
                  if(_loc43_.length > 1)
                  {
                     _loc34_ = "";
                     _loc71_ = 0;
                     while(_loc71_ < _loc43_.length)
                     {
                        _loc85_ = _loc43_[_loc71_];
                        _loc34_ += _loc85_.name + _loc85_.sign + _loc85_.num + " ";
                        _loc71_++;
                     }
                     _loc12_ += 23 * (_loc71_ + 1);
                     setTextField(_loc34_,_loc46_,_loc12_,15553536);
                  }
                  else
                  {
                     _loc85_ = _loc43_[0];
                     if(_loc85_.num < 1)
                     {
                        _loc85_.num = _loc85_.num * 100 + "%";
                     }
                     if(_loc27_.injectLevel > 0)
                     {
                        _loc85_.num += "+(" + AttributeValue.getEquInjectNumber(_loc27_,_loc85_.attributeName,_loc85_.num) + ")";
                     }
                     if(_loc27_.extract.hasOwnProperty("level") && _loc27_.extract.level > 0)
                     {
                        _loc85_.num += "+(" + AttributeValue.getEquExtractNumber(_loc27_,_loc85_.attributeName,_loc85_.num) + ")";
                     }
                     setTextField(_loc85_.name + _loc85_.sign + _loc85_.num,_loc46_,_loc12_,15553536);
                     _loc23_ = new TipsGemStone(_loc6_.id);
                     _loc23_.x = _loc55_;
                     _loc23_.y = _loc12_;
                     this.addChild(_loc23_);
                  }
               }
               _loc74_++;
            }
         }
         if(prop.equipmentVo.hole != "-1")
         {
            _loc20_ = prop.equipmentVo.hole.split(";");
            _loc69_ = _loc20_.length - _loc27_.inlayInfo.length;
            _loc74_ = 0;
            while(_loc74_ < _loc69_)
            {
               _loc12_ += 23;
               setTextField("未镶嵌宝石",_loc46_,_loc12_,7829367);
               _loc23_ = new TipsGemStone();
               _loc23_.x = _loc55_;
               _loc23_.y = _loc12_;
               this.addChild(_loc23_);
               _loc74_++;
            }
         }
         _loc12_ = _loc27_.appendSeal(setTextField,_loc55_,_loc12_);
         if(_loc27_.recast)
         {
            _loc17_ = _loc27_.recast;
            _loc69_ = Unify.objLength(_loc17_);
            if(_loc69_ > 0)
            {
               _loc49_ = setTextField("重铸加成",_loc55_,_loc12_ += 23,16723245);
               for(var _loc30_:String in _loc17_)
               {
                  _loc68_ = _loc17_[_loc30_];
                  _loc30_ = AttrManager.attributeToName(_loc30_) + "：" + _loc68_.add;
                  setTextField(_loc30_,_loc55_,_loc12_ += 23,16723245);
               }
            }
         }
         _loc61_ = prop.equipmentVo.skillId;
         _loc32_ = 15 - (_loc61_.length - 1) * 2;
         _loc74_ = 0;
         while(_loc74_ < _loc61_.length)
         {
            _loc31_ = int(_loc61_[_loc74_]);
            if(_loc31_ > 0)
            {
               _loc83_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc31_);
               _loc52_ = setTextField(_loc83_.name + ": " + _loc83_.describe,_loc55_,_loc12_ += 25,6579300,_loc32_);
               _loc12_ = _loc52_.y + _loc52_.height - 25;
            }
            _loc74_++;
         }
         if(_loc61_.length < 2 && prop.equipmentVo.describe)
         {
            _loc50_ = setTextField(prop.equipmentVo.describe,_loc55_,_loc12_ += 25,6233605);
            _loc12_ = _loc50_.y + _loc50_.height + 15;
         }
         else
         {
            _loc12_ += 35;
         }
         if(_loc12_ > 560)
         {
            _loc12_ = 560;
         }
         if(prop.equipmentVo.noShowSpirit == 1)
         {
            showPrice(prop,_loc33_,_loc12_,_loc8_);
         }
         background.height = _loc12_ + 50;
      }
      else if(prop.fashionVo)
      {
         _loc84_.text = ItemPart.getPartName(prop.fashionVo.part) + "·" + ItemPart.getRoleName(prop.fashionVo.roleConditions);
         _loc87_ = MaterialManager.getIns().getMovieClip("tips_line_bg");
         this.addChild(_loc87_);
         _loc87_.x = _loc64_;
         _loc87_.y = 90;
         setTextField("阶级：" + prop.fashionVo.getGradeName(),_loc64_ + 7,_loc15_,16777215);
         _loc15_ += 25;
         _loc87_ = MaterialManager.getIns().getMovieClip("tips_line_bg");
         _loc36_ = ItemVoManager.getIns().getConfigVoById(prop.fashionVo.originalFashionId) as FashionVo;
         _loc19_ = ItemVoManager.getIns().getConfigVoById(_loc27_.level,"FashionGrade") as FashionGradeVo;
         _loc45_ = ItemVoManager.getIns().getConfigVoById(_loc27_.level + 1,"FashionGrade") as FashionGradeVo;
         this.addChild(_loc87_);
         _loc87_.x = _loc64_;
         _loc87_.y = _loc15_;
         if(_loc27_.level > 0)
         {
            _loc60_.text = _loc19_.describe;
         }
         _loc56_ = prop.fashionVo.fashionGrade;
         _loc80_ = _loc27_.exp;
         _loc73_ = int(_loc45_[_loc56_]);
         _loc9_ = _loc27_.exp - _loc19_[_loc56_];
         _loc48_ = _loc73_ - _loc19_[_loc56_];
         _loc9_ = _loc9_ > 0 ? _loc9_ : 0;
         _loc48_ = _loc48_ > 0 ? _loc48_ : 0;
         if(_loc27_.level < CommonConfig.fashionRefineMaxLev)
         {
            _loc35_ = setTextField("合成进度：" + _loc9_ + "/" + _loc48_,_loc64_ + 7,_loc15_,16777215);
         }
         else
         {
            _loc35_ = setTextField("合成进度：满级",_loc64_ + 7,_loc15_,16777215);
         }
         _loc15_ += 25;
         _loc42_ = _loc80_ - _loc36_.fashionExp;
         _loc87_ = MaterialManager.getIns().getMovieClip("tips_line_bg");
         this.addChild(_loc87_);
         _loc87_.x = _loc64_;
         _loc87_.y = _loc15_;
         setTextField("额外合成值：" + _loc42_,_loc64_ + 7,_loc15_,16777215);
         if(_loc27_.getBaoZhuLevel() > 0)
         {
            _loc15_ += 25;
            _loc87_ = MaterialManager.getIns().getMovieClip("tips_line_bg");
            this.addChild(_loc87_);
            _loc87_.x = _loc64_;
            _loc87_.y = _loc15_;
            setTextField("时装宝珠等级：" + _loc27_.getBaoZhuLevel(),_loc64_ + 7,_loc15_,16777215);
         }
         _loc33_ = Unify.sellPrice(prop.fashionVo.price,position);
         _loc43_ = AttributeValue.getNameValues(_loc27_);
         _loc74_ = 0;
         while(_loc74_ < _loc43_.length)
         {
            _loc85_ = _loc43_[_loc74_];
            _loc12_ = _loc15_ + 25 * (int(_loc74_ + 1));
            setTextField(_loc85_.name + _loc85_.sign + _loc85_.num,_loc55_,_loc12_,6233605);
            _loc74_++;
         }
         if(prop.fashionVo.fashionSuitId > 0)
         {
            _loc79_ = new FashionSuitProperty(_loc27_,userVo);
            _loc79_.showSuit();
            _loc79_.x = _loc55_;
            _loc79_.y = _loc12_;
            _loc12_ += _loc79_.height;
            this.addChild(_loc79_);
         }
         _loc50_ = setTextField(prop.fashionVo.describe,_loc55_,_loc12_ += 25,6233605);
         _loc12_ = _loc50_.y + _loc50_.height + 5;
         if(position == "mall")
         {
            _loc65_ = "有效时间:" + prop.fashionVo.usefulLife + "天";
            setTextField(_loc65_,_loc55_,_loc12_,0,15);
         }
         else
         {
            _loc27_.updateStartTime();
            _loc29_ = AttributeValue.getFashionTime(_loc27_.startTime,_loc27_.expiredTime);
            setTextField(_loc29_.name + _loc29_.num,_loc55_,_loc12_,_loc29_.color,15);
         }
         _loc12_ += 25;
         setTextField("价值:" + prop.itemVo.exp + "合成值",_loc55_,_loc12_,0,15);
         _loc12_ += 10;
         background.height = _loc12_ + 25;
      }
      else if(prop.magicweaponVo)
      {
         _loc84_.text = ItemPart.getPartName(prop.magicweaponVo.part);
         _loc13_ = MaterialManager.getIns().getMovieClip("tips_level");
         _loc39_ = MaterialManager.getIns().getMovieClip("tips_growth_rate");
         _loc5_ = MaterialManager.getIns().getMovieClip("tips_five_elements");
         this.addChild(_loc13_);
         _loc13_.x = _loc64_;
         _loc13_.y = _loc12_;
         this.addChild(_loc39_);
         _loc39_.x = _loc64_;
         _loc39_.y = _loc12_ + 25;
         this.addChild(_loc5_);
         _loc5_.x = _loc64_;
         _loc5_.y = _loc12_ + 50;
         _loc62_ = _loc62_ == 0 ? 1 : _loc62_;
         setTextField("Lv." + _loc62_,_loc67_,_loc12_,16777215);
         _loc38_ = 1;
         if(_loc27_ != null)
         {
            if(_loc27_.fiveElementNames != "")
            {
               _loc38_ = _loc27_.growthRate;
               setTextField(_loc38_ + "",_loc67_ + 20,_loc12_ + 25,16777215);
               setTextField(_loc27_.fiveElementNames,_loc67_,_loc12_ + 50,16777215);
            }
            else
            {
               setTextField(prop.magicweaponVo.growthRate.split(";").join("~") + "",_loc67_ + 20,_loc12_ + 25,16777215);
               setTextField("?",65,_loc12_ + 50,16777215);
            }
         }
         _loc33_ = Unify.sellPrice(prop.magicweaponVo.price,position);
         _loc43_ = AttributeValue.getNameValues(_loc27_);
         _loc74_ = 0;
         while(_loc74_ < _loc43_.length)
         {
            _loc85_ = _loc43_[_loc74_];
            _loc12_ = 165 + 25 * _loc74_;
            setTextField(_loc85_.name + _loc85_.sign + _loc85_.num,_loc55_,_loc12_,_loc8_);
            _loc74_++;
         }
         _loc50_ = setTextField(prop.magicweaponVo.describe,_loc55_,_loc12_ += 25);
         _loc12_ = _loc50_.y + _loc50_.height + 10;
         background.height = _loc12_ + 20;
      }
      else if(prop.titleVo)
      {
         _loc84_.text = ItemPart.getPartName(prop.titleVo.part) + "·" + ItemPart.getRoleName(prop.titleVo.roleConditions);
         _loc43_ = AttributeValue.getNameValues(_loc27_);
         _loc74_ = 0;
         while(_loc74_ < _loc43_.length)
         {
            _loc85_ = _loc43_[_loc74_];
            _loc12_ = _loc15_ + 25 * _loc74_;
            _loc3_ = _loc85_.num;
            _loc22_ = prop.titleVo.showDataJson;
            if(_loc22_)
            {
               if(_loc22_[_loc85_.attrName])
               {
                  _loc3_ = _loc22_[_loc85_.attrName];
               }
            }
            setTextField(_loc85_.name + _loc85_.sign + _loc3_,_loc55_,_loc12_,_loc8_,15);
            _loc74_++;
         }
         if(prop.titleVo.series == 15)
         {
            _loc57_ = int(prop.titleVo.buffSceneIds[0]);
            _loc12_ += 25;
            _loc34_ = ItemVoManager.getIns().getConfigVoById(_loc57_,"BuffScene").describe;
            setTextField(_loc34_,_loc55_,_loc12_,_loc8_,15);
            _loc12_ += 25;
         }
         if(prop.titleVo.usefulLife > 0)
         {
            _loc12_ += 35;
            _loc27_.updateStartTime();
            _loc29_ = AttributeValue.getFashionTime(_loc27_.startTime,_loc27_.expiredTime);
            setTextField(_loc29_.name + _loc29_.num,_loc55_,_loc12_,_loc29_.color,15);
         }
         _loc50_ = setTextField(prop.titleVo.describe,_loc55_,_loc12_ += 35);
         _loc12_ = _loc50_.y + _loc50_.height + 20;
         background.height = _loc12_;
      }
      else if(prop.featherVo)
      {
         _loc84_.text = ItemPart.getPartName("feather") + "·" + ItemPart.getRoleName(0);
         _loc33_ = Unify.sellPrice(prop.featherVo.price,position);
         _loc43_ = AttributeValue.getNameValues(_loc27_);
         if(_loc43_.length == 0)
         {
            _loc13_ = MaterialManager.getIns().getMovieClip("tips_line_bg");
            this.addChild(_loc13_);
            _loc13_.x = _loc64_;
            _loc13_.y = _loc12_;
            setTextField("属性：可开启" + prop.featherVo.attributeNum + "种",_loc63_,_loc12_,16777215);
            _loc15_ += 25;
            _loc43_ = AttributeValue.getFeatherVoConfigValues(prop.featherVo);
         }
         _loc74_ = 0;
         while(_loc74_ < _loc43_.length)
         {
            _loc85_ = _loc43_[_loc74_];
            _loc12_ = _loc15_ + 25 * _loc74_;
            setTextField(_loc85_.name + _loc85_.sign + _loc85_.num,_loc55_,_loc12_,_loc8_);
            _loc74_++;
         }
         setTextField("战斗力：" + _loc27_.power,_loc55_,_loc12_ += 30,15553536);
         _loc50_ = setTextField(prop.featherVo.describe,_loc55_,_loc12_ += 30);
         _loc12_ = _loc50_.y + _loc50_.height + 20;
         background.height = _loc12_;
      }
      else if(prop.wingVo)
      {
         _loc2_ = "无";
         if(prop.itemVo.wingFacade > 0)
         {
            _loc2_ = ItemVoManager.getIns().getConfigVoById(prop.itemVo.wingFacade,"WingFacade").name;
         }
         _loc84_.text = ItemPart.getPartName("wing") + "·" + ItemPart.getRoleName(0);
         _loc13_ = MaterialManager.getIns().getMovieClip("tips_line_bg");
         this.addChild(_loc13_);
         _loc13_.x = _loc64_;
         _loc13_.y = _loc12_;
         setTextField("阶数：" + _loc62_,_loc63_,_loc12_,16777215);
         _loc12_ += 25;
         _loc13_ = MaterialManager.getIns().getMovieClip("tips_line_bg");
         this.addChild(_loc13_);
         _loc13_.x = _loc64_;
         _loc13_.y = _loc12_;
         setTextField("外观：" + _loc2_,_loc63_,_loc12_,16777215);
         _loc12_ += 25;
         _loc50_ = setTextField(prop.wingVo.describe,_loc55_,_loc12_ += 25);
         background.height = _loc12_ + 50;
      }
      else if(prop.fairyVo)
      {
         _loc84_.text = ItemPart.getPartName("fairy") + "·" + ItemPart.getRoleName(0);
         _loc62_ = _loc27_.step;
         _loc13_ = MaterialManager.getIns().getMovieClip("tips_line_bg");
         this.addChild(_loc13_);
         _loc13_.x = _loc64_;
         _loc13_.y = _loc12_;
         setTextField("阶数：" + _loc62_,_loc63_,_loc12_,16777215);
         _loc12_ += 25;
         _loc12_ = _loc12_ + 25;
         _loc50_ = setTextField(prop.fairyVo.describe,_loc55_,_loc12_ += 25);
         background.height = _loc12_ + 50;
      }
      else if(prop.skillVo)
      {
         background.width += 30;
         this.removeChild(_loc41_);
         this.removeChild(_loc7_);
         this.removeChild(_loc60_);
         this.removeChild(_loc84_);
         _loc12_ = 20;
         _loc85_ = prop.skillVo;
         this.removeChild(_loc40_);
         _loc40_ = setTextField(prop.Name,_loc55_,15,0,18,true);
         _loc40_.width = 200;
         if(prop.skillVo.hideLvInfo == 0 && prop.skillVo.level > 0 && prop.skillVo.skillType == 1)
         {
            setTextField("技能等级: " + Unify.getLevelFormat(prop.skillVo.level),_loc55_,_loc12_ += 25);
            setTextField("冷却时间: " + _loc85_.cd[prop.skillVo.level],_loc55_,_loc12_ += 25);
            setTextField("消耗魔法: " + _loc85_.consumeMP[prop.skillVo.level] + SkillModelManager.getIns().special(prop.skillVo,0),_loc55_,_loc12_ += 25);
         }
         _loc50_ = setTextField(prop.skillVo.describe,_loc55_,_loc12_ += 30,6233605);
         _loc12_ = _loc50_.y + _loc50_.height + 20;
         background.height = _loc12_;
      }
      else if(prop.mazePropVo)
      {
         _loc37_ = MazeDungeonManager.getIns().getMazePropVoByConfigById(prop.ID);
         if(position == "backpack" && _loc37_)
         {
            _loc40_.text = "Lv" + _loc37_.amount + _loc40_.text;
            _loc34_ = "";
            _loc43_ = _loc37_.description;
            if(!_loc43_)
            {
               _loc37_.UpdateProperty();
               _loc43_ = _loc37_.description;
            }
            _loc74_ = 0;
            while(_loc74_ < _loc43_.length)
            {
               _loc85_ = _loc43_[_loc74_];
               _loc34_ += _loc85_.des + "\n";
               _loc74_++;
            }
            _loc50_ = setTextField(_loc34_,_loc55_,_loc12_ += 10,6233605);
         }
         else
         {
            _loc50_ = setTextField(prop.mazePropVo.text,_loc55_,_loc12_ += 10,6233605);
         }
         _loc12_ = _loc50_.y + _loc50_.height + 20;
         background.height = _loc12_;
      }
      else if(prop.monsterCardVo)
      {
         _loc84_.text = prop.monsterCardVo.nameType;
         _loc87_ = MaterialManager.getIns().getMovieClip("tips_level");
         this.addChild(_loc87_);
         _loc87_.x = _loc64_;
         _loc87_.y = 90;
         setTextField(_loc27_.level + "星",_loc67_,90,16777215);
         _loc12_ += 25;
         _loc4_ = MaterialManager.getIns().getMovieClip("tips_cd_time");
         this.addChild(_loc4_);
         _loc4_.x = _loc64_;
         _loc4_.y = _loc12_;
         _loc21_ = Unify.vo(_loc27_.id + "_" + _loc27_.level,"MonsterCardLevel") as MonsterCardLevelVo;
         setTextField(_loc21_.cd + "秒",_loc67_,_loc12_,16777215);
         _loc12_ += 25;
         _loc25_ = String(MonsterRoleProxy.getConfigObjectById(_loc27_.id).cardTime).split(";");
         _loc14_ = prop.monsterCardVo.describe.replace("num",_loc25_[_loc27_.level - 1]);
         _loc50_ = setTextField(_loc14_,_loc55_,_loc12_ += 10,6233605);
         _loc12_ = _loc50_.y + _loc50_.height + 20;
         background.height = _loc12_;
      }
      else if(prop.runeVo)
      {
         _loc84_.text = ItemPart.getPartName("rune") + "·" + ItemPart.getRoleName(0);
         _loc33_ = Unify.sellPrice(prop.runeVo.price,position);
         _loc43_ = AttributeValue.getNameValues(_loc27_);
         if(_loc43_.length == 0)
         {
            _loc13_ = MaterialManager.getIns().getMovieClip("tips_line_bg");
            this.addChild(_loc13_);
            _loc13_.x = _loc64_;
            _loc13_.y = _loc12_;
            _loc43_ = AttributeValue.getFeatherVoConfigValues(prop.runeVo);
            _loc85_ = _loc43_[0];
            _loc74_ = int(String(_loc85_.num).split("~")[1]);
            _loc34_ = Unify.tip(652,_loc74_);
            setTextField(_loc34_,_loc63_,_loc12_,16777215);
            _loc15_ += 25;
            _loc74_ = 0;
            while(_loc74_ < _loc43_.length)
            {
               _loc85_ = _loc43_[_loc74_];
               _loc82_ = String(_loc85_.num).split("~");
               _loc85_.num = Math.round(_loc82_[0] * 0.25) + "~" + Math.round(_loc82_[1] * 0.75);
               _loc74_++;
            }
         }
         _loc74_ = 0;
         while(_loc74_ < _loc43_.length)
         {
            _loc85_ = _loc43_[_loc74_];
            _loc12_ = _loc15_ + 25 * _loc74_;
            setTextField(_loc85_.name + _loc85_.sign + _loc85_.num,_loc55_,_loc12_,_loc8_);
            _loc74_++;
         }
         setTextField("战斗力：" + getFightPower(_loc27_),_loc55_,_loc12_ += 30,15553536);
         _loc50_ = setTextField(prop.runeVo.describe,_loc55_,_loc12_ += 25);
         _loc12_ = _loc50_.y + _loc50_.height;
         showPrice(prop,_loc33_,_loc12_,_loc8_);
         background.height = _loc12_ + 50;
      }
      else if(prop.formationFlagVo)
      {
         _loc84_.text = prop.formationFlagVo.partName;
         _loc33_ = Unify.sellPrice(prop.formationFlagVo.price,position);
         _loc43_ = AttributeValue.getNameValues(_loc27_);
         if(_loc43_.length == 0)
         {
            _loc13_ = MaterialManager.getIns().getMovieClip("tips_line_bg");
            this.addChild(_loc13_);
            _loc13_.x = _loc64_;
            _loc13_.y = _loc12_;
            _loc43_ = AttributeValue.getFeatherVoConfigValues(prop.formationFlagVo);
            setTextField("属性：可开启" + prop.formationFlagVo.attributeNum + "种",_loc63_,_loc12_,16777215);
            _loc15_ += 25;
         }
         _loc74_ = 0;
         while(_loc74_ < _loc43_.length)
         {
            _loc85_ = _loc43_[_loc74_];
            _loc12_ = _loc15_ + 25 * _loc74_;
            setTextField(_loc85_.name + _loc85_.sign + _loc85_.num,_loc55_,_loc12_,_loc8_);
            _loc74_++;
         }
         setTextField("战斗力：" + getFightPower(_loc27_),_loc55_,_loc12_ += 30,15553536);
         _loc50_ = setTextField(prop.formationFlagVo.describe,_loc55_,_loc12_ += 25);
         _loc12_ = _loc50_.y + _loc50_.height + 20;
         background.height = _loc12_;
      }
      else if(prop.haloFacadeVo)
      {
         _loc84_.text = "光环外观";
         _loc33_ = Unify.sellPrice(1,position);
         _loc59_ = new ItemVo();
         _loc59_.buildFromObject(prop.haloFacadeVo.cloneToObject());
         _loc43_ = AttributeValue.getNameValues(_loc59_);
         _loc74_ = 0;
         while(_loc74_ < _loc43_.length)
         {
            _loc85_ = _loc43_[_loc74_];
            _loc12_ = _loc15_ + 25 * _loc74_;
            setTextField(_loc85_.name + _loc85_.sign + _loc85_.num,_loc55_,_loc12_,_loc8_);
            _loc74_++;
         }
         _loc50_ = setTextField("",_loc55_,_loc12_ += 25);
         _loc12_ = _loc50_.y + _loc50_.height + 20;
         background.height = _loc12_;
      }
      else if(prop.petElfVo)
      {
         background.width = 270;
         _loc84_.text = ItemPart.getPartName(prop.petElfVo.part);
         _loc1_ = ["","初阶","中阶"," 高阶"];
         _loc13_ = MaterialManager.getIns().getMovieClip("tips_line_bg");
         this.addChild(_loc13_);
         _loc13_.x = _loc64_;
         _loc13_.y = _loc12_;
         setTextField("品阶：" + _loc1_[prop.petElfVo.grade],_loc63_,_loc12_,16777215);
         _loc12_ += 25;
         _loc13_ = MaterialManager.getIns().getMovieClip("tips_line_bg");
         this.addChild(_loc13_);
         _loc13_.x = _loc64_;
         _loc13_.y = _loc12_;
         _loc66_ = Unify.vo(prop.petElfVo.refineType + "_" + prop.petElfVo.quality + "_" + _loc62_,"PetElfRefine");
         setTextField("等级：" + _loc66_.name,_loc63_,_loc12_,16777215);
         _loc15_ += 50;
         _loc28_ = prop.petElfVo;
         _loc26_ = Unify.vo(_loc28_.baseId,"PetElfAtt");
         _loc70_ = Unify.getPetElfItemVo(_loc28_,_loc27_.level);
         _loc43_ = AttributeValue.getNameValues(_loc70_);
         _loc86_ = _loc26_.tips.split(",");
         _loc47_ = [];
         _loc74_ = 0;
         while(_loc74_ < _loc86_.length)
         {
            _loc47_.push(_loc86_[_loc74_]);
            _loc74_ += 2;
         }
         AttributeValue.sortByAttrName(_loc43_,_loc47_);
         _loc81_ = 6233605;
         _loc74_ = 0;
         while(_loc74_ < _loc43_.length)
         {
            _loc85_ = _loc43_[_loc74_];
            _loc12_ = _loc15_ + 25 * _loc74_;
            _loc72_ = _loc86_.indexOf(_loc85_.attrName);
            _loc44_ = "";
            if(_loc72_ >= 0)
            {
               _loc44_ = _loc86_[_loc72_ + 1];
            }
            if(_loc27_[_loc85_.attrName] == 0)
            {
               _loc81_ = 7829367;
            }
            setTextField(_loc85_.name + _loc85_.sign + _loc85_.num + _loc44_,_loc55_,_loc12_,_loc81_);
            _loc74_++;
         }
         _loc15_ += 25 * (_loc74_ + 1);
         _loc58_ = new ItemVo();
         _loc81_ = 7829367;
         if(_loc28_.specialId > 0)
         {
            _loc53_ = Unify.vo(_loc28_.specialId,"PetElfAtt");
            _loc58_ = new ItemVo();
            _loc58_.buildFromObject(_loc53_.cloneToObject());
            _loc43_ = AttributeValue.getNameValues(_loc58_);
            if(_loc43_.length > 0)
            {
               _loc12_ += 25;
               setTextField(_loc53_.tips1,_loc55_,_loc12_,15553536);
               _loc12_ += 25;
               _loc74_ = 0;
               while(_loc74_ < _loc43_.length)
               {
                  _loc85_ = _loc43_[_loc74_];
                  _loc12_ = _loc15_ + 25 * _loc74_;
                  _loc81_ = 7829367;
                  if(_loc27_.petElfAtt && _loc27_.petElfAtt.special)
                  {
                     if(_loc27_.petElfAtt.special[_loc85_.attrName] > 0)
                     {
                        _loc81_ = 6233605;
                     }
                  }
                  setTextField(_loc85_.name + _loc85_.sign + _loc85_.num,_loc55_,_loc12_,_loc81_);
                  _loc74_++;
               }
            }
         }
         _loc31_ = -1;
         if(_loc28_.skills)
         {
            _loc31_ = int(_loc28_.skills.split(";")[0]);
         }
         else if(_loc28_.appearSkill)
         {
            _loc31_ = int(_loc28_.appearSkill.split(";")[0]);
         }
         if(_loc31_ > 0)
         {
            _loc83_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc31_);
            _loc88_ = TipsManager.selectColor("真灵技能","#ED5400") + "\n";
            _loc52_ = setTextField(_loc88_ + _loc83_.name + ": " + _loc83_.describe,_loc55_,_loc12_ += 25,6233605);
            _loc12_ = _loc52_.y + _loc52_.height - 25;
         }
         _loc50_ = setTextField(prop.petElfVo.describe,_loc55_,_loc12_ += 25);
         _loc12_ = _loc50_.y + _loc50_.height + 20;
         background.height = _loc12_;
      }
      else if(prop.petBattleFuLuVo)
      {
         _loc84_.text = prop.petBattleFuLuVo.nameType;
         _loc14_ = prop.petBattleFuLuVo.describe;
         _loc50_ = setTextField(_loc14_,_loc55_,_loc12_ += 10,6233605);
         _loc12_ = _loc50_.y + _loc50_.height + 20;
         background.height = _loc12_;
      }
      else if(prop.weaponSpiritVo)
      {
         _loc84_.text = "器灵";
         _loc27_.buildFromObject(prop.weaponSpiritVo.cloneToObject());
         _loc43_ = AttributeValue.getNameValues(_loc27_);
         _loc74_ = 0;
         while(_loc74_ < _loc43_.length)
         {
            _loc85_ = _loc43_[_loc74_];
            _loc12_ = _loc15_ + 25 * _loc74_;
            setTextField(_loc85_.name + _loc85_.sign + _loc85_.num,_loc55_,_loc12_,_loc8_);
            _loc74_++;
         }
         _loc14_ = "点击查看更多详细信息";
         _loc50_ = setTextField(_loc14_,_loc55_,_loc12_ += 25,6233605);
         _loc12_ = _loc50_.y + _loc50_.height + 20;
         background.height = _loc12_;
      }
      else if(prop.emojiVo)
      {
         _loc84_.text = prop.emojiVo.nameType;
         if(prop.emojiVo.cd > 0)
         {
            _loc4_ = MaterialManager.getIns().getMovieClip("tips_cd_time");
            this.addChild(_loc4_);
            _loc4_.x = _loc64_;
            _loc4_.y = _loc12_;
            setTextField(prop.emojiVo.cd + "秒",_loc67_,_loc12_,16777215);
            _loc12_ += 25;
            _loc15_ += 25;
         }
         _loc50_ = setTextField(prop.emojiVo.describe,_loc55_,_loc12_ += 25,6233605);
         _loc12_ = _loc50_.y + _loc50_.height + 20;
         background.height = _loc12_;
      }
      else
      {
         _loc40_.text += "未找到" + prop.ID;
      }
      if(background.height > 590)
      {
         background.height = 590 + 6;
      }
      this.newDispatchEvent("complete");
   }
   
   protected function getFightPower(param1:ItemVo) : int
   {
      return param1.power > 0 ? param1.power : FightPowerManager.getIns().getFightPowerByItemVo(param1);
   }
   
   private function showPrice(param1:Prop, param2:Number, param3:int, param4:uint) : void
   {
      var _loc5_:int = 0;
      var _loc6_:TextField = null;
      if(param2 > 0)
      {
         _loc5_ = 20;
         if(param1.data.YB)
         {
            _loc6_ = setTextField("价值: " + param1.data.YB + MallConst.moneyName,_loc5_,param3,param4);
         }
         else
         {
            _loc6_ = setTextField("价值: " + param2 + "灵魂",_loc5_,param3,param4);
         }
         if(param1.data.noMoney)
         {
            _loc6_.text = "";
         }
      }
   }
}

class BackpackTwoTips extends BasicTips
{
   
   protected var body:BackpackTips;
   
   protected var bag:BackpackTips;
   
   public function BackpackTwoTips(param1:Prop, param2:ItemVo)
   {
      var _loc3_:Prop = null;
      super();
      if(param2)
      {
         _loc3_ = new Prop(param2.id);
         _loc3_.itemVo = param2;
         body = new BackpackTips(_loc3_,"body",null);
         body.newAddEventListener("complete",onComplete);
         this.addChild(body);
      }
      bag = new BackpackTips(param1,"backpack",null);
      this.addChild(bag);
   }
   
   protected function onComplete(param1:MoonEvent) : void
   {
      bag.x = 257;
      var _loc2_:Bitmap = MaterialManager.getIns().getBitmap("zbz_icon");
      _loc2_.x = 235;
      _loc2_.y = 10;
      body.addChild(_loc2_);
   }
}
