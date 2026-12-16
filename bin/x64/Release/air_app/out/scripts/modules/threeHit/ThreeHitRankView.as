package modules.threeHit
{
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import modules.jobRank.model.JobRankProxy;
   import modules.jobRank.view.JobRankListView;
   import modules.jobRank.view.RankItem;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class ThreeHitRankView extends JobRankListView
   {
      
      private var txtName:TextField;
      
      private var txtRank:TextField;
      
      private var txtFight:TextField;
      
      public function ThreeHitRankView()
      {
         this.moduleName = "threeHit";
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rankPanel",0);
         type = "threeHit";
         super.render();
         this.addBtnEventByName("btn_close");
         pageNum = 7;
         createText();
      }
      
      private function createText() : void
      {
         txtName = createTextField(307,86,114,18,"left",18,0);
         txtRank = createTextField(449,86,114,18,"left",18,0);
         txtFight = createTextField(549,86,114,18,"left",18,0);
      }
      
      override protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RankItem = null;
         listNum = 9;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new RankItem(this,this.moduleName);
            _loc1_.setTxtFightX(350);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,266,149);
         Unify.hide(items);
      }
      
      override protected function get px() : Number
      {
         return 470;
      }
      
      override protected function get py() : Number
      {
         return 513;
      }
      
      public function setMyRank(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc4_:Array = param1.result;
         setTextValue(int(_loc4_[0]),_loc4_[1]);
         if(ClickRoleHead.index == 0)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo1.charId;
         }
         else
         {
            _loc2_ = UserModelManager.getIns().playerUserVo2.charId;
         }
         txtName.text = Unify.getUseName();
         var _loc3_:MovieClip = mainPanel.head.head;
         _loc3_.removeChildren();
         CreateComponent.getRoleHead(_loc3_,_loc2_);
      }
      
      private function setTextValue(param1:int, param2:int) : void
      {
         param1 = JobRankProxy.checkRank(param1,param2);
         param1 += 1;
         if(param1 == 0)
         {
            txtRank.text = "未上榜";
            txtFight.text = " ";
         }
         else
         {
            txtRank.text = "排名 " + param1;
            txtFight.text = "最高能量 " + param2;
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.removeFromParent();
      }
   }
}

