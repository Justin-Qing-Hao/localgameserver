package modules.mall.model
{
   import com.ywxgame.models.manager.ShopMallManager;
   import flash.utils.Dictionary;
   import localfix.LocalTopPolicy;
   import localfix.MallCatalog;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.proxys.RequestProxy;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import modules.mall.utils.MallConst;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class MallProxy extends RequestProxy
   {
      
      public static const NAME:String = "MallProxy";
      
      private var mallData:Dictionary;
      private var shelfIds:Object;
      
      public function MallProxy(param1:String = null, param2:Object = null)
      {
         super("MallProxy",param2);
         initData();
      }
      
      private function initData() : void
      {
         var _loc10_:MallVo = null;
         mallData = new Dictionary();
         shelfIds = {};
         var _loc5_:Array = [];
         var _loc9_:Array = [];
         var _loc3_:Array = [];
         var _loc8_:Array = [];
         var _loc6_:Array = [];
         var _loc7_:Array = [];
         var _loc2_:Array = [];
         var _loc1_:Array = [];
         mallData["btn_zc"] = _loc5_;
         mallData["btn_tj"] = _loc9_;
         mallData["btn_dj"] = _loc3_;
         mallData["btn_sz"] = _loc8_;
         mallData["btn_cw"] = _loc6_;
         mallData["btn_zk"] = _loc7_;
         mallData["btn_jr"] = _loc2_;
         mallData["btn_cb"] = _loc1_;
         var _loc4_:Object = ItemVoManager.getIns().getConfigData("Mall");
         // Local crafting supplies. Clone the permanent ticket item to retain the native Mall schema.
         if(LocalTopPolicy.isLocal() && _loc4_["3"] && !_loc4_["91001"])
         {
            var props:Object = ItemVoManager.getIns().getConfigData("Prop");
            var supplies:Array = [["91001","101002001","5",501],["91002","101003001","5",502],["91003","101004001","5",503],["91004","101002002","10",504],["91005","101003002","10",505],["91006","101004002","10",506],["91007","101002003","15",507],["91008","101003003","15",508],["91009","101004003","15",509],["91010","101002004","20",510],["91011","101003004","20",511],["91012","101004004","20",512],["91013","101002005","25",513],["91014","101003005","25",514],["91015","101004005","25",515],["91016","101002006","30",516],["91017","101003006","30",517],["91018","101004006","30",518],["91019","101101123","7200",519],["91020","101101166","20",520],["91021","101101183","1000",521],["91022","101101102","3000",522],["91023","101101103","3000",523],["91024","101101087","2000",524],["91025","101101155","1500",525],["91026","101101137","1000",526],["91027","101101134","500",527],["91028","101006402","20000",528],["91029","101101124","10000",529],["91030","101038001","500",530],["91031","101046011","10",531],["91032","101046012","10",532],["91033","101046013","10",533],["91034","101046014","10",534],["91035","101046015","10",535],["91036","101046016","10",536],["91037","101046017","10",537],["91038","101046018","10",538],["91039","101046019","10",539],["91040","101046020","10",540],["91041","101046001","10",541],["91042","101046002","10",542],["91043","101046003","10",543],["91044","101046005","4800",544],["91045","101046021","10",545],["91046","101046022","10",546],["91047","101046023","10",547],["91048","101046031","10",548],["91049","101046032","10",549],["91050","101046033","10",550],["91051","101046041","10",551],["91052","101046042","10",552],["91053","101046043","10",553],["91054","101046051","10",554],["91055","101046052","10",555],["91056","101046053","10",556],["91057","101046061","10",557],["91058","101046062","10",558],["91059","101046063","10",559],["91060","101046071","10",560],["91061","101046072","10",561],["91062","101046073","10",562],["91063","101046081","10",563],["91064","101046082","10",564],["91065","101046083","10",565],["91066","101046091","10",566],["91067","101046092","10",567],["91068","101046093","10",568],["91069","101046201","10",569],["91070","101046202","10",570],["91071","101046203","10",571],["91072","101020004","2000",572],["91073","101097248","4800",573],["91074","101097229","600",574],["91075","101097085","600",575],["91076","101097230","600",576],["91077","101030076","100",577],["91078","101030007","20",578],["91079","101030009","200",579],["91080","101030020","1200",580],["91081","101030037","3000",581],["91082","101030055","10000",582],["91083","101030079","16000",583],["91084","101030108","22000",584],["91085","101030017","20",585],["91086","101030018","200",586],["91087","101030021","1200",587],["91088","101030036","3000",588],["91089","101030071","10000",589],["91090","101030090","20000",590],["91091","101030111","30000",591]];
            for each(var spec:Array in supplies)
            {
               var listing:Object = {};
               for(var field:String in _loc4_["3"])
               {
                  listing[field] = _loc4_["3"][field];
               }
               listing.id = spec[0];
               listing.sell_subType = spec[1];
               listing.name = props[spec[1]].name;
               listing.consume_count = spec[2];
               listing.order = spec[3];
               listing.recommend = 0;
               listing.recommendOrder = 9999;
               listing.label = 0;
               _loc4_[listing.id] = listing;
            }
         }
         // Local shelf filter
         var hiddenGoods:Object = {"91001":true,"91002":true,"91003":true,"91004":true,"91005":true,"91006":true,"91007":true,"91008":true,"91009":true,"91010":true,"91011":true,"91012":true,"91013":true,"91014":true,"91015":true,"91016":true,"91017":true,"91018":true};
         for(var _loc11_:String in _loc4_)
         {
            if(LocalTopPolicy.isLocal() && hiddenGoods[_loc11_])
            {
               continue;
            }
            _loc10_ = new MallVo();
            _loc10_.buildFromObject(_loc4_[_loc11_]);
            shelfIds[String(_loc10_.id)] = true;
            if(showMall(_loc10_))
            {
               if(_loc10_.tabType == 1)
               {
                  _loc3_.push(_loc10_);
               }
               else if(_loc10_.tabType == 2)
               {
                  _loc8_.push(_loc10_);
               }
               else if(_loc10_.tabType == 3)
               {
                  _loc6_.push(_loc10_);
               }
               else if(_loc10_.tabType == 4)
               {
                  _loc5_.push(_loc10_);
               }
               else if(_loc10_.tabType == 5)
               {
                  _loc2_.push(_loc10_);
               }
               else if(_loc10_.tabType == 6)
               {
                  _loc1_.push(_loc10_);
               }
               if(_loc10_.recommend == 1)
               {
                  _loc9_.push(_loc10_);
               }
               if(_loc10_.discount > 0)
               {
                  _loc7_.push(_loc10_);
               }
            }
         }
         selectMallData(_loc9_,UserModelManager.getIns().playerUserVo1);
         selectMallData(_loc9_,UserModelManager.getIns().playerUserVo2);
         selectMallData(_loc7_,UserModelManager.getIns().playerUserVo1);
         selectMallData(_loc7_,UserModelManager.getIns().playerUserVo2);
         Unify.arraySortByParam(_loc3_,"order");
         Unify.arraySortByParam(_loc8_,"order");
         Unify.arraySortByParam(_loc6_,"order");
         Unify.arraySortByParam(_loc5_,"order");
         Unify.arraySortByParam(_loc9_,"recommendOrder");
         Unify.arraySortByParam(_loc7_,"order");
         Unify.arraySortByParam(_loc2_,"order");
         Unify.arraySortByParam(_loc1_,"order");
      }
      
      private function selectMallData(param1:Array, param2:UserVO) : void
      {
      }
      
      private function showMall(param1:MallVo) : Boolean
      {
         var _loc4_:int = param1.visibleAfterDungeonId;
         var _loc2_:int = param1.hideAfterDungeonId;
         var _loc3_:int = UserModelManager.getIns().playerUserVo1.level;
         if(ItemVoManager.getIns().isPassLevel(_loc2_))
         {
            return false;
         }
         if(_loc3_ < param1.showLevel)
         {
            return false;
         }
         if(_loc4_ > 0 && ItemVoManager.getIns().isPassLevel(_loc4_) == false)
         {
            return false;
         }
         var _loc5_:Boolean = DateModelManager.getIns().isTimeWithin(param1.shelfTime,param1.underTime);
         if(param1.shelfTime != "-1" && !_loc5_)
         {
            return false;
         }
         if(param1.vip > 0 && param1.vip > VipModelManager.getIns().vipLevel)
         {
            return false;
         }
         if(param1.mallType == 0 && !MallConst.isMall)
         {
            return false;
         }
         if(param1.mallType == 1 && MallConst.isMall)
         {
            return false;
         }
         return true;
      }
      
      public function getMallData(param1:String) : Array
      {
         return mallData[param1];
      }
      
      public function seekMall(param1:String) : Array
      {
         var _loc7_:int = 0;
         var _loc6_:MallVo = null;
         var _loc2_:RegExp = null;
         var _loc4_:Array = null;
         var _loc3_:Array = [];
         var _loc5_:Array = Unify.vos("Mall",false);
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc6_ = _loc5_[_loc7_];
            _loc2_ = null;
            _loc4_ = _loc6_.name.indexOf(param1 == null ? "" : param1) >= 0 ? [true] : [];
            if(_loc4_.length > 0)
            {
               if(shelfIds[String(_loc6_.id)] === true && showMall(_loc6_))
               {
                  _loc3_.push(_loc6_);
               }
            }
            _loc7_++;
         }
         selectMallData(_loc3_,UserModelManager.getIns().playerUserVo1);
         selectMallData(_loc3_,UserModelManager.getIns().playerUserVo2);
         return _loc3_;
      }
      
      public function buy(param1:Object) : void
      {
         var data:Object;
         var needNum:int;
         var ownNum:Number;
         var vo:MallVo;
         var count:int;
         var shopId:int;
         var tip:String;
         var unit:String;
         var isCanBuyTip:String;
         var sendBuy:*;
         if(!MallCatalog.purchaseAllowed(param1))
         {
            return;
         }
         data = param1;
         needNum = 0;
         ownNum = 0;
         vo = data.vo;
         count = int(data.count);
         shopId = vo.id;
         if(vo.consume_subType == "ticket")
         {
            needNum = int(vo.consume_count) * count;
            ownNum = Unify.ticket;
            tip = "点券不足";
            unit = "点券";
         }
         else if(vo.consume_subType == "spirit")
         {
            needNum = int(vo.consume_count) * count;
            ownNum = Unify.spirit;
            tip = "灵魂不足";
            unit = "灵魂";
         }
         else if(vo.consume_subType == "yuanbao")
         {
            needNum = int(vo.consume_count) * count;
            ownNum = Unify.yuanbao;
            tip = "元宝不足";
            unit = "元宝";
         }
         if(ownNum >= needNum)
         {
            sendBuy = function():void
            {
               tip = TipsManager.buy(needNum,unit,count * int(vo.sell_count),vo.name);
               againSure(0,tip,true).backFunction = (function():*
               {
                  var callFun:Function;
                  return callFun = function():void
                  {
                     sendMessage("scene.shopHandler.buyMall",buyBack,{
                        "shopId":shopId,
                        "count":count,
                        "money":vo.consume_count
                     });
                  };
               })();
            };
            isCanBuyTip = ShopMallManager.getIns().isCanBuy(vo);
            if(isCanBuyTip == "noBuy")
            {
               return;
            }
            if(isCanBuyTip == "")
            {
               sendBuy();
            }
            else
            {
               againSure(0,isCanBuyTip).backFunction = (function():*
               {
                  var callFun:Function;
                  return callFun = function():void
                  {
                     sendBuy();
                  };
               })();
            }
         }
         else
         {
            alert(0,tip);
         }
      }
      
      private function buyBack(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         ShopMallManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      public function buyFashion(param1:Object) : void
      {
         var vo:MallVo;
         var tip:String;
         var unit:String;
         var i:int;
         var data:Object = param1;
         var needNum:int = 0;
         var ownNum:Number = 0;
         var array:Array = data as Array;
         var shopIds:Array = [];
         var names:String = "";
         var money:Array = [];
         if(array.length == 0)
         {
            alert(0,"请选择好时装再购买");
            return;
         }
         i = 0;
         while(i < array.length)
         {
            vo = array[i];
            needNum += int(vo.consume_count);
            names += vo.name;
            shopIds.push(vo.id);
            money.push(vo.consume_count);
            if(i < array.length - 1)
            {
               names += ",";
            }
            i = i + 1;
         }
         if(vo.consume_subType == "ticket")
         {
            ownNum = Unify.ticket;
            tip = "点券不足";
            unit = "点券";
         }
         else if(vo.consume_subType == "spirit")
         {
            ownNum = Unify.spirit;
            tip = "灵魂不足";
            unit = "灵魂";
         }
         else if(vo.consume_subType == "yuanbao")
         {
            ownNum = Unify.yuanbao;
            tip = "元宝不足";
            unit = "元宝";
         }
         if(ownNum >= needNum)
         {
            tip = TipsManager.common("你确定花费");
            tip += TipsManager.selectColor(String(needNum),"#ed5400");
            tip += TipsManager.common(unit + "购买");
            tip += TipsManager.selectColor(names,"#000000");
            tip += TipsManager.common("吗？");
            againSure(0,tip,true).backFunction = (function():*
            {
               var callFun:Function;
               return callFun = function():void
               {
                  sendMessage("scene.shopHandler.batchBuyMall",buyFashionBack,{
                     "shopIds":shopIds,
                     "money":money
                  });
               };
            })();
         }
         else
         {
            alert(0,tip);
         }
      }
      
      private function buyFashionBack(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         trace(param1);
         var _loc2_:Object = {
            "consume":[],
            "give":[]
         };
         var _loc5_:Array = param1.result;
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc3_ = _loc5_[_loc4_];
            if(_loc3_.code == 200)
            {
               _loc2_.consume.push(_loc3_.consume[0]);
               _loc2_.give.push(_loc3_.give[0]);
            }
            else if(_loc3_.code == 500)
            {
               this.alert(0,_loc3_.error);
               return;
            }
            _loc4_++;
         }
         facade.sendNotification("CMD_CONSUME_ITEM",_loc2_);
         facade.sendNotification("CMD_GIVE_ITEM",_loc2_);
         facade.sendNotification("CMD_SHOW_ITEM",_loc2_);
         ShopMallManager.getIns().initData(_loc2_);
         facade.sendNotification("UPDATE_MONEY");
      }
   }
}

