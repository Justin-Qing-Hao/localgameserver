package modules.title.model
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.WardRobeManager;
   import com.ywxgame.models.vo.OrderVo;
   import controllers.ClickRoleHead;
   import flash.utils.Dictionary;
   import models.EquipmentParam;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.proxys.RequestProxy;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TitleOpenVo;
   import models.vo.module.TitleVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class TitleProxy extends RequestProxy
   {
      
      public static const NAME:String = "TitleProxy";
      
      public function TitleProxy(param1:String = null, param2:Object = null)
      {
         super("TitleProxy",param2);
      }
      
      private function supportedTitleOpen(id:Number) : TitleOpenVo
      {
         var open:TitleOpenVo = ItemVoManager.getIns().getConfigVoById(id,"TitleOpen") as TitleOpenVo;
         var title:TitleVo = ItemVoManager.getIns().getConfigVoById(id,"Title") as TitleVo;
         if(open == null || title == null)
         {
            trace("[title-compat] skipped unsupported title " + id);
            return null;
         }
         return open;
      }
      
      private function addOwnedTitle(entries:Dictionary, item:ItemVo, state:int, player:int = -1) : void
      {
         if(item == null)
         {
            return;
         }
         var open:TitleOpenVo = supportedTitleOpen(item.id);
         if(open == null)
         {
            return;
         }
         var title:TitleVo = ItemVoManager.getIns().getConfigVoById(item.id,"Title") as TitleVo;
         var order:OrderVo = new OrderVo(item.id,state,item.entityId,title.series);
         if(player >= 0)
         {
            order.pNum = player;
         }
         entries[open.series] = order;
      }
      
      public function get data() : Array
      {
         var configs:Array = ItemVoManager.getIns().getConfigVosByKey("TitleOpen");
         var result:Array = [];
         var entries:Dictionary = new Dictionary();
         for each(var open:TitleOpenVo in configs)
         {
            if(open != null && open.id == open.originalId && supportedTitleOpen(open.id) != null)
            {
               if(!open.isDoublePlayer || Unify.hasP2)
               {
                  entries[open.series] = new OrderVo(open.id,0,null,open.series);
               }
            }
         }
         var previousBagType:String = BagModelManager.getIns().type;
         BagModelManager.getIns().type = "title";
         var iterator:IIterator = BagModelManager.getIns().iterator;
         iterator.reset();
         while(iterator.hasNext())
         {
            addOwnedTitle(entries,iterator.next() as ItemVo,1);
         }
         BagModelManager.getIns().type = previousBagType;
         var player:UserVO = UserModelManager.getIns().playerUserVo1;
         if(player != null)
         {
            addOwnedTitle(entries,player.equipments.title,3,0);
         }
         player = UserModelManager.getIns().playerUserVo2;
         if(player != null)
         {
            addOwnedTitle(entries,player.equipments.title,3,1);
         }
         for(var series:String in entries)
         {
            var order:OrderVo = entries[series];
            open = supportedTitleOpen(order.id);
            if(open != null)
            {
               if(order.entityId == null)
               {
                  order.isUpdate = checkIsUpdate(open);
               }
               else if(open.nextTitleId > 0)
               {
                  order.isUpdate = checkIsUpdate(supportedTitleOpen(open.nextTitleId));
               }
               result.push(order);
            }
         }
         Unify.arraySortByParam(result,"order",true);
         return result;
      }
      
      private function checkIsUpdate(param1:TitleOpenVo) : Boolean
      {
         var _loc2_:Boolean = false;
         if(param1)
         {
            switch(param1.openType)
            {
               case "dungeonId":
                  _loc2_ = ItemVoManager.getIns().isPassLevel(param1.openSubType);
                  break;
               case "itemId":
                  _loc2_ = BagModelManager.getIns().getUseItemNumById(param1.openSubType) >= param1.openCount;
                  break;
               case "vip":
                  _loc2_ = VipModelManager.getIns().vipLevel >= param1.openSubType;
            }
         }
         return _loc2_;
      }
      
      public function activeTitle(param1:Object) : void
      {
         sendMessage("scene.titleHandler.activeTitle",activeTitleBack,param1);
      }
      
      private function activeTitleBack(param1:Object) : void
      {
         var _loc4_:TitleOpenVo = null;
         var _loc3_:Object = param1.give[0].data;
         var _loc2_:TitleOpenVo = supportedTitleOpen(_loc3_.id);
         if(_loc2_ == null)
         {
            return;
         }
         alert(237);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         if(_loc2_.nextTitleId > 0)
         {
            _loc4_ = ItemVoManager.getIns().getConfigVoById(_loc2_.nextTitleId,"TitleOpen") as TitleOpenVo;
            _loc3_["isUpdate"] = checkIsUpdate(_loc4_);
         }
         facade.sendNotification("CMD_UPDATE_ITEM",_loc3_);
         facade.sendNotification("UPDATE_ITEM",_loc3_);
         checkTitlePutdown(_loc2_.id);
         var _loc5_:Boolean = WardRobeManager.getIns().getCheckVipTitle(_loc3_.id);
         if(_loc5_)
         {
            facade.sendNotification("REFRESH_DATA",{
               "userId":ClickRoleHead.userVo.userId,
               "pNum":ClickRoleHead.userVo.ps
            });
         }
      }
      
      private function checkTitlePutdown(param1:Number) : void
      {
         var titleVo:TitleVo;
         var itemVo:ItemVo;
         var id:Number = param1;
         var callBack:* = function():void
         {
            equipPutOn({
               "index":ClickRoleHead.index,
               "itemVo":itemVo.clone
            });
         };
         var bodyItemVo:ItemVo = ClickRoleHead.userVo.equipments.title;
         if(bodyItemVo && bodyItemVo.id == id)
         {
            titleVo = ItemVoManager.getIns().getConfigVoById(ClickRoleHead.userVo.equipments.title.id) as TitleVo;
            if(titleVo != null && titleVo.buffSceneId != "-1")
            {
               itemVo = new ItemVo();
               itemVo.buildFromObject(bodyItemVo.cloneToObject());
               equipPutDown({
                  "index":ClickRoleHead.index,
                  "itemVo":itemVo.clone,
                  "callBack":callBack
               });
            }
         }
      }
      
      public function equipPutOn(param1:Object) : void
      {
         facade.sendNotification("CMD_PUT_ON_ITEM",param1,"backpack");
      }
      
      public function equipPutDown(param1:Object) : void
      {
         if(param1.index == 0)
         {
            if(UserModelManager.getIns().playerUserVo2)
            {
               if(UserModelManager.getIns().playerUserVo2.equipments.title)
               {
                  if(param1.itemVo.index != ClickRoleHead.index)
                  {
                     param1.index = 1;
                  }
               }
            }
         }
         else if(UserModelManager.getIns().playerUserVo1.equipments.title)
         {
            if(param1.itemVo.index != ClickRoleHead.index)
            {
               param1.index = 0;
            }
         }
         facade.sendNotification("CMD_PUT_DOWN_ITEM",param1,"backpack");
      }
      
      public function setTitleShow(param1:Object) : void
      {
         sendMessage("scene.characterHandler.setShowTitle",setTitleShowBack,param1);
      }
      
      private function setTitleShowBack(param1:*) : void
      {
         var _loc3_:Number = Number(NaN);
         trace(param1);
         var _loc2_:int = param1.index + 1;
         var _loc5_:Boolean = param1.show == 1;
         if(param1.index == 0)
         {
            UserModelManager.getIns().playerUserVo1.showTitle = param1.show;
            _loc3_ = UserModelManager.getIns().playerUserVo1.userId;
         }
         else
         {
            UserModelManager.getIns().playerUserVo2.showTitle = param1.show;
            _loc3_ = UserModelManager.getIns().playerUserVo1.userId;
         }
         var _loc4_:EquipmentParam = new EquipmentParam();
         _loc4_.ChangeShowTitle(_loc3_,_loc2_,_loc5_);
         facade.sendNotification("CMD_CHANGE_EQUIP",_loc4_);
      }
   }
}

