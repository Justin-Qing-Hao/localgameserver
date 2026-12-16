package modules.pvp2Match
{
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.module.OpenTimeVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.pvp2Match.view.item.ShowRole;
   import modules.utils.Unify;
   
   public class Pvp2MatchModule extends BasicModule
   {
      
      private var txtNum:TextField;
      
      private var showRole:ShowRole;
      
      public function Pvp2MatchModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         showRole = new ShowRole(this.getMc("container"));
         this.addChild(showRole);
         txtNum = this.createTextField(452,87,33,31,"center",24,16777164);
         this.updateTxtNum();
         this.noOpen();
         this.openTime();
      }
      
      private function openTime() : void
      {
         var _loc2_:TextField = this.createTextField(400,555,141,80);
         this.addChild(_loc2_);
         var _loc1_:int = Unify.getOpenTimeId(CommonConfig.openTimePvp2);
         var _loc3_:OpenTimeVo = ItemVoManager.getIns().getConfigVoById(_loc1_,"OpenTime") as OpenTimeVo;
         _loc2_.htmlText = "<p align=\'center\'>" + _loc3_.describe + "</p>";
      }
      
      private function noOpen() : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         help = new BasicHelp(mainPanel);
         var _loc1_:Array = ["btn_reward_season","btn_reward"];
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            this.removeBtnEventByName(_loc2_);
            this.imageIsGray(getBtn(_loc2_),true);
            help.tip.addDisplayEvent(_loc2_,0,"功能暂未开放");
            _loc3_++;
         }
         help.setHelpTipId(840);
      }
      
      private function updateTxtNum() : void
      {
         txtNum.text = String(CommonConfig.pvp2 - 2);
      }
      
      override public function dispose() : void
      {
         if(showRole)
         {
            showRole.dispose();
            showRole = null;
         }
         super.dispose();
      }
   }
}

