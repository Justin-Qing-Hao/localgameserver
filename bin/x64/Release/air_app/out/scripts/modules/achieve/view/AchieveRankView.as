package modules.achieve.view
{
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import modules.jobRank.model.JobRankProxy;
   import modules.jobRank.view.JobRankListView;
   import modules.jobRank.view.RankItem;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class AchieveRankView extends JobRankListView
   {
      
      private var txtName:TextField;
      
      private var txtRank:TextField;
      
      private var txtFight:TextField;
      
      public function AchieveRankView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rankPanel");
         type = "achieve";
         super.render();
         createText();
      }
      
      private function createText() : void
      {
         txtName = createTextField(220,131,114,18,"left",18,0);
         txtRank = createTextField(374,131,114,18,"left",18,0);
         txtFight = createTextField(549,131,114,18,"left",18,0);
      }
      
      override protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RankItem = null;
         listNum = 8;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new RankItem(this,"achieve");
            _loc1_.setTxtFightX(485);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,1,196,191);
         Unify.hide(items);
      }
      
      override protected function get px() : Number
      {
         return 472;
      }
      
      override protected function get py() : Number
      {
         return 505;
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
            txtFight.text = "成就点 " + param2;
         }
      }
   }
}

