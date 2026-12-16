package modules.petHorse.controller
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.BagModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.utils.prop.PropType;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SelectBagCmd extends SimpleCommand
   {
      
      private static var typeRefine:int;
      
      private static var prevType:String;
      
      private var data:Array = [];
      
      private var bagManager:BagModelManager;
      
      public function SelectBagCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Array = null;
         var _loc4_:ItemVo = null;
         var _loc2_:PropVo = null;
         var _loc3_:IIterator = null;
         "CMD_SELECT_BAG";
         var _loc5_:String = param1.getType();
         _loc5_ = _loc5_ != null ? _loc5_ : prevType;
         bagManager = BagModelManager.getIns();
         var _loc6_:int = 0;
         switch(_loc5_)
         {
            case "OPEN_PH_ATTRIBUTE_MEDIATOR":
               bagManager.type = "item";
               _loc7_ = getPropVoAndItemVo();
               _loc6_ = 0;
               while(_loc6_ < _loc7_.length)
               {
                  _loc4_ = _loc7_[_loc6_].itemVo;
                  _loc2_ = _loc7_[_loc6_].propVo;
                  if(_loc2_.propType != 1704 && PropType.isPetItemClass(_loc2_.propType))
                  {
                     if(_loc2_.propType != 1711)
                     {
                        data.push(_loc4_);
                     }
                  }
                  _loc6_++;
               }
               break;
            case "OPEN_PH_TRAIN_MEDIATOR":
               bagManager.type = "item";
               _loc7_ = getPropVoAndItemVo();
               _loc6_ = 0;
               while(_loc6_ < _loc7_.length)
               {
                  _loc4_ = _loc7_[_loc6_].itemVo;
                  _loc2_ = _loc7_[_loc6_].propVo;
                  if(_loc2_.propType == 1711)
                  {
                     data.push(_loc4_);
                  }
                  _loc6_++;
               }
               break;
            case "OPEN_PH_SKILL_MEDIATOR":
               bagManager.type = "item";
               _loc7_ = getPropVoAndItemVo();
               _loc6_ = 0;
               while(_loc6_ < _loc7_.length)
               {
                  _loc4_ = _loc7_[_loc6_].itemVo;
                  _loc2_ = _loc7_[_loc6_].propVo;
                  if(_loc2_.propType == 1704)
                  {
                     data.push(_loc4_);
                  }
                  _loc6_++;
               }
               break;
            case "OPEN_PH_EQUIP_MEDIATOR":
               bagManager.type = "equipment";
               _loc3_ = bagManager.iterator;
               _loc3_.reset();
               while(_loc3_.hasNext())
               {
                  switch((_loc4_ = _loc3_.next() as ItemVo).part)
                  {
                     case "armet":
                     case "armour":
                     case "glove":
                     case "caliga":
                        data.push(_loc4_);
                  }
               }
         }
         prevType = _loc5_;
         facade.sendNotification("NF_UPDATE_BAG",data);
      }
      
      private function getPropVoAndItemVo() : Array
      {
         var _loc4_:ItemVo = null;
         var _loc1_:PropVo = null;
         var _loc3_:Array = [];
         var _loc2_:IIterator = bagManager.iterator;
         _loc2_.reset();
         while(_loc2_.hasNext())
         {
            _loc4_ = _loc2_.next() as ItemVo;
            if(ItemVoManager.getIns().hasConfigVoById(_loc4_.id))
            {
               _loc1_ = ItemVoManager.getIns().getConfigVoById(_loc4_.id) as PropVo;
               if(_loc4_.count > 0)
               {
                  _loc3_.push({
                     "propVo":_loc1_,
                     "itemVo":_loc4_
                  });
               }
            }
         }
         return _loc3_;
      }
   }
}

