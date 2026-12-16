package modules.abc
{
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.ywxgame.face.IData;
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import models.vo.UserVO;
   import models.vo.pet.PetItemVo;
   import models.vo.pet.PetPerksVo;
   import modules.basic.BasicView;
   import org.moon.TipsManager;
   
   public class ResistView extends BasicView implements IData
   {
      
      private var resist1:MovieClip;
      
      private var resist2:MovieClip;
      
      private var roleVo:RoleConfigVO;
      
      private var dic:Object;
      
      private var newResists:Array = [];
      
      public function ResistView(param1:MovieClip = null)
      {
         super();
         if(param1)
         {
            this.mainPanel = param1;
            resist1 = param1["resist1"];
            resist2 = param1["resist2"];
         }
         setDic();
      }
      
      private function setDic() : void
      {
         dic = {
            "lightResist":"光",
            "darkResist":"暗",
            "waterResist":"水",
            "fireResist":"火",
            "woodResist":"木",
            "soilResist":"土",
            "windResist":"风",
            "rayResist":"雷"
         };
      }
      
      public function setData(param1:Object) : void
      {
         roleVo = param1 as RoleConfigVO;
         loadIcon();
         addEvent();
      }
      
      public function addPetSkillResist(param1:PetItemVo) : void
      {
         var _loc9_:Number = NaN;
         var _loc12_:String = null;
         var _loc6_:PetPerksVo = null;
         var _loc3_:Object = null;
         var _loc11_:Number = NaN;
         var _loc5_:String = null;
         var _loc4_:ResistMc = null;
         removeResist();
         var _loc2_:Object = {};
         if(param1.skill.passivity)
         {
            _loc2_ = param1.skill.passivity;
         }
         var _loc13_:Object = {};
         for(var _loc10_:String in dic)
         {
            if(roleVo[_loc10_] != "0")
            {
               _loc9_ = Number(roleVo[_loc10_]);
               if(_loc9_ != 0)
               {
                  _loc13_[_loc10_] = {
                     "data":_loc10_,
                     "value":_loc9_
                  };
               }
            }
         }
         for(var _loc8_:String in _loc2_)
         {
            _loc12_ = _loc8_ + "_" + _loc2_[_loc8_];
            _loc6_ = PetHorseManager.getIns().getSkillVoById(_loc12_) as PetPerksVo;
            if(dic.hasOwnProperty(_loc6_.attributeT1))
            {
               _loc11_ = Number(param1.petPerks[_loc6_.attributeT1]);
               if(!_loc13_.hasOwnProperty(_loc6_.attributeT1))
               {
                  _loc3_ = {
                     "data":_loc6_.attributeT1,
                     "value":_loc11_
                  };
                  _loc13_[_loc6_.attributeT1] = _loc3_;
               }
               else
               {
                  _loc3_ = _loc13_[_loc6_.attributeT1];
                  _loc3_.value += _loc11_;
               }
            }
         }
         var _loc14_:int = 3;
         var _loc7_:int = 0;
         for(_loc8_ in _loc13_)
         {
            _loc3_ = _loc13_[_loc8_];
            _loc10_ = _loc3_.data;
            if(_loc3_.value > 0)
            {
               _loc10_ += "Add.png";
            }
            else if(_loc3_.value < 0)
            {
               _loc10_ += "Remove.png";
            }
            if(_loc3_.value != 0)
            {
               _loc5_ = "resist/" + _loc10_;
               _loc4_ = new ResistMc();
               _loc4_.setData(_loc5_,_loc3_);
               _loc4_.addEventListener("mouseOver",onOver);
               mainPanel.addChild(_loc4_);
               newResists.push(_loc4_);
               _loc4_.x = _loc14_ + _loc7_++ * 40;
               _loc4_.y = 98;
            }
         }
      }
      
      private function removeResistByMc(param1:MovieClip) : void
      {
         param1.removeEventListener("mouseOver",onOver);
         param1.visible = false;
      }
      
      private function removeResist() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         removeResistByMc(resist1);
         removeResistByMc(resist2);
         var _loc2_:int = int(newResists.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = newResists[_loc3_];
            _loc1_.removeEventListener("mouseOver",onOver);
            mainPanel.removeChild(_loc1_);
            _loc3_++;
         }
         newResists.length = 0;
      }
      
      private function addEvent() : void
      {
         removeResistByMc(resist1);
         removeResistByMc(resist2);
         resist1.addEventListener("mouseOver",onOver);
         resist2.addEventListener("mouseOver",onOver);
         resist1.visible = true;
         resist2.visible = true;
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         var _loc5_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc5_.data == null)
         {
            return;
         }
         var _loc2_:String = "";
         var _loc4_:String = _loc5_.value;
         var _loc6_:Number = Number(_loc5_.value);
         var _loc3_:String = dic[_loc5_.data];
         if(_loc6_ > 0)
         {
            _loc6_ = Math.round(_loc6_ / (_loc6_ + 100) * 100);
            _loc2_ = _loc3_ + "属性抗性：" + _loc4_ + "<br>受到" + _loc3_ + "属性伤害减免：" + _loc6_ + "%";
         }
         else
         {
            _loc6_ = Math.abs(_loc6_);
            _loc2_ = _loc3_ + "属性抗性：" + _loc4_ + "<br>受到" + _loc3_ + "属性伤害增加：" + _loc6_ + "%";
         }
         TipsManager.getIns().showSimple(TipsManager.common(_loc2_),_loc5_);
      }
      
      private function loadIcon() : void
      {
         var url:String;
         var name:String;
         var num:Number;
         var curName1:String;
         var curName2:String;
         for(name in dic)
         {
            if(roleVo[name] != "0")
            {
               num = Number(roleVo[name]);
               if(num > 0)
               {
                  curName1 = name;
                  url = "resist/" + name + "Add.png";
                  resist1.value = roleVo[curName1];
                  resist1.data = curName1;
                  AssetManager.getIns().loadAsset(AssetsURL.getIconUrl(url),"pic",(function():*
                  {
                     var onComplete:Function;
                     return onComplete = function(... rest):void
                     {
                        var _loc2_:AssetItem = rest[0];
                        resist1.removeChildren();
                        resist1.addChild(_loc2_.bitmap);
                     };
                  })());
               }
               else if(num < 0)
               {
                  curName2 = name;
                  url = "resist/" + name + "Remove.png";
                  resist2.value = roleVo[curName2];
                  resist2.data = curName2;
                  AssetManager.getIns().loadAsset(AssetsURL.getIconUrl(url),"pic",(function():*
                  {
                     var onComplete:Function;
                     return onComplete = function(... rest):void
                     {
                        var _loc2_:AssetItem = rest[0];
                        resist2.removeChildren();
                        resist2.addChild(_loc2_.bitmap);
                     };
                  })());
               }
            }
         }
      }
      
      public function setResistTipsByUserVo(param1:UserVO) : String
      {
         var _loc3_:String = "";
         for(var _loc2_:String in dic)
         {
            _loc3_ += getTips(param1,_loc2_);
         }
         return _loc3_;
      }
      
      private function getTips(param1:UserVO, param2:String) : String
      {
         var _loc4_:Number = Number(param1["all" + param2]);
         var _loc5_:Number = Number(param1["all" + param2]);
         param2 = dic[param2];
         var _loc3_:String = "";
         _loc4_ = Math.round(_loc4_ * 100) / 100;
         if(_loc5_ > 0)
         {
            _loc5_ = Math.round(_loc5_ / (_loc5_ + 100) * 100);
            _loc3_ = param2 + "属性抗性：" + _loc4_ + "（受到" + param2 + "属性伤害减免：" + _loc5_ + "%）<br>";
         }
         else if(_loc5_ < 0)
         {
            _loc5_ = Math.abs(_loc5_);
            _loc3_ = param2 + "属性抗性：" + _loc4_ + "（受到" + param2 + "属性伤害增加：" + _loc5_ + "%）<br>";
         }
         return _loc3_;
      }
      
      override public function dispose() : void
      {
         if(resist1)
         {
            removeResist();
            resist1.removeEventListener("mouseOver",onOver);
            resist2.removeEventListener("mouseOver",onOver);
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import modules.utils.IconLoad;

class ResistMc extends MovieClip
{
   
   public var data:Object;
   
   public var value:Number;
   
   public function ResistMc()
   {
      super();
   }
   
   public function setData(param1:String, param2:Object) : void
   {
      this.data = param2.data;
      this.value = param2.value;
      var _loc3_:IconLoad = new IconLoad();
      _loc3_.load(_loc3_.getIconUrl(param1),0,0,0.5,0.5);
      this.addChild(_loc3_);
   }
}
