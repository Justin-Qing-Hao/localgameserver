package viewers.component
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.BitmapClip;
   import com.wdcgame.engine.display.Image;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.wui.components.Component;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import models.managers.ModelManager;
   
   public class HitCombox extends Component implements IAnimatable
   {
      
      private var _nums:Vector.<BitmapClip>;
      
      private var _totalTime:Number = 0;
      
      private var isLv:Boolean;
      
      private var hitComboxProgressBar:MovieClip;
      
      private var attUser:UserVOBase;
      
      private var _changeNum:int;
      
      public function HitCombox(param1:DisplayObjectContainer = null, param2:Number = 0, param3:Number = 0)
      {
         super(param1,param2,param3);
      }
      
      override protected function init() : void
      {
         var _loc1_:Vector.<Texture> = undefined;
         var _loc5_:int = 0;
         var _loc4_:BitmapClip = null;
         var _loc2_:String = "hitCombo";
         _loc1_ = ModelManager.getMission2Textures("hitComboNum");
         _nums = new Vector.<BitmapClip>();
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _loc4_ = new BitmapClip(_loc1_);
            _loc4_.x = _loc5_ * 48;
            _loc4_.advanceTime(0);
            addChild(_loc4_);
            _nums.unshift(_loc4_);
            _loc5_++;
         }
         _loc1_ = ModelManager.getMission2Textures(_loc2_);
         var _loc3_:Image = new Image(_loc1_[0]);
         addChild(_loc3_);
         _loc3_.x = 192;
      }
      
      public function setNumber(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _totalTime = 0;
         var _loc2_:Array = String(param1).split("");
         _loc2_ = _loc2_.reverse();
         _loc3_ = 0;
         while(_loc3_ < _nums.length)
         {
            _nums[_loc3_].visible = false;
            _loc3_++;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _nums[_loc4_].visible = true;
            _nums[_loc4_].GotoAndPlay(_loc2_[_loc4_]);
            _nums[_loc4_].advanceTime(0);
            _loc4_++;
         }
         if(hitComboxProgressBar)
         {
            hitComboxProgressBar.mcHon.visible = param1 < 9 || _changeNum >= 3;
            hitComboxProgressBar.mcLan.visible = param1 >= 9;
            if(_changeNum > 2)
            {
               hitComboxProgressBar.mcLan.visible = false;
            }
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(Deleted)
         {
            return;
         }
         _totalTime += param1;
         if(isLv)
         {
            hitComboxProgressBar.mcLan.mcMask.scaleX = 1 - _totalTime / 1.5;
            hitComboxProgressBar.mcHon.mcMask.scaleX = 1 - _totalTime / 1.5;
            if(_totalTime >= 1.5)
            {
               _loc2_ = this.attUser.hitCombo;
               SimpleTextLog.getIns().log2("num=" + _loc2_);
               _loc3_ = Math.round(_loc2_ * 0.65);
               this.attUser.hitCombo = _loc3_;
               this._changeNum++;
               if(_loc2_ < 9 || _changeNum >= 4)
               {
                  _totalTime = 1.5;
                  this.attUser.hitCombo = 0;
                  Destroy();
               }
               else
               {
                  setNumber(_loc3_);
               }
            }
         }
         else if(_totalTime >= 1.5)
         {
            _totalTime = 1.5;
            Destroy();
         }
      }
      
      public function get timePer() : Number
      {
         return (1.5 - _totalTime) / 1.5;
      }
      
      override public function Destroy() : void
      {
         GameFrame.juggler.remove(this);
         GameFrame.juggler2.remove(this);
         super.Destroy();
         this.attUser = null;
         if(_nums)
         {
            _nums.length = 0;
         }
      }
      
      public function setUserVo(param1:UserVOBase) : void
      {
         var _loc2_:Class = null;
         this.attUser = param1;
         isLv = param1.charId == 2083 || param1.charId == 2013;
         _changeNum = 0;
         if(param1.takeSkills[ActionState.SkillPassive] && param1.takeSkills[ActionState.SkillPassive].skid == 1303110)
         {
            if(isLv && !hitComboxProgressBar)
            {
               _loc2_ = AssetManager.getIns().getClass("mission","hitComboxProgressBar");
               hitComboxProgressBar = new _loc2_();
               hitComboxProgressBar.x += 100;
               hitComboxProgressBar.y += 80;
               hitComboxProgressBar.mcHon.mcMask.scaleX = 1;
               hitComboxProgressBar.mcLan.mcMask.scaleX = 1;
               hitComboxProgressBar.mcHon.visible = false;
               addChild(hitComboxProgressBar);
            }
         }
         else
         {
            isLv = false;
         }
         setNumber(this.attUser.hitCombo);
      }
   }
}

