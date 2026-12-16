package modules.petWorldCup.view
{
   import com.ywxgame.models.manager.PwcManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.ArrayManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class PwcGuessView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var ranks:Array;
      
      protected var tabBarView:McTabBarView;
      
      protected var select:int = 0;
      
      public function PwcGuessView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("guessPanel");
         super.render();
         createItem();
         setData();
         var _loc1_:String = PwcManager.getIns().timeLayout(0);
         _loc1_ = Unify.tip(876,_loc1_);
         this.createTitleText(704,542,200,_loc1_,0,"right",16,0);
         if(PwcManager.getIns().helpVo.area == 1)
         {
            this.hide("tabbar");
         }
         else
         {
            tabBarView = new McTabBarView(this.getMc("tabbar"));
            tabBarView.newAddEventListener("change",onTabHandler);
         }
      }
      
      protected function onTabHandler(param1:MoonEvent) : void
      {
         select = int(param1.data);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemRank = null;
         onePageNum = 8;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new ItemRank(this,this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,22,170);
         Unify.hide(items);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         _loc2_["select"] = select;
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData() : void
      {
         var _loc2_:int = 0;
         ranks = ArrayManager.getIns().getRandomArrayByArray(PwcManager.getIns().guessList);
         total = ranks.length;
         var _loc1_:Object = PwcManager.getIns().myGuessData;
         if(_loc1_)
         {
            _loc2_ = ranks.indexOf(_loc1_);
            if(_loc2_ >= 0)
            {
               ranks.unshift(ranks.splice(_loc2_,1)[0]);
            }
            else
            {
               new Error("数组中未找到竟猜者的rid");
            }
         }
         createNumPageBar(total,477,540);
         updateItem();
      }
      
      public function updateItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:ItemRank = null;
         Unify.hide(items);
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = getArrayIndex(_loc3_);
            _loc1_ = items[_loc3_];
            if(_loc2_ < total)
            {
               _loc1_.visible = true;
               _loc1_.setData(ranks[_loc2_]);
            }
            _loc3_++;
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         updateItem();
      }
      
      override public function dispose() : void
      {
         ranks = null;
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.PetHorseManager;
import com.ywxgame.models.manager.PwcManager;
import flash.display.MovieClip;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.geom.Rectangle;
import flash.text.TextField;
import modules.basic.BasicHelp;
import modules.basic.BasicListItem;
import modules.basic.BasicViewNumPageArrowNoText;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McTabBar;

class ItemRank extends BasicListItem
{
   
   private var txtNum:TextField;
   
   private var txtReward:TextField;
   
   private var txtPower:TextField;
   
   private var data:Object;
   
   private var icon:MovieClip;
   
   public function ItemRank(param1:Sprite, param2:String)
   {
      super(param1,0,0,param2);
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("guessItem");
      txtName = this.createTextField(50,14,125,23,"left");
      txtPower = this.createTextField(370,14,67,23,"center");
      txtNum = this.createTextField(519,14,67,23,"center");
      txtReward = this.createTextField(641,14,125,23,"center");
      this.addBtnEventByName("btn");
      this.hide("icon");
      help = new BasicHelp(mainPanel);
      help.tip.addRectEvent("1",new Rectangle(208,7,111,36),0,"1");
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc9_:Object = null;
      var _loc8_:Array = null;
      var _loc3_:Number = NaN;
      var _loc10_:int = 0;
      var _loc6_:Object = null;
      var _loc7_:MovieClip = null;
      var _loc2_:int = 0;
      var _loc5_:int = 0;
      var _loc4_:Object = null;
      if(param1 != null)
      {
         this.data = param1;
         _loc9_ = param1.data;
         _loc8_ = _loc9_.pets;
         _loc3_ = 0;
         _loc10_ = 0;
         while(_loc10_ < _loc8_.length)
         {
            _loc6_ = _loc8_[_loc10_];
            _loc7_ = mainPanel["p" + (int(_loc10_ + 1))];
            _loc7_.head.removeChildren();
            _loc2_ = int(_loc6_.facadeId || 0);
            _loc3_ += _loc6_.fightPower;
            if(_loc2_ > 0)
            {
               _loc5_ = PetHorseManager.getIns().getResourceId(_loc2_,_loc6_.sex);
               getPetHeadByRid(_loc7_.head,_loc5_);
            }
            else
            {
               getPetHead(_loc7_.head,_loc6_.id,_loc6_.sex);
            }
            _loc10_++;
         }
         txtPower.text = String(_loc3_);
         txtName.text = _loc9_.name;
         txtNum.text = _loc9_.guessCnt;
         txtReward.text = PwcManager.getIns().helpVo.guessShow;
         _loc7_ = mainPanel["role"];
         _loc7_.head.removeChildren();
         getRoleHead(_loc7_.head,_loc9_.charId);
         _loc4_ = PwcManager.getIns().myGuessData;
         if(_loc4_ != null)
         {
            this.hide("btn");
            if(param1 == _loc4_)
            {
               this.show("icon");
            }
            else
            {
               this.hide("icon");
            }
         }
         help.tip.updateTip("1",PwcManager.getIns().getTips(param1));
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var e:MouseEvent = param1;
      var tip:String = Unify.tip(877,data.data.name);
      againSure(0,tip).backFunction = (function():*
      {
         var sureHandler:Function;
         return sureHandler = function():void
         {
            newDispatchEvent("event-click",{"rid":data.rid});
         };
      })();
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn");
      help.dispose();
      help = null;
      super.dispose();
   }
}

class McTabBarView extends BasicViewNumPageArrowNoText
{
   
   private var tabbar:McTabBar;
   
   public function McTabBarView(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.setVosData([]);
   }
   
   override protected function setVosData(param1:Array) : void
   {
      var _loc5_:int = 0;
      var _loc3_:String = null;
      var _loc4_:TextField = null;
      this.total = 16;
      onePageNum = 8;
      var _loc2_:Array = [];
      _loc5_ = 0;
      while(_loc5_ < onePageNum)
      {
         _loc3_ = "b_" + _loc5_;
         _loc2_.push(_loc3_);
         _loc4_ = this.createTextField(10,4,42,23);
         _loc4_.name = "txt";
         this.getMc(_loc3_).addChild(_loc4_);
         _loc5_++;
      }
      tabbar = this.getMcTabBar(_loc2_);
      tabbar.tabbarIndex = 0;
      this.createMcNumberBar();
   }
   
   override protected function updateViewer(param1:int) : void
   {
      var _loc5_:int = 0;
      var _loc3_:String = null;
      var _loc4_:TextField = null;
      var _loc2_:int = param1 * onePageNum;
      _loc5_ = 0;
      while(_loc5_ < onePageNum)
      {
         _loc3_ = "b_" + _loc5_;
         _loc4_ = this.getMc(_loc3_).getChildByName("txt") as TextField;
         _loc4_.text = int(_loc5_ + 1 + _loc2_) + " 区";
         _loc5_++;
      }
      tabbar.setAllCanSelect();
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      var _loc2_:int = tabbar.tabbarIndex + recordPage * onePageNum;
      this.newDispatchEvent("change",_loc2_);
   }
}
