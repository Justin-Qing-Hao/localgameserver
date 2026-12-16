package modules.utils
{
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.proxy.MonsterProxy;
   import models.vo.PetConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RoleIconVo;
   
   public class RoleLoad extends IconLoad
   {
      
      public function RoleLoad()
      {
         super();
      }
      
      public function setIdAndName(param1:int, param2:String, param3:Number = 1) : void
      {
         var _loc4_:String = null;
         var _loc5_:RoleIconVo = ItemVoManager.getIns().getConfigVoById(param1,"RoleIcon") as RoleIconVo;
         if(_loc5_)
         {
            _loc4_ = _loc5_[param2];
            _loc4_ = getIconUrl("role/" + _loc4_);
            load(_loc4_,0,0,param3,param3);
         }
      }
      
      public function addLoadByResourceId(param1:int, param2:Number = 1) : void
      {
         var _loc3_:ResourceVO = ItemVoManager.getIns().getResourceVo(param1);
         url = getIconUrl("" + _loc3_.icon1);
         load(url,0,0,param2,param2);
      }
      
      public function setMonsterId(param1:int, param2:Number = 1, param3:int = 1) : void
      {
         var _loc4_:int = MonsterProxy.getConfigById(param1).resourceId;
         addLoadByResourceId(_loc4_);
      }
      
      public function setPetId(param1:int, param2:Number = 1, param3:int = 1) : void
      {
         var _loc5_:PetConfigVO = ItemVoManager.getIns().getConfigVoById(param1) as PetConfigVO;
         if(_loc5_.type == 2)
         {
            if(_loc5_.switchId > 0)
            {
               _loc5_ = ItemVoManager.getIns().getConfigVoById(_loc5_.switchId) as PetConfigVO;
            }
            else if(_loc5_.hetiId > 0)
            {
               _loc5_ = ItemVoManager.getIns().getConfigVoById(_loc5_.hetiId) as PetConfigVO;
            }
         }
         var _loc4_:int = param3 == 1 ? _loc5_.resource_male : _loc5_.resource_female;
         addLoadByResourceId(_loc4_);
      }
      
      override protected function addIcon() : void
      {
         super.addIcon();
      }
   }
}

