package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.prefabs.scripts.ChangeOnOffEntity;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ImageLayerVO;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.display.MovieClip;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.vo.GateWayParam;
   import viewers.container.BattleMapBase;
   
   public class RandomTileEntity extends ComponentBase
   {
      
      private var random_num:Array;
      
      private var complete_num:int;
      
      private var nameArr:Array;
      
      private var completes:Array = [];
      
      private var changeOnOffEntitys:Vector.<ChangeOnOffEntity>;
      
      private var right:Array;
      
      private var show_mcs:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var conditionObjectWrongState:String;
      
      private var reInitState1Frame:int;
      
      private var finishFrame:int;
      
      private var _inter:uint;
      
      public function RandomTileEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc10_:int = 0;
         var _loc6_:MovieClip = null;
         var _loc9_:int = 0;
         super.Awake();
         random_num = this.gameObject.objectVo.properties.random_num.split("-");
         complete_num = this.gameObject.objectVo.properties.complete_num;
         nameArr = String(this.gameObject.objectVo.properties["conditionObjectNames"]).split(";");
         conditionObjectWrongState = String(this.gameObject.objectVo.properties.conditionObjectWrongState);
         var _loc8_:Array = ArrayUtils.randNum(random_num[0],random_num[1]);
         this.right = _loc8_.slice(0,3);
         var _loc5_:String = this.gameObject.objectVo.properties.showLayerName;
         var _loc4_:Array = this.gameObject.objectVo.properties.showMcs.split("-");
         var _loc3_:String = _loc4_[0];
         var _loc7_:Array = _loc4_[1].split(",");
         var _loc1_:TMXLayer = BattleMapBase.Ins.map.GetLayerByName(_loc5_);
         var _loc2_:MovieClip = ImageLayerVO(_loc1_.layerVo).displayObject as MovieClip;
         _loc10_ = int(random_num[0]);
         while(_loc10_ <= random_num[1])
         {
            _loc6_ = _loc2_.getChildByName(_loc3_ + _loc10_) as MovieClip;
            _loc9_ = this.right.indexOf(_loc10_);
            if(_loc9_ > -1)
            {
               show_mcs.push(_loc6_);
               _loc6_.gotoAndPlay(_loc7_[_loc9_]);
            }
            else
            {
               _loc6_.stop();
               _loc6_.visible = false;
            }
            _loc10_++;
         }
         show_mcs;
         _inter = setInterval(this.inter500,500);
      }
      
      private function inter500() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = false;
         if(GameFrame.current)
         {
            _loc1_ = GameFrame.current.isPaused;
         }
         _loc2_ = 0;
         while(_loc2_ < show_mcs.length)
         {
            if(_loc1_)
            {
               show_mcs[_loc2_].stop();
            }
            else
            {
               show_mcs[_loc2_].play();
            }
            _loc2_++;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc6_:int = 0;
         var _loc3_:GameObject = null;
         var _loc5_:ChangeOnOffEntity = null;
         var _loc4_:int = 0;
         _loc5_ = null;
         var _loc2_:int = 0;
         _loc4_ = 0;
         _loc5_ = null;
         super.doInAdvance(param1);
         if(!changeOnOffEntitys)
         {
            changeOnOffEntitys = new Vector.<ChangeOnOffEntity>();
            _loc6_ = 0;
            while(_loc6_ < nameArr.length)
            {
               _loc3_ = GameObject.FindGameObjectByName(nameArr[_loc6_]);
               _loc5_ = _loc3_.getComponent(ChangeOnOffEntity) as ChangeOnOffEntity;
               if(!_loc5_)
               {
                  break;
               }
               changeOnOffEntitys.push(_loc5_);
               _loc6_++;
            }
         }
         if(finishFrame > 0)
         {
            finishFrame = finishFrame - 1;
            if(finishFrame <= 0)
            {
               this.finish();
            }
            return;
         }
         if(reInitState1Frame > 0)
         {
            reInitState1Frame = reInitState1Frame - 1;
            if(reInitState1Frame <= 0)
            {
               this.reInit();
            }
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < changeOnOffEntitys.length)
            {
               _loc5_ = changeOnOffEntitys[_loc4_];
               if(!_loc5_.getComplete() && completes.indexOf(_loc4_ + 1) > -1)
               {
                  _loc2_ = completes.indexOf(_loc4_ + 1);
                  completes.splice(_loc2_,1);
               }
               _loc4_++;
            }
            _loc4_ = 0;
            while(_loc4_ < changeOnOffEntitys.length)
            {
               _loc5_ = changeOnOffEntitys[_loc4_];
               if(_loc5_.getComplete() && completes.indexOf(_loc4_ + 1) == -1)
               {
                  completes.push(_loc4_ + 1);
               }
               _loc4_++;
            }
            SimpleTextLog.getIns().log2("right=======================",right);
            SimpleTextLog.getIns().log2("completes==========",completes);
            if(completes.length >= this.complete_num)
            {
               this.checkconditionObjectNames();
            }
         }
      }
      
      private function reInit() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ChangeOnOffEntity = null;
         completes.length = 0;
         _loc2_ = 0;
         while(_loc2_ < changeOnOffEntitys.length)
         {
            _loc1_ = changeOnOffEntitys[_loc2_];
            _loc1_.InitState(1);
            _loc2_++;
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
      }
      
      private function checkconditionObjectNames() : void
      {
         var _loc3_:int = 0;
         var _loc2_:ChangeOnOffEntity = null;
         var _loc1_:String = this.right.join("");
         var _loc4_:String = this.completes.join("");
         if(_loc1_ != _loc4_)
         {
            _loc3_ = 0;
            while(_loc3_ < changeOnOffEntitys.length)
            {
               _loc2_ = changeOnOffEntitys[_loc3_];
               _loc2_.ToPlaySate(this.conditionObjectWrongState,0);
               reInitState1Frame = 12;
               _loc3_++;
            }
         }
         else
         {
            finishFrame = 20;
         }
      }
      
      private function finish() : void
      {
         var _loc2_:int = 1;
         var _loc1_:GateWayParam = new GateWayParam(_loc2_,0,null,true);
         ApplicationFacade.getInstance().sendNotification("CMDenterGateway",_loc1_);
         this.gameObject.Destroy();
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         clearInterval(this._inter);
      }
   }
}

