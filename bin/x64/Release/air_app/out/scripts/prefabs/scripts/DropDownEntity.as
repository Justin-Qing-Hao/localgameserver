package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.drops.DropParamBase;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.display.Bitmap;
   import flash.geom.Point;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.vo.DropVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import nape.geom.Vec2;
   import viewers.component.IconSprite;
   
   public class DropDownEntity extends ComponentBase
   {
      
      private var _dropParam:DropParamBase;
      
      private var _dropVo:DropVO;
      
      protected var _body:RigidBody;
      
      private var obj:Object;
      
      private var _body2:RigidBody;
      
      public function DropDownEntity(param1:DropParamBase, param2:ObjectVO)
      {
         super();
         this.obj = param2;
         this._dropParam = param1;
         if(this._dropParam)
         {
            this._dropVo = this._dropParam.DropVo as DropVO;
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         if(deleted == false && this._body && this._body.position.y > 10000)
         {
            this.gameObject.Destroy();
         }
      }
      
      override public function Awake() : void
      {
         var _loc10_:int = 0;
         var _loc8_:ResourceVO = null;
         var _loc9_:String = null;
         var _loc1_:IconSprite = null;
         var _loc6_:* = undefined;
         var _loc13_:int = 0;
         var _loc11_:Boolean = false;
         var _loc14_:int = 0;
         var _loc12_:PropVo = null;
         var _loc2_:String = null;
         var _loc3_:Vector.<Texture> = undefined;
         var _loc4_:Bitmap = null;
         var _loc7_:Number = NaN;
         var _loc5_:Number = NaN;
         super.Awake();
         this._body = this.gameObject.getComponent(RigidBody) as RigidBody;
         if(_dropVo)
         {
            if(_dropVo.getIsSpirit())
            {
               _loc6_ = ModelManager.getIns().getObjectTypeVO(_dropVo.type,_dropVo.subType);
               _loc10_ = ModelManager.getIns().getObjectTypeVO(_dropVo.type,_dropVo.subType).resourceId;
               _loc8_ = ResourceManager.getIns().getResourceByID(_loc10_);
               _loc9_ = _loc8_.getIcon1Url();
               _loc1_ = new IconSprite(_loc9_);
               _loc1_.mouseChildren = _loc1_.mouseEnabled = false;
               this.Display.addChild(_loc1_);
            }
            else if(_dropVo.getIsItem() || _dropVo.getIsEquip() || _dropVo.getIsFeather() || _dropVo.getIsRune())
            {
               _loc13_ = 16;
               _loc10_ = int(_dropVo.subType);
               _loc10_ = ItemVoManager.getIns().getResourceIdById(_loc10_);
               _loc8_ = ResourceManager.getIns().getResourceByID(_loc10_);
               _loc9_ = _loc8_.getIcon1Url();
               _loc1_ = new IconSprite(_loc9_);
               _loc1_.mouseEnabled = _loc1_.mouseChildren = false;
               if(_dropVo.getIsEquip())
               {
                  _loc14_ = ModelManager.getEquipQualityBy(int(_dropVo.subType));
                  _loc11_ = true;
                  _loc13_ = ModelManager.getEquipBodySizeBy(int(_dropVo.subType));
               }
               else if(_dropVo.getIsFeather())
               {
                  _loc14_ = ModelManager.getEquipQualityBy(int(_dropVo.subType));
                  _loc11_ = true;
               }
               else
               {
                  _loc12_ = ItemVoManager.getIns().getPropVoById(int(_dropVo.subType));
                  if(_loc12_)
                  {
                     if(_loc12_.propType != 1014)
                     {
                        _loc14_ = _loc12_.quality;
                        _loc11_ = true;
                     }
                     _loc13_ = _loc12_.bodySize;
                  }
               }
               if(_loc11_)
               {
                  _loc2_ = "qualitybg";
                  _loc3_ = ModelManager.getMission2Textures(_loc2_);
                  if(_loc3_)
                  {
                     _loc4_ = new Bitmap(_loc3_[_loc14_].bd);
                     _loc4_.x = _loc4_.x + _loc3_[_loc14_].pivot.x;
                     _loc4_.y += _loc3_[_loc14_].pivot.y;
                     this.Display.addChild(_loc4_);
                  }
               }
               this.Display.addChild(_loc1_);
               if(this._body)
               {
                  _loc7_ = BattleModelManager.getIns().getRandomDirectX(true);
                  _loc5_ = 0.1;
                  if(isNaN(CommonConfig.dropForce) == false)
                  {
                     _loc5_ = CommonConfig.dropForce;
                  }
                  SimpleTextLog.getIns().log2("dropForce=",_loc5_);
                  this._body.body.applyImpulse(new Vec2(_loc7_ * GameFrame.battleModelManager.getRandom("drop") * _loc5_,0));
               }
            }
         }
      }
      
      public function Follow(param1:GameObject) : void
      {
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         super.OnCollisionEnter(param1);
         if(param1.body == this._body)
         {
            this._body.setSensor(true,4096,2);
            if(this._body2)
            {
               this._body2.setSensor(true,4096,2);
               this._body2.position = this._body.position.clone();
            }
            if(this.canAutoPick())
            {
               autoPick();
            }
         }
      }
      
      public function autoPick() : void
      {
         var _loc5_:Boolean = false;
         var _loc8_:GameObject = null;
         var _loc7_:int = 0;
         var _loc1_:GameObject = null;
         var _loc6_:ManEntity = null;
         var _loc2_:UserVOBase = null;
         var _loc3_:Point = null;
         if(!_dropVo)
         {
            return;
         }
         if(_dropVo.hasPick)
         {
            return;
         }
         var _loc4_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("player");
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc7_];
            _loc6_ = _loc1_.getComponent(ManEntity) as ManEntity;
            if(_loc6_)
            {
               _loc2_ = _loc6_.userVo;
               if(_loc2_ && _loc2_.userId == _dropParam.PlayerUID)
               {
                  _loc5_ = true;
                  _loc8_ = _loc1_;
               }
            }
            _loc7_++;
         }
         if(!_loc5_)
         {
            return;
         }
         _loc5_ = CommandModelManager.getCanPickUpDrop(_dropVo,true);
         if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
         {
         }
         if(_loc5_)
         {
            _loc3_ = this.gameObject.localToGlobal(new Point());
            _dropParam.PickGlobalPoint = _loc3_;
            _dropParam.WhoPick = _loc8_;
            _dropParam.onSyncFinish = this.onSyncFinish;
            this.gameObject.active = false;
            ApplicationFacade.getInstance().sendNotification("cmdPickUpDropItem",_dropParam);
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc3_:String = null;
         var _loc6_:Boolean = false;
         var _loc4_:Array = null;
         var _loc7_:ManEntity = null;
         var _loc2_:UserVOBase = null;
         var _loc5_:Point = null;
         super.OnSensorEnter(param1);
         if(param1.body == this._body || param1.body == this._body2)
         {
            if(!_dropVo)
            {
               return;
            }
            if(_dropVo.hasPick)
            {
               return;
            }
            _loc3_ = this.obj.properties["whoTriggerTag"];
            _loc4_ = _loc3_.split(";");
            if(_loc4_.indexOf(param1.otherGameObject.tag) > -1)
            {
               _loc7_ = param1.otherGameObject.getComponent(ManEntity) as ManEntity;
               if(_loc7_)
               {
                  _loc2_ = _loc7_.userVo;
                  if(_loc2_ && _loc2_.userId == _dropParam.PlayerUID)
                  {
                     _loc6_ = true;
                  }
               }
            }
            if(!_loc6_)
            {
               return;
            }
            _loc6_ = CommandModelManager.getCanPickUpDrop(_dropVo,true);
            if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
            {
            }
            if(_loc6_)
            {
               _loc5_ = this.gameObject.localToGlobal(new Point());
               _dropParam.PickGlobalPoint = _loc5_;
               _dropParam.WhoPick = param1.otherGameObject;
               _dropParam.onSyncFinish = this.onSyncFinish;
               this.gameObject.active = false;
               ApplicationFacade.getInstance().sendNotification("cmdPickUpDropItem",_dropParam);
            }
         }
      }
      
      private function onSyncFinish(param1:Object) : void
      {
         if(param1 && param1.code == 200)
         {
            this.gameObject.Destroy();
            this._body = null;
         }
         else if(param1 && param1.code != 200)
         {
            this.gameObject.active = true;
         }
         if(_dropVo)
         {
            _dropVo.hasPick = false;
         }
      }
      
      private function canAutoPick() : Boolean
      {
         var _loc1_:Object = null;
         if(!ModelManager.getIns().canAutoPick())
         {
            return false;
         }
         if(_dropVo.getIsItem() || _dropVo.getIsEquip() || _dropVo.getIsFeather() || _dropVo.getIsRune())
         {
            _loc1_ = ItemVoManager.getIns().getConfigVoById(_dropVo.subType);
            if(_loc1_ && _loc1_.hasOwnProperty("isAutoPick"))
            {
               return _loc1_.isAutoPick;
            }
         }
         return false;
      }
   }
}

