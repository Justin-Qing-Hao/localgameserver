package modules.fashion.controller
{
   import com.ywxgame.face.IItemVo;
   import controllers.item.ItemTranspondCmd;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.fashion.model.FashionProxy;
   import modules.fashion.view.FashionBaoZhuMediator;
   import modules.fashion.view.FashionCompoundMediator;
   import modules.fashion.view.FashionCompoundView;
   import modules.fashion.view.FashionExtendsView;
   import modules.fashion.view.FashionResolveView;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ItemTranspondFashionCmd extends ItemTranspondCmd
   {
      
      protected var mediator:IMediator;
      
      protected var view:FashionCompoundView;
      
      public function ItemTranspondFashionCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
      }
      
      override protected function fromBagHandler() : void
      {
         switch(FashionProxy.openType)
         {
            case 0:
               mediator = facade.retrieveMediator("F_COMPOUND_MEDIATOR");
               view = mediator.getViewComponent() as FashionCompoundView;
               if(itemVo.expiredTime == -1)
               {
                  againSure(550,"此时装为永久时装，确定用于合成吗？").backFunction = this.doHandler;
               }
               else
               {
                  this.doHandler();
               }
               break;
            case 1:
               mediator = facade.retrieveMediator("F_EXTENDS_MEDIATOR");
               view = mediator.getViewComponent() as FashionExtendsView;
               this.doHandler();
               break;
            case 3:
               mediator = facade.retrieveMediator("F_BAOZHU_MEDIATOR");
               IItemVo(mediator as FashionBaoZhuMediator).itemVo = itemVo;
               break;
            case 2:
               mediator = facade.retrieveMediator("F_RESOLVE_MEDIATOR");
               view = mediator.getViewComponent() as FashionResolveView;
               if(itemVo.expiredTime == -1)
               {
                  alert(0,"永久时装不可分解");
                  return;
               }
               if(itemVo.type != "fashion")
               {
                  return;
               }
               setMediatorAndItemVo(mediator as FashionCompoundMediator,itemVo);
               return;
         }
      }
      
      protected function doHandler() : void
      {
         var _loc3_:int = 0;
         var _loc5_:Boolean = false;
         var _loc4_:String = null;
         var _loc2_:int = 0;
         var _loc1_:PropVo = null;
         var _loc6_:int = 0;
         var _loc7_:FashionCompoundMediator = mediator as FashionCompoundMediator;
         if(_loc7_.getItemCurr().itemVo)
         {
            _loc3_ = CommonConfig.fashionRefineMaxLev + 1;
            _loc5_ = CommonConfig.fashionRefineMaxLev != _loc7_.getItemCurr().itemVo.level;
            _loc4_ = _loc7_.getItemCurr().itemVo.part;
            if(itemVo.entityId)
            {
               if(itemVo.part != _loc4_)
               {
                  alert(0,"必须是同部位的时装");
                  return;
               }
               if(mediator.getMediatorName() == "F_COMPOUND_MEDIATOR")
               {
                  if(checkLevel(_loc7_,itemVo.exp) <= _loc3_ && _loc5_)
                  {
                     setMediatorAndItemVo(_loc7_,itemVo);
                  }
                  else
                  {
                     alert(745,"时装等级不可超过最高限制");
                  }
               }
               else
               {
                  setMediatorAndItemVo(_loc7_,itemVo);
               }
            }
            else if(mediator.getMediatorName() == "F_COMPOUND_MEDIATOR")
            {
               _loc2_ = ItemVoManager.getIns().getPropAttribute(itemVo.id,"propType") as int;
               if(_loc2_ != 1020)
               {
                  alert(0,"不是时装合成道具");
                  return;
               }
               _loc1_ = ItemVoManager.getIns().getConfigVoById(itemVo.id) as PropVo;
               _loc6_ = int(_loc1_.attributeV2);
               if(checkLevel(_loc7_,_loc6_) <= _loc3_ && _loc5_)
               {
                  setMediatorAndItemVo(_loc7_,itemVo);
               }
               else
               {
                  alert(0,"时装等级不可超过最高限制");
               }
            }
            else
            {
               alert(0,"传承道具是自动增加的不用手动点选");
            }
         }
         else
         {
            alert(0,"请先放上身上的时装");
         }
      }
      
      protected function checkLevel(param1:IMediator, param2:int) : int
      {
         var _loc8_:int = 0;
         var _loc6_:Object = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = int(param1.getViewComponent().getItemBack().itemVo.exp);
         var _loc7_:String = param1.getViewComponent().getItemBack().fashionVo.fashionGrade;
         _loc5_ += param2;
         var _loc9_:Array = ItemVoManager.getIns().getConfigVosByKey("FashionGrade");
         Unify.arraySortByParam(_loc9_,"id");
         _loc8_ = 0;
         while(_loc8_ < _loc9_.length)
         {
            _loc6_ = _loc9_[_loc8_];
            _loc4_ = int(_loc6_[_loc7_]);
            if(_loc4_ > _loc5_)
            {
               _loc3_ = int(_loc6_.id);
               break;
            }
            _loc8_++;
         }
         return _loc3_;
      }
      
      protected function setMediatorAndItemVo(param1:FashionCompoundMediator, param2:ItemVo) : void
      {
         if(param1.hasEmpty)
         {
            removeBagBody(param2);
            IItemVo(param1).itemVo = param2;
            facade.sendNotification("REFRESH_BAG");
         }
      }
   }
}

