package viewers.component
{
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.wui.components.Component;
   import com.ywxgame.models.manager.EventManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import models.vo.GameDataSystemData;
   import modules.systemSet.model.SystemVo;
   
   public class PetTowerSpeed extends Component
   {
      
      private var spees:Array;
      
      private var btns:Array;
      
      private var currBtns:Array;
      
      private var currBtn:PetTowerSpeedButton;
      
      private var saveName:String;
      
      public function PetTowerSpeed(param1:DisplayObjectContainer, param2:Number, param3:Number, param4:Array)
      {
         var _loc11_:int = 0;
         var _loc6_:Number = NaN;
         var _loc9_:String = null;
         var _loc8_:String = null;
         var _loc10_:MovieClip = null;
         var _loc7_:MovieClip = null;
         var _loc5_:PetTowerSpeedButton = null;
         super();
         this.spees = param4;
         this.btns = [];
         _loc11_ = 0;
         while(_loc11_ < param4.length)
         {
            _loc6_ = Number(param4[_loc11_]);
            _loc9_ = "btn_ptjs" + _loc6_ + "_1";
            _loc8_ = "btn_ptjs" + _loc6_ + "_2";
            _loc10_ = getPetPkMc(_loc9_);
            _loc7_ = getPetPkMc(_loc8_);
            _loc5_ = new PetTowerSpeedButton(param1,param2,param3,_loc10_,_loc7_,_loc6_ - 1);
            _loc5_.visible = false;
            _loc5_.addEventListener("speedup_open",this.onspeedup_open);
            _loc5_.addEventListener("speedup_close",this.onspeedup_close);
            this.btns.push(_loc5_);
            _loc11_++;
         }
         currBtns = btns.concat();
         this.show();
      }
      
      protected function onspeedup_close(param1:Event) : void
      {
         currBtns.length = 0;
         currBtns = btns.concat();
         this.show();
         this.saveSpeed(0);
      }
      
      protected function onspeedup_open(param1:Event) : void
      {
         this.saveSpeed(currBtn.speed);
         this.show();
      }
      
      private function show() : void
      {
         var _loc1_:PetTowerSpeedButton = null;
         if(currBtns.length > 0)
         {
            if(currBtn)
            {
               currBtn.hide();
               currBtn.visible = false;
            }
            _loc1_ = currBtns.shift();
            _loc1_.visible = true;
            currBtn = _loc1_;
         }
      }
      
      private function getPetPkMc(param1:String) : MovieClip
      {
         var _loc2_:* = null;
         var _loc3_:Class = AssetManager.getIns().getClass("petpk",param1);
         return new _loc3_();
      }
      
      public function InitSavedTowerData(param1:String) : void
      {
         this.saveName = param1;
         EventManager.on("battle_start",this.onAddToStage);
      }
      
      private function onAddToStage() : void
      {
         EventManager.off("battle_start",this.onAddToStage);
         var _loc1_:int = this.getSpeed();
         trace("s==========================" + _loc1_);
         var _loc2_:int = 0;
         while(_loc2_ < this.spees.length)
         {
            if(this.btns[_loc2_].speed <= _loc1_)
            {
               this.btns[_loc2_].Click();
            }
            _loc2_++;
         }
      }
      
      private function getSpeed() : int
      {
         var _loc1_:int = 0;
         var _loc2_:SystemVo = GameDataSystemData.systemData.readSo();
         if(!_loc2_)
         {
            _loc1_ = 0;
         }
         else
         {
            _loc1_ = int(_loc2_[this.saveName]);
         }
         return _loc1_;
      }
      
      private function saveSpeed(param1:int) : void
      {
         trace("saveSpeed=================",param1);
         var _loc2_:SystemVo = GameDataSystemData.systemData.readSo();
         if(_loc2_)
         {
            _loc2_[this.saveName] = param1;
            GameDataSystemData.systemData.writeSo(_loc2_);
         }
      }
   }
}

