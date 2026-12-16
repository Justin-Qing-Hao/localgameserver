package modules.petWorldCup.view
{
   import com.ywxgame.models.manager.PwcManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.sun.McNumberBar;
   
   public class PwcRankView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var mcNumberBar:McNumberBar;
      
      protected var ranks:Array;
      
      public var totalPage:int = 999;
      
      public function PwcRankView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rankPanel");
         super.render();
         totalPage = PwcManager.getIns().getCurrRankIndex();
         createItem();
         createMcNumberBar();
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
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,22,168);
         Unify.hide(items);
      }
      
      protected function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         var _loc2_:TextField = TextManager.createInputTextField(63,3,46,25,"center",18,16777215);
         var _loc1_:MovieClip = mainPanel["numMc"];
         _loc1_.addChild(_loc2_);
         _loc2_.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
         mcNumberBar.addTextItem(_loc2_);
         mcNumberBar.totalPage = totalPage;
         mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
      }
      
      public function setData(param1:Object) : void
      {
         ranks = param1.data;
         total = ranks.length;
         createNumPageBar(total,465,522);
         updateItem();
      }
      
      protected function updateItem() : void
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
               _loc1_.setIndex(_loc2_);
            }
            _loc3_++;
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         updateItem();
      }
      
      public function get currentPage() : int
      {
         return mcNumberBar.currentPage;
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
import flash.text.TextField;
import modules.basic.BasicListItem;

class ItemRank extends BasicListItem
{
   
   private var rankIcon:MovieClip;
   
   private var txtP1:TextField;
   
   private var txtP2:TextField;
   
   private var txtP3:TextField;
   
   private var txtPets:Array = [];
   
   private var txtPower:TextField;
   
   public function ItemRank(param1:Sprite, param2:String)
   {
      super(param1,0,0,param2);
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("rankItem");
      rankIcon = this.getMc("rankIcon");
      txtName = this.createTextField(156,11,125,23,"left");
      txtP1 = this.createTextField(369,11,125,23,"left");
      txtP2 = this.createTextField(511,11,125,23,"left");
      txtP3 = this.createTextField(650,11,125,23,"left");
      txtPower = this.createTextField(780,11,85,23,"center");
      txtPets.push(txtP1,txtP2,txtP3);
   }
   
   public function setIndex(param1:int) : void
   {
      rankIcon.gotoAndStop(param1 + 1);
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc8_:Object = null;
      var _loc7_:Array = null;
      var _loc3_:Number = NaN;
      var _loc9_:int = 0;
      var _loc5_:Object = null;
      var _loc6_:MovieClip = null;
      var _loc2_:int = 0;
      var _loc4_:int = 0;
      if(param1 != null)
      {
         _loc8_ = param1.data;
         _loc7_ = _loc8_.pets;
         _loc3_ = 0;
         _loc9_ = 0;
         while(_loc9_ < _loc7_.length)
         {
            _loc5_ = _loc7_[_loc9_];
            _loc6_ = mainPanel["p" + (int(_loc9_ + 1))];
            _loc6_.head.removeChildren();
            _loc2_ = int(_loc5_.facadeId || 0);
            _loc3_ += _loc5_.fightPower;
            txtPets[_loc9_].text = PwcManager.getIns().getPetName(_loc5_,false);
            if(_loc2_ > 0)
            {
               _loc4_ = PetHorseManager.getIns().getResourceId(_loc2_,_loc5_.sex);
               getPetHeadByRid(_loc6_.head,_loc4_);
            }
            else
            {
               getPetHead(_loc6_.head,_loc5_.id,_loc5_.sex);
            }
            _loc9_++;
         }
         txtPower.text = String(_loc3_);
         txtName.text = _loc8_.name;
         _loc6_ = mainPanel["role"];
         _loc6_.head.removeChildren();
         getRoleHead(_loc6_.head,_loc8_.charId);
      }
   }
}
