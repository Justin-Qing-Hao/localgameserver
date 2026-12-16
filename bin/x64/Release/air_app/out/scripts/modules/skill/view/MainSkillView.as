package modules.skill.view
{
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.ywxgame.face.IChangeRole;
   import com.ywxgame.face.IData;
   import flash.display.MovieClip;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   
   public class MainSkillView extends BasicView implements IData, IChangeRole
   {
      
      private var changeJob1:MovieClip;
      
      private var changeJob2:MovieClip;
      
      private var roleGrade:int;
      
      private var items:Vector.<SkillItem> = new Vector.<SkillItem>();
      
      public function MainSkillView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainSkill");
         super.render();
         updateItem();
      }
      
      public function updateItem() : void
      {
         changeJob1 = mainPanel.changeJob1;
         changeJob2 = mainPanel.changeJob2;
         roleGrade = RoleConfigVO(userVo.configVo).roleGrade;
         changeJob1.visible = true;
         changeJob2.visible = true;
         if(roleGrade == 1)
         {
            changeJob1.visible = false;
         }
         else if(roleGrade == 2)
         {
            changeJob1.visible = false;
            changeJob2.visible = false;
         }
         addDataItem();
      }
      
      public function updateSecretSkill() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            items[_loc1_].updateSecretSkill();
            _loc1_++;
         }
      }
      
      public function addDataItem() : void
      {
         var _loc5_:SkillConfigVO = null;
         var _loc2_:SkillItem = null;
         var _loc4_:int = 0;
         removItem();
         var _loc6_:int = 0;
         var _loc3_:Vector.<SkillConfigVO> = userVo.getAllSkillConfig();
         for(var _loc1_:String in _loc3_)
         {
            _loc5_ = _loc3_[_loc1_];
            if(_loc5_.skillType == 1)
            {
               _loc6_ = int(_loc5_.order.substr(1));
               _loc2_ = new SkillItem(_loc5_);
               _loc2_.newAddEventListener("event-click",onClick);
               _loc2_.x = 126;
               _loc2_.y = 87 + _loc6_ * 122;
               this.addChild(_loc2_);
               items.push(_loc2_);
               if(_loc6_ > 3)
               {
                  _loc4_ = _loc6_ - 4;
                  _loc2_.x = 538;
                  _loc2_.y = 87 + _loc4_ * 122;
               }
            }
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function removItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SkillItem = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("event-click",onClick);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
      }
      
      public function setData(param1:Object) : void
      {
         for each(var _loc2_:SkillItem in items)
         {
            _loc2_.updateById(int(param1));
         }
      }
      
      public function updateRole() : void
      {
      }
      
      override public function dispose() : void
      {
         changeJob1 = null;
         changeJob2 = null;
         items = null;
         super.dispose();
      }
   }
}

