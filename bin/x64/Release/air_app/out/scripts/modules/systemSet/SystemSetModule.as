package modules.systemSet
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.LevelConfigVO;
   import flash.display.SimpleButton;
   import models.GameData;
   import modules.BasicModule;
   import org.moon.sun.McMoreButton;
   
   public class SystemSetModule extends BasicModule
   {
      
      private var btnQuality:McMoreButton;
      
      public function SystemSetModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         super.render();
         this.addChild(new MatchEntry());
         var _loc7_:Boolean = false;
         var _loc2_:LevelConfigVO = null;
         if(GameData.playerPos == "battle")
         {
            var _loc10_:* = GameFrame.battleModelManager;
            if(_loc10_)
            {
               _loc10_ = _loc10_.levelInfo;
               if(_loc10_)
               {
                  _loc2_ = _loc10_.Config;
                  if(_loc2_)
                  {
                     if(!_loc2_.isTown)
                     {
                        _loc7_ = true;
                     }
                  }
               }
            }
         }
         var _loc4_:Array = ["btn_jxyx","btn_zctz","btn_fhdt","btn_xssz","btn_sysz","btn_xxsz","btn_yxbz","btn_fhzcd"];
         var _loc5_:Array = [];
         var _loc9_:Number = 0;
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_.length)
         {
            var _loc8_:String = _loc4_[_loc6_];
            var _loc1_:SimpleButton = this.getBtn(_loc8_);
            if(_loc1_)
            {
               var _loc11_:Boolean = true;
               if(_loc8_ == "btn_zctz")
               {
                  if(_loc7_)
                  {
                     _loc11_ = _loc2_.canRetry;
                  }
                  else
                  {
                     _loc11_ = false;
                  }
               }
               else if(_loc8_ == "btn_fhdt")
               {
                  _loc11_ = _loc7_;
               }
               else
               {
                  while(true)
                  {
                     if(_loc8_ != "btn_xssz")
                     {
                        if(_loc8_ != "btn_fhzcd")
                        {
                           break;
                        }
                     }
                     _loc11_ = !_loc7_;
                     break;
                  }
               }
               _loc1_.visible = _loc11_;
               if(_loc11_)
               {
                  _loc5_.push(_loc1_);
                  _loc9_ += _loc1_.height;
               }
            }
            _loc6_++;
         }
         if(_loc5_.length)
         {
            var _loc3_:Number = 314 - (_loc9_ + (_loc5_.length - 1) * 10) / 2;
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc1_ = _loc5_[_loc6_];
               _loc1_.x = (940 - _loc1_.width) / 2;
               _loc1_.y = _loc3_;
               _loc3_ = _loc3_ + _loc1_.height + 10;
               _loc6_++;
            }
         }
      }
   }
}

import com.wdcgame.engine.managers.LevelModelManager;
import com.wdcgame.engine.model.SceneConfigVO;
import com.ywxgame.models.manager.ScreenManManager;
import flash.display.Sprite;
import flash.events.MouseEvent;
import models.GameData;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.basic.BasicUI;

class MatchEntry extends BasicView
{
   
   private var password:String = "";
   
   private var rects:Array = [];
   
   private var vo:SceneConfigVO;
   
   public function MatchEntry()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc2_:int = 0;
      var _loc1_:Sprite = null;
      _loc2_ = 1;
      while(_loc2_ <= 9)
      {
         _loc1_ = BasicUI.getRect(60,64,0,0,0,0);
         _loc1_.name = "" + _loc2_;
         _loc1_.addEventListener("click",onClick);
         rects.push(_loc1_);
         this.addChild(_loc1_);
         _loc2_++;
      }
      Unify.displayRank(rects,9,6,0,96,522);
      vo = LevelModelManager.getIns().getSceneConfigVo(ScreenManManager.getIns().sceneId);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      if(vo.dungeonId <= 0)
      {
         if(password.length < 4)
         {
            password += param1.currentTarget.name;
            if(password == "4399")
            {
               password = "";
               Unify.sendNotification("CMD_CREATE_MATCH_ENTRY");
            }
            else if(password == "1928")
            {
               if(GameData.gmLevel >= 1)
               {
                  Unify.sendNotification("CMD_CREATE_GM");
               }
            }
         }
         else
         {
            password = "";
         }
      }
   }
   
   override public function dispose() : void
   {
      var _loc2_:int = 0;
      var _loc1_:Sprite = null;
      if(rects)
      {
         _loc2_ = 0;
         while(_loc2_ < rects.length)
         {
            _loc1_ = rects[_loc2_];
            _loc1_.removeEventListener("click",onClick);
            _loc2_++;
         }
         rects.length = 0;
      }
      rects = null;
      super.dispose();
   }
}
