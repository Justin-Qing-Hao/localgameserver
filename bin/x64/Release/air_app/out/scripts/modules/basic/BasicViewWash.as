package modules.basic
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.face.IData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.WashItemVo;
   import models.vo.players.ItemVo;
   import models.vo.wing.FeatherVo;
   import modules.abc.AttrManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropColor;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabButton;
   
   public class BasicViewWash extends BasicView implements IData
   {
      
      protected var txtMoney:TextField;
      
      protected var items:Array = [];
      
      protected var lock:Array = [];
      
      protected var qualitys:Array;
      
      protected var total:int = 6;
      
      protected var ownCount:int;
      
      protected var itemVo:ItemVo;
      
      protected var entityId:String;
      
      protected var configVo:WashItemVo;
      
      protected var index:int;
      
      protected var attrVips:Array = ["","","_VIP"];
      
      protected var color:String = "-1";
      
      protected var hasFilters:Boolean = true;
      
      public var money:int = 0;
      
      public function BasicViewWash(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc3_:TextField = null;
         var _loc1_:McTabButton = null;
         _loc4_ = 0;
         while(_loc4_ < total)
         {
            _loc2_ = addMovieClip("washItem1");
            _loc3_ = this.createTextField(5,6,194,21,"left",14,0,hasFilters);
            _loc3_.name = "txt";
            _loc2_.addChild(_loc3_);
            _loc1_ = new McTabButton();
            _loc1_.buttonmc = _loc2_["btnLock"];
            addMcBtnEvent(_loc1_);
            _loc2_.mcBtn = _loc1_;
            items.push(_loc2_);
            _loc4_++;
         }
         this.startRank();
         this.createTxt();
      }
      
      protected function createTxt() : void
      {
         txtMoney = TextManager.createTextMultiline(314,445,322,50,16,0);
         this.addChild(txtMoney);
      }
      
      protected function startRank() : void
      {
         Unify.displayRank(this.items,1,2,2,353,223);
      }
      
      protected function updateMoney() : void
      {
         this.updateText(index);
      }
      
      public function updateText(param1:int) : void
      {
         var _loc3_:int = 0;
         this.index = param1;
         if(!configVo)
         {
            return;
         }
         var _loc2_:int = 563 + param1;
         var _loc4_:Array = [];
         var _loc6_:String = "";
         if(param1 == 0)
         {
            _loc3_ = VipModelManager.getIns().freeFeatherResetNum;
            if(VipModelManager.getIns().vipVo.isFeatherResetKeep)
            {
               if(moduleName == "wing")
               {
                  _loc2_ = 1014;
               }
            }
         }
         else if(param1 == 1)
         {
            _loc3_ = configVo.washNum * (1 + this.lock.length);
         }
         else
         {
            _loc3_ = configVo.itemWashData.num * (1 + this.lock.length);
            _loc6_ = PropColor.getColorType(configVo.quality - 1).text;
         }
         money = _loc3_;
         _loc4_.push(_loc3_,_loc6_);
         var _loc5_:String = ItemVoManager.getIns().getTipReplaces(_loc2_,_loc4_);
         txtMoney.htmlText = TipsManager.align(_loc5_);
         this.updateAttr();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McTabButton = param1.currentTarget as McTabButton;
         var _loc3_:Object = MovieClip(_loc2_.buttonmc.parent).data.attr;
         if(_loc2_.currentPage == 1)
         {
            if(lock.length == ownCount - 1)
            {
               _loc2_.currentPage = 0;
               alert(80);
            }
            else
            {
               this.lock.push(_loc3_);
            }
         }
         else
         {
            this.lock.splice(this.lock.indexOf(_loc3_),1);
         }
         this.updateMoney();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:int = 0;
         itemVo = param1 as ItemVo;
         this.setConfigVo(itemVo.id);
         _loc3_ = 0;
         while(_loc3_ < total)
         {
            _loc2_ = this.items[_loc3_];
            _loc2_.visible = false;
            _loc2_.mcBtn.currentPage = 0;
            _loc3_++;
         }
         this.lock.length = 0;
         this.updateMoney();
      }
      
      protected function setConfigVo(param1:int) : void
      {
         configVo = Unify.vo(itemVo.id,"Feather") as FeatherVo;
      }
      
      public function updateAttr() : void
      {
         var _loc10_:MovieClip = null;
         var _loc3_:String = null;
         var _loc12_:Number = NaN;
         var _loc7_:String = null;
         var _loc11_:String = null;
         var _loc13_:String = null;
         var _loc6_:int = 0;
         var _loc5_:TextField = null;
         var _loc2_:String = null;
         if(!itemVo)
         {
            return;
         }
         var _loc1_:IIterator = AttrManager.iterator;
         var _loc8_:Array = [];
         var _loc9_:Array = [];
         var _loc4_:Array = [];
         qualitys = [];
         _loc1_.reset();
         entityId = itemVo.entityId;
         while(_loc1_.hasNext())
         {
            _loc3_ = String(_loc1_.next());
            _loc12_ = Number(itemVo[_loc3_]);
            if(_loc12_ > 0)
            {
               _loc9_.push(_loc3_);
               _loc7_ = AttrManager.attributeToName(_loc3_) + ": " + itemVo[_loc3_];
               _loc11_ = _loc3_ + attrVips[index];
               _loc13_ = configVo.hasOwnProperty(_loc11_) ? configVo[_loc11_] : configVo[_loc3_];
               _loc13_ = _loc13_.replace(";","~");
               _loc8_.push(_loc7_ + "（" + _loc13_ + "）");
               _loc4_.push(PropColor.getColorByValue(_loc3_,_loc12_));
               qualitys.push(PropColor.getColorByQuality(_loc3_,_loc12_));
            }
         }
         _loc6_ = 0;
         while(_loc6_ < _loc8_.length)
         {
            _loc10_ = this.items[_loc6_];
            _loc10_.visible = true;
            _loc5_ = _loc10_.getChildByName("txt") as TextField;
            _loc2_ = color != "-1" ? color : _loc4_[_loc6_];
            _loc5_.htmlText = TipsManager.selectColor(_loc8_[_loc6_],_loc2_);
            _loc10_.data = {
               "attr":_loc9_[_loc6_],
               "quality":qualitys[_loc6_]
            };
            _loc6_++;
         }
         ownCount = _loc8_.length;
      }
      
      public function updateItemVo(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc5_:int = 0;
         var _loc2_:Array = this.lock.concat();
         var _loc4_:ItemVo = new ItemVo();
         _loc4_.buildFromObject(param1);
         setData(_loc4_);
         _loc6_ = 0;
         while(_loc6_ < total)
         {
            _loc3_ = this.items[_loc6_];
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               if(_loc3_.visible && _loc3_.data.attr == _loc2_[_loc5_])
               {
                  _loc3_.mcBtn.currentPage = 1;
                  lock.push(_loc3_.data.attr);
               }
               _loc5_++;
            }
            _loc6_++;
         }
         this.updateMoney();
      }
      
      public function checkIsShowTips() : Boolean
      {
         var _loc4_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < total)
         {
            _loc1_ = this.items[_loc4_];
            if(_loc1_.visible)
            {
               _loc2_ = true;
               _loc3_ = 0;
               while(_loc3_ < lock.length)
               {
                  if(lock[_loc3_] == _loc1_.data.attr)
                  {
                     _loc2_ = false;
                     break;
                  }
                  _loc3_++;
               }
               if(_loc2_)
               {
                  if(qualitys[_loc4_] == configVo.quality)
                  {
                     return true;
                  }
               }
            }
            _loc4_++;
         }
         return false;
      }
      
      public function get washConfigVo() : WashItemVo
      {
         return configVo;
      }
      
      public function get param() : Object
      {
         return {
            "entityId":entityId,
            "lock":lock
         };
      }
      
      public function get itemWashData() : Object
      {
         return configVo.itemWashData;
      }
   }
}

