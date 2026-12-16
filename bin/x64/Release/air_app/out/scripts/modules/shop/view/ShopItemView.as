package modules.shop.view
{
   import com.ywxgame.face.IData;
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.HWManager;
   import com.ywxgame.models.manager.HaloManager;
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.ShopVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.ItemType;
   import org.moon.event.MoonEvent;
   
   public class ShopItemView extends BasicViewNumPage implements IData, IUpdate
   {
      
      protected var datas:Array;
      
      protected var items:Array = [];
      
      protected var txtTicket:TextField;
      
      protected var txtSpirit:TextField;
      
      protected var txtItem:TextField;
      
      protected var bgTicket:MovieClip;
      
      protected var bgSpirit:MovieClip;
      
      protected var bgItem:MovieClip;
      
      protected var bgs:Array = [];
      
      protected var moneys:Array = [];
      
      protected var type:int;
      
      protected var shopType:int = -1;
      
      protected var btnAdd:SimpleButton;
      
      protected var tabbarView:TabbarView;
      
      protected var txtTips:TextField;
      
      public function ShopItemView()
      {
         super();
         onePageNum = 9;
      }
      
      override protected function render() : void
      {
         bgItem = addMovieClip("moneyBg",306,116);
         bgTicket = addMovieClip("moneyBg",489,116);
         bgSpirit = addMovieClip("moneyBg",672,116);
         txtTicket = createTextField(6,2,131,23,"left",16,6233605);
         txtSpirit = createTextField(6,2,141,23,"left",16,6233605);
         txtItem = createTextField(6,2,141,23,"left",16,6233605);
         bgTicket.addChild(txtTicket);
         bgSpirit.addChild(txtSpirit);
         bgItem.addChild(txtItem);
         txtTips = createTextField(90,120,131,23,"left",16,6233605);
         this.addChild(txtTips);
         createItem();
         Unify.hide(bgTicket,txtTicket,bgItem);
         this.tabbarView = new TabbarView(this);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ShopItem = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new ShopItem(this.moduleName,shopType);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,6,8,92,155);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      protected function onFastBuy(param1:MouseEvent) : void
      {
         if(type == 14)
         {
            fastBuyItem({
               "itemId":101022009,
               "backFun":updateMoney
            });
         }
      }
      
      public function setData(param1:Object) : void
      {
         this.datas = param1 as Array;
         this.tabbarView.setData(this.datas);
         createNumPageBar(datas.length,480,519);
      }
      
      public function setType(param1:int) : void
      {
         this.type = param1;
         this.tabbarView.setType(this.type);
         updateMoney();
      }
      
      public function updateIndex(param1:int) : void
      {
         this.tabbarView.updateIndex(param1);
      }
      
      public function updateLabel(param1:Array) : void
      {
         this.datas = param1;
         createNumPageBar(datas.length,460,519);
      }
      
      public function updateItem() : void
      {
         updateMoney();
         updateViewer(recordPage);
      }
      
      public function updateMoney() : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc5_:TextField = null;
         var _loc6_:Array = null;
         if(type >= 9001 && type <= 9003)
         {
            Unify.hide(bgTicket,bgItem);
            Unify.show(bgSpirit);
            txtTips.text = "";
            if(type == 9001)
            {
               txtSpirit.text = Unify.getMoneyName("spirit") + Unify.spirit;
            }
            else if(type == 9002)
            {
               txtSpirit.text = getNameAndNumById(101026001);
            }
            else
            {
               txtSpirit.text = getNameAndNumById(101022016);
               txtTicket.text = getNameAndNumById(101006401);
               txtItem.text = getNameAndNumById(101006303);
               Unify.show(bgTicket,bgItem);
            }
            return;
         }
         txtTicket.text = Unify.getMoneyName("ticket") + Unify.ticket;
         txtSpirit.text = Unify.getMoneyName("spirit") + Unify.spirit;
         var _loc1_:int = 0;
         if(type == 6)
         {
            Unify.show(bgTicket,txtTicket);
         }
         else if(type == 1 || type == 13)
         {
            Unify.show(bgTicket,txtTicket);
            txtTicket.text = Unify.getMoneyName("unionMoney") + UnionManager.getIns().unionMoney;
            txtSpirit.text = getNameAndNumById(101029002);
         }
         else if(type == 4)
         {
            Unify.show(bgTicket,txtTicket);
            txtTicket.text = getNameAndNumById(101023011);
            txtSpirit.text = Unify.getMoneyName("arenaMoney") + Unify.arenaMoney;
         }
         else if(type == 9)
         {
            Unify.show(bgTicket,txtTicket);
            txtTicket.text = Unify.getMoneyName("petArenaMoney") + Unify.petArenaMoney;
            txtSpirit.text = getNameAndNumById(101022014);
         }
         else if(type == 23)
         {
            txtSpirit.text = getNameAndNumById(101022016);
         }
         else if(type == 11)
         {
            txtSpirit.text = Unify.getMoneyName("rechargeMoney") + Unify.rechargeMoney;
            this.createTitleText(90,118,10,"",935,"left",16);
         }
         else if(type == 12)
         {
            txtSpirit.text = Unify.getMoneyName("yuanxiaoMoney") + Unify.yuanxiaoMoney;
         }
         else if(type == 24)
         {
            Unify.show(bgTicket,txtTicket);
            txtSpirit.text = Unify.getMoneyName("trialStone") + Unify.trialStone;
            txtTicket.text = Unify.getMoneyName("lingyu") + Unify.lingyu;
         }
         else if(type == 15)
         {
            txtSpirit.text = Unify.getMoneyName("workersMoney") + Unify.workersMoney;
         }
         else if(type == 44)
         {
            txtSpirit.text = Unify.getMoneyName("gutou") + Unify.player.gutou;
         }
         else if(type == 42)
         {
            txtSpirit.text = Unify.getMoneyName("petBtlMoney") + Unify.petBtlM;
         }
         else if(type == 22)
         {
            txtSpirit.text = Unify.getMoneyName("dailyTaskMoney") + Unify.dailyTaskMoney;
         }
         else if(type == 26)
         {
            txtSpirit.text = Unify.getMoneyName("jingshu") + Unify.jingshu;
         }
         else if(type == 32)
         {
            Unify.show(bgTicket,txtTicket);
            txtSpirit.text = Unify.getMoneyName("haloMoney") + HaloManager.getIns().haloMoney;
            this.createTitleText(90,118,10,"",915,"left",16);
         }
         else if(type == 30)
         {
            Unify.show(bgTicket,txtTicket);
            txtTicket.text = Unify.getMoneyName("teacherMoney") + Unify.teacherMoney;
            txtSpirit.text = Unify.getMoneyName("studentMoney") + Unify.studentMoney;
         }
         else if(type == 31)
         {
            Unify.show(bgTicket,txtTicket);
            txtSpirit.text = getNameAndNumById(101022035);
            txtTicket.text = getNameAndNumById(101022036);
         }
         else if(type == 37)
         {
            Unify.hide(bgTicket,bgSpirit);
            _loc2_ = [101022051,101022052,101022053];
            _loc4_ = int(_loc2_.length);
            this.createMoneyBg(_loc4_);
            this.createMmoney(_loc2_);
            _loc7_ = 0;
            while(_loc7_ < _loc4_)
            {
               _loc3_ = bgs[_loc7_];
               _loc5_ = _loc3_.getChildByName("txt") as TextField;
               _loc5_.text = this.moneys[_loc7_];
               _loc7_++;
            }
         }
         else if(type == 10)
         {
            Unify.hide(bgTicket,bgSpirit);
            _loc4_ = 4;
            this.createMoneyBg(_loc4_);
            this.createMmoney([101022005,101022006,"arenaMoney","ticket"]);
            _loc7_ = 0;
            while(_loc7_ < _loc4_)
            {
               _loc3_ = bgs[_loc7_];
               _loc5_ = _loc3_.getChildByName("txt") as TextField;
               _loc5_.text = this.moneys[_loc7_];
               _loc7_++;
            }
         }
         else if(type == 28)
         {
            txtSpirit.text = getNameAndNumById(HWManager.getIns().changeId);
            if(HWManager.getIns().changeId_1 != -1)
            {
               Unify.show(bgTicket,txtTicket);
               txtTicket.text = getNameAndNumById(HWManager.getIns().changeId_1);
            }
         }
         else if(type == 39)
         {
            txtSpirit.text = getNameAndNumById(101048126);
            Unify.show(bgTicket,txtTicket);
         }
         else if(type == 45)
         {
            txtSpirit.text = getNameAndNumById(101048077);
            Unify.show(bgTicket,txtTicket);
         }
         else if(type == 0)
         {
            txtTicket.text = getNameAndNumById(101006401);
            txtItem.text = getNameAndNumById(101006303);
            Unify.show(bgTicket,txtTicket,bgItem);
         }
         else
         {
            if(type == 2)
            {
               _loc1_ = 101022002;
            }
            else if(type == 5)
            {
               _loc1_ = 101026001;
            }
            else if(type == 7)
            {
               _loc1_ = CommonConfig.activityShopItemId;
            }
            else if(type == 14)
            {
               _loc1_ = 101022009;
            }
            else if(type == 16)
            {
               _loc1_ = 101022010;
            }
            else if(type == 19)
            {
               _loc1_ = 101022011;
            }
            else if(type == 21)
            {
               _loc1_ = 101022013;
            }
            else if(type == 25)
            {
               _loc1_ = 101040011;
               Unify.show(bgSpirit,txtSpirit);
            }
            else if(type == 27)
            {
               _loc1_ = HWManager.getIns().prevChangeId;
            }
            else if(type == 29)
            {
               _loc1_ = 101022022;
            }
            else if(type == 38)
            {
               _loc1_ = 101048052;
            }
            else if(type == 41)
            {
               _loc1_ = 101022076;
            }
            else if(type == 34)
            {
               Unify.show(bgTicket,txtTicket);
               txtTicket.text = getNameAndNumById(101022042);
               _loc1_ = 101022041;
            }
            else if(type == 35)
            {
               Unify.hide(bgTicket,bgSpirit);
               _loc6_ = [101721001,101721002];
               _loc4_ = int(_loc6_.length);
               this.createMoneyBg(_loc4_);
               this.createMmoney(_loc6_);
               _loc7_ = 0;
               while(_loc7_ < _loc4_)
               {
                  _loc3_ = bgs[_loc7_];
                  _loc5_ = _loc3_.getChildByName("txt") as TextField;
                  _loc5_.text = this.moneys[_loc7_];
                  _loc7_++;
               }
            }
            else if(type == 36)
            {
               txtSpirit.text = ItemType.getMoneyName("petJingcaiPoint") + "：" + Unify.petJingcaiPoint;
               txtTips.text = Unify.tip(1003);
            }
            if(_loc1_ > 0)
            {
               txtSpirit.text = getNameAndNumById(_loc1_);
               if(txtSpirit.text == "")
               {
                  txtSpirit.text = "万妖碎片：0";
               }
            }
         }
         if(type == 14)
         {
            btnAdd = MaterialManager.getIns().getSimpleButton("btn_add");
            this.addChild(btnAdd);
            btnAdd.x = 824;
            btnAdd.y = 118;
            btnAdd.addEventListener("click",onFastBuy);
         }
      }
      
      private function createMmoney(param1:Array) : void
      {
         moneys.length = 0;
         for each(var _loc2_:String in param1)
         {
            switch(_loc2_)
            {
               case "ticket":
                  moneys.push(Unify.getMoneyName("ticket") + Unify.ticket);
                  break;
               case "spirit":
                  moneys.push(Unify.getMoneyName("spirit") + Unify.spirit);
                  break;
               case "arenaMoney":
                  moneys.push(Unify.getMoneyName("arenaMoney") + Unify.arenaMoney);
                  break;
               default:
                  moneys.push(getNameAndNumById(int(_loc2_)));
            }
         }
      }
      
      private function createMoneyBg(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc3_:TextField = null;
         if(bgs.length == 0)
         {
            _loc4_ = 0;
            while(_loc4_ < param1)
            {
               _loc2_ = addMovieClip("moneyBg",0,0);
               _loc3_ = createTextField(6,2,131,23,"left",16,6233605);
               _loc3_.name = "txt";
               _loc2_.addChild(_loc3_);
               bgs.push(_loc2_);
               _loc4_++;
            }
         }
         Unify.displayRank(bgs,bgs.length,10,10,88,115);
      }
      
      protected function getNameAndNumById(param1:int) : String
      {
         return Unify.getNameAndNumById(param1);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc2_:ShopItem = null;
         var _loc5_:ShopVo = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = _loc4_ + param1 * onePageNum;
            if(_loc3_ < datas.length)
            {
               _loc5_ = datas[_loc3_];
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(_loc5_);
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         if(btnAdd)
         {
            btnAdd.removeEventListener("click",onFastBuy);
            btnAdd = null;
         }
         super.dispose();
      }
   }
}

