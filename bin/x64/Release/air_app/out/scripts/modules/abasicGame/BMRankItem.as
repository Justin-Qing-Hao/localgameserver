package modules.abasicGame
{
   import com.ywxgame.face.IData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.ManHead;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.basic.BasicUI;
   
   public class BMRankItem extends BasicView implements IData
   {
      
      public var txtRank:TextField;
      
      public var txtName:TextField;
      
      public var txtScore:TextField;
      
      protected var head:ManHead;
      
      protected var iconRank:MovieClip;
      
      protected var colors:Array = ["#FF0000","#FF6600","#CC6633","#5F1E05"];
      
      public function BMRankItem(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClipAt("rankItem");
         iconRank = mainPanel.icon;
         txtRank = createTextField(0,7,39,25,"center",18);
         txtName = createTextField(101,7,120,25,"center",18);
         txtScore = createTextField(291,7,110,25,"center",18);
         createHead();
      }
      
      protected function createHead() : void
      {
         head = new ManHead();
         head.size = 36;
         head.x = 62;
         head.y = 1;
         mask = BasicUI.getCircle(18,0,head.x + 18,head.y + 18);
         this.addChild(mask);
         this.addChild(head);
         head.mask = mask;
         setNoMouseEvent(head);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc5_:String = null;
         var _loc4_:String = null;
         if(param1.charId)
         {
            _loc3_ = Unify.getRoleIdChange(param1.charId);
            _loc5_ = head.getIconUrlByType("role","head" + _loc3_ + ".png");
            head.loadLocal(_loc5_);
         }
         else
         {
            head.load(ManHead.getManHeadUrl(param1.uid,0));
         }
         var _loc2_:int = int(param1.rank);
         iconRank.visible = false;
         txtRank.visible = false;
         if(_loc2_ < 3)
         {
            _loc4_ = colors[_loc2_];
            iconRank.gotoAndStop(_loc2_ + 1);
            iconRank.visible = true;
         }
         else
         {
            _loc4_ = colors[3];
            txtRank.text = String(_loc2_ + 1);
            txtRank.visible = true;
         }
         txtName.htmlText = TipsManager.selectColor(Unify.getSimpleString(param1.name),_loc4_);
         txtScore.htmlText = TipsManager.selectColor(param1.score,_loc4_);
      }
      
      public function myRank(param1:Object) : void
      {
         this.setData(param1);
         iconRank.visible = false;
         txtRank.visible = true;
         txtRank.text = "排名：" + param1.rank;
         txtName.text = " " + Unify.getSimpleString(param1.name);
         txtScore.text = "分数：" + param1.score;
         txtRank.x = 250;
         txtScore.x = 380;
      }
   }
}

