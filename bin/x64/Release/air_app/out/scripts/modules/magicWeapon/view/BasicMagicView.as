package modules.magicWeapon.view
{
   import com.ywxgame.face.IData;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.vo.OrderVo;
   import controllers.ClickRoleHead;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   
   public class BasicMagicView extends BasicView implements IData
   {
      
      protected var currentItemVo:ItemVo;
      
      protected var moVo:OrderVo;
      
      public function BasicMagicView()
      {
         super();
      }
      
      public function setData(param1:Object) : void
      {
         currentItemVo = null;
         moVo = param1 as OrderVo;
         if(userVo.equipments.amulet)
         {
            if(userVo.equipments.amulet.id == moVo.id)
            {
               currentItemVo = userVo.equipments.amulet.clone;
               currentItemVo.inBody = true;
            }
         }
         if(currentItemVo == null)
         {
            BagModelManager.getIns().type = "amulet";
            currentItemVo = BagModelManager.getIns().getItemByEntityId(moVo.entityId);
            if(currentItemVo)
            {
               if(currentItemVo.index != ClickRoleHead.index)
               {
                  currentItemVo = null;
               }
            }
         }
         updateView();
      }
      
      protected function updateView() : void
      {
      }
      
      public function updateItemVo(param1:Object) : void
      {
         if(currentItemVo)
         {
            currentItemVo.buildFromObject(param1);
         }
         else
         {
            currentItemVo = new ItemVo();
            currentItemVo.buildFromObject(param1);
         }
         moVo.id = currentItemVo.id;
         updateView();
      }
      
      public function getItemVo() : ItemVo
      {
         return currentItemVo;
      }
      
      protected function getFive(param1:ItemVo) : String
      {
         var _loc7_:int = 0;
         var _loc5_:String = null;
         var _loc2_:String = null;
         var _loc6_:String = "";
         var _loc4_:Array = param1.fiveElementNames.split(",");
         var _loc3_:Array = param1.fiveElementColors.split(",");
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc7_];
            _loc2_ = _loc3_[_loc7_];
            _loc6_ += "<font color=\"" + _loc2_ + "\">" + _loc5_ + " </font>";
            _loc7_++;
         }
         return _loc6_;
      }
   }
}

