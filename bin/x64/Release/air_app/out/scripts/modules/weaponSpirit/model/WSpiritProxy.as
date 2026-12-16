package modules.weaponSpirit.model
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import com.ywxgame.models.vo.OrderVo;
   import controllers.ClickRoleHead;
   import flash.utils.Dictionary;
   import models.EquipmentParam;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.WeaponSpiritVo;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class WSpiritProxy extends RequestProxy
   {
      
      public static const NAME:String = "WSpiritProxy";
      
      public static var wsBag:BagVO;
      
      public function WSpiritProxy(param1:String = null, param2:Object = null)
      {
         super("WSpiritProxy",param2);
      }
      
      public static function get data() : Array
      {
         var cgVo:WeaponSpiritVo;
         var orderVo:OrderVo;
         var iter:IIterator;
         var vo:ItemVo;
         var s:String;
         var checkIsUpdate:* = function(param1:WeaponSpiritVo):Boolean
         {
            return Unify.checkBagItemIsEnoughs(param1.openSubType,param1.openCount);
         };
         var vos:Array = Unify.vos("WeaponSpirit");
         var values:Array = [];
         var series:int = 1;
         var order:int = 1;
         var i:int = 0;
         var dic:Dictionary = new Dictionary();
         i = 0;
         while(i < vos.length)
         {
            cgVo = vos[i];
            orderVo = new OrderVo(cgVo.originalId,0,null,cgVo.series);
            if(!dic[cgVo.series])
            {
               dic[cgVo.series] = orderVo;
            }
            i = i + 1;
         }
         wsBag = BagModelManager.getIns().weaponSpirits;
         iter = wsBag.iterator;
         iter.reset();
         while(iter.hasNext())
         {
            vo = iter.next() as ItemVo;
            if(vo.index == ClickRoleHead.index)
            {
               cgVo = Unify.vo(vo.id,"WeaponSpirit");
               if(cgVo)
               {
                  orderVo = new OrderVo(cgVo.id,1,vo.entityId,cgVo.series);
                  dic[cgVo.series] = orderVo;
               }
            }
         }
         vo = Unify.player.p1.equipments.weaponSpirit;
         if(ClickRoleHead.index == 1)
         {
            vo = Unify.player.p2.equipments.weaponSpirit;
         }
         if(vo)
         {
            cgVo = Unify.vo(vo.id,"WeaponSpirit");
            orderVo = new OrderVo(cgVo.id,3,vo.entityId,cgVo.series);
            dic[cgVo.series] = orderVo;
         }
         for(s in dic)
         {
            orderVo = dic[s];
            cgVo = Unify.vo(orderVo.id,"WeaponSpirit");
            if(orderVo.entityId == null)
            {
               orderVo.isUpdate = checkIsUpdate(cgVo);
            }
            else
            {
               orderVo.isUpdate = checkIsUpdate(cgVo);
            }
            values.push(orderVo);
         }
         Unify.arraySortByParam(values,"order",true);
         return values;
      }
      
      public static function redPoint(param1:*) : Array
      {
         var _loc9_:int = 0;
         var _loc3_:Object = null;
         var _loc8_:WeaponSpiritVo = null;
         var _loc7_:int = 0;
         var _loc5_:Vector.<ConsumeVo> = undefined;
         var _loc2_:WeaponSpiritVo = null;
         var _loc6_:int = 0;
         var _loc4_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < param1.length)
         {
            _loc3_ = param1[_loc9_];
            _loc8_ = Unify.vo(_loc3_.id,"WeaponSpirit");
            _loc4_.push(0);
            if(_loc8_.nextId > 0)
            {
               _loc7_ = 0;
               if(!_loc3_.entityId)
               {
                  _loc5_ = ConsumeManager.getIns().getShowValues({
                     "consume_type":"item",
                     "consume_subType":_loc8_.openSubType,
                     "consume_count":_loc8_.openCount
                  });
               }
               else
               {
                  _loc2_ = Unify.vo(_loc8_.nextId,"WeaponSpirit");
                  _loc5_ = ConsumeManager.getIns().getShowValues({
                     "consume_type":"item",
                     "consume_subType":_loc2_.openSubType,
                     "consume_count":_loc2_.openCount
                  });
               }
               _loc6_ = 0;
               while(_loc6_ < _loc5_.length)
               {
                  if(_loc5_[_loc6_].hasItem)
                  {
                     _loc7_++;
                  }
                  _loc6_++;
               }
               if(_loc7_ == _loc5_.length)
               {
                  _loc4_[_loc9_] = _loc3_.entityId ? 2 : 1;
               }
            }
            _loc9_++;
         }
         return _loc4_;
      }
      
      public static function get hasRedPoint() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Array = WSpiritProxy.redPoint(WSpiritProxy.data);
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(_loc1_[_loc2_] > 0)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function advance(param1:Object) : void
      {
         sendMessage("scene.characterHandler.advanceWeaponSpirit",advanceBack,param1);
      }
      
      private function advanceBack(param1:Object) : void
      {
         this.alert(0,"激活成功");
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("UPDATE_WS");
         updateData(param1.give[0]);
      }
      
      public function upgrade(param1:Object) : void
      {
         sendMessage("scene.characterHandler.advanceWeaponSpirit",upgradeBack,param1);
      }
      
      private function upgradeBack(param1:Object) : void
      {
         this.alert(0,"进阶成功");
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         this.updateMagicWeapon(param1.weaponSpirit);
         if(param1.hasOwnProperty("buffs"))
         {
            BuffSceneManager.getIns().initData(param1.buffs);
            facade.sendNotification("UPDATE_LIGHT_EFFECT");
         }
         facade.sendNotification("NF_CHANGE_WEAPON_SPIRIT",{"userVo":ClickRoleHead.userVo});
      }
      
      private function updateMagicWeapon(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         if(ClickRoleHead.userVo.equipments.weaponSpirit)
         {
            if(ClickRoleHead.userVo.equipments.weaponSpirit.entityId == param1.entityId)
            {
               ClickRoleHead.userVo.equipments.updateItemByObject(param1);
               _loc2_ = true;
            }
         }
         BagModelManager.getIns().type = "weaponSpirit";
         BagModelManager.getIns().updateItemByObject(param1);
         updateData(param1);
      }
      
      private function updateData(param1:Object) : void
      {
         facade.sendNotification("UPDATE_ITEMVO",param1);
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
               if(UserModelManager.getIns().playerUserVo2.equipments.weaponSpirit)
               {
                  if(param1.itemVo.index != ClickRoleHead.index)
                  {
                     param1.index = 1;
                  }
               }
            }
         }
         else if(UserModelManager.getIns().playerUserVo1.equipments.weaponSpirit)
         {
            if(param1.itemVo.index != ClickRoleHead.index)
            {
               param1.index = 0;
            }
         }
         facade.sendNotification("CMD_PUT_DOWN_ITEM",param1,"backpack");
      }
      
      public function setShow(param1:Object) : void
      {
         sendMessage("scene.characterHandler.setShowWeaponSpirit",setShowBack,param1);
      }
      
      private function setShowBack(param1:*) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:int = param1.index + 1;
         var _loc5_:Boolean = param1.show == 1;
         if(param1.index == 0)
         {
            UserModelManager.getIns().playerUserVo1.showWeaponSpirit = param1.show;
            _loc3_ = UserModelManager.getIns().playerUserVo1.userId;
         }
         else
         {
            UserModelManager.getIns().playerUserVo2.showWeaponSpirit = param1.show;
            _loc3_ = UserModelManager.getIns().playerUserVo1.userId;
         }
         var _loc4_:EquipmentParam = new EquipmentParam();
         _loc4_.ChangeShowWeaponSpirit(_loc3_,_loc2_,_loc5_);
         facade.sendNotification("CMD_CHANGE_EQUIP",_loc4_);
      }
   }
}

