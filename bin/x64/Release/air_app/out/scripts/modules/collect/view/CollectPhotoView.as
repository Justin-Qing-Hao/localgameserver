package modules.collect.view
{
   import com.ywxgame.models.manager.CollectManager;
   import flash.text.TextField;
   import models.vo.module.CollectPhotoRewardVo;
   import models.vo.module.CollectPhotoVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPageArrowNoText;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class CollectPhotoView extends BasicViewNumPageArrowNoText
   {
      
      private var items:Array = [];
      
      private var datas:Array = [];
      
      private var txtPreload1:TextField;
      
      private var txtPreload2:TextField;
      
      private var txtName:TextField;
      
      private var tabbar1:McTabBar;
      
      private var tabbar2:McTabBar;
      
      private var txtNames:Array = [];
      
      private var maxNames:Array = [];
      
      private var photoMax:PhotoMax;
      
      private var btnReward:McButton;
      
      private var rewardId:int;
      
      private var preloadStr2:String;
      
      private var txtRewardTip:TextField;
      
      public function CollectPhotoView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:Item = null;
         var _loc4_:int = 0;
         var _loc3_:TextField = null;
         mainPanel = addMovieClipAt("photoPanel");
         super.render();
         onePageNum = 4;
         btnReward = this.createMcButton("btnReward");
         txtPreload1 = this.createTextField(710,118,144,23,"center",18,16777215,true,13395456);
         txtPreload2 = this.createTextField(625,493,122,25,"center",18);
         txtRewardTip = this.createTextField(432,493,122,25,"right",18);
         txtRewardTip.text = "奖励暂未开放";
         txtName = this.createTextField(293,487,64,28,"center",20,16763904,true,13382400);
         this.propMessage = this.createPropBodyMessage(430,473,3,3,5);
         var _loc1_:int = 6;
         _loc4_ = 0;
         while(_loc4_ < _loc1_)
         {
            _loc2_ = new Item(this.moduleName);
            _loc2_.newAddEventListener("event-click",onClick);
            this.addChild(_loc2_);
            this.items.push(_loc2_);
            _loc4_++;
         }
         Unify.displayRank(items,3,6,10,283,154);
         tabbar1 = this.getMcTabBar(["btn1","btn2","btn3","btn4","btn5","btn6"]);
         tabbar2 = this.getMcTabBar(["b1","b2","b3","b4"]);
         _loc4_ = 1;
         while(_loc4_ <= 4)
         {
            _loc3_ = this.createTextField(21,6,52,23);
            this.getMc("b" + _loc4_).addChild(_loc3_);
            txtNames.push(_loc3_);
            _loc4_++;
         }
         tabbar1.tabbarIndex = 0;
         photoMax = new PhotoMax(this.moduleName);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(param1.currentTarget.mcname == "btnReward")
         {
            this.newDispatchEvent("complete",{"id":rewardId});
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(param1.currentTarget == tabbar1)
         {
            setTabbarTable(tabbar1.tabbarIndex + 1);
         }
         else if(param1.currentTarget == tabbar2)
         {
            setTabbarType(tabbar2.tabbarIndex + 1);
         }
      }
      
      protected function setTabbarTable(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:CollectPhotoVo = null;
         var _loc3_:int = 0;
         datas = CollectManager.getIns().getPhotoVosByTabel(param1);
         var _loc2_:int = 1;
         Unify.hide(tabbar2.buttonmcs);
         maxNames = [];
         _loc5_ = 0;
         while(_loc5_ < datas.length)
         {
            _loc4_ = datas[_loc5_];
            if(_loc2_ == _loc4_.type)
            {
               maxNames.push(_loc4_.nameMax);
               _loc3_ = _loc2_ - 1;
               if(_loc3_ < onePageNum)
               {
                  txtNames[_loc3_].text = _loc4_.nameMax;
                  tabbar2.buttonmcs[_loc3_].visible = true;
               }
               _loc2_++;
            }
            _loc5_++;
         }
         if(this.hasArrowBtn)
         {
            recordPage = 0;
            total = maxNames.length;
            this.createMcNumberBar();
            this.showHideByType(total > onePageNum);
         }
         updatePreload();
         tabbar2.tabbarIndex = 0;
         setTabbarType(tabbar2.tabbarIndex + 1);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         Unify.hide(tabbar2.buttonmcs);
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = param1 * onePageNum + _loc3_;
            if(_loc2_ < maxNames.length)
            {
               txtNames[_loc3_].text = maxNames[_loc2_];
               tabbar2.buttonmcs[_loc3_].visible = true;
            }
            _loc3_++;
         }
         tabbar2.setAllCanSelect();
         tabbar2.tabbarIndex = 0;
      }
      
      protected function setTabbarType(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         param1 = recordPage * onePageNum + param1;
         var _loc3_:Array = CollectManager.getIns().getPhotoVosByType(param1,datas);
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc4_ < items.length)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(_loc3_[_loc4_]);
            }
            _loc4_++;
         }
         preloadStr2 = CollectManager.getIns().getPhotoPreload(param1,datas);
         txtName.text = maxNames[param1 - 1];
         txtPreload2.text = "进度：" + preloadStr2;
         this.updateProp();
         this.updateReward();
      }
      
      public function update() : void
      {
         if(datas != null)
         {
            setTabbarType(tabbar2.tabbarIndex + 1);
            updatePreload();
         }
      }
      
      private function updatePreload() : void
      {
         if(datas != null)
         {
            txtPreload1.text = "进度：" + CollectManager.getIns().getPhotoPreload(0,datas,true);
         }
      }
      
      public function updateReward() : void
      {
         var _loc2_:Boolean = CollectManager.getIns().hasPhotoReward(rewardId);
         var _loc1_:Array = preloadStr2.split("/");
         btnReward.buttonIsEnabled(true);
         if(_loc2_)
         {
            btnReward.isButtonModel = false;
            btnReward.removeEvent();
            btnReward.gotoStop(4);
         }
         else
         {
            btnReward.buttonIsEnabled(!txtRewardTip.visible);
            btnReward.removeEvent();
            btnReward.addEvent();
            btnReward.gotoStop(1);
            if(_loc1_[0] != _loc1_[1])
            {
               btnReward.buttonIsEnabled(false);
            }
         }
      }
      
      private function updateProp() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:ItemVo = null;
         rewardId = (tabbar1.tabbarIndex + 1) * 100 + (tabbar2.tabbarIndex + 1 + recordPage * onePageNum);
         var _loc4_:CollectPhotoRewardVo = Unify.vo(rewardId,"CollectPhotoReward") as CollectPhotoRewardVo;
         Unify.hide(propMessage.array);
         if(_loc4_)
         {
            this.removePropBodyAll(propMessage);
            _loc1_ = _loc4_.subType.split(",");
            _loc2_ = _loc4_.count.split(",");
            _loc5_ = 0;
            while(_loc5_ < _loc1_.length)
            {
               _loc3_ = new ItemVo(_loc1_[_loc5_],_loc2_[_loc5_]);
               propMessage.propBodys[_loc5_].addPropByItemVo(_loc3_);
               propMessage.propBodys[_loc5_].visible = true;
               _loc5_++;
            }
            this.addPropBodyEvent(propMessage);
         }
         Unify.hideShowNum([txtRewardTip],_loc4_ == null,1);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Item = param1.currentTarget as Item;
         if(param1.data == 1)
         {
            this.addChild(photoMax);
            photoMax.setPhoto(_loc2_.photo);
         }
         else if(param1.data == 2)
         {
            this.newDispatchEvent("event-click",_loc2_.removeData);
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(this.items)
         {
            if(this.items.length > 0)
            {
               _loc2_ = 0;
               while(_loc2_ < items.length)
               {
                  _loc1_ = this.items[_loc2_];
                  _loc1_.removeFromParent(true);
                  _loc1_ = null;
                  _loc2_++;
               }
               this.items = null;
            }
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.CollectManager;
import flash.display.DisplayObjectContainer;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.CollectPhotoVo;
import modules.basic.BasicHelp;
import modules.basic.BasicView;
import modules.utils.Photo;
import modules.utils.Unify;

class Item extends BasicView
{
   
   protected var txtName:TextField;
   
   protected var txtTime:TextField;
   
   protected var container:MovieClip;
   
   protected var vo:CollectPhotoVo;
   
   public var photo:Photo;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("photoItem");
      this.container = this.getMc("container");
      this.setContainer();
      this.addBtnEventByName("btn_close");
      txtName = this.createTextField(9,118,60,20,"left",14);
      txtTime = this.createTextField(102,118,72,20,"right",14);
      photo = new Photo();
      photo.setScaleMin();
      this.container.addChild(photo);
   }
   
   protected function setContainer() : void
   {
      this.container.removeChildren();
      this.container.buttonMode = true;
      this.container.addEventListener("click",onBtnClick);
      help = new BasicHelp(mainPanel);
      help.tip.addDisplayEvent("container",780);
   }
   
   public function setData(param1:CollectPhotoVo) : void
   {
      var _loc2_:Number = NaN;
      var _loc3_:Object = null;
      this.vo = param1;
      this.txtName.text = Unify.getSimpleString(param1.name,6,"...",false);
      var _loc4_:Boolean = false;
      if(_loc4_)
      {
         _loc2_ = Number(userVo.equipments.pet ? userVo.equipments.pet.id : 170111201);
         this.photo.setData(param1);
         this.photo.setPet({"id":_loc2_});
      }
      else
      {
         _loc3_ = CollectManager.getIns().getPhotoData(param1.id);
         this.photo.setIsGray(_loc3_ == null);
         if(_loc3_)
         {
            Unify.show(photo,txtName,txtTime);
            this.photo.setData(param1);
            this.photo.setPet(_loc3_);
            this.txtTime.text = DateModelManager.getIns().getFullDatetimeOther(_loc3_.time,true);
            this.show("btn_close");
         }
         else
         {
            this.txtTime.text = "";
            this.hide("btn_close");
            Unify.hide(photo,txtName,txtTime);
         }
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var e:MouseEvent = param1;
      var send:* = function():void
      {
         newDispatchEvent("event-click",type);
      };
      var type:int = e.currentTarget == this.container ? 1 : 2;
      if(type == 2)
      {
         againSure(781,"是否删除此相片？").backFunction = send;
      }
      else
      {
         send();
      }
   }
   
   public function get removeData() : Object
   {
      return {"id":vo.id};
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn_close");
      txtName = null;
      txtTime = null;
      container = null;
      vo = null;
   }
}

class PhotoMax extends Item
{
   
   protected var photoParent:DisplayObjectContainer;
   
   public function PhotoMax(param1:String)
   {
      super(param1);
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("photoMax");
      this.container = this.getMc("container");
      this.container.removeChildren();
      this.addBtnEventByName("btn_close");
   }
   
   public function setPhoto(param1:Photo) : void
   {
      this.photo = param1;
      this.photoParent = param1.parent;
      this.container.addChild(param1);
      param1.resetScale();
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      photoParent.addChild(photo);
      photo.setScaleMin();
      this.removeFromParent();
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn_close");
      container = null;
   }
}
