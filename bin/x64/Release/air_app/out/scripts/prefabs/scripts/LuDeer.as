package prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.McClip;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.ZSort;
   import flash.geom.Point;
   import models.managers.ModelManager;
   import prefabs.Monster1;
   
   public class LuDeer extends ComponentBase
   {
      
      private var _assetLinks:Array;
      
      private var _manis:Vector.<MovieClipAnimator> = new Vector.<MovieClipAnimator>();
      
      private var _currentMc:MovieClipAnimator;
      
      private var _dropFrames:Array;
      
      private var _currentInd:int;
      
      private var _dropCounts:Array;
      
      private var _dropTempFrame:Array;
      
      private var _dropBoxs:Array;
      
      private var _dropItem:Object;
      
      private var _itemScore:Object;
      
      public function LuDeer()
      {
         super();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc9_:int = 0;
         var _loc11_:Array = null;
         var _loc7_:int = 0;
         var _loc3_:Array = null;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc14_:int = 0;
         var _loc4_:Class = null;
         var _loc6_:int = 0;
         super.TriggerIn(param1);
         this._assetLinks = this.gameObject.objectVo.properties.assetLinks.split(";");
         this._dropFrames = this.gameObject.objectVo.properties.dropFrames.split(";");
         this._dropBoxs = this.gameObject.objectVo.properties.dropBoxs.split(";");
         this._itemScore = JSON.parse(this.gameObject.objectVo.properties.itemScore).score;
         var _loc13_:String = this.gameObject.objectVo.properties.dropItem;
         this._dropItem = JSON.parse(_loc13_);
         var _loc2_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < this._dropFrames.length)
         {
            _loc2_[_loc9_] = [];
            _loc11_ = this._dropFrames[_loc9_].split(",");
            _loc7_ = 0;
            while(_loc7_ < _loc11_.length)
            {
               _loc3_ = _loc11_[_loc7_].split("-");
               _loc8_ = int(_loc3_[0]);
               _loc10_ = int(_loc3_[1]);
               while(_loc8_ <= _loc10_)
               {
                  _loc2_[_loc9_].push(_loc8_);
                  _loc8_++;
               }
               _loc7_++;
            }
            _loc9_++;
         }
         this._dropFrames = _loc2_;
         this._dropCounts = this.gameObject.objectVo.properties.dropCounts.split("-");
         _loc14_ = 0;
         while(_loc14_ < _dropCounts.length)
         {
            _dropCounts[_loc14_] = int(_dropCounts[_loc14_]);
            _loc14_++;
         }
         var _loc5_:String = GameFrame.battleModelManager.levelInfo.Config.mapURL;
         _loc5_ = AssetsURL.getMapURL(_loc5_) + ".swf";
         var _loc12_:AssetItem = AssetManager.getIns().getAsset(_loc5_);
         _loc6_ = 0;
         while(_loc6_ < this._assetLinks.length)
         {
            _loc4_ = _loc12_.getClass(this._assetLinks[_loc6_]) as Class;
            this._assetLinks[_loc6_] = _loc4_;
            _loc6_++;
         }
         this.buildDeer();
      }
      
      private function buildDeer() : void
      {
         var _loc1_:MovieClipAnimator = new MovieClipAnimator(null);
         _loc1_.Fps = 30;
         var _loc3_:int = 0;
         this._currentInd = this._assetLinks.length * Math.random();
         var _loc2_:Class = this._assetLinks[this._currentInd];
         _loc1_.DirectPlay(_loc2_,_loc3_);
         this.gameObject.addComponent(_loc1_);
         _currentMc = _loc1_;
         var _loc6_:Array = this._dropFrames[this._currentInd];
         this._dropTempFrame = [];
         var _loc4_:int = this._dropCounts[0] + Math.round((this._dropCounts[1] - this._dropCounts[0]) * Math.random());
         var _loc5_:int = _loc6_.length * Math.random();
         var _loc8_:int = _loc6_.length / _loc4_;
         if(_loc5_ >= _loc6_.length)
         {
            _loc5_ = _loc6_.length - _loc5_;
         }
         var _loc7_:int = 0;
         while(_loc7_ < _loc4_)
         {
            this._dropTempFrame.push(_loc6_[_loc5_]);
            _loc5_ += _loc8_;
            if(_loc5_ >= _loc6_.length)
            {
               _loc5_ = _loc6_.length - _loc5_;
            }
            _loc7_++;
         }
         trace(this._dropTempFrame);
         _loc4_;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this._currentMc)
         {
            if(_dropTempFrame.length > 0)
            {
               if(_dropTempFrame[0] == this._currentMc.currentFrame + 1)
               {
                  this.drop(this._dropTempFrame.shift());
               }
            }
            if(this._currentMc.isComplete)
            {
               this.gameObject.RemoveComponent(this._currentMc);
               this.buildDeer();
            }
         }
      }
      
      private function drop(param1:*) : void
      {
         var _loc5_:McClip = this._currentMc.getClip("") as McClip;
         var _loc4_:Point = _loc5_.display["mc"].localToGlobal(new Point());
         _loc4_ = this.gameObject.parent.globalToLocal(_loc4_);
         var _loc2_:int = int(this._dropBoxs.length);
         _loc2_ = Math.random() * _loc2_;
         var _loc3_:Number = Number(this._dropBoxs[_loc2_]);
         this.createBox(_loc4_.x,_loc4_.y,_loc3_);
      }
      
      private function createBox(param1:int, param2:int, param3:Number) : void
      {
         var _loc8_:int = 11;
         var _loc6_:ResourceVO = ModelManager.getManResVO(param3);
         _loc8_ = _loc6_.resourceType;
         var _loc4_:int = 1;
         if(this._dropItem.dropItems[param3].hasOwnProperty("score") == false)
         {
            this._dropItem.dropItems[param3].score = this._itemScore;
         }
         var _loc5_:SkillParam = new SkillParam();
         _loc5_.summonSurvivalTime = Number(this.gameObject.objectVo.properties.boxSurvivalTime);
         var _loc7_:GameObject = ManCreateManager.getIns().Create(null,param1,param2,_loc4_,param3,128,3,"monster",_loc8_,Monster1,true,param3.toString(),ZSort.getManStartZ(),_loc5_,this._dropItem.dropItems[param3],0,false);
         _loc7_.addTags("man");
      }
   }
}

