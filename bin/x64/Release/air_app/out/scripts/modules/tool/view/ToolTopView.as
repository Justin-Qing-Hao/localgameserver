package modules.tool.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.utils.Dictionary;
   import localfix.LocalTopPolicy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.ToolTopIconVo;
   import modules.BasicModule;
   import modules.tool.model.ToolTopEffect;
   import modules.utils.Unify;
   
   public class ToolTopView extends BasicModule
   {
      
      private var effects:Dictionary = new Dictionary();
      
      private var toolEffect:ToolTopEffect;
      
      private var fightFun:SecondLevelMenu;
      
      private var fightDaily:SecondLevelMenu;
      
      public function ToolTopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("topPanel");
         super.render();
         toolEffect = new ToolTopEffect(this);
         toolEffect.topIcons = ItemVoManager.getIns().getConfigVosByKey("ToolTopIcon");
         if(LocalTopPolicy.isLocal())
         {
            toolEffect.topIcons = toolEffect.topIcons.filter(LocalTopPolicy.includeIcon);
         }
         Unify.arraySortByParam(toolEffect.topIcons,"id");
         fightFun = new SecondLevelMenu(this.moduleName);
         fightDaily = new SecondLevelMenu(this.moduleName);
         if(LocalTopPolicy.isLocal())
         {
            resetButtonPos();
            return;
         }
         LocalTopPolicy.apply(this.mainPanel);
      }
      
      public function buttonShowHide(param1:String, param2:Boolean) : void
      {
         if(mainPanel[param1] && LocalTopPolicy.allowed(param1))
         {
            mainPanel[param1].visible = param2;
            resetButtonPos();
            updateLight();
         }
      }
      
      public function buttonShowHideBtns(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Array = param1 as Array;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(mainPanel[_loc3_.name])
            {
               mainPanel[_loc3_.name].visible = _loc3_.value;
            }
            _loc4_++;
         }
         resetButtonPos();
         updateLight();
      }
      
      private function resetButtonPos() : void
      {
         LocalTopPolicy.apply(this.mainPanel);
         var _loc5_:int = 0;
         var _loc4_:ToolTopIconVo = null;
         var _loc2_:String = null;
         var _loc3_:SimpleButton = null;
         var _loc6_:Array = [];
         var _loc1_:Array = toolEffect.topIcons;
         Unify.arraySortByParam(_loc1_,"order");
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc4_ = _loc1_[_loc5_];
            _loc2_ = _loc4_.content;
            _loc3_ = mainPanel.getChildByName(_loc2_) as SimpleButton;
            if(_loc2_.indexOf("-close") > 0)
            {
               _loc3_ = mainPanel.getChildByName(_loc2_.split("-")[0]) as SimpleButton;
               _loc3_.visible = false;
            }
            if(_loc3_ && _loc3_.visible)
            {
               if(_loc4_.showType == 1)
               {
                  _loc6_.push(_loc3_);
               }
               else if(_loc4_.showType == -1)
               {
                  fightFun.push(_loc3_);
               }
               else if(_loc4_.showType == -2)
               {
                  fightDaily.push(_loc3_);
               }
            }
            _loc5_++;
         }
         displayRank(_loc6_,11,1,1,750,1);
         fightFun.resetButtonPos();
         fightDaily.resetButtonPos();
      }
      
      private function displayRank(param1:Array, param2:int = 1, param3:Number = 0, param4:Number = 0, param5:Number = 0, param6:Number = 0) : void
      {
         var _loc7_:DisplayObject = null;
         var _loc8_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            _loc7_ = param1[_loc8_];
            _loc7_.x = param5 + int(_loc8_ % param2) * (_loc7_.width + param3) * -1;
            _loc7_.y = param6 + int(_loc8_ / param2) * (_loc7_.height + param4);
            _loc8_++;
         }
      }
      
      public function updateLight() : void
      {
         toolEffect.updateLight();
      }
      
      public function addEffect(param1:String, param2:int = 1) : void
      {
         removeEffect(param1);
         var _loc3_:DisplayObject = mainPanel[param1];
         if(effects[param1] == null && _loc3_.visible && LocalTopPolicy.allowed(param1))
         {
            effects[param1] = getMovieClip("effect2");
            effects[param1].gotoAndStop(param2);
            effects[param1].x = _loc3_.x + 5;
            effects[param1].y = _loc3_.y + 7;
            MovieClip(effects[param1]).mouseEnabled = false;
            this.addChild(effects[param1]);
         }
      }
      
      public function removeEffect(param1:String) : void
      {
         if(effects[param1])
         {
            this.removeChild(effects[param1]);
            effects[param1] = null;
            delete effects[param1];
         }
      }
      
      public function openFightFun(param1:DisplayObject) : void
      {
         this.stage.addChild(fightFun);
         fightFun.openStarBox(param1);
      }
      
      public function openFightDaily(param1:DisplayObject) : void
      {
         this.stage.addChild(fightDaily);
         fightDaily.openStarBox(param1);
      }
      
      public function closeFightMenu() : void
      {
         fightFun.close();
         fightDaily.close();
      }
   }
}

