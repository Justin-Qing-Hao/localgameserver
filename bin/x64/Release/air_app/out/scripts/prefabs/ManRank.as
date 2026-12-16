package prefabs
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.PersonalShowManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.CommonConfig;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import viewers.component.ManRankPrefab;
   
   public class ManRank extends PrefabBasic
   {
      
      private var datas:Array;
      
      private var _isWait:Boolean;
      
      private var _data:*;
      
      private var source:Object;
      
      private var _starMc:MovieClip;
      
      private var _starTxt:TextField;
      
      private var _containerStar:Sprite;
      
      public function ManRank(param1:ObjectVO)
      {
         var _loc2_:RequestVO = null;
         super(param1);
         if(param1.properties.route)
         {
            _loc2_ = new RequestVO(param1.properties.route,null,this.onBack);
            ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
         }
         this.objectVo.properties.prefab = this;
         GameFrame.juggler.remove(this.gameObject);
      }
      
      private function onBack(param1:*) : void
      {
         var _loc2_:String = null;
         param1;
         this.datas = [];
         for(var _loc3_:String in param1.data)
         {
            _loc2_ = _loc3_.split("_")[1];
            if(param1.data[_loc3_])
            {
               param1.data[_loc3_]._index = _loc3_;
               this.datas[int(_loc2_)] = param1.data[_loc3_];
            }
         }
         if(this._isWait)
         {
            this.build();
         }
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         if(this.datas)
         {
            this.build();
         }
         else
         {
            _isWait = true;
         }
      }
      
      private function build() : void
      {
         var _loc1_:GameObject = null;
         var _loc3_:* = undefined;
         _loc1_ = null;
         _loc3_ = undefined;
         var _loc5_:String = this.objectVo.properties.showOthers;
         var _loc2_:Array = _loc5_.split(";");
         var _loc4_:int = 1;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = GameObject.FindGameObjectByName(_loc2_[_loc4_]);
            if(_loc1_)
            {
               _loc3_ = _loc1_.objectVo.properties.prefab;
               if(_loc3_)
               {
                  _loc3_.load(this.datas[_loc4_],_loc4_ + 2000);
               }
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < this.datas[0].length)
         {
            _loc1_ = GameObject.FindGameObjectByName("p" + _loc4_);
            if(_loc1_)
            {
               _loc3_ = _loc1_.objectVo.properties.prefab;
               if(_loc3_)
               {
                  _loc3_.loadPet(this.datas[0][_loc4_]);
               }
            }
            _loc4_++;
         }
      }
      
      public function loadPet(param1:Object) : void
      {
         var _loc2_:PetConfigVO = ManModelManager.getIns().getManById(param1.petId) as PetConfigVO;
         var _loc3_:PetUserVO = PetUserVO.buildFormConfigVo(_loc2_);
         if(param1.petNickName && param1.petNickName != "")
         {
            _loc3_.name = param1.petNickName;
         }
         else
         {
            _loc3_.name = _loc2_.name;
         }
         _loc3_.userId = param1.uid;
         _loc3_.sex = param1.sex;
         _loc3_.rid = param1.rid;
         _loc3_.facadeId = param1.facadeId;
         if(param1.hasOwnProperty("showFace"))
         {
            _loc3_.showFace = param1.showFace;
         }
         _loc3_.unionData = {
            "name":param1.name,
            "job":-1
         };
         var _loc4_:ManRankPrefab = new ManRankPrefab(_loc3_.charId,_loc3_,0,0,null);
         this.gameObject.addChild(_loc4_.gameObject);
      }
      
      private function onCreate() : void
      {
         var _loc2_:MovieClip = null;
         var _loc1_:Number = NaN;
         var _loc3_:Class = ModelManager.getMissionClass("mc_heart");
         if(_loc3_)
         {
            this._containerStar = new Sprite();
            this.gameObject.addChild(this._containerStar);
            this._containerStar.y -= 150;
            _loc2_ = new _loc3_();
            _loc2_.useHandCursor = true;
            _loc2_.x = _loc2_.width / 2;
            this._containerStar.addChild(_loc2_);
            _loc2_.addEventListener("click",onClick);
            _loc1_ = 0;
            if(this.source && this.source.hasOwnProperty("criticism"))
            {
               _loc1_ = Number(this.source.criticism.top1Like);
            }
            if(isNaN(_loc1_) || _loc1_ < 0)
            {
               _loc1_ = 0;
            }
            this._starTxt = this.creatLikeTxt(16755603,TextManager.fonts[TextManager.fontName],_loc2_.width,0,_loc1_ + "");
            this._starMc = _loc2_;
            this._containerStar.addEventListener("mouseOver",onMouseOver);
            this._containerStar.x = -this._containerStar.width / 2;
         }
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:String = ItemVoManager.getIns().getTipsContentById(757);
         _loc2_ = _loc2_.replace("num",CommonConfig.loveGiftFreeNum - EveryDaySetting.getIns().criticiseTop1);
         TipsManager.getIns().showSimple(_loc2_,this._containerStar);
      }
      
      private function creatLikeTxt(param1:uint, param2:String, param3:int, param4:int = -120, param5:String = null) : TextField
      {
         var _loc6_:TextField = new TextField();
         _loc6_.embedFonts = true;
         var _loc7_:TextFormat = new TextFormat(param2,16,param1);
         _loc6_.defaultTextFormat = _loc7_;
         _loc6_.autoSize = "left";
         _loc6_.selectable = false;
         _loc6_.mouseEnabled = false;
         this._containerStar.addChild(_loc6_);
         _loc6_.text = param5;
         _loc6_.x = param3;
         _loc6_.y = param4;
         _loc6_.filters = [new GlowFilter(0,1,2,2,4)];
         _loc6_.cacheAsBitmap = true;
         _loc6_.y = -_loc6_.height / 2;
         return _loc6_;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.Like(this._data);
      }
      
      public function Like(param1:Object) : void
      {
         var _loc4_:int = CommonConfig.loveGiftFreeNum - EveryDaySetting.getIns().criticiseTop1;
         if(_loc4_ <= 0)
         {
            CreateComponent.createAutoWarnBar("今日次数已用完");
            return;
         }
         var _loc2_:String = param1.uid;
         var _loc5_:String = param1._index;
         var _loc3_:RequestVO = new RequestVO("scene.userHandler.criticiseTop1Like",{
            "uid":_loc2_,
            "type":_loc5_
         },null,this.onLikeBack);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onLikeBack(param1:*) : void
      {
         var _loc2_:Number = NaN;
         if(param1 && param1.code == 200)
         {
            SimpleTextLog.getIns().log2("onLikeBack",JSON.stringify(param1));
            EveryDaySetting.getIns().initData(param1);
            Unify.sendNotification("CMD_GIVE_ITEM",param1);
            Unify.sendNotification("CMD_SHOW_ITEM",param1);
            _loc2_ = 0;
            if(this.source && this.source.hasOwnProperty("criticism"))
            {
               _loc2_ = Number(this.source.criticism.top1Like);
            }
            if(isNaN(_loc2_) || _loc2_ < 0)
            {
               _loc2_ = 0;
            }
            _loc2_++;
            this._starTxt.text = _loc2_ + "";
            this.onMouseOver(null);
         }
      }
      
      public function load(param1:*, param2:*) : void
      {
         this.manConfig = ManModelManager.getIns().getManById(param2);
         var _loc3_:String = param1.uid;
         var _loc6_:String = param1.rid;
         var _loc4_:Number = Number(param1.id.split("_c")[1]);
         this._data = param1;
         var _loc5_:RequestVO = new RequestVO("connector.roleHandler.getOfflineUserInfo",{
            "uid":_loc3_,
            "rid":_loc6_,
            "index":_loc4_
         },null,this.onLoadBack);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc5_);
      }
      
      private function onLoadBack(param1:*) : void
      {
         var _loc2_:UserVO = null;
         if(param1.code == 200 && param1.user)
         {
            PersonalShowManager.getIns().push(param1);
            this.source = param1.user;
            _loc2_ = UserModelManager.getIns().BuildUserVoByObject(param1.user,1,param1.user.uid,"role",1,param1.user.name);
         }
         else
         {
            _loc2_ = UserVO.buildFormConfigVo(manConfig);
            if(this._data)
            {
               _loc2_.name = this._data.name;
            }
         }
         _loc2_.rid = this._data.rid;
         _loc2_.id = this._data.id;
         var _loc3_:ManRankPrefab = new ManRankPrefab(_loc2_.charId,_loc2_,0,0,this);
         this.gameObject.addChild(_loc3_.gameObject);
         this.onCreate();
         this.gameObject.mouseEnabled = false;
      }
   }
}

