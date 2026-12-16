package viewers.container.uis.petbrawl
{
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import dragonBones.Armature;
   import dragonBones.factories.NativeFactory;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.AssetName;
   import models.managers.PetModelManamger;
   import models.vo.PetConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetFacadeVo;
   import org.moon.TextManager;
   import viewers.component.IconBase;
   import viewers.component.WButton;
   
   public class Pcard extends Sprite
   {
      
      public var pIndex:int;
      
      private var rvo:ResourceVO;
      
      private var url:String;
      
      private var ar:Armature;
      
      private var bg:Shape;
      
      private var _btnPutDown:WButton;
      
      private var _shapes:Array = [];
      
      private var deleted:Boolean;
      
      private var _ars:Array = [];
      
      public function Pcard(param1:int)
      {
         this.pIndex = param1;
         super();
         addEventListener("enterFrame",one);
      }
      
      protected function one(param1:Event) : void
      {
         if(ar)
         {
            ar.advanceTime(0.033);
         }
      }
      
      public function createIconView(param1:Number, param2:int, param3:Number) : void
      {
         var _loc11_:String = null;
         var _loc9_:int = PetModelManamger.getIns().getPetById(param1).resourceId;
         var _loc12_:ResourceVO = getResourceVo(param1,param2,param3);
         this.rvo = _loc12_;
         _loc11_ = ResourceManager.getIns().getAssetURLByName(AssetName.PET_BRAWL);
         var _loc10_:ManResourceVO = ManResourceManager.getIns().getResourceByURL(_loc11_);
         var _loc4_:NativeFactory = _loc10_.dragonFactory;
         var _loc6_:Armature = _loc4_.buildArmature("pethead");
         var _loc8_:Object = _loc6_.display;
         addChild(_loc8_);
         _loc11_ = _loc12_.getIcon1Url();
         var _loc5_:IconBase = new IconBase(_loc11_);
         var _loc7_:Sprite = new Sprite();
         _loc7_.addChild(_loc5_);
         _loc6_.getBone("head").display = _loc7_;
         _ars.push(_loc6_);
      }
      
      public function createPutDownButton(param1:Array) : WButton
      {
         _btnPutDown = new WButton(param1);
         addChild(_btnPutDown);
         _btnPutDown.y = 50;
         return _btnPutDown;
      }
      
      public function createIdleView(param1:Number, param2:int, param3:Number, param4:TextField, param5:*, param6:*) : void
      {
         this.bg = param5 as Shape;
         var _loc7_:Sprite = new Sprite();
         _loc7_.addEventListener("click",this.onClick);
         _loc7_.buttonMode = true;
         addChild(_loc7_);
         _loc7_.addChild(param5);
         param5.alpha = 0;
         addChild(param6);
         param6.x += -param6.width / 2;
         param6.y = param5.height / 2 - param6.height / 2;
         _shapes.push(param5,param6);
         var _loc8_:ResourceVO = getResourceVo(param1,param2,param3);
         this.rvo = _loc8_;
         var _loc9_:int = _loc8_.resourceType;
         if(_loc9_ == 31)
         {
            url = _loc8_.getManNormalURL();
         }
         else if(_loc9_ == 11)
         {
            url = _loc8_.getManNormalURL();
         }
         else if(_loc9_ == 12 || _loc9_ == 120)
         {
            url = _loc8_.getManNormalURL();
         }
         else if(_loc9_ == 120)
         {
            url = _loc8_.getManNormalURL();
         }
         AssetManager.getIns().loadAsset(url,"bytes",onC);
         param4.x = -param4.width / 2;
         param4.y = param5.height / 2 + 10;
         addChild(param4);
         param4.mouseEnabled = false;
      }
      
      public function createT(param1:int, param2:uint, param3:String = "left") : TextField
      {
         var _loc4_:TextField = createText(param1,param2,null,"left",0,0);
         _loc4_.filters = [new GlowFilter(0,1,2,2,4)];
         return _loc4_;
      }
      
      public function getResourceVo(param1:Number, param2:int, param3:Number) : ResourceVO
      {
         var _loc5_:PetFacadeVo = null;
         var _loc6_:int = 0;
         var _loc4_:Number = param3;
         if(_loc4_ > 0)
         {
            _loc5_ = ItemVoManager.getIns().getConfigVoById(_loc4_,"PetFacade") as PetFacadeVo;
            _loc6_ = _loc5_.petResourceId;
            if(param2 == 2)
            {
               _loc6_ = _loc5_.petResource_female;
            }
         }
         else
         {
            _loc6_ = PetModelManamger.getIns().getPetById(param1).resourceId;
            if(param2 == 2)
            {
               _loc6_ = int(PetConfigVO(PetModelManamger.getIns().getPetById(param1)).resource_female);
            }
         }
         return ResourceManager.getIns().getResourceByID(_loc6_);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         dispatchEvent(new Event("clickPet"));
      }
      
      private function onC(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc2_.url,_loc2_.data,rvo.resourceType,ready);
      }
      
      private function ready(param1:ManResourceVO) : void
      {
         var _loc2_:NativeFactory = param1.dragonFactory;
         ar = _loc2_.buildArmature("res");
         ar.animation.gotoAndPlay("idle");
         addChild(ar.display as Sprite);
         ar.display.mouseEnabled = ar.display.mouseChildren = false;
         ar.display.y += bg.height / 2;
      }
      
      public function destroy() : void
      {
         var _loc1_:Armature = null;
         var _loc2_:int = 0;
         if(deleted)
         {
            return;
         }
         deleted = true;
         removeEventListener("enterFrame",one);
         if(ar)
         {
            ar.dispose();
            ar = null;
         }
         while(_ars.length > 0)
         {
            _loc1_ = _ars.shift();
            _loc1_.dispose();
         }
         _ars = null;
         if(bg)
         {
            bg = null;
         }
         _loc2_ = 0;
         while(_loc2_ < _shapes.length)
         {
            _shapes[_loc2_].graphics.clear();
            _loc2_++;
         }
         if(_btnPutDown)
         {
            _btnPutDown.destroy();
            _btnPutDown = null;
         }
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
      
      private function createText(param1:int, param2:Number, param3:String, param4:String, param5:int, param6:int) : TextField
      {
         if(!param3)
         {
            param3 = TextManager.fonts[TextManager.fontName];
         }
         var _loc7_:TextField = new TextField();
         _loc7_.embedFonts = true;
         var _loc8_:TextFormat = new TextFormat(param3,param1,param2);
         _loc7_.defaultTextFormat = _loc8_;
         _loc7_.autoSize = param4;
         _loc7_.selectable = false;
         _loc7_.mouseEnabled = false;
         _loc7_.x = param5;
         _loc7_.y = param6;
         return _loc7_;
      }
   }
}

