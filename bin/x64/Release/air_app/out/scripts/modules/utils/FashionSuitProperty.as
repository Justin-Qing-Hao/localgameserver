package modules.utils
{
   import flash.text.TextField;
   import models.vo.UserVO;
   import models.vo.module.FashionSuitVo;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.abc.AttrManager;
   import modules.basic.BasicView;
   import modules.fashion.model.FashionProxy;
   import org.moon.TextManager;
   
   public class FashionSuitProperty extends BasicView
   {
      
      private var currItemVo:ItemVo;
      
      private var currSuitId:int;
      
      private var itemVos:Vector.<ItemVo>;
      
      private var suitVo:FashionSuitVo;
      
      private var suitItemVo:ItemVo;
      
      private var txtHeight:Number = 0;
      
      private var count:int = 0;
      
      private var attrNames:Array = [];
      
      private var attrValues:Array = [];
      
      private var attrOpens:Array = [];
      
      private var _userVo:UserVO;
      
      public function FashionSuitProperty(param1:ItemVo, param2:UserVO = null)
      {
         this.currItemVo = param1;
         _userVo = param2 == null ? userVo : param2;
         initData();
         super();
      }
      
      private function initData() : void
      {
         var _loc1_:FashionVo = ItemVoManager.getIns().getConfigVoById(currItemVo.id) as FashionVo;
         currSuitId = _loc1_.fashionSuitId;
         if(currSuitId > 0)
         {
            suitVo = ItemVoManager.getIns().getConfigVoById(currSuitId,"FashionSuit") as FashionSuitVo;
         }
      }
      
      override protected function initialization() : void
      {
         var _loc8_:ItemVo = null;
         var _loc10_:int = 0;
         var _loc9_:FashionVo = null;
         var _loc5_:Array = null;
         var _loc4_:Array = null;
         var _loc1_:Array = null;
         var _loc7_:Object = null;
         var _loc6_:Number = NaN;
         if(suitVo == null)
         {
            return;
         }
         itemVos = _userVo.equipments.fashions;
         var _loc2_:Boolean = false;
         var _loc3_:Array = [];
         _loc10_ = 0;
         while(_loc10_ < itemVos.length)
         {
            _loc8_ = itemVos[_loc10_];
            _loc9_ = ItemVoManager.getIns().getConfigVoById(_loc8_.id) as FashionVo;
            _loc3_.push(_loc9_.fashionSuitId);
            if(currItemVo.entityId == _loc8_.entityId)
            {
               _loc2_ = true;
            }
            _loc10_++;
         }
         if(_loc2_ && _loc3_.length > 1)
         {
            _loc10_ = 0;
            while(_loc10_ < _loc3_.length)
            {
               if(currSuitId == _loc3_[_loc10_])
               {
                  count = count + 1;
               }
               _loc10_++;
            }
            if(count > 1)
            {
               suitItemVo = new ItemVo();
               _loc5_ = suitVo.fashionNum.split(";");
               _loc4_ = suitVo.attr.split(";");
               _loc1_ = suitVo.value.split(";");
               if(count == _loc5_[0])
               {
                  attrNames = _loc4_[0].split(",");
                  attrValues = _loc1_[0].split(",");
               }
               else
               {
                  attrNames = _loc4_[0].split(",");
                  attrValues = _loc1_[0].split(",");
                  attrNames = attrNames.concat(_loc4_[1].split(","));
                  attrValues = attrValues.concat(_loc1_[1].split(","));
               }
               _loc7_ = {};
               _loc10_ = 0;
               while(_loc10_ < attrNames.length)
               {
                  _loc6_ = Number(attrValues[_loc10_]);
                  _loc7_[attrNames[_loc10_]] = _loc6_ + getBaozhu(_loc6_);
                  _loc10_++;
               }
               suitItemVo.buildFromObject(_loc7_);
               suitItemVo.part = "suit";
               suitItemVo.entityId = "fashion" + "suit";
               suitItemVo.id = -1;
            }
         }
      }
      
      protected function setTextField(param1:String, param2:Number = 0, param3:Number = 0, param4:uint = 6233605, param5:int = 16, param6:Boolean = true, param7:Boolean = false) : TextField
      {
         var _loc8_:TextField = TextManager.createTextField(param2,param3,100,20,"left",param5,param4,param7);
         _loc8_.text = param1;
         this.addChild(_loc8_);
         return _loc8_;
      }
      
      private function setAttr() : void
      {
         var _loc6_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:Array = suitVo.fashionNum.split(";");
         var _loc3_:Array = suitVo.attr.split(";");
         var _loc1_:Array = suitVo.value.split(";");
         attrNames = _loc3_[0].split(",");
         attrValues = _loc1_[0].split(",");
         attrNames = attrNames.concat(_loc3_[1].split(","));
         attrValues = attrValues.concat(_loc1_[1].split(","));
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc2_ = _loc3_[_loc6_].split(",");
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               attrOpens.push(_loc4_[_loc6_]);
               _loc5_++;
            }
            _loc6_++;
         }
      }
      
      public function showSuit() : void
      {
         var _loc11_:int = 0;
         var _loc1_:int = 0;
         var _loc6_:String = null;
         var _loc4_:* = 0;
         var _loc10_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc7_:String = null;
         if(suitVo == null)
         {
            return;
         }
         setAttr();
         count = 0;
         var _loc2_:TextField = setTextField("",0,txtHeight = txtHeight + 25);
         var _loc5_:Array = suitVo.relateFashionId.split(";");
         _loc11_ = 0;
         while(_loc11_ < _loc5_.length)
         {
            _loc1_ = int(_loc5_[_loc11_]);
            _loc6_ = ItemVoManager.getIns().getPropName(_loc1_);
            _loc4_ = 12816490;
            _loc10_ = 0;
            while(_loc10_ < itemVos.length)
            {
               if(_loc1_ == itemVos[_loc10_].id)
               {
                  _loc4_ = 15478174;
                  count = count + 1;
                  break;
               }
               _loc10_++;
            }
            setTextField(_loc6_,0,txtHeight = txtHeight + 25,_loc4_);
            _loc11_++;
         }
         _loc2_.text = suitVo.name + "(" + count + "/3)";
         _loc11_ = 0;
         while(_loc11_ < attrNames.length)
         {
            _loc3_ = int(attrOpens[_loc11_]);
            _loc4_ = 12816490;
            if(count >= _loc3_)
            {
               _loc4_ = 15478174;
            }
            _loc9_ = Number(attrValues[_loc11_]);
            _loc8_ = getBaozhu(_loc9_);
            if(bzLevel == 0)
            {
               _loc7_ = AttrManager.attributeToName(attrNames[_loc11_]) + ":" + _loc9_ + "(" + _loc3_ + "件套装激活)";
            }
            else
            {
               _loc7_ = AttrManager.attributeToName(attrNames[_loc11_]) + ":" + _loc9_ + "+(" + _loc8_ + ")" + "(" + _loc3_ + "件激活)";
            }
            setTextField(_loc7_,0,txtHeight = txtHeight + 25,_loc4_);
            _loc11_++;
         }
      }
      
      public function get bzLevel() : int
      {
         if(_userVo.baoZhu)
         {
            return _userVo.baoZhu.lv || 0;
         }
         return 0;
      }
      
      public function getBaozhu(param1:Number) : Number
      {
         var _loc2_:Number = Number(FashionProxy.FasExtVo.suitAtt[bzLevel]);
         return Unify.round(param1 * _loc2_);
      }
      
      public function getSuitItemVo() : ItemVo
      {
         return suitItemVo;
      }
   }
}

