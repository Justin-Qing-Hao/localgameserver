package modules.skill.view
{
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.face.IUpdate;
   import modules.basic.BasicView;
   
   public class SpecialSkillView extends BasicView implements IUpdate
   {
      
      private var items:Vector.<SkillItem> = new Vector.<SkillItem>();
      
      public function SpecialSkillView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("specialSkill");
         super.render();
      }
      
      public function addDataItem() : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc2_:SkillItem = null;
         removItem();
         var _loc4_:int = 0;
         for(var _loc1_:String in userVo.getAllSkillConfig())
         {
            _loc3_ = userVo.getAllSkillConfig()[_loc1_];
            SimpleTextLog.getIns().log("SpecialSkillView","skillId=" + _loc3_.id,"skillType=" + _loc3_.skillType);
            if(_loc3_.skillType == 2 || _loc3_.skillType == 3)
            {
               _loc4_ = int(_loc3_.order.substr(1));
               _loc2_ = new SkillItem(_loc3_);
               _loc2_.x = 126;
               _loc2_.y = 87 + _loc4_ * 122;
               this.addChild(_loc2_);
               items.push(_loc2_);
               if(_loc3_.skillType == 3)
               {
                  _loc2_.x = 538;
                  _loc2_.y = 87 + _loc4_ * 122;
               }
            }
         }
      }
      
      private function removItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SkillItem = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
      }
      
      public function updateItem() : void
      {
         addDataItem();
      }
      
      override public function dispose() : void
      {
         items = null;
         super.dispose();
      }
   }
}

