package modules.mall.view
{
   import com.wdcgame.engine.managers.ManModelManager;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import models.EquipmentParam;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.abc.RoleHeadView;
   import modules.mall.iface.IBuy;
   import modules.mall.utils.MallConst;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   import viewers.component.ManDisplay;
   
   public class MallSz extends MallBasic
   {
      
      private var roleDisplay:ManDisplay;
      
      private var roleHeadView:RoleHeadView;
      
      private var _userVo:UserVO;
      
      private var totalDatas:Array;
      
      private var bodyView:BodyView;
      
      private var rolePoint:Point;
      
      public function MallSz()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClip("fashionPanel");
         mainPanel["btnBuy"].addEventListener("click",onClickBuy);
         bodyView = new BodyView(this);
         bodyView.x = 104;
         bodyView.y = 387;
         this.addChild(bodyView);
         setHeadData();
      }
      
      override public function setMallData(param1:Array) : void
      {
         totalDatas = param1;
         selectMallData();
      }
      
      private function selectMallData() : void
      {
         var _loc4_:int = 0;
         var _loc3_:MallVo = null;
         var _loc2_:int = 0;
         datas = [];
         var _loc1_:int = _userVo.charId;
         _loc4_ = 0;
         while(_loc4_ < totalDatas.length)
         {
            _loc3_ = totalDatas[_loc4_];
            _loc2_ = int(String(_loc1_).substr(3,1));
            if(_loc2_ == _loc3_.roleConditions)
            {
               datas.push(_loc3_);
            }
            _loc4_++;
         }
         updateData();
      }
      
      override protected function initView() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IBuy = null;
         onePageNum = 6;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new BuyItem();
            BuyItem(_loc1_).getPropBody().addEventListener("click",onFashionClick);
            items.push(BuyBasic(_loc1_));
            this.addChild(BuyBasic(_loc1_));
            _loc2_++;
         }
         if(MallConst.isMall)
         {
            rolePoint = new Point(195,342);
            Unify.displayRank(items,2,9,9,341,130);
         }
         else
         {
            rolePoint = new Point(195,360);
            Unify.displayRank(items,2,9,9,341,150);
         }
         createRole(userVo);
      }
      
      protected function onFashionClick(param1:MouseEvent) : void
      {
         var _loc3_:PropBody = param1.currentTarget as PropBody;
         var _loc5_:String = _loc3_.prop.fashionVo.part;
         var _loc2_:int = ItemVoManager.getIns().getPropAttribute(_loc3_.prop.ID,"resourceId") as int;
         var _loc4_:ItemVo = _loc3_.prop.itemVo;
         _loc4_.data = BuyBasic(_loc3_.parent.parent).mallVo;
         _loc4_.entityId = "fashion" + _loc4_.data.id;
         _loc4_.part = _loc5_;
         bodyView.setData(_loc4_);
      }
      
      public function updateBodyFashion(param1:ItemVo, param2:int) : void
      {
         var _loc4_:String = param1.part;
         var _loc3_:EquipmentParam = new EquipmentParam();
         if(param2 > 0)
         {
            _userVo.equipments.addItem(param1);
         }
         else
         {
            _userVo.equipments.removeItem(param1);
         }
         _loc3_.ChangeYf_Mz_Wp_Cb(_userVo.userId,_userVo.ps,_loc4_,param2);
         roleDisplay.ChangeEquipment(_loc3_);
      }
      
      private function removeRole() : void
      {
         if(roleDisplay)
         {
            this.removeChild(roleDisplay.gameObject);
            roleDisplay.Destroy();
            roleDisplay = null;
         }
      }
      
      private function createRole(param1:UserVO) : void
      {
         _userVo = new UserVO();
         _userVo.buildFromUVO(param1);
         _userVo.equipments = new Equipment();
         _userVo.equipments.buildFromObject({});
         _userVo.showFashion = 1;
         _userVo.configVo = ManModelManager.getIns().getManById(param1.charId,true);
         _userVo.clearTakeSkill();
         _userVo.userId = param1.userId;
         removeRole();
         roleDisplay = new ManDisplay(_userVo.charId,_userVo,rolePoint.x,rolePoint.y);
         this.addChild(roleDisplay.gameObject);
      }
      
      public function setHeadData() : void
      {
         if(UserModelManager.getIns().playerUserVo2)
         {
            if(roleHeadView)
            {
               roleHeadView.newRemoveEventListener("change",onChange);
               roleHeadView.removeFromParent(true);
               roleHeadView = null;
            }
            roleHeadView = new RoleHeadView(new Point(2,200),new Point(2,315));
            roleHeadView.newAddEventListener("change",onChange);
            addChild(roleHeadView);
         }
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc3_:UserVO = null;
         var _loc2_:int = int(param1.data);
         if(_loc2_ == 0)
         {
            _loc3_ = UserModelManager.getIns().playerUserVo1;
         }
         else
         {
            _loc3_ = UserModelManager.getIns().playerUserVo2;
         }
         createRole(_loc3_);
         selectMallData();
      }
      
      public function get param() : Object
      {
         return bodyView.param;
      }
      
      public function getUserVo() : UserVO
      {
         return userVo;
      }
      
      private function onClickBuy(param1:MouseEvent) : void
      {
         this.newDispatchEvent("event-click",param,2);
      }
      
      override public function dispose() : void
      {
         var _loc1_:IBuy = null;
         var _loc2_:int = 0;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = items[_loc2_];
               BuyBasic(_loc1_).removeFromParent(true);
               BuyItem(_loc1_).getPropBody().removeEventListener("click",onFashionClick);
               _loc1_ = null;
               _loc2_++;
            }
            items.length = 0;
            items = null;
            mainPanel["btnBuy"].removeEventListener("click",onClickBuy);
            bodyView.removeFromParent(true);
            bodyView = null;
         }
         removeRole();
      }
   }
}

import com.ywxgame.face.IClear;
import com.ywxgame.face.IData;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.mall.view.MallSz;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class BodyView extends BasicView implements IData, IClear
{
   
   private var parentView:MallSz;
   
   public function BodyView(param1:MallSz)
   {
      parentView = param1;
      super();
   }
   
   override protected function render() : void
   {
      createView();
      tipType = "mall";
   }
   
   protected function createView() : void
   {
      var _loc4_:int = 0;
      var _loc1_:PropBody = null;
      propMessage = createPropBodyMessage(0,0,3,6);
      var _loc2_:Array = ["幻兵","幻衣","幻饰"];
      var _loc3_:Array = ["fashionWeapon","fashionArmor","fashionHelmet"];
      _loc4_ = 0;
      while(_loc4_ < 3)
      {
         _loc1_ = propMessage.propBodys[_loc4_];
         _loc1_.data = _loc3_[_loc4_];
         _loc1_.addEquipName(_loc2_[_loc4_]);
         _loc4_++;
      }
   }
   
   protected function removePropBodyEvent(param1:PropMessage) : void
   {
      var _loc3_:int = 0;
      var _loc2_:int = int(param1.propBodys.length);
      _loc3_ = 0;
      while(_loc3_ < _loc2_)
      {
         param1.propBodys[_loc3_].removeEvent();
         param1.propBodys[_loc3_].newRemoveEventListener("click",onMousePropHandler);
         param1.propBodys[_loc3_].newRemoveEventListener("mouseOver",onMousePropHandler);
         _loc3_++;
      }
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop && param1.type == "mouseOver")
      {
         TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
      }
      else
      {
         checkFashion(_loc2_.prop.itemVo,-1);
         TipsManager.getIns().removeTips();
         _loc2_.removeEvent();
         _loc2_.removeProp();
         _loc2_.icon.visible = true;
      }
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc3_:PropBody = null;
      removePropBodyEvent(propMessage);
      var _loc4_:ItemVo = param1 as ItemVo;
      _loc5_ = 0;
      while(_loc5_ < 3)
      {
         _loc3_ = propMessage.propBodys[_loc5_];
         if(_loc3_.data == _loc4_.part)
         {
            _loc3_.addPropByItemVo(_loc4_);
            _loc3_.icon.visible = false;
         }
         _loc5_++;
      }
      addPropBodyEvent(propMessage);
      var _loc2_:int = ItemVoManager.getIns().getPropAttribute(_loc4_.id,"resourceId") as int;
      checkFashion(_loc4_,_loc2_);
   }
   
   private function checkFashion(param1:ItemVo, param2:int) : void
   {
      parentView.updateBodyFashion(param1,param2);
   }
   
   public function clearData() : void
   {
      TipsManager.getIns().removeTips();
      removePropBodyAll(propMessage);
   }
   
   public function get param() : Object
   {
      var _loc3_:int = 0;
      var _loc1_:PropBody = null;
      var _loc2_:Array = [];
      _loc3_ = 0;
      while(_loc3_ < 3)
      {
         _loc1_ = propMessage.propBodys[_loc3_];
         if(_loc1_.prop)
         {
            _loc2_.push(_loc1_.prop.itemVo.data);
         }
         _loc3_++;
      }
      return _loc2_;
   }
   
   override public function dispose() : void
   {
      if(propMessage)
      {
         removePropBodyAll(propMessage);
         propMessage.removeFromParent(true);
         propMessage = null;
      }
   }
}
