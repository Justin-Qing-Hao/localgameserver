package modules.halo.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.HaloManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.HaloTrainVo;
   import models.vo.module.HaloVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   
   public class HaloTrainView extends BasicView
   {
      
      private var txtName:TextField;
      
      private var txtAttr:TextField;
      
      private var haloVo:HaloVo;
      
      private var trains:Array = [];
      
      private var light:MovieClip;
      
      private var lightEffects:Array = [];
      
      private var currMc:MovieClip;
      
      private var trainName:String;
      
      public var trainId:String;
      
      public function HaloTrainView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("train");
         super.render();
         this.propMessage = this.createPropBodyMessage(697,426,3,3,14);
         txtName = this.createTextField(669,290,61,25,"center",18,4137490);
         txtAttr = this.createTextField(595,360,228,23,"center",16,12792320);
         light = this.getMovieClip("light_train");
         this.setNoMouseEvent(light);
         this.addEvent();
      }
      
      private function addEvent() : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc1_:MovieClip = null;
         var _loc2_:Array = ["_10","_20","_30"];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = 1;
            while(_loc4_ <= 6)
            {
               _loc3_ = _loc2_[_loc5_] + _loc4_;
               _loc1_ = this.getMc(_loc3_);
               _loc1_.buttonMode = true;
               _loc1_.addEventListener("click",onClick);
               trains.push(_loc1_);
               _loc4_++;
            }
            _loc5_++;
         }
         this.selectTrain("_101");
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:String = param1.currentTarget.name;
         this.selectTrain(_loc2_);
      }
      
      private function selectTrain(param1:String) : void
      {
         currMc = this.getMc(param1);
         this.trainName = param1;
         this.addChild(light);
         light.x = currMc.x;
         light.y = currMc.y;
         this.update();
      }
      
      private function updateStatus() : void
      {
         var _loc1_:Boolean = false;
         if(currMc)
         {
            _loc1_ = currMc.filters.length != 0;
            this.getMc("sxyjh").visible = !_loc1_;
            this.getMc("xhcl").visible = _loc1_;
            this.getBtn("btn_active").visible = _loc1_;
            this.propMessage.visible = _loc1_;
         }
      }
      
      public function updateData(param1:Object) : void
      {
         haloVo = param1 as HaloVo;
         this.update();
      }
      
      public function update() : void
      {
         var _loc4_:Array = null;
         var _loc11_:int = 0;
         var _loc5_:Array = null;
         var _loc15_:Array = null;
         var _loc16_:Vector.<ConsumeVo> = undefined;
         var _loc7_:ItemVo = null;
         var _loc12_:String = null;
         var _loc19_:MovieClip = null;
         var _loc8_:int = 0;
         var _loc14_:MovieClip = null;
         var _loc17_:Boolean = false;
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:ConsumeVo = null;
         var _loc18_:MovieClip = null;
         trainId = haloVo.id + trainName;
         var _loc10_:HaloTrainVo = Unify.vo(trainId,"HaloTrain");
         if(_loc10_)
         {
            txtName.text = _loc10_.name;
            _loc4_ = AttributeValue.getNameValuesByObject(_loc10_);
            txtAttr.text = "";
            _loc11_ = 0;
            while(_loc11_ < _loc4_.length)
            {
               txtAttr.appendText(_loc4_[_loc11_] + "    ");
               _loc11_++;
            }
            _loc5_ = _loc10_.consume_subType.split(",");
            _loc15_ = _loc10_.consume_count.split(",");
            _loc16_ = ConsumeManager.getIns().getShowValues(_loc10_);
            this.removePropBodyAll(propMessage);
            this.propMessage.setCenterRank(_loc5_.length);
            _loc11_ = 0;
            while(_loc11_ < _loc5_.length)
            {
               _loc7_ = new ItemVo(_loc5_[_loc11_],_loc15_[_loc11_]);
               propMessage.propBodys[_loc11_].addPropByItemVo(_loc7_);
               propMessage.propBodys[_loc11_].setShowConsume(_loc16_[_loc11_]);
               _loc11_++;
            }
            this.addPropBodyEvent(propMessage);
            var _loc1_:Object = HaloManager.getIns().getActiveHalo(haloVo.id);
            _loc11_ = 0;
            while(_loc11_ < trains.length)
            {
               this.imageIsGray(trains[_loc11_],true);
               _loc11_++;
            }
            if(_loc1_)
            {
               for(var _loc6_:String in _loc1_.train)
               {
                  _loc12_ = "_" + _loc6_.split("_")[1];
                  this.imageIsGray(this.getMc(_loc12_),false);
               }
            }
            _loc11_ = 0;
            while(_loc11_ < lightEffects.length)
            {
               _loc19_ = lightEffects[_loc11_];
               if(_loc19_.parent)
               {
                  _loc19_.parent.removeChild(_loc19_);
               }
               _loc11_++;
            }
            lightEffects.length = 0;
            var _loc13_:Boolean = HaloManager.getIns().getActiveHalo(haloVo.id) != null;
            if(_loc13_)
            {
               _loc11_ = 1;
               while(_loc11_ <= 3)
               {
                  _loc8_ = 1;
                  while(_loc8_ <= 6)
                  {
                     _loc12_ = "_" + _loc11_ + "0" + _loc8_;
                     _loc14_ = this.getMc(_loc12_);
                     if(_loc14_.filters.length != 0)
                     {
                        _loc10_ = Unify.vo(haloVo.id + _loc12_,"HaloTrain");
                        if(_loc10_.prevId == "-1")
                        {
                           _loc17_ = true;
                        }
                        else
                        {
                           _loc17_ = HaloManager.getIns().getHaloTrainIsActive(haloVo.id,_loc10_.prevId);
                        }
                        _loc16_ = ConsumeManager.getIns().getShowValues(_loc10_);
                        _loc3_ = 0;
                        _loc9_ = 0;
                        while(_loc9_ < _loc16_.length)
                        {
                           _loc2_ = _loc16_[_loc9_];
                           if(_loc2_.hasItem)
                           {
                              _loc3_++;
                           }
                           _loc9_++;
                        }
                        if(_loc3_ == _loc16_.length)
                        {
                           if(_loc17_)
                           {
                              _loc18_ = this.addMovieClip("lightEffect");
                              this.setNoMouseEvent(_loc18_);
                              _loc18_.x = _loc14_.x;
                              _loc18_.y = _loc14_.y;
                              lightEffects.push(_loc18_);
                              break;
                           }
                        }
                     }
                     _loc8_++;
                  }
                  _loc11_++;
               }
            }
            this.updateStatus();
            return;
         }
         Unify.log("找不到ID" + trainId);
      }
      
      public function get hasCan() : Boolean
      {
         var _loc1_:String = null;
         var _loc2_:Object = HaloManager.getIns().getActiveHalo(haloVo.id);
         if(_loc2_ == null)
         {
            _loc1_ = haloVo.name;
            this.alert(0,_loc1_ + "未激活");
            return false;
         }
         return true;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

