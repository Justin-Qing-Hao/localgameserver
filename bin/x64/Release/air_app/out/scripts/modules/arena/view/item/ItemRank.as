package modules.arena.view.item
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import modules.basic.BasicListItem;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class ItemRank extends BasicListItem
   {
      
      protected var rankIcon:MovieClip;
      
      protected var rankText:TextField;
      
      protected var head:MovieClip;
      
      protected var txtFeat:TextField;
      
      protected var txtBattle:TextField;
      
      protected var colors:Array = ["#FF0000","#FF6600","#CC6633","#5F1E05"];
      
      public function ItemRank(param1:Sprite, param2:String)
      {
         super(param1,0,0,param2);
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClip("rankItem");
         rankIcon = mainPanel["rankIcon"];
         head = mainPanel["head"];
         rankIcon.gotoAndStop(1);
         txtName = createTextField(106,8,125,23,"left");
         txtBattle = createTextField(255,8,85,23);
         txtFight = createTextField(348,8,94,23);
         txtFeat = createTextField(445,8,74,23);
         txtUnion = createTextField(531,8,117,23);
         rankText = createTextField(-7,8,51,25,"center",18,0);
      }
      
      protected function setFightPower(param1:Object, param2:String) : void
      {
         var _loc3_:int = int(param1.p1.fightPower);
         if(param1.index == 1 && param1.p2)
         {
            _loc3_ = int(param1.p2.fightPower);
         }
         txtFight.htmlText = TipsManager.selectColor(_loc3_ + "",param2);
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc2_:int = int(param1.rank);
         rankIcon.visible = false;
         rankText.visible = false;
         if(_loc2_ < 3)
         {
            _loc3_ = colors[_loc2_];
            rankIcon.gotoAndStop(_loc2_ + 1);
            rankIcon.visible = true;
         }
         else
         {
            _loc3_ = colors[3];
            rankText.text = String(_loc2_ + 1);
            rankText.visible = true;
         }
         txtName.htmlText = TipsManager.selectColor(Unify.getSimpleString(param1.name),_loc3_);
         txtBattle.htmlText = TipsManager.selectColor(param1.totalScore,_loc3_);
         this.setFightPower(param1,_loc3_);
         txtFeat.htmlText = TipsManager.selectColor(param1.battleScore,_loc3_);
         this.setUnion(param1,_loc3_);
         this.setRoleHead(param1);
      }
      
      protected function setRoleHead(param1:Object) : void
      {
         var _loc2_:int = int(param1.index || 0);
         mainPanel.p1.x = 55;
         mainPanel.p2.visible = false;
         mainPanel.p1.head.removeChildren();
         if(_loc2_ == 0)
         {
            getRoleHead(mainPanel.p1.head,param1.p1.charId);
         }
         if(_loc2_ == 1)
         {
            getRoleHead(mainPanel.p1.head,param1.p2.charId);
         }
      }
      
      protected function setUnion(param1:Object, param2:String) : void
      {
         txtUnion.htmlText = TipsManager.selectColor(param1.leagueName || "------",param2);
      }
   }
}

