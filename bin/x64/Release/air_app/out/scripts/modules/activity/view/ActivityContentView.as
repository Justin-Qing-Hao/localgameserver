package modules.activity.view
{
   import com.ywxgame.face.IData;
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.ActivityManager;
   import flash.text.TextField;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.activity.utils.ActivityConst;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class ActivityContentView extends BasicView implements IData, IUpdate
   {
      
      private var vo:ActivityVo;
      
      private var vos:Array;
      
      private var inputView:ActivityInputView;
      
      private var items:Array = [];
      
      private var itemIcons:Array = [];
      
      private var posNameBtns:Array = [];
      
      private var txtArgot:TextField;
      
      public function ActivityContentView()
      {
         super();
         this.x = 311;
         this.y = 105;
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("containerPanel");
         createItem();
         txtArgot = TextManager.createInputTextField(108,203,180,25,"none",20,16711645);
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         var _loc2_:ItemIcon = null;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_ = new ItemIcon(this.moduleName);
            _loc2_.newAddEventListener("event-click",onClick);
            this.addChild(_loc2_);
            itemIcons.push(_loc2_);
            _loc3_++;
         }
         Unify.hide(items);
         Unify.hide(itemIcons);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc3_:BasicView = param1.currentTarget as BasicView;
         var _loc2_:Object = param1.data;
         if(_loc3_ as Item)
         {
            _loc2_.cdkey = inputView.data;
            if(checkSpecialId())
            {
               this.newDispatchEvent("event-click",_loc2_,1);
            }
         }
         else
         {
            this.newDispatchEvent("event-click",_loc2_,2);
         }
      }
      
      private function checkSpecialId() : Boolean
      {
         return ActivityManager.getIns().checkSpecialId(vo);
      }
      
      private function removeTxtArgot() : void
      {
         if(this.contains(txtArgot))
         {
            this.removeChild(txtArgot);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc7_:ActivityVo = null;
         var _loc8_:int = 0;
         var _loc14_:Array = null;
         var _loc9_:McButton = null;
         var _loc3_:Array = null;
         var _loc5_:TextField = null;
         Unify.hide(items);
         Unify.hide(itemIcons);
         Unify.clearData(itemIcons);
         vo = param1 as ActivityVo;
         this.removeTxtArgot();
         inputView.vo = vo;
         if(vo.childId != "-1")
         {
            vos = [];
            while(_loc6_ < vo.childIds.length)
            {
               _loc7_ = ItemVoManager.getIns().getConfigVoById(vo.childIds[_loc6_],"Activity") as ActivityVo;
               vos.push(_loc7_);
               _loc6_++;
            }
         }
         var _loc12_:int = 352;
         var _loc2_:int = 533;
         if(vo.isInput)
         {
            if(vo.childId == "-1")
            {
               _loc12_ -= 44;
            }
            else
            {
               _loc12_ -= vo.childIds.length * 63;
            }
            this.addChild(inputView);
            inputView.y = _loc12_;
            inputView.setIsInput(vo.isInput);
         }
         else
         {
            inputView.removeFromParent();
         }
         if(inputView.parent)
         {
            _loc12_ += inputView.height;
         }
         var _loc10_:Item = items[0];
         var _loc13_:ItemIcon = itemIcons[0];
         var _loc4_:Boolean = vo.iconUrl == "activity";
         if(vo.childId != "-1")
         {
            if(_loc4_)
            {
               _loc8_ = 422 / vos.length;
               _loc6_ = 0;
               while(_loc6_ < vos.length)
               {
                  _loc13_ = itemIcons[_loc6_];
                  _loc13_.setSize(_loc2_,_loc8_);
                  _loc13_.visible = true;
                  _loc13_.setMouseEvent();
                  _loc13_.y = _loc13_.height * _loc6_;
                  _loc13_.setData(vos[_loc6_]);
                  _loc6_++;
               }
            }
            else
            {
               _loc6_ = 0;
               while(_loc6_ < vos.length)
               {
                  _loc10_ = items[_loc6_];
                  _loc10_.visible = true;
                  _loc10_.y = _loc12_ + _loc10_.height * _loc6_;
                  _loc10_.setData(vos[_loc6_]);
                  _loc10_.setNumber(_loc6_ + 2);
                  _loc6_++;
               }
            }
         }
         else if(vo.rewardId != "-1")
         {
            _loc10_.visible = true;
            _loc10_.y = _loc12_;
            _loc10_.setData(vo);
            _loc10_.setNumber(1);
         }
         _loc13_ = itemIcons[0];
         if(_loc13_.visible == false)
         {
            if(inputView.parent)
            {
               _loc12_ -= inputView.height;
            }
            _loc13_.setSize(_loc2_,_loc12_);
            _loc13_.visible = true;
            _loc13_.setData(vo);
         }
         var _loc11_:Array = getPosNames(vo.posName);
         removePosNames();
         if(_loc11_.length > 0 && _loc11_[0].length == 3)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc11_.length)
            {
               _loc14_ = _loc11_[_loc6_];
               _loc9_ = createMcButton(null,null,_loc14_[2]);
               _loc9_.name = _loc14_[2];
               _loc9_.buttonmc.x = _loc14_[0];
               _loc9_.buttonmc.y = _loc14_[1];
               posNameBtns.push(_loc9_);
               if(vo.btnLabel != "-1")
               {
                  _loc3_ = vo.btnLabel.split(",");
                  _loc5_ = this.createTextField(2,7,125,27,"center",20);
                  _loc5_.text = _loc3_[_loc6_];
                  _loc9_.buttonmc.addChild(_loc5_);
               }
               _loc6_++;
            }
         }
         if(vo.resetType == 3)
         {
            this.addChild(txtArgot);
         }
      }
      
      private function getPosNames(param1:String) : Array
      {
         var _loc5_:int = 0;
         var _loc2_:String = null;
         var _loc4_:Array = param1.split(",");
         var _loc3_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc5_];
            _loc3_.push(_loc2_.split(";"));
            _loc5_++;
         }
         return _loc3_;
      }
      
      private function removePosNames() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McButton = null;
         _loc2_ = 0;
         while(_loc2_ < posNameBtns.length)
         {
            _loc1_ = posNameBtns[_loc2_];
            removeMcBtnEvent(_loc1_);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         posNameBtns.length = 0;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:String = param1.currentTarget.name;
         switch(_loc2_)
         {
            case "btnGroup":
               Unify.openWebByUrl(vo.webUrl);
               break;
            case "btnShop":
               this.newDispatchEvent("event-click",{
                  "param":{"type":0},
                  "moduleName":"shop"
               },3);
               break;
            case "btnQfriend":
               Unify.openWebByUrl(vo.webUrl.split(";")[0]);
               ActivityConst.saveId = vo.id;
               break;
            case "btnQzone":
               Unify.openWebByUrl(vo.webUrl.split(";")[1]);
               ActivityConst.saveId = vo.id;
               break;
            case "btn4399Live":
            case "btnContribute":
            case "btnEmpty":
               if(checkSpecialId())
               {
                  Unify.openWebByUrl(vo.webUrl);
               }
               break;
            case "btnFight":
               this.newDispatchEvent("event-click",{"moduleName":vo.webUrl},3);
               break;
            case "btnCommon":
               if(vo.resetType == 0)
               {
                  this.newDispatchEvent("event-click",{"moduleName":vo.iconUrl},3);
               }
               else if(vo.resetType == 1)
               {
                  this.newDispatchEvent("event-click",{"activeId":vo.id},4);
               }
               else if(vo.resetType == 2)
               {
                  Unify.openWebByUrl(vo.webUrl);
               }
               else if(vo.resetType == 3)
               {
                  this.newDispatchEvent("event-click",{"text":txtArgot.text},5);
               }
               break;
            default:
               this.newDispatchEvent("event-click",{
                  "param":vo.childId,
                  "moduleName":_loc2_
               },3);
         }
      }
      
      public function updateItem() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            items[_loc1_].updateItem();
            _loc1_++;
         }
      }
      
      public function setInput(param1:ActivityInputView) : void
      {
         inputView = param1;
      }
      
      public function get data() : String
      {
         return inputView.data;
      }
      
      override public function dispose() : void
      {
         removePosNames();
         super.dispose();
      }
   }
}

import com.ywxgame.face.IClear;
import com.ywxgame.face.IData;
import com.ywxgame.face.IUpdate;
import com.ywxgame.models.manager.ActivityManager;
import flash.events.MouseEvent;
import flash.geom.Point;
import flash.text.TextField;
import models.GameData;
import models.vo.module.ActivityVo;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;
import org.moon.utils.Scale9Image;

class Item extends BasicView implements IData, IUpdate
{
   
   public var vo:ActivityVo;
   
   private var mcBtn:McButton;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("rewardPanel");
      mcBtn = createMcButton("btn_submit");
      propMessage = createPropBodyMessage(87,6,5,5,5,5);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:RewardVo = null;
      var _loc4_:int = 0;
      var _loc3_:ItemVo = null;
      vo = param1 as ActivityVo;
      if(ItemVoManager.getIns().hasConfigVoById(vo.rewardId,"Reward"))
      {
         _loc2_ = ItemVoManager.getIns().getConfigVoById(vo.rewardId,"Reward") as RewardVo;
         propMessage.propBodyVisible(false);
         removePropBodyAll(propMessage);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.itemIds.length)
         {
            _loc3_ = new ItemVo();
            _loc3_.setItemIdNum(_loc2_.itemIds[_loc4_],_loc2_.itemNums[_loc4_]);
            propMessage.propBodys[_loc4_].addPropByItemVo(_loc3_);
            propMessage.propBodys[_loc4_].visible = true;
            _loc4_++;
         }
         addPropBodyEvent(propMessage);
      }
      updateItem();
   }
   
   public function updateItem() : void
   {
      var _loc1_:int = 0;
      if(vo)
      {
         _loc1_ = ActivityManager.getIns().getRewardNum(vo.id);
         if(_loc1_ >= vo.receiveNum)
         {
            removeMcBtnEvent(mcBtn);
            mcBtn.buttonmc.gotoAndStop(4);
         }
         else
         {
            addMcBtnEvent(mcBtn);
            mcBtn.buttonmc.gotoAndStop(1);
         }
      }
   }
   
   public function setNumber(param1:int) : void
   {
      mainPanel["icon"].gotoAndStop(param1);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",{"activeId":vo.id});
   }
}

class ItemIcon extends BasicView implements IData, IClear
{
   
   public var vo:ActivityVo;
   
   private var icon:Scale9Image;
   
   private var iconLoad:IconLoad;
   
   private var pos:Point;
   
   private var text:TextField;
   
   public function ItemIcon(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      icon = new Scale9Image(getBitmap("iconBg"));
      iconLoad = new IconLoad();
      this.addChild(icon);
      this.addChild(iconLoad);
      this.iconLoad.addEventListener("click",onClick);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",vo);
   }
   
   override public function setSize(param1:Number = 10, param2:Number = 10) : void
   {
      icon.width = param1;
      icon.height = param2;
      var _loc4_:Number = icon.width - 50 >> 1;
      var _loc3_:Number = icon.height - 50 >> 1;
      pos = new Point(_loc4_,_loc3_);
   }
   
   public function setMouseEvent(param1:Boolean = true) : void
   {
      this.iconLoad.mouseChildren = param1;
      this.iconLoad.mouseEnabled = param1;
      this.iconLoad.buttonMode = param1;
   }
   
   public function clearData() : void
   {
      iconLoad.clearData();
      setMouseEvent(false);
      if(text)
      {
         this.removeChild(text);
         text = null;
      }
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as ActivityVo;
      var _loc2_:String = iconLoad.getIconUrlByType("activity",vo.picture);
      iconLoad.load(_loc2_,pos.x,pos.y);
      if(vo.id == 2)
      {
         text = createTextField(12,350,100,20,"left",18,0);
         if(userVo.level >= 20 && ItemVoManager.getIns().isPassLevel(int(vo.dungeonId)))
         {
            text.text = "您的UID：" + GameData.uid + " 已获得领取公测礼包资格";
         }
         else
         {
            text.text = "您的UID：" + GameData.uid + " 暂未获得领取公测礼包资格";
         }
      }
      else if(vo.id == 7)
      {
         text = createTextField(475,78,100,20,"left",18);
         text.text = ItemVoManager.getIns().getConfigVoById(1,"Notice").ver;
      }
      if(vo.webUrl == "-1" && vo.iconUrl == "-1")
      {
         this.setMouseEvent(false);
      }
      if(vo.type == 2)
      {
         this.setMouseEvent();
      }
      this.createProp();
   }
   
   private function createProp() : void
   {
      var _loc2_:int = 0;
      if(propMessage)
      {
         this.removePropBodyAll(propMessage);
         propMessage.removeFromParent(true);
         propMessage = null;
      }
      var _loc1_:int = int(vo.itemIds.length);
      if(vo.itemId != "-1")
      {
         propMessage = this.createPropBodyMessage(110,320,_loc1_,_loc1_,5);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            propMessage.propBodys[_loc2_].addPropByItemVo(new ItemVo(vo.itemIds[_loc2_],0));
            _loc2_++;
         }
         this.addPropBodyEvent(propMessage);
      }
   }
   
   override public function dispose() : void
   {
      if(this.iconLoad)
      {
         this.iconLoad.removeEventListener("click",onClick);
         this.iconLoad.removeFromParent(true);
         this.iconLoad = null;
      }
      super.dispose();
   }
}
