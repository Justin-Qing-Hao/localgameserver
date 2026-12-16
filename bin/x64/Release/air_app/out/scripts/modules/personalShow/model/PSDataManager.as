package modules.personalShow.model
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.CollectManager;
   import com.ywxgame.models.manager.MCardManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.manager.WardRobeManager;
   import flash.utils.Dictionary;
   import models.managers.UserModelManager;
   import models.vo.fairy.FairyVo;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.TitleOpenVo;
   import models.vo.module.TitleVo;
   import models.vo.pet.PetInfoVo;
   import models.vo.players.BagVO;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.freeMaze.model.FMDataVo;
   import modules.utils.Unify;
   
   public class PSDataManager extends Singleton
   {
      
      public static const NO_ACTIVITY:String = "no activity";
      
      private var array:Array;
      
      private var uid:Number;
      
      private var rid:String;
      
      private var fashionsBag:BagVO;
      
      private var wingBag:BagVO;
      
      private var fairyBag:BagVO;
      
      private var magicweaponsBag:BagVO;
      
      private var titleBag:BagVO;
      
      private var bossCardBag:BagVO;
      
      private var weaponSpiritBag:BagVO;
      
      private var petInfoList:Array;
      
      private var _hideList:Array = [];
      
      private var myHideList:Array = [];
      
      private var callBack:Function;
      
      public var criticism:Object = {
         "like":0,
         "hate":0
      };
      
      public function PSDataManager()
      {
         super();
      }
      
      public static function getIns() : PSDataManager
      {
         return Singleton.getIns(PSDataManager);
      }
      
      public function initData(param1:Object, param2:Function) : void
      {
         var data:Object;
         var b:BagModelManager;
         var temp:Object;
         var userData:Object = param1;
         var callBack:Function = param2;
         this.callBack = callBack;
         uid = userData.uid;
         rid = userData.rid || "";
         _hideList = userData.hideList || [];
         if(Unify.objLength(userData.criticism) > 0)
         {
            if(userData.criticism.like != null)
            {
               criticism["like"] = userData.criticism.like;
            }
            if(userData.criticism.hate != null)
            {
               criticism["hate"] = userData.criticism.hate;
            }
         }
         data = userData.bag;
         array = [];
         fashionsBag = new BagVO();
         wingBag = new BagVO();
         fairyBag = new BagVO();
         magicweaponsBag = new BagVO();
         titleBag = new BagVO();
         bossCardBag = new BagVO();
         weaponSpiritBag = new BagVO();
         if(Unify.uidIsMySelf(uid))
         {
            rid = RecordUserManager.getIns().currentRecordVo._id;
            b = BagModelManager.getIns();
            array.push(this.getMyBagHandler(titleBag,b.titles));
            array.push(this.getMyBagHandler(wingBag,b.wings));
            array.push(this.getMyBagHandler(magicweaponsBag,b.magicweapons));
            array.push(this.getMyBagHandler(fairyBag,b.fairys));
            array.push(PetHorseManager.getIns().bagPets);
            array.push(this.getMyBagHandler(weaponSpiritBag,b.weaponSpirits));
            array.push(wardRobeBag(WardRobeManager.getIns().wardRobeData));
            array.push(CollectManager.getIns().photoData);
            array.push(initMyBossCardBag());
            this.addBodyData(UserModelManager.getIns().playerUserVo1);
            if(UserModelManager.getIns().playerUserVo2)
            {
               this.addBodyData(UserModelManager.getIns().playerUserVo2);
            }
            this.noActivityHandler();
            _hideList = myHideList;
         }
         else
         {
            fashionsBag.buildFromObject(data.fashion);
            titleBag.buildFromObject(data.title);
            magicweaponsBag.buildFromObject(data.magicWeapon);
            wingBag.buildFromObject(data.wing);
            fairyBag.buildFromObject(data.fairy);
            bossCardBag.buildFromObject(data.bossCard);
            weaponSpiritBag.buildFromObject(data.weaponSpirit);
            array.push(titleBag);
            array.push(wingBag);
            array.push(magicweaponsBag);
            array.push(fairyBag);
            array.push(initPetData(data));
            array.push(weaponSpiritBag);
            array.push(wardRobeBag(userData.wardRobe));
            array.push(userData.petAlbum);
            array.push(bossCardBag);
            this.initWingBag(wingBag);
            this.addBodyData(userData);
         }
         this.removeP2Data(magicweaponsBag);
         this.removeP2Data(fairyBag);
         temp = array.pop();
         this.initCyclicTriaBag(function():void
         {
            array.push(temp);
            initFreeMazeBag();
         });
      }
      
      public function getUid() : Number
      {
         return uid;
      }
      
      public function get hideList() : Array
      {
         return _hideList;
      }
      
      public function set hideList(param1:Array) : void
      {
         _hideList = param1;
      }
      
      public function setMyHideList(param1:Object) : void
      {
         myHideList = param1.hideList || [];
      }
      
      private function removeP2Data(param1:BagVO) : void
      {
         var _loc3_:ItemVo = null;
         var _loc2_:Array = [];
         var _loc4_:IIterator = param1.iterator;
         _loc4_.reset();
         while(_loc4_.hasNext())
         {
            _loc3_ = _loc4_.next() as ItemVo;
            if(_loc3_.index == 1)
            {
               _loc2_.push(_loc3_);
            }
         }
         while(_loc2_.length > 0)
         {
            _loc3_ = _loc2_.splice(0,1)[0];
            param1.removeItem(_loc3_);
         }
      }
      
      private function getMyBagHandler(param1:BagVO, param2:BagVO) : BagVO
      {
         var _loc5_:ItemVo = null;
         var _loc4_:ItemVo = null;
         var _loc6_:IIterator = param2.iterator;
         _loc6_.reset();
         while(_loc6_.hasNext())
         {
            _loc5_ = _loc6_.next() as ItemVo;
            param1.pushItem(_loc5_);
         }
         if(param1 == wingBag)
         {
            _loc6_.reset();
            while(_loc6_.hasNext())
            {
               _loc5_ = _loc6_.next() as ItemVo;
               for(var _loc3_:String in _loc5_.facades)
               {
                  _loc4_ = new ItemVo(Number(_loc3_));
                  param1.pushItem(_loc4_);
               }
            }
         }
         return param1;
      }
      
      private function addBodyData(param1:Object) : void
      {
         var _loc6_:Equipment = null;
         var _loc4_:Object = null;
         var _loc5_:ItemVo = null;
         var _loc3_:ItemVo = null;
         var _loc7_:PetInfoVo = null;
         if(param1.equipments is Equipment)
         {
            _loc6_ = param1.equipments;
         }
         else
         {
            _loc6_ = new Equipment();
            _loc6_.buildFromObject(param1.equipments);
            _loc4_ = param1.equipments.pet;
         }
         if(_loc6_.title)
         {
            titleBag.unshiftItem(_loc6_.title);
         }
         if(_loc6_.wing)
         {
            wingBag.unshiftItem(_loc6_.wing);
         }
         if(_loc6_.amulet)
         {
            magicweaponsBag.unshiftItem(_loc6_.amulet);
         }
         if(_loc6_.fairy)
         {
            fairyBag.unshiftItem(_loc6_.fairy);
         }
         if(_loc6_.weaponSpirit)
         {
            weaponSpiritBag.unshiftItem(_loc6_.weaponSpirit);
         }
         if(_loc6_.wing)
         {
            _loc5_ = _loc6_.wing;
            for(var _loc2_:String in _loc5_.facades)
            {
               _loc3_ = new ItemVo(Number(_loc2_));
               wingBag.pushItem(_loc3_);
            }
         }
         if(_loc4_)
         {
            _loc7_ = PetHorseManager.getIns().getPetInfoVoByData(_loc4_);
            petInfoList.push(_loc7_);
            Unify.arraySortByParam(petInfoList,"fightPower",1);
         }
      }
      
      private function initMyBossCardBag() : BagVO
      {
         var _loc4_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc1_:BagVO = new BagVO();
         var _loc3_:int = int(MCardManager.getIns().cardItemVos.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = MCardManager.getIns().cardItemVos[_loc4_];
            _loc1_.pushItem(_loc2_);
            _loc4_++;
         }
         return _loc1_;
      }
      
      private function initWingBag(param1:BagVO) : void
      {
         var _loc4_:ItemVo = null;
         var _loc3_:ItemVo = null;
         var _loc5_:IIterator = param1.iterator;
         _loc5_.reset();
         while(_loc5_.hasNext())
         {
            _loc4_ = _loc5_.next() as ItemVo;
            for(var _loc2_:String in _loc4_.facades)
            {
               _loc3_ = new ItemVo(Number(_loc2_));
               param1.pushItem(_loc3_);
            }
         }
      }
      
      private function initPetData(param1:Object) : Array
      {
         var _loc3_:PetInfoVo = null;
         petInfoList = [];
         if(param1.hasOwnProperty("pet"))
         {
            for each(var _loc2_:Object in param1.pet)
            {
               _loc3_ = PetHorseManager.getIns().getPetInfoVoByData(_loc2_);
               petInfoList.push(_loc3_);
            }
         }
         Unify.arraySortByParam(petInfoList,"fightPower",1);
         return petInfoList;
      }
      
      private function initFreeMazeBag() : void
      {
         var data:Object;
         var backFun:* = function(param1:Object):void
         {
            var _loc2_:FMDataVo = null;
            if(!param1.hasOwnProperty("error"))
            {
               _loc2_ = new FMDataVo();
               _loc2_.buildFromObject(param1.data);
               freeMazes.push(_loc2_);
            }
         };
         var freeMazes:Array = [];
         var proxy:PSProxy = ApplicationFacade.getInstance().retrieveProxy("PSProxy") as PSProxy;
         var i:int = 0;
         while(i < 2)
         {
            data = {
               "uid":uid,
               "pos":i
            };
            proxy.sendMessage("scene.userMazeHandler.getMazeData",backFun,data);
            i = i + 1;
         }
         array.push(freeMazes);
         this.callBack();
      }
      
      private function initCyclicTriaBag(param1:Function) : void
      {
         var callBack:Function = param1;
         var backFun:* = function(param1:Object):void
         {
            if(!param1.hasOwnProperty("error"))
            {
               vos.push(param1.total);
               vos = vos.concat(param1.logs);
            }
            else
            {
               proxy.alert(0,param1.error);
            }
            array.push(vos);
            callBack();
         };
         var vos:Array = [];
         var proxy:PSProxy = ApplicationFacade.getInstance().retrieveProxy("PSProxy") as PSProxy;
         proxy.sendMessage("scene.rebirthTowerHandler.getHistory",backFun,{
            "uid":uid,
            "rid":rid
         });
      }
      
      private function wardRobeBag(param1:Object) : Array
      {
         var _loc3_:Array = [];
         if(param1)
         {
            for(var _loc2_:String in param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         return _loc3_;
      }
      
      public function getBag(param1:int) : Object
      {
         return array[param1];
      }
      
      public function getVipTitle() : Object
      {
         var _loc3_:ItemVo = null;
         var _loc1_:TitleVo = null;
         var _loc2_:BagVO = array[0] as BagVO;
         var _loc4_:IIterator = _loc2_.iterator;
         _loc4_.reset();
         while(_loc4_.hasNext())
         {
            _loc3_ = _loc4_.next() as ItemVo;
            _loc1_ = Unify.vo(_loc3_.id,"Title");
            if(_loc1_.name.substr(0,3) == "VIP")
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function noActivityHandler() : void
      {
         var _loc3_:Array = null;
         var _loc1_:Dictionary = null;
         var _loc10_:BagVO = null;
         var _loc11_:IIterator = null;
         var _loc7_:ItemVo = null;
         var _loc5_:ItemVo = null;
         var _loc12_:String = null;
         var _loc13_:TitleVo = null;
         var _loc4_:TitleOpenVo = null;
         var _loc2_:int = 0;
         var _loc6_:Array = null;
         var _loc8_:MagicweaponVo = null;
         var _loc15_:FairyVo = null;
         var _loc9_:int = 0;
         _loc10_ = titleBag;
         _loc3_ = Unify.vos("Title");
         Unify.arraySortByParams(_loc3_,["series","lv"]);
         _loc1_ = new Dictionary();
         _loc9_ = 0;
         for(; _loc9_ < _loc3_.length; _loc9_++)
         {
            _loc13_ = _loc3_[_loc9_];
            _loc4_ = Unify.vo(_loc13_.id,"TitleOpen");
            if(_loc4_ && _loc4_.isDoublePlayer)
            {
               if(Unify.hasP2 == false)
               {
                  continue;
               }
            }
            _loc2_ = _loc13_.series;
            if(_loc1_[_loc2_] == null)
            {
               _loc1_[_loc2_] = [];
            }
            _loc1_[_loc2_].push(_loc13_.id);
         }
         _loc11_ = _loc10_.iterator;
         _loc11_.reset();
         while(_loc11_.hasNext())
         {
            _loc7_ = _loc11_.next() as ItemVo;
            for(var _loc14_:String in _loc1_)
            {
               _loc6_ = _loc1_[_loc14_];
               _loc9_ = 0;
               while(_loc9_ < _loc6_.length)
               {
                  if(_loc7_.id == _loc6_[_loc9_])
                  {
                     delete _loc1_[_loc14_];
                  }
                  _loc9_++;
               }
            }
         }
         for(_loc14_ in _loc1_)
         {
            _loc6_ = _loc1_[_loc14_];
            _loc12_ = _loc6_[0];
            _loc5_ = new ItemVo(Number(_loc12_));
            _loc5_.data = "no activity";
            _loc10_.pushItem(_loc5_);
         }
         _loc10_ = wingBag;
         _loc3_ = Unify.vos("WingFacade");
         _loc1_ = new Dictionary();
         _loc9_ = 0;
         while(_loc9_ < _loc3_.length)
         {
            _loc12_ = _loc3_[_loc9_].id;
            _loc1_[_loc12_] = _loc12_;
            _loc9_++;
         }
         _loc11_ = _loc10_.iterator;
         _loc11_.reset();
         while(_loc11_.hasNext())
         {
            _loc7_ = _loc11_.next() as ItemVo;
            for(_loc14_ in _loc1_)
            {
               _loc12_ = _loc1_[_loc14_];
               if(_loc7_.id == Number(_loc12_))
               {
                  delete _loc1_[_loc14_];
               }
            }
         }
         for(_loc14_ in _loc1_)
         {
            _loc12_ = _loc1_[_loc14_];
            _loc5_ = new ItemVo(Number(_loc12_));
            _loc5_.data = "no activity";
            _loc10_.pushItem(_loc5_);
         }
         _loc10_ = magicweaponsBag;
         _loc3_ = Unify.vos("Magicweapon");
         Unify.arraySortByParams(_loc3_,["series","id"]);
         _loc1_ = new Dictionary();
         _loc9_ = 0;
         while(_loc9_ < _loc3_.length)
         {
            _loc8_ = _loc3_[_loc9_];
            _loc2_ = _loc8_.series;
            if(_loc1_[_loc2_] == null)
            {
               _loc1_[_loc2_] = [];
            }
            _loc1_[_loc2_].push(_loc8_);
            _loc9_++;
         }
         _loc11_ = _loc10_.iterator;
         _loc11_.reset();
         while(_loc11_.hasNext())
         {
            _loc7_ = _loc11_.next() as ItemVo;
            for(_loc14_ in _loc1_)
            {
               _loc6_ = _loc1_[_loc14_];
               _loc9_ = 0;
               while(_loc9_ < _loc6_.length)
               {
                  if(_loc7_.id == _loc6_[_loc9_].id)
                  {
                     delete _loc1_[_loc14_];
                  }
                  _loc9_++;
               }
            }
         }
         for(_loc14_ in _loc1_)
         {
            _loc6_ = _loc1_[_loc14_];
            _loc12_ = _loc6_[0].id;
            _loc5_ = new ItemVo(Number(_loc12_));
            _loc5_.name = _loc6_[0].name;
            _loc5_.data = "no activity";
            _loc10_.pushItem(_loc5_);
         }
         _loc10_ = fairyBag;
         _loc3_ = Unify.vos("Fairy");
         Unify.arraySortByParams(_loc3_,["step"]);
         _loc1_ = new Dictionary();
         _loc9_ = 0;
         while(_loc9_ < _loc3_.length)
         {
            _loc15_ = _loc3_[_loc9_];
            if(_loc1_[_loc15_.originalId] == null)
            {
               _loc1_[_loc15_.originalId] = _loc15_;
            }
            _loc9_++;
         }
         _loc11_ = _loc10_.iterator;
         _loc11_.reset();
         while(_loc11_.hasNext())
         {
            _loc7_ = _loc11_.next() as ItemVo;
            for(_loc14_ in _loc1_)
            {
               _loc12_ = _loc1_[_loc14_].originalId;
               if(_loc7_.id == Number(_loc12_))
               {
                  delete _loc1_[_loc14_];
               }
            }
         }
         for(_loc14_ in _loc1_)
         {
            _loc12_ = _loc1_[_loc14_].originalId;
            _loc5_ = new ItemVo(Number(_loc12_));
            _loc5_.name = _loc1_[_loc14_].name;
            _loc5_.data = "no activity";
            _loc10_.pushItem(_loc5_);
         }
      }
   }
}

