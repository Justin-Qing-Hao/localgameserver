package modules.refine.model
{
   import com.ywxgame.face.IItemVo;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.BuffSceneManager;
   import controllers.ClickRoleHead;
   import flash.utils.setTimeout;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.proxys.RequestProxy;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import modules.refine.view.WashMediator;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.IMediator;
   
   public class RefineProxy extends RequestProxy
   {
      
      public static const NAME:String = "RefineProxy";
      
      public function RefineProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      protected function getParam(param1:Object) : Object
      {
         var _loc2_:ItemVo = param1 as ItemVo;
         ClickRoleHead.setIndexChangeUserVo(_loc2_.tempPos - 1);
         return {
            "entityId":param1.entityId,
            "index":_loc2_.tempPos
         };
      }
      
      public function strong(param1:Object) : void
      {
         if(param1)
         {
            sendMessage("scene.equipHandler.refine",strongBack,getParam(param1));
         }
         else
         {
            CreateComponent.createAutoWarnBar("强化装备",3,163);
         }
      }
      
      protected function strongBack(param1:Object) : void
      {
         var _loc2_:Array = param1.consume;
         if(_loc2_.length == 2)
         {
            playEffect("refine","strong");
         }
         else
         {
            playEffect("refine","strong2");
         }
         setTimeout(updateData,200,param1);
      }
      
      public function strongAll(param1:Object) : void
      {
         if(param1)
         {
            sendMessage("scene.equipHandler.refine",strongAllBack,getParam(param1),strongAlwayBack);
         }
         else
         {
            CreateComponent.createAutoWarnBar("强化装备",3,163);
         }
      }
      
      protected function strongAlwayBack(param1:*) : void
      {
         if(param1.code == 500)
         {
            facade.sendNotification("INPUT_ERROR_CANCEL");
         }
      }
      
      protected function strongAllBack(param1:Object) : void
      {
         var data:Object = param1;
         var updateDataHandler:* = function():void
         {
            updateData(data);
            facade.sendNotification("STRONG_COMPLETE");
         };
         var consume:Array = data.consume;
         if(consume.length == 2)
         {
            playEffect("refine","strong");
         }
         else
         {
            playEffect("refine","strong2");
         }
         setTimeout(updateDataHandler,500);
      }
      
      public function wash(param1:Object, param2:int = 0, param3:String = null, param4:Boolean = false) : void
      {
         var param:Object;
         var itemWash:String;
         var washDa:Object;
         var tip:String;
         var send:*;
         var data:Object = param1;
         var type:int = param2;
         var pet:String = param3;
         var hasMaxValue:Boolean = param4;
         if(data)
         {
            param = getParam(data);
            param.type = type;
            if(type == 1)
            {
               send = function():void
               {
                  sendMessage("scene.equipHandler.reset",washBack,param);
               };
               if(pet != null)
               {
                  itemWash = CommonConfig.equPetReset;
               }
               else
               {
                  itemWash = CommonConfig.equReset;
               }
               washDa = Unify.getWashItem(itemWash);
               tip = Unify.tip(245,[washDa.num,washDa.name]);
               if(hasMaxValue)
               {
                  tip += "\n" + Unify.tip(1076);
                  tip = TipsManager.align(tip);
               }
               againSure(0,tip).backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     if(Unify.checkBagItemIsEnough(washDa.id,washDa.num))
                     {
                        send();
                     }
                     else
                     {
                        fastBuyItem({
                           "itemId":washDa.id,
                           "backFun":send,
                           "totalNum":washDa.num
                        });
                     }
                  };
               })();
            }
            else
            {
               sendMessage("scene.equipHandler.reset",washBack,param);
            }
         }
         else
         {
            CreateComponent.createAutoWarnBar("洗练装备",3,165);
         }
      }
      
      protected function washBack(param1:Object) : void
      {
         var _loc2_:WashMediator = null;
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         _loc2_ = facade.retrieveMediator("WASH_MEDIATOR") as WashMediator;
         _loc2_.setNewAttr(param1.attr);
         playEffect("refine","wash");
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function washOne(param1:Object, param2:String = null) : void
      {
         var itemWash:String;
         var washDa:Object;
         var tip:String;
         var data:Object = param1;
         var pet:String = param2;
         var send:* = function():void
         {
            sendMessage("scene.equipHandler.resetAttr",washBack,data);
         };
         if(pet != null)
         {
            itemWash = CommonConfig.equPetResetSingleAttr;
         }
         else
         {
            itemWash = CommonConfig.equResetSingleAttr;
         }
         washDa = Unify.getWashItem(itemWash);
         tip = Unify.tip(269,[washDa.num,washDa.name]);
         againSure(0,tip).backFunction = (function():*
         {
            var back:Function;
            return back = function():void
            {
               if(Unify.checkBagItemIsEnough(washDa.id,washDa.num))
               {
                  send();
               }
               else
               {
                  fastBuyItem({
                     "itemId":washDa.id,
                     "backFun":send,
                     "totalNum":washDa.num
                  });
               }
            };
         })();
      }
      
      public function washConfirm(param1:Object, param2:int) : void
      {
         var _loc3_:Object = getParam(param1);
         _loc3_.sure = param2;
         sendMessage("scene.equipHandler.confirmReset",washBackConfirm,_loc3_);
      }
      
      protected function washBackConfirm(param1:Object) : void
      {
      }
      
      public function advance(param1:Object) : void
      {
         if(param1)
         {
            sendMessage("scene.equipHandler.advance",advanceBack,getParam(param1));
         }
         else
         {
            CreateComponent.createAutoWarnBar("进阶装备",3,164);
         }
      }
      
      public function advanceTicket(param1:Object) : void
      {
         if(param1)
         {
            sendMessage("scene.equipHandler.advanceWithTicket",advanceBack,getParam(param1));
         }
         else
         {
            CreateComponent.createAutoWarnBar("进阶装备",3,164);
         }
      }
      
      protected function advanceBack(param1:Object) : void
      {
         updateData(param1);
         playEffect("refine","advance");
         var _loc3_:IMediator = facade.retrieveMediator("ADVANCE_MEDIATOR");
         if(IItemVo(_loc3_).itemVo.tempPos == 102)
         {
            return;
         }
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.buildFromObject(param1.equip);
         var _loc4_:UserVO = ClickRoleHead.userVo;
         _loc4_.equipments.addItem(_loc2_);
         facade.sendNotification(Const.CMD_CHANGE_EQUIPMENT,_loc2_,"CMD_PUT_ON_ITEM");
         _loc4_.equipments.removeItem(_loc2_);
         if(param1.hasOwnProperty("buffs"))
         {
            BuffSceneManager.getIns().initData(param1.buffs);
            facade.sendNotification("UPDATE_LIGHT_EFFECT");
         }
      }
      
      protected function updateData(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.buildFromObject(param1.equip);
         updateRefine("STRONG_MEDIATOR",_loc2_);
         updateRefine("ADVANCE_MEDIATOR",_loc2_);
         updateRefine("WASH_MEDIATOR",_loc2_);
         updateRefine("INLAY_MEDIATOR",_loc2_);
         updateRefine("RECAST_MEDIATOR",_loc2_);
         updateRefine("INHERIT_MEDIATOR",_loc2_);
         updateRefine("EXTRACT_MEDIATOR",_loc2_);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      protected function updateRefine(param1:String, param2:ItemVo) : void
      {
         var _loc3_:IMediator = null;
         _loc3_ = facade.retrieveMediator(param1);
         if(_loc3_ && IItemVo(_loc3_).itemVo)
         {
            param2.tempPos = IItemVo(_loc3_).itemVo.tempPos;
            IItemVo(_loc3_).itemVo = param2;
         }
      }
      
      public function inlay(param1:Object) : void
      {
         sendMessage("scene.equipHandler.inlay",inlayBack,param1);
      }
      
      protected function inlayBack(param1:Object) : void
      {
         updateData(param1);
      }
      
      public function uninlay(param1:Object) : void
      {
         sendMessage("scene.equipHandler.uninlay",uninlayBack,param1);
      }
      
      protected function uninlayBack(param1:Object) : void
      {
         updateData(param1);
      }
      
      public function uninlayAll(param1:Object) : void
      {
         sendMessage("scene.equipHandler.uninlayAll",uninlayBack,param1);
      }
      
      public function upgradeGemHole(param1:Object) : void
      {
         sendMessage("scene.equipHandler.upgradeHoleQuality",upgradeGemHoleBack,param1);
      }
      
      protected function upgradeGemHoleBack(param1:Object) : void
      {
         updateData(param1);
         alert(0,"升级成功");
      }
      
      public function inject(param1:Object) : void
      {
         sendMessage("scene.equipHandler.inject",injectBack,param1);
      }
      
      protected function injectBack(param1:Object) : void
      {
         updateData(param1);
         alert(0,"注灵成功");
      }
      
      public function recast(param1:Object) : void
      {
         sendMessage("scene.equipHandler.recast",recastBack,param1);
      }
      
      protected function recastBack(param1:Object) : void
      {
         updateData(param1);
         this.alert(0,"重铸经验+" + param1.addValue);
      }
      
      public function recastSkill(param1:Object) : void
      {
         sendMessage("scene.equipHandler.recastSkill",recastSkillBack,param1);
      }
      
      protected function recastSkillBack(param1:Object) : void
      {
         updateData(param1);
         var _loc2_:String = param1.level == 0 ? "激活成功" : "升级成功";
         alert(0,_loc2_);
      }
      
      public function extract(param1:Object) : void
      {
         sendMessage("scene.equipHandler.extract",extractBack,param1);
      }
      
      protected function extractBack(param1:Object) : void
      {
         alert(0,"精炼成功");
         updateData(param1);
      }
      
      public function inherit(param1:Object) : void
      {
         sendMessage("scene.equipHandler.inheritExtract",inheritBack,param1);
      }
      
      protected function inheritBack(param1:Object) : void
      {
         alert(0,"传承成功");
         BagModelManager.getIns().equips.updateItemByObject(param1.src);
         updateData(param1);
      }
   }
}

