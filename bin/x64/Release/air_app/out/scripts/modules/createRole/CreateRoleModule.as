package modules.createRole
{
   import com.ywxgame.face.IUpdateByObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.vo.module.CreateRoleVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.abc.TextAttrManager;
   import modules.utils.RoleLoad;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class CreateRoleModule extends BasicModule
   {
      
      private var items:Array = [];
      
      private var text:TextField;
      
      private var container:MovieClip;
      
      private var pmum:MovieClip;
      
      private var type:int;
      
      private var saveNum:int;
      
      private var roleUrl:String;
      
      private var index:int = 0;
      
      private var selects:Array = [];
      
      private var currVo:CreateRoleVo;
      
      private var iconLoad:CreateResist;
      
      private var tm:TextAttrManager;
      
      private var createTestRole:CreateTestRole;
      
      private var createBody:CreateBody;
      
      private var nameLoad:RoleLoad;
      
      private var tabbar:McTabBar;
      
      public function CreateRoleModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         container = mainPanel["container"];
         pmum = mainPanel["pmum"];
         pmum.stop();
         text = TextManager.createTextMultiline(686,298,215,150,18);
         this.addChild(text);
         createItem();
         iconLoad = new CreateResist();
         this.addChild(iconLoad);
         iconLoad.x = 750;
         iconLoad.y = 230;
         createBody = new CreateBody();
         container.addChild(createBody);
         nameLoad = new RoleLoad();
         mainPanel["id"].addChild(nameLoad);
         tm = new TextAttrManager(this);
         var _loc2_:int = 133;
         var _loc3_:int = 0;
         var _loc1_:int = 33;
         tm.createRect(686,_loc2_ + _loc3_++ * _loc1_,214,153,25);
         tm.createRect(686,_loc2_ + _loc3_++ * _loc1_,214,154,25);
         tm.createRect(686,_loc2_ + _loc3_++ * _loc1_,214,155,25);
         tm.createRect(686,_loc2_ + _loc3_++ * _loc1_,214,156,25);
         tm.createRect(686,_loc2_ + _loc3_++ * _loc1_,214,157,25);
         if(GameData.isDevelopLocal)
         {
            createTestRole = new CreateTestRole(this);
         }
         this.createTabbar();
      }
      
      protected function createTabbar() : void
      {
         tabbar = this.getMcTabBar(["btn_1","btn_2"]);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(initData)
         {
            type = tabbar.tabbarIndex + 1;
            this.initView();
         }
      }
      
      public function reset() : void
      {
         index = 0;
         selects.length = 0;
         pmum.gotoAndStop(1);
         updateItem();
      }
      
      override public function setInitData(param1:Object) : void
      {
         initData = param1;
         type = initData.localData.type;
         saveNum = initData.localData.saveNum;
         this.initView();
      }
      
      public function initView() : void
      {
         if(type == 1)
         {
            Unify.hide(mainPanel["resetBtn"],pmum);
         }
         else
         {
            Unify.show(mainPanel["resetBtn"],pmum);
         }
         setTimeout(reset,100);
      }
      
      private function createItem() : void
      {
         var _loc5_:int = 0;
         var _loc4_:CreateRoleVo = null;
         var _loc2_:Item = null;
         var _loc3_:Array = ItemVoManager.getIns().getConfigVosByKey("CreateRole");
         var _loc1_:int = 0;
         Unify.arraySortByParam(_loc3_,"id");
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_.isUse == 1)
            {
               _loc2_ = new Item(moduleName,_loc4_);
               _loc2_.newAddEventListener("event-click",onClick);
               _loc2_.addEventListener("mouseOver",onOverOut);
               _loc2_.addEventListener("mouseOut",onOverOut);
               this.addChild(_loc2_);
               items.push(_loc2_);
               _loc1_++;
            }
            _loc5_++;
         }
      }
      
      private function onOverOut(param1:MouseEvent) : void
      {
         if(index == 2)
         {
            return;
         }
         var _loc2_:Item = param1.currentTarget as Item;
         if(param1.type == "mouseOver")
         {
            _loc2_.overOut("over");
         }
         else
         {
            _loc2_.overOut("out");
         }
         countRank();
      }
      
      private function updateItem() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            IUpdateByObject(items[_loc1_]).updateByObject(true);
            _loc1_++;
         }
         countRank();
      }
      
      private function countRank() : void
      {
         Unify.displayRankY(items,580);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = param1.currentTarget as Item;
         currVo = param1.data as CreateRoleVo;
         if(type == 1)
         {
            updateItem();
            _loc2_.updateByObject(false);
            selects.length = 0;
            selects.push(currVo.roleId);
         }
         else
         {
            _loc2_.updateByObject(false);
            index = index + 1;
            _loc2_.selectPNum(index);
            selects.push(currVo.roleId);
            pmum.gotoAndStop(index + 1);
            if(index == 2)
            {
               _loc3_ = 0;
               while(_loc3_ < items.length)
               {
                  items[_loc3_].noButtonModel();
                  _loc3_++;
               }
            }
         }
         selectRole();
         countRank();
      }
      
      private function selectRole() : void
      {
         setMcFrame("survival");
         setMcFrame("operate");
         setMcFrame("atk");
         setMcFrame("smart");
         text.text = currVo.describe;
         createBody.setData(currVo.roleId);
         nameLoad.setIdAndName(currVo.roleId,"createName");
         iconLoad.setData(currVo.iconId);
      }
      
      private function setMcFrame(param1:String) : void
      {
         mainPanel[param1].gotoAndStop(currVo[param1]);
      }
      
      public function get isSelectComplete() : Boolean
      {
         if(type == 1 && selects.length == 1)
         {
            return true;
         }
         if(type == 2 && selects.length == 2)
         {
            return true;
         }
         return false;
      }
      
      public function get data() : Object
      {
         var _loc1_:Object = null;
         _loc1_ = {"index":saveNum};
         _loc1_.isNewPlayer = true;
         if(selects.length == 1)
         {
            _loc1_.roleId1 = selects[0];
         }
         else
         {
            _loc1_.roleId1 = selects[0];
            _loc1_.roleId2 = selects[1];
         }
         if(createTestRole && createTestRole.hasConfig)
         {
            _loc1_.roleId1 = createTestRole.roleId;
         }
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onClick);
               _loc1_.removeEventListener("mouseOver",onOverOut);
               _loc1_.removeEventListener("mouseOut",onOverOut);
               _loc2_++;
            }
            items = null;
         }
         if(createBody)
         {
            createBody.removeFromParent(true);
            createBody = null;
         }
         super.dispose();
      }
   }
}

import com.greensock.TweenLite;
import com.wdcgame.engine.model.ResourceVO;
import com.ywxgame.face.IData;
import com.ywxgame.face.IUpdateByObject;
import flash.display.DisplayObject;
import flash.display.MovieClip;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.utils.setTimeout;
import models.vo.module.CreateRoleVo;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.RoleLoad;
import modules.utils.Unify;
import org.moon.basic.BasicUI;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IUpdateByObject
{
   
   private var vo:CreateRoleVo;
   
   private var pnum:MovieClip;
   
   private var roleLoad:RoleLoad;
   
   private var role:MovieClip;
   
   private var mcbtn:McButton;
   
   public var sizeHeight:int = 75;
   
   public function Item(param1:String, param2:Object)
   {
      this.moduleName = param1;
      super();
      setData(param2);
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("btnItem");
      pnum = mainPanel["pnum"];
      role = mainPanel["icon"];
      mcbtn = createMcButton("btnmc");
      this.setScale(0.75);
      Unify.hide(pnum);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      sendMessage();
   }
   
   private function sendMessage() : void
   {
      this.newDispatchEvent("event-click",vo);
   }
   
   protected function setData(param1:Object) : void
   {
      vo = param1 as CreateRoleVo;
      roleLoad = new RoleLoad();
      role.addChild(roleLoad);
      roleLoad.setIdAndName(vo.roleId,"createHead");
      if(vo.isUse == 0)
      {
         Unify.hide(mcbtn.buttonmc);
      }
      if(vo.isDefault == 1)
      {
         setTimeout(sendMessage,150);
      }
   }
   
   public function updateByObject(param1:Object) : void
   {
      if(vo.isUse == 1)
      {
         this.noButtonModel();
         mcbtn.buttonmc.gotoAndStop(3);
         this.setScale(1);
         if(param1 == true)
         {
            mcbtn.addEvent();
            mcbtn.isButtonModel = true;
            mcbtn.buttonmc.gotoAndStop(1);
            this.setScale(0.75);
            Unify.hide(pnum);
         }
      }
   }
   
   public function overOut(param1:String) : void
   {
      if(mcbtn.buttonmc.currentFrame != 3)
      {
         if(param1 == "over")
         {
            this.setScale(1);
         }
         else
         {
            this.setScale(0.75);
         }
      }
   }
   
   private function setScale(param1:Number) : void
   {
      var _loc4_:int = 0;
      var _loc2_:DisplayObject = null;
      var _loc3_:Array = [mcbtn.buttonmc,role];
      _loc4_ = 0;
      while(_loc4_ < _loc3_.length)
      {
         _loc2_ = _loc3_[_loc4_];
         _loc2_.scaleX = _loc2_.scaleY = param1;
         _loc2_.x = _loc2_.y = 0;
         sizeHeight = 75;
         if(param1 == 1)
         {
            _loc2_.scaleX = _loc2_.scaleY = param1;
            _loc2_.x = -30;
            sizeHeight = 100;
         }
         _loc4_++;
      }
   }
   
   public function noButtonModel() : void
   {
      mcbtn.removeEvent();
      mcbtn.isButtonModel = false;
   }
   
   public function selectPNum(param1:int) : void
   {
      Unify.show(pnum);
      pnum.gotoAndStop(param1);
   }
   
   override public function dispose() : void
   {
      if(mcbtn)
      {
         mcbtn.removeFromParent(true);
         mcbtn = null;
         vo = null;
         pnum = null;
         role = null;
      }
   }
}

class CreateTestRole extends BasicView
{
   
   private var array:Array = [];
   
   public function CreateTestRole(param1:BasicView)
   {
      var _loc3_:int = 0;
      var _loc2_:Sprite = null;
      super();
      param1.addChild(this);
      _loc3_ = 0;
      while(_loc3_ < 4)
      {
         _loc2_ = BasicUI.getRect(30,30,0,403 + 34 * _loc3_,12);
         _loc2_.alpha = 0;
         _loc2_.name = "" + _loc3_;
         array[_loc3_] = 0;
         _loc2_.addEventListener("click",onClick);
         this.addChild(_loc2_);
         _loc3_++;
      }
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:Sprite = param1.currentTarget as Sprite;
      array[_loc2_.name]++;
      trace(array);
      if(hasConfig)
      {
         trace("roleId=" + roleId);
      }
   }
   
   public function get hasConfig() : Boolean
   {
      var _loc2_:int = 0;
      var _loc1_:Array = ItemVoManager.getIns().getConfigVosByKey("CreateRole");
      _loc2_ = 0;
      while(_loc2_ < _loc1_.length)
      {
         if(_loc1_[_loc2_].roleId == roleId)
         {
            return true;
         }
         _loc2_++;
      }
      return false;
   }
   
   public function get roleId() : int
   {
      var _loc2_:int = 0;
      var _loc1_:String = "";
      _loc2_ = 0;
      while(_loc2_ < 4)
      {
         _loc1_ += array[_loc2_] - 1;
         _loc2_++;
      }
      return int(_loc1_);
   }
}

class CreateBody extends BasicView implements IData
{
   
   private var icon:RoleLoad;
   
   public function CreateBody()
   {
      super();
      icon = new RoleLoad();
      icon.isCenter = true;
      icon.newAddEventListener("complete",onComplete);
      this.addChild(icon);
      onTweenStart();
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:int = int(param1);
      icon.setIdAndName(_loc2_,"createBody");
   }
   
   private function onTweenStart() : void
   {
      if(icon)
      {
         TweenLite.to(icon,1,{
            "y":-10,
            "onComplete":onTweenOver
         });
      }
   }
   
   private function onTweenOver() : void
   {
      if(icon)
      {
         TweenLite.to(icon,1,{
            "y":10,
            "onComplete":onTweenStart
         });
      }
   }
   
   private function onComplete(param1:MoonEvent) : void
   {
      icon.setIconPos(-(icon.width >> 1),-(icon.height >> 1));
   }
   
   override public function dispose() : void
   {
      if(icon)
      {
         icon.removeFromParent(true);
         icon = null;
      }
      super.dispose();
   }
}

class CreateResist extends BasicView implements IData
{
   
   private var icons:Array = [];
   
   public function CreateResist()
   {
      super();
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc2_:int = 0;
      var _loc3_:IconLoad = null;
      var _loc4_:ResourceVO = null;
      removeIcon();
      var _loc6_:Array = String(param1).split(";");
      _loc5_ = 0;
      while(_loc5_ < _loc6_.length)
      {
         _loc2_ = int(_loc6_[_loc5_]);
         _loc3_ = new IconLoad();
         _loc3_.x = _loc5_ * 30;
         this.addChild(_loc3_);
         _loc4_ = ItemVoManager.getIns().getResourceVo(_loc2_);
         _loc3_.load(_loc3_.getIconUrlByType("resist",_loc4_.normal));
         icons.push(_loc3_);
         _loc5_++;
      }
   }
   
   private function removeIcon() : void
   {
      var _loc2_:int = 0;
      var _loc1_:IconLoad = null;
      _loc2_ = 0;
      while(_loc2_ < icons.length)
      {
         _loc1_ = icons[_loc2_];
         _loc1_.removeFromParent(true);
         _loc1_ = null;
         _loc2_++;
      }
      icons.length = 0;
   }
}
