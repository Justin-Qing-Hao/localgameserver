package viewers.component
{
   import com.wdcgame.engine.display.IDelete;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.ZSort;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import models.managers.ModelManager;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import prefabs.ManRank;
   import prefabs.scripts.ManDispEntity;
   import prefabs.scripts.ManRankDisplayEntity;
   
   public class ManRankPrefab extends PrefabBasic implements IDelete
   {
      
      protected var roleId:int;
      
      protected var _ani:MovieClip;
      
      protected var uservo:UserVO;
      
      private var _normalUrl:String;
      
      private var x1:int;
      
      private var y1:int;
      
      private var _inter:uint;
      
      private var _datas:Array = [];
      
      private var _isR:Boolean;
      
      private var manRank:ManRank;
      
      private var clickRange:Rectangle;
      
      public function ManRankPrefab(param1:int, param2:UserVO, param3:int, param4:int, param5:ManRank)
      {
         this.manRank = param5;
         this.uservo = param2;
         this.roleId = param1;
         this.x1 = param3;
         this.y1 = param4;
         var _loc7_:ObjectVO = new ObjectVO();
         var _loc6_:Dictionary = new Dictionary();
         _loc7_.properties = _loc6_;
         _loc7_.x = param3;
         _loc7_.y = param4;
         _loc7_.width = 2;
         _loc7_.height = 2;
         _loc7_.name = "ManRankDisplay";
         _loc7_.type = "ObjectVo";
         _loc7_.createAtInit = true;
         _loc7_.rotation = 0;
         _loc6_.active = true;
         _loc6_.body = false;
         _loc6_.bodyType = "dy";
         var _loc9_:ResourceVO = getResVo(param1);
         this._resvo = _loc9_;
         var _loc10_:int = _loc9_.resourceType;
         var _loc8_:int = param1;
         if(_loc10_ == 31)
         {
            _loc6_.dres = _loc9_.getManNormalURL();
         }
         else if(_loc10_ == 11)
         {
            _loc6_.bres = _loc9_.getManNormalURL();
         }
         else if(_loc10_ == 12 || _loc10_ == 120)
         {
            _loc6_.dres12 = _loc9_.getManNormalURL();
         }
         _loc6_.scaleX = 1;
         _loc6_["aiId"] = -1;
         _loc6_["zSort"] = ZSort.getZNone();
         _loc7_.properties = _loc6_;
         if(param5)
         {
            clickRange = new Rectangle(param5.objectVo.x,param5.objectVo.y,param5.objectVo.width,param5.objectVo.height);
         }
         super(_loc7_);
      }
      
      override protected function getAssetUrl() : String
      {
         return getResVo(roleId).getManNormalURL();
      }
      
      protected function getResVo(param1:Number) : ResourceVO
      {
         var _loc2_:ResourceVO = ModelManager.getManResVO(param1,uservo.sex);
         if(this.uservo is PetUserVO)
         {
            _loc2_ = PetUserVO(this.uservo).getResourceVo();
         }
         return _loc2_;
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
      }
      
      override protected function endInit() : void
      {
         var _loc2_:int = 0;
         super.endInit();
         var _loc1_:ManDispEntity = this.gameObject.getComponent(ManDispEntity) as ManDispEntity;
         _loc2_ = 0;
         while(_loc2_ < _datas.length)
         {
            _loc1_.ChangeEquipment(_datas[_loc2_]);
            _loc2_++;
         }
         ani.Play("idle");
         _isR = true;
      }
      
      override protected function inInit() : void
      {
         var _loc1_:Array = null;
         var _loc5_:Array = null;
         var _loc7_:Object = null;
         var _loc6_:String = null;
         super.inInit();
         var _loc4_:ManRankDisplayEntity = new ManRankDisplayEntity(false,this.uservo.configVo,null,false,false,this.uservo.campId);
         this.gameObject.addComponent(_loc4_);
         _loc4_.manRank = this.manRank;
         _loc4_.userVo = this.uservo;
         var _loc3_:* = 16776960;
         if(_loc4_.userVo.isMe == false)
         {
            _loc3_ = 16777215;
         }
         _loc4_.ShowName(_loc3_,TextManager.fonts[TextManager.fontName],-140);
         var _loc2_:int = 0;
         if(uservo.unionData.name)
         {
            _loc2_ = 2;
         }
         if(_loc2_ != 0)
         {
            _loc1_ = ["盟主","副盟主","护法","精英","成员","见习成员"];
            _loc5_ = [65280,65520,65520,65520,65520,65520];
            _loc7_ = uservo.unionData;
            _loc6_ = Unify.getSimpleString(_loc7_.name);
            if(_loc7_.job > -1)
            {
               _loc6_ += "-" + _loc1_[_loc7_.job];
            }
            if(_loc7_.job > -1)
            {
               _loc3_ = uint(_loc5_[_loc7_.job]);
            }
            else
            {
               _loc3_ = uint(_loc5_[0]);
            }
            _loc4_.ShowUnionInfo(_loc6_,_loc3_,TextManager.fonts[TextManager.fontName],-116);
         }
         _loc4_.ShowShade();
         _loc4_.setClickRange(clickRange);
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

