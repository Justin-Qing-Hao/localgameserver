package modules.freeMaze.view.game
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.GameData;
   import models.proxys.RequestProxy;
   import models.vo.module.FreeMazeShopVo;
   import modules.basic.BasicView;
   import modules.freeMaze.model.BuffDataManager;
   import modules.freeMaze.model.FMProxy;
   import modules.freeMaze.model.SkinDataManager;
   import modules.freeMaze.utils.FMUnify;
   import modules.utils.IconLoad;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   
   public class Pocket extends BasicView
   {
      
      private var Y:int = 89;
      
      private var U:int = 85;
      
      private var I:int = 73;
      
      private var O:int = 79;
      
      private var P:int = 80;
      
      private var datas:Array = [];
      
      private var callBack:Function;
      
      private var proxy:RequestProxy;
      
      public function Pocket()
      {
         this.moduleName = "freeMaze";
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc1_:Array = SkinDataManager.getIns().data;
         for each(var _loc3_:Object in _loc1_)
         {
            if(_loc3_.type == 4)
            {
               datas.push(_loc3_);
            }
         }
         var _loc2_:int = datas.length + 1;
         propMessage = createPropBodyMessage(0,0,_loc2_,_loc2_,0,0);
         propMessage.y = GameData.STAGE_HEIGHT - propMessage.height;
         propMessage.x = GameData.STAGE_WIDTH - propMessage.width >> 1;
         propMessage.alpha = 0.6;
         this.loadData();
         proxy = new RequestProxy();
      }
      
      private function loadData() : void
      {
         var _loc7_:int = 0;
         var _loc6_:FreeMazeShopVo = null;
         var _loc1_:PropBody = null;
         var _loc2_:IconLoad = null;
         var _loc3_:TextField = null;
         var _loc5_:TextField = null;
         var _loc4_:Array = ["Y","U","I","O","P"];
         _loc7_ = 0;
         while(_loc7_ < datas.length)
         {
            _loc6_ = datas[_loc7_];
            _loc1_ = propMessage.propBodys[_loc7_];
            _loc2_ = new IconLoad();
            _loc2_.load(_loc2_.getIconUrlByType("freeMaze/shop",_loc6_.icon));
            _loc2_.scaleX = _loc2_.scaleY = 0.9;
            _loc1_.addIcon(_loc2_,2,2);
            _loc1_.data = _loc6_;
            _loc3_ = this.createTextField(32,24,1,1,"center",14,16777215,true);
            _loc3_.text = _loc4_[_loc7_];
            _loc1_.addChild(_loc3_);
            _loc5_ = this.createTextField(6,0,1,1,"center",14,16777215,true);
            _loc5_.text = "0";
            _loc5_.name = "txtNum";
            _loc1_.addChild(_loc5_);
            _loc1_.addEventListener("mouseMove",onTips);
            _loc7_++;
         }
         this.addCloseText();
         update();
      }
      
      private function addCloseText() : void
      {
         var _loc1_:PropBody = propMessage.propBodys[propMessage.propBodys.length - 1];
         var _loc2_:TextField = this.createTextField(20,10,1,1,"center",16,16777215,true);
         _loc2_.text = "返回";
         _loc1_.addChild(_loc2_);
         _loc1_.addEventListener("click",onClose);
      }
      
      protected function onTips(param1:MouseEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         var _loc3_:Object = _loc2_.data;
         if(_loc3_.tips != "-1")
         {
            TipsManager.getIns().showSimple(_loc3_.tips,_loc2_);
         }
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         this.newDispatchEvent("over");
      }
      
      public function update() : void
      {
         var _loc6_:int = 0;
         var _loc5_:FreeMazeShopVo = null;
         var _loc2_:PropBody = null;
         var _loc3_:Object = null;
         var _loc1_:int = 0;
         var _loc4_:TextField = null;
         this.visible = FMUnify.isPlayTest2;
         _loc6_ = 0;
         while(_loc6_ < datas.length)
         {
            _loc5_ = datas[_loc6_];
            _loc2_ = propMessage.propBodys[_loc6_];
            _loc3_ = FMProxy.myInfoVo != null ? FMProxy.myInfoVo.items : {};
            _loc1_ = int(_loc3_[_loc5_.id] || 0);
            _loc4_ = _loc2_.getChildByName("txtNum") as TextField;
            _loc4_.text = String(_loc1_);
            this.imageIsGray(_loc2_.icon,_loc1_ == 0);
            _loc6_++;
         }
      }
      
      override protected function createPropBodyMessage(param1:int = 0, param2:int = 0, param3:int = 1, param4:int = 0, param5:Number = 0, param6:Number = 0, param7:int = 0) : PropMessage
      {
         var _loc8_:PropMessage = new PropMessage(this.getClass("min_body"),param3,param4,param5,param6);
         this.addChild(_loc8_);
         _loc8_.x = param1;
         _loc8_.y = param2;
         return _loc8_;
      }
      
      public function userItem(param1:int, param2:Function) : void
      {
         if(this.visible)
         {
            this.callBack = param2;
            switch(param1)
            {
               case Y:
                  this.checkItem(2);
                  break;
               case U:
                  this.checkItem(3);
                  break;
               case I:
                  this.checkItem(4);
                  break;
               case O:
                  this.checkItem(5);
                  break;
               case P:
                  this.checkItem(6);
            }
         }
      }
      
      private function checkItem(param1:*) : void
      {
         var _loc3_:PropBody = propMessage.propBodys[param1 - 2];
         var _loc4_:TextField = _loc3_.getChildByName("txtNum") as TextField;
         var _loc2_:int = Number(_loc4_.text);
         if(_loc2_ > 0)
         {
            if(BuffDataManager.getIns().hasData(param1) == false)
            {
               BuffDataManager.getIns().getDataByIndex(param1);
               proxy.sendMessage("scene.userMazeHandler.useItem",useItemBack,{"id":_loc3_.data.id});
            }
         }
      }
      
      private function useItemBack(param1:Object) : void
      {
         if(Boolean(this.callBack))
         {
            this.callBack();
         }
         FMProxy.myInfoVo.items = param1.items;
         this.update();
      }
   }
}

