package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.buff.BuffBuyConfigVO;
   import com.wdcgame.engine.model.proxy.BuffBuyProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetsURL;
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.vo.BuffServerVo;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import viewers.component.BuffBuyIconView;
   
   public class BuffBuyEntity extends ComponentBase
   {
      
      private var _list:Array = [];
      
      private var _currentBuffBuyConfigVo:BuffBuyConfigVO;
      
      private var _clicked:Boolean;
      
      public function BuffBuyEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc4_:String = null;
         var _loc3_:BuffBuyIconView = null;
         super.Awake();
         var _loc1_:Dictionary = BuffBuyProxy.getAll();
         var _loc5_:Number = 0;
         for each(var _loc2_:BuffBuyConfigVO in _loc1_)
         {
            _loc4_ = AssetsURL.getIconUrl(_loc2_.icon);
            _loc3_ = new BuffBuyIconView(_loc2_);
            _loc3_.y += 10;
            this.Display.addChild(_loc3_);
            _loc3_.addEventListener("mouseOver",onMouseOver);
            _loc3_.addEventListener("click",onMouseClick);
            _list.push(_loc3_);
         }
         this.updateList();
         EventManager.on("INPUT_ERROR_CANCEL",this.passwordFail);
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         var b:BuffBuyConfigVO;
         var tip:String;
         var warn:WarnBar;
         var self:*;
         var event:MouseEvent = param1;
         if(_clicked)
         {
            return;
         }
         _clicked = true;
         b = event.currentTarget.buff;
         tip = "";
         tip = TipsManager.common("你确定花费");
         tip += TipsManager.selectColor(b.consume_count + "","#ed5400");
         tip += TipsManager.common("点券购买");
         tip += TipsManager.selectColor(b.name,"#000000");
         tip += TipsManager.common("吗？");
         warn = CreateComponent.createWarnBar(tip,0,true,false,false,passwordFail);
         warn.backFunction = function():void
         {
            var _loc1_:RequestVO = new RequestVO("scene.shopHandler.buyBuff",{"buyId":b.id},null,onBuyBack);
            ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc1_);
            _currentBuffBuyConfigVo = b;
         };
         self = this;
         warn.cancelFunction = function():void
         {
            self._clicked = false;
         };
      }
      
      private function passwordFail() : void
      {
         this._clicked = false;
      }
      
      private function onBuyBack(param1:Object) : void
      {
         var _loc5_:Array = null;
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:Object = null;
         var _loc7_:int = 0;
         var _loc4_:BuffServerVo = null;
         if(param1.code == 200)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_SHOW_ITEM",{
               "isDirectShow":true,
               "texts":[this._currentBuffBuyConfigVo.name]
            });
            BuffSceneManager.getIns().initData(param1.sceneBuff,false);
            ApplicationFacade.getInstance().sendNotification("CMD_CONSUME_ITEM",param1);
            ApplicationFacade.getInstance().sendNotification("UPDATE_MONEY");
            _loc5_ = [];
            _loc2_ = BuffSceneManager.getIns().buffServerVos;
            _loc6_ = 0;
            while(_loc6_ < param1.give.length)
            {
               _loc3_ = param1.give[_loc6_];
               if(_loc3_.type == "buff")
               {
                  _loc7_ = 0;
                  while(_loc7_ < _loc2_.length)
                  {
                     _loc4_ = _loc2_[_loc7_];
                     if(_loc4_.buffId == _loc3_.subType)
                     {
                        _loc5_.push(_loc4_);
                     }
                     _loc7_++;
                  }
               }
               _loc6_++;
            }
            ApplicationFacade.getInstance().sendNotification("CMD_ADD_SCENE_BUFF_IN_BATTLE",_loc5_);
            updateList();
         }
         this._clicked = false;
      }
      
      private function updateList() : void
      {
         var _loc10_:int = 0;
         var _loc2_:BuffBuyIconView = null;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:BuffServerVo = null;
         var _loc7_:int = 0;
         _loc2_ = null;
         var _loc1_:Array = BuffSceneManager.getIns().buffServerVos;
         _loc10_ = 0;
         while(_loc10_ < _list.length)
         {
            _loc2_ = _list[_loc10_];
            if(_loc2_ && _loc2_.buff)
            {
               _loc8_ = 0;
               _loc4_ = 0;
               while(_loc4_ < _loc2_.buff.buffSceneId.length)
               {
                  _loc6_ = _loc2_.buff.buffSceneId[_loc4_];
                  _loc5_ = 0;
                  while(_loc5_ < _loc1_.length)
                  {
                     _loc3_ = _loc1_[_loc5_];
                     if(_loc3_.buffId == _loc6_)
                     {
                        _loc8_++;
                        break;
                     }
                     _loc5_++;
                  }
                  _loc4_++;
               }
               if(_loc8_ >= _loc2_.buff.buffSceneId.length)
               {
                  _loc2_.visible = false;
               }
            }
            _loc10_++;
         }
         var _loc9_:Number = 0;
         _loc7_ = 0;
         while(_loc7_ < _list.length)
         {
            _loc2_ = _list[_loc7_];
            if(_loc2_.visible)
            {
               _loc2_.x = _loc9_;
               _loc9_ += 100;
            }
            _loc7_++;
         }
      }
      
      protected function onMouseOver(param1:Event) : void
      {
         var _loc3_:BuffBuyIconView = param1.currentTarget as BuffBuyIconView;
         var _loc2_:String = _loc3_.buff.describe;
         TipsManager.getIns().showSimple(_loc2_,_loc3_);
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         EventManager.off("INPUT_ERROR_CANCEL",this.passwordFail);
      }
   }
}

