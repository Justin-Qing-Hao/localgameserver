package viewers.component
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.IDelete;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.ZSort;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.managers.ModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.ManDispEntity;
   
   public class ManDisplay extends PrefabBasic implements IDelete
   {
      
      protected var roleId:int;
      
      protected var _ani:MovieClip;
      
      protected var uvo:UserVO;
      
      private var _normalUrl:String;
      
      private var x1:int;
      
      private var y1:int;
      
      private var _inter:uint;
      
      private var _datas:Array = [];
      
      private var _isR:Boolean;
      
      private var _userMan:ManDispEntity;
      
      public var backUserManFun:Function;
      
      public function ManDisplay(param1:int, param2:UserVO, param3:int, param4:int)
      {
         this.uvo = param2;
         this.roleId = param1;
         this.x1 = param3;
         this.y1 = param4;
         var _loc6_:ObjectVO = new ObjectVO();
         var _loc5_:Dictionary = new Dictionary();
         _loc6_.properties = _loc5_;
         _loc6_.x = param3;
         _loc6_.y = param4;
         _loc6_.width = 2;
         _loc6_.height = 2;
         _loc6_.name = "ManDisplay";
         _loc6_.type = "ObjectVo";
         _loc6_.createAtInit = true;
         _loc6_.rotation = 0;
         _loc5_.active = true;
         _loc5_.body = false;
         _loc5_.bodyType = "dy";
         var _loc8_:ResourceVO = getResVo(param1);
         this._resvo = _loc8_;
         var _loc9_:int = _loc8_.resourceType;
         var _loc7_:int = param1;
         if(_loc9_ == 31)
         {
            _loc5_.dres = _loc8_.getManNormalURL();
         }
         else if(_loc9_ == 11)
         {
            _loc5_.bres = _loc8_.getManNormalURL();
         }
         else if(_loc9_ == 12 || _loc9_ == 120)
         {
            _loc5_.dres12 = _loc8_.getManNormalURL();
         }
         else if(_loc9_ == 120)
         {
            _loc5_.dres120 = _loc8_.getManNormalURL();
         }
         _loc5_.scaleX = 1;
         _loc5_["aiId"] = -1;
         _loc5_["zSort"] = ZSort.getZNone();
         _loc6_.properties = _loc5_;
         super(_loc6_);
      }
      
      override protected function getAssetUrl() : String
      {
         return getResVo(roleId).getManNormalURL();
      }
      
      protected function getResVo(param1:Number) : ResourceVO
      {
         return ModelManager.getManResVO(param1,uvo.sex);
      }
      
      override protected function onloadAssetComplete(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         var _loc2_:int = 11;
         if(_resvo)
         {
            _loc2_ = _resvo.resourceType;
         }
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc3_.url,_loc3_.data,_loc2_,onReady);
         var previewResource:ManResourceVO = ManResourceManager.getIns().getResourceByURL(_loc3_.url);
         if(previewResource && !previewResource.isReady && !previewResource.handing)
         {
            previewResource.execute();
         }
      }
      
      override protected function endInit() : void
      {
         var _loc2_:int = 0;
         super.endInit();
         if(!ani)
         {
            return;
         }
         var _loc1_:ManDispEntity = this.gameObject.getComponent(ManDispEntity) as ManDispEntity;
         _loc2_ = 0;
         while(_loc2_ < _datas.length)
         {
            _loc1_.ChangeEquipment(_datas[_loc2_]);
            _loc2_++;
         }
         ani.Play("idle");
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(gameObject);
         }
         _inter = setInterval(doAdvance,33);
         _isR = true;
         if(this.backUserManFun != null)
         {
            this.backUserManFun(_userMan);
         }
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         var _loc1_:ManDispEntity = new ManDispEntity(false,this.uvo.configVo,null,false,false,this.uvo.campId);
         _loc1_.userVo = this.uvo;
         this.gameObject.addComponent(_loc1_);
         this._userMan = _loc1_;
      }
      
      public function get userMan() : ManDispEntity
      {
         return this._userMan;
      }
      
      public function ChangeEquipment(param1:Object) : void
      {
         var _loc2_:ManDispEntity = this.gameObject.getComponent(ManDispEntity) as ManDispEntity;
         if(!_isR)
         {
            _datas.push(param1);
            return;
         }
         _loc2_.ChangeEquipment(param1);
      }
      
      private function doAdvance() : void
      {
         if(gameObject && !gameObject.deleted)
         {
            gameObject.advanceTime(0.033);
         }
      }
      
      public function reWing() : void
      {
      }
      
      public function refreshFashion() : void
      {
      }
      
      private function change(param1:int, param2:int, param3:String, param4:Boolean) : void
      {
      }
      
      private function changeYF(param1:int, param2:String) : void
      {
      }
      
      public function Destroy() : void
      {
         if(_inter > 0)
         {
            clearInterval(_inter);
         }
         this.gameObject.Destroy();
      }
   }
}

