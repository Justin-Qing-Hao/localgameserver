package modules.pvpMatch.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import modules.jobRank.view.JobRankListView;
   import modules.jobRank.view.RankItem;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.sun.McNumberBar;
   
   public class PvpRankView extends JobRankListView
   {
      
      private var myItem:MyItem;
      
      private var _currentPage:int;
      
      protected var mcNumberBar:McNumberBar;
      
      public var totalPage:int = CommonConfig.pvp - 1;
      
      public function PvpRankView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rankPanel");
         myItem = new MyItem(mainPanel["myRank"]);
         this.addChild(myItem);
         if(Boolean(renderComplete))
         {
            this.renderComplete();
         }
         createMcNumberBar();
      }
      
      override protected function initialization() : void
      {
         createItem();
      }
      
      override protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         listNum = 8;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new Item(this,"pvpMatch");
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,126,161);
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
         _currentPage = mcNumberBar.currentPage + 1;
      }
      
      override public function setData(param1:Object) : void
      {
         if(!datas.hasOwnProperty(currentPage))
         {
            datas[currentPage] = {};
         }
         if(param1.hasOwnProperty("page"))
         {
            page = param1.page;
         }
         datas[currentPage]["total"] = param1.maxCount;
         datas[currentPage][page] = param1.rows;
         showList();
      }
      
      override protected function showList() : void
      {
         total = datas[currentPage]["total"];
         total = Math.ceil(total / listNum);
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(320,487,7);
            }
         }
         updateNextPage();
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:RankItem = null;
         Unify.hide(items);
         var _loc7_:Array = datas[currentPage][param1];
         var _loc2_:int = param1 - 1;
         if(_loc7_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc7_.length)
            {
               _loc5_ = _loc6_ + _loc2_ * listNum;
               _loc4_ = JSON.parse(String(_loc7_[_loc6_]));
               _loc4_["rank"] = _loc5_;
               _loc3_ = items[_loc6_];
               _loc3_.visible = true;
               _loc3_.setData(_loc4_);
               _loc6_++;
            }
         }
         else
         {
            requestData();
         }
      }
      
      public function setMyRank(param1:Object) : void
      {
         myItem.setData(param1);
      }
      
      public function removeMcPage() : void
      {
         _currentPage = mcNumberBar.currentPage + 1;
         removeMcPageBar();
      }
      
      public function get currentPage() : int
      {
         return _currentPage;
      }
      
      override public function dispose() : void
      {
         datas = null;
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.PvpMatchManager;
import com.ywxgame.utils.ColorConst;
import com.ywxgame.utils.StringFilter;
import flash.display.MovieClip;
import flash.display.Sprite;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.PvpGradeVo;
import modules.jobRank.view.RankItem;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends RankItem
{
   
   protected var txtPvpName:TextField;
   
   protected var txtPvpScore:TextField;
   
   protected var iconLoad:IconLoad;
   
   public function Item(param1:Sprite = null, param2:String = null)
   {
      super(param1,param2);
   }
   
   override protected function initText() : void
   {
      txtName = createTextField(93,7,138,25,"left",18);
      txtPvpName = createTextField(272,7,107,25,"left",18);
      txtPvpScore = createTextField(371,7,80,25,"center",18);
      txtFight = createTextField(476,7,92,25,"center",18);
      txtUnion = createTextField(569,7,117,25,"center",18);
      txtRank = createTextField(-7,9,50,25,"center",18);
      iconLoad = new IconLoad();
      iconLoad.x = 229;
      iconLoad.y = 0;
      this.addChild(iconLoad);
   }
   
   override protected function setValue(param1:Object, param2:String) : void
   {
      var _loc4_:PvpGradeVo = ItemVoManager.getIns().getConfigVoById(param1.level,"PvpGrade") as PvpGradeVo;
      var _loc3_:String = StringFilter.filterChatContent(_loc4_.name);
      iconLoad.load(iconLoad.getIconUrlByType("pvpMatch",_loc4_.icon2));
      txtPvpName.htmlText = TipsManager.selectColor(_loc3_,param2);
      txtPvpScore.htmlText = TipsManager.selectColor(param1.score,param2);
      txtFight.htmlText = TipsManager.selectColor(param1.power,param2);
      txtUnion.htmlText = TipsManager.selectColor(param1.leagueName || "------",param2);
      getRoleHead(head.head,param1.charId);
   }
}

class MyItem extends Item
{
   
   public function MyItem(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.addChild(param1);
      this.x = param1.x;
      this.y = param1.y;
      param1.x = param1.y = 0;
      head = param1["head"];
      this.initText();
   }
   
   override protected function initialization() : void
   {
   }
   
   override protected function initText() : void
   {
      txtName = createTextField(38,7,138,25,"left",18);
      txtRank = createTextField(204,7,92,25,"left",18);
      txtPvpName = createTextField(404,7,107,25,"left",18);
      txtPvpScore = createTextField(522,7,80,25,"left",18);
      iconLoad = new IconLoad();
      iconLoad.x = 365;
      iconLoad.y = 0;
      this.addChild(iconLoad);
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc5_:String = null;
      var _loc3_:int = param1.rank + 1;
      var _loc2_:String = _loc3_ > 0 ? "排名：" + _loc3_ : "未上榜";
      var _loc4_:int = PvpMatchManager.getIns().myPvpVo.level;
      var _loc6_:PvpGradeVo = ItemVoManager.getIns().getConfigVoById(_loc4_,"PvpGrade") as PvpGradeVo;
      iconLoad.load(iconLoad.getIconUrlByType("pvpMatch",_loc6_.icon2));
      txtPvpName.htmlText = TipsManager.selectColor(_loc6_.name,_loc5_);
      _loc5_ = ColorConst.string(6233605);
      txtName.htmlText = TipsManager.selectColor(Unify.getSimpleString(Unify.userName),_loc5_);
      txtPvpScore.htmlText = TipsManager.selectColor("段位积分：" + param1.score,_loc5_);
      txtRank.htmlText = TipsManager.selectColor(_loc2_,_loc5_);
      getRoleHead(head.head,userVo.charId);
   }
}
