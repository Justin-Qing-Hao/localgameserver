package modules.title.view
{
   import com.ywxgame.face.IData;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.vo.OrderVo;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TitleVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   
   public class TitleShowView extends BasicView implements IData
   {
      
      private var item1:Item;
      
      private var item2:Item;
      
      private var orderVo:OrderVo;
      
      private var titleVo1:TitleVo;
      
      private var titleVo2:TitleVo;
      
      private var currentItemVo:ItemVo;
      
      public function TitleShowView()
      {
         super();
      }
      
      override protected function render() : void
      {
         item1 = new Item(this.moduleName,1);
         item2 = new Item(this.moduleName,2);
         item1.x = item2.x = 499;
         item1.y = 80;
         item2.y = 310;
         item1.newAddEventListener("event-click",onClick);
         item2.newAddEventListener("event-click",onClick);
         this.addChild(item1);
         this.addChild(item2);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      public function setData(param1:Object) : void
      {
         titleVo1 = param1.titleVo;
         orderVo = param1.orderVo;
         if(titleVo1.nextTitleId > 0)
         {
            titleVo2 = ItemVoManager.getIns().getConfigVoById(titleVo1.nextTitleId) as TitleVo;
         }
         else
         {
            titleVo2 = null;
         }
         setItemVo();
         item1.setData({
            "titleVo":titleVo1,
            "orderVo":orderVo,
            "itemVo":currentItemVo
         });
         item2.setData({
            "titleVo":titleVo2,
            "orderVo":orderVo
         });
      }
      
      private function setItemVo() : void
      {
         var _loc1_:UserVO = null;
         currentItemVo = null;
         if(orderVo.entityId)
         {
            if(orderVo.pNum == 0)
            {
               _loc1_ = UserModelManager.getIns().playerUserVo1;
               if(_loc1_.equipments.title)
               {
                  currentItemVo = _loc1_.equipments.title;
                  currentItemVo.index = 0;
               }
            }
            else if(orderVo.pNum == 1)
            {
               _loc1_ = UserModelManager.getIns().playerUserVo2;
               if(_loc1_.equipments.title)
               {
                  currentItemVo = _loc1_.equipments.title;
                  currentItemVo.index = 1;
               }
            }
            else if(currentItemVo == null)
            {
               BagModelManager.getIns().type = "title";
               currentItemVo = BagModelManager.getIns().getItemByEntityId(orderVo.entityId);
            }
         }
      }
      
      public function get titleItemVo() : ItemVo
      {
         return currentItemVo;
      }
      
      public function get isDo() : Boolean
      {
         var _loc1_:TitleVo = null;
         if(GameData.playerIsInTown == false)
         {
            if(titleVo1 && titleVo1.replace == -1)
            {
               alert(439);
               return false;
            }
            if(userVo.equipments.title)
            {
               _loc1_ = ItemVoManager.getIns().getConfigVoById(userVo.equipments.title.id,"Title") as TitleVo;
               if(_loc1_ && _loc1_.replace == -1)
               {
                  alert(439);
                  return false;
               }
            }
         }
         return true;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.vo.OrderVo;
import controllers.ClickRoleHead;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.TitleVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.AttributeValue;
import modules.utils.Unify;
import modules.utils.prop.Prop;
import org.moon.TextManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView implements IData
{
   
   private var orderVo:OrderVo;
   
   private var titleVo:TitleVo;
   
   private var itemVo:ItemVo;
   
   private var prop:Prop;
   
   private var txtLevel:TextField;
   
   private var txtProperty:TextField;
   
   private var txtProperty2:TextField;
   
   private var txtTime:TextField;
   
   private var txtDescribe:TextField;
   
   private var mcMoreBtn:McMoreButton;
   
   private var btnActivite:SimpleButton;
   
   private var index:int;
   
   public function Item(param1:String, param2:int)
   {
      super();
      this.moduleName = param1;
      this.index = param2;
      mainPanel = addMovieClip("showItem");
      this.addChild(mainPanel);
      mcMoreBtn = createMcMoreButton("btn_putOn");
      btnActivite = mainPanel["btn_activate"];
      btnActivite.addEventListener("click",onClick);
      mcMoreBtn.buttonmc.y = btnActivite.y;
      txtLevel = createTextField(10,6,38,25,"left",18);
      var _loc3_:TextField = createTextField(18,43,87,23);
      _loc3_.text = "装备效果：";
      txtProperty = TextManager.createTextMultiline(103,43,222,120,16);
      txtProperty2 = TextManager.createTextMultiline(210,43,222,120,16);
      this.addChild(txtProperty);
      this.addChild(txtProperty2);
      txtTime = createTextField(18,123,200,23,"left");
      txtDescribe = createTextField(18,152,300,23,"left");
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      if(orderVo.entityId != null)
      {
         if(orderVo.pNum != -1 && orderVo.pNum != ClickRoleHead.index)
         {
            alert(0,"请切换到对应角色下升级");
            return;
         }
      }
      this.newDispatchEvent("event-click",{"titleId":titleVo.id},"TITLE_ACTIVITE");
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(mcMoreBtn.currentPage == 0)
      {
         this.newDispatchEvent("event-click",null,"CMD_PUT_ON_ITEM");
      }
      else
      {
         this.newDispatchEvent("event-click",null,"CMD_PUT_DOWN_ITEM");
      }
   }
   
   public function setData(param1:Object) : void
   {
      var values:Array;
      var i:int;
      var v:Object;
      var len:int;
      var len2:int;
      var doValue:*;
      var timeObj:Object;
      var buffId:int;
      var str:String;
      var data:Object = param1;
      titleVo = data.titleVo;
      orderVo = data.orderVo;
      itemVo = data.itemVo;
      this.visible = titleVo != null;
      if(titleVo)
      {
         doValue = function(param1:Object):String
         {
            var _loc2_:Object = titleVo.showDataJson;
            if(_loc2_)
            {
               if(_loc2_[param1.attrName])
               {
                  return _loc2_[param1.attrName];
               }
            }
            return param1.value;
         };
         values = AttributeValue.getConfigAttributeArray(titleVo.cloneToObject());
         addProp();
         txtLevel.text = Unify.getLevelFormat(titleVo.lv);
         txtProperty.text = "";
         txtProperty2.text = "";
         if(values.length > 10)
         {
            TextManager.setFontSize(txtProperty,12);
            TextManager.setFontSize(txtProperty2,12);
         }
         else
         {
            TextManager.setFontSize(txtProperty,16);
            TextManager.setFontSize(txtProperty2,16);
         }
         i = 0;
         while(i < values.length)
         {
            v = values[i];
            v["order"] = ItemVoManager.getIns().getConfigVoByProperty("name",v.attrName,"AttributeOrder").id;
            i = i + 1;
         }
         Unify.arraySortByParam(values,"order");
         len = Math.ceil(values.length / 2);
         len2 = int(values.length);
         i = 0;
         while(i < len)
         {
            v = values[i];
            txtProperty.appendText(v.name + ":" + doValue(v) + "\n");
            i = i + 1;
         }
         i = len;
         while(i < len2)
         {
            v = values[i];
            txtProperty2.appendText(v.name + ":" + doValue(v) + "\n");
            i = i + 1;
         }
         if(titleVo.usefulLife != -1)
         {
            txtTime.text = "有  效  期：" + titleVo.usefulLife + "天";
            if(itemVo)
            {
               timeObj = AttributeValue.getFashionTime(itemVo.startTime,itemVo.expiredTime);
               txtTime.text = "有  效  期：" + timeObj.num;
            }
         }
         else
         {
            txtTime.text = "";
         }
         if(titleVo.isBuff == 1)
         {
            buffId = int(prop.titleVo.buffSceneIds[0]);
            str = ItemVoManager.getIns().getConfigVoById(buffId,"BuffScene").describe;
            txtProperty.appendText(str + "\n");
         }
         if(orderVo.entityId && index == 1)
         {
            txtDescribe.text = "";
         }
         else
         {
            txtDescribe.text = "获得途径：" + titleVo.wayDescribe;
         }
      }
      btnActivite.visible = false;
      mcMoreBtn.buttonmc.visible = false;
      if(orderVo.entityId == null)
      {
         if(index == 1)
         {
            btnActivite.visible = true;
         }
      }
      else if(index == 1)
      {
         mcMoreBtn.buttonmc.visible = true;
         mcMoreBtn.currentPage = orderVo.pNum >= 0 ? 1 : 0;
      }
      else
      {
         btnActivite.visible = true;
      }
      if(btnActivite.visible)
      {
         imageIsGray(btnActivite,!orderVo.isUpdate);
         btnActivite.mouseEnabled = orderVo.isUpdate;
      }
   }
   
   private function addProp() : void
   {
      if(prop)
      {
         prop.removeFromParent(true);
         prop = null;
      }
      prop = new Prop(null);
      prop.newAddEventListener("complete",onPropCom);
      prop.isCenter = false;
      this.addChild(prop);
      prop.setPropId(titleVo.id);
   }
   
   private function onPropCom(param1:*) : void
   {
      prop.x = (-prop.width >> 1) + 170;
      prop.y = (-prop.height >> 1) + 18;
   }
}
