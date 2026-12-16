package com.wdcgame.prefabs
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.BuildAnimator;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.SpriteRender;
   import com.wdcgame.engine.entitys.AIControl;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.ItemModelManager;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.Map;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.DungeonItemVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.proxy.ResourceProxy;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.ZSort;
   import dragonBones.Armature;
   import dragonBones.factories.BaseFactory;
   import flash.display.BitmapData;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.CacheManager;
   import models.managers.DragonBoneManager;
   import models.proxys.DragonBone13Loader;
   import nape.geom.Vec2;
   import nape.phys.Material;
   import prefabs.Horse;
   import prefabs.HorseTown;
   import prefabs.Pet;
   import prefabs.PetTown;
   
   public class PrefabBasic
   {
      
      protected var ani:Animator;
      
      protected var rigidBody:RigidBody;
      
      protected var manConfig:RoleConfigVO;
      
      public var objectVo:ObjectVO;
      
      public var gameObject:GameObject;
      
      protected var manres:ManResourceVO;
      
      protected var _resvo:ResourceVO;
      
      private var _assetUrl:String;
      
      private var _assetUrls:Array;
      
      private var testb:Boolean = false;
      
      public function PrefabBasic(param1:ObjectVO)
      {
         var _loc3_:int = 0;
         super();
         this.objectVo = param1;
         if(this.objectVo.layer != null)
         {
            param1.properties.zSort = -1;
         }
         gameObject = new GameObject();
         gameObject.name = param1.name;
         gameObject.objectVo = param1;
         var _loc2_:Array = String(param1.properties.tag).split(";");
         gameObject.tag = _loc2_[0];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            gameObject.addTags(_loc2_[_loc3_]);
            _loc3_++;
         }
         gameObject.start();
         if(this.objectVo && param1.properties.hasOwnProperty("zSort"))
         {
            gameObject.zSort = Number(param1.properties.zSort);
         }
         else
         {
            gameObject.zSort = ZSort.getZ();
         }
         if(this.objectVo && this.objectVo.properties.hasOwnProperty("noZsort"))
         {
            if(this.objectVo.properties.noZsort)
            {
               gameObject.noZsort = true;
            }
         }
         if(GameFrame.scene && param1.layer == null)
         {
            GameFrame.scene.addChild(gameObject);
         }
         if(hasAssetReady())
         {
            start();
         }
         else
         {
            loadAsset();
         }
      }
      
      public function getRigidBody() : RigidBody
      {
         return this.rigidBody;
      }
      
      protected function start() : void
      {
         var _loc1_:Boolean = false;
         if(gameObject.deleted)
         {
            return;
         }
         beforeInit();
         init();
         if(testb && manres)
         {
            testb = false;
            ManResourceManager.getIns().Dispose(manres);
         }
         if(manres && manres.Deleted)
         {
            loadAsset();
            return;
         }
         inInit();
         gameObject.Awake();
         _loc1_ = Boolean(objectVo.properties.active);
         gameObject.active = _loc1_;
         endInit();
      }
      
      protected function loadAsset() : void
      {
         AssetManager.getIns().loadAsset(getAssetUrl(),"bytes",onloadAssetComplete);
      }
      
      private function onloadAssetComplete12(... rest) : void
      {
         var _loc8_:String = null;
         var _loc4_:Array = null;
         var _loc6_:Array = null;
         var _loc3_:Array = null;
         var _loc2_:String = null;
         var _loc5_:AssetItem = null;
         var _loc7_:String = null;
         if(this._assetUrls.length == 0)
         {
            _loc4_ = _resvo.getManBattle12URLs();
            _loc6_ = [];
            _loc3_ = [];
            while(_loc4_.length > 0)
            {
               _loc8_ = _loc4_.shift();
               if(!_loc2_)
               {
                  _loc2_ = _loc8_;
               }
               SimpleTextLog.getIns().log2("battle12 url",_loc8_);
               if(_loc6_.length < 4)
               {
                  _loc5_ = AssetManager.getIns().getAsset(_loc8_);
                  _loc6_.push(_loc5_.data);
                  _loc3_.push(_loc8_);
               }
               if(_loc6_.length == 4)
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc2_,_loc5_.data,12,onloadD12C,_loc6_);
                  _loc6_ = [];
                  _loc3_ = [];
                  _loc2_ = null;
               }
            }
         }
         else
         {
            _loc8_ = this._assetUrls.shift();
            _loc7_ = "bytes";
            if(_loc8_.indexOf(".png") > -1)
            {
               _loc7_ = "pic";
            }
            AssetManager.getIns().loadAsset(_loc8_,_loc7_,onloadAssetComplete12);
         }
      }
      
      private function onloadD12C(param1:*) : void
      {
         this.onReady2();
      }
      
      protected function onloadAssetComplete(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         var _loc2_:int = 11;
         if(_resvo)
         {
            _loc2_ = _resvo.resourceType;
         }
         if(_resvo && _resvo.resourceType == 31 && _resvo.battle && _resvo.battle != "")
         {
            ManResourceManager.getIns().BuildManResourceVOByLoad(_loc3_.url,_loc3_.data,_loc2_,onReady1);
         }
         else if(_resvo && (_resvo.resourceType == 12 || _resvo.resourceType == 120))
         {
            if(objectVo.properties.loadAllAsset == 1)
            {
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc3_.url,_loc3_.data,_loc2_,onReady1);
            }
            else
            {
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc3_.url,_loc3_.data,_loc2_,onReady);
            }
         }
         else
         {
            ManResourceManager.getIns().BuildManResourceVOByLoad(_loc3_.url,_loc3_.data,_loc2_,onReady);
         }
      }
      
      protected function onReady1(param1:ManResourceVO) : void
      {
         if(gameObject.deleted == false)
         {
            if(_resvo.battle && _resvo.battle != "")
            {
               AssetManager.getIns().loadAsset(_resvo.getManBattleURL(),"bytes",onloadAssetComplete2);
            }
            else
            {
               onReady2();
            }
         }
      }
      
      protected function onloadAssetComplete2(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         var _loc2_:int = 11;
         if(_resvo && (_resvo.resourceType == 12 || _resvo.resourceType == 120))
         {
            _loc2_ = _resvo.resourceType;
            ManResourceManager.getIns().BuildManResourceVOByLoad(_loc3_.url,_loc3_.data,_loc2_,onReady);
         }
         else
         {
            ManResourceManager.getIns().BuildManResourceVOByLoad(_loc3_.url,_loc3_.data,_loc2_,onReady);
         }
      }
      
      protected function onReady(param1:ManResourceVO) : void
      {
         var _loc2_:ManResourceVO = null;
         if(objectVo.properties.loadAllAsset == 1 && _resvo && (_resvo.resourceType == 12 || _resvo.resourceType == 120))
         {
            _loc2_ = ManResourceManager.getIns().getResourceByURL(_resvo.getManNormalURL());
            if(_loc2_)
            {
               if(param1)
               {
                  _loc2_.AddManResourceVo(param1);
               }
            }
         }
         onReady2();
      }
      
      protected function onReady2() : void
      {
         if(gameObject.deleted == false)
         {
            start();
         }
      }
      
      protected function endInit() : void
      {
      }
      
      protected function hasAssetReady() : Boolean
      {
         var _loc2_:String = null;
         var _loc1_:ManResourceVO = null;
         _loc2_ = getAssetUrl();
         if(_loc2_ != null)
         {
            _loc1_ = ManResourceManager.getIns().getResourceByURL(_loc2_);
            return _loc1_ != null && _loc1_.isReady;
         }
         return true;
      }
      
      protected function getAssetUrl() : String
      {
         var _loc4_:String = null;
         var _loc2_:int = 0;
         var _loc1_:DungeonItemVO = null;
         if(_assetUrl)
         {
            return _assetUrl;
         }
         var _loc3_:int = 0;
         if(objectVo.properties.hasOwnProperty("manId"))
         {
            _loc3_ = int(objectVo.properties.manId);
            if(_loc3_ > 0)
            {
               if(!manConfig)
               {
                  manConfig = ManModelManager.getIns().getManById(_loc3_,true);
               }
            }
         }
         else if(objectVo.properties.hasOwnProperty("itemId"))
         {
            _loc3_ = int(objectVo.properties["itemId"]);
            if(_loc3_ > 0)
            {
               _loc2_ = _loc3_;
               _loc1_ = ItemModelManager.getIns().getDunItemById(_loc2_);
               if(_loc1_)
               {
                  _resvo = ResourceManager.getIns().getResourceByID(_loc1_.resourceId);
                  _loc4_ = _resvo.getItemURL();
               }
               else
               {
                  trace("DungeonItem找不到=" + _loc2_);
               }
            }
         }
         if(objectVo.properties.hasOwnProperty("dres") && objectVo.properties.dres != "")
         {
            _loc4_ = objectVo.properties.dres;
            if(manConfig)
            {
               _resvo = ResourceManager.getIns().getResourceByID(manConfig.resourceId);
               _loc4_ = _resvo.getManNormalURL();
            }
         }
         else if(objectVo.properties.hasOwnProperty("bres") && objectVo.properties["bres"] != "")
         {
            _loc4_ = objectVo.properties.bres;
            if(manConfig)
            {
               _resvo = ResourceManager.getIns().getResourceByID(manConfig.resourceId);
               _loc4_ = _resvo.getManNormalURL();
            }
         }
         else if(objectVo.properties.hasOwnProperty("mres") && objectVo.properties.mres != "" && !_loc4_)
         {
            _loc4_ = objectVo.properties.mres;
            if(manConfig)
            {
               _resvo = ResourceManager.getIns().getResourceByID(manConfig.resourceId);
               _loc4_ = _resvo.battle;
            }
         }
         else if(objectVo.properties.hasOwnProperty("dres12") && objectVo.properties.dres12 != "" && !_loc4_)
         {
            _loc4_ = objectVo.properties.dres12;
            if(manConfig)
            {
               _resvo = ResourceManager.getIns().getResourceByID(manConfig.resourceId);
               _loc4_ = _resvo.getManNormalURL();
            }
         }
         _assetUrl = _loc4_;
         return _loc4_;
      }
      
      protected function beforeInit() : void
      {
      }
      
      protected function inInit() : void
      {
      }
      
      private function init() : void
      {
         var url:String;
         var mid:int;
         var armature:Armature;
         var f:BaseFactory;
         var armature1:*;
         var b:BuildAnimator;
         var mres_link:Object;
         var mani:MovieClipAnimator;
         var mcb:BuildAnimator;
         var assb:String;
         var assetLink:String;
         var t:Texture;
         var mapurl:String;
         var mapassetitem:AssetItem;
         var bd:BitmapData;
         var spr:SpriteRender;
         var loop1:int;
         var lab:TextField;
         var tf:TextFormat;
         var anipath:Array;
         var orientation:String;
         var scalex:Number;
         var d:Vector2D;
         var bodyType:String;
         var ma:Material;
         var o:Object;
         var fluidProperties:Object;
         var allowRotation:Boolean;
         var aiid:int;
         var aic:AIControl;
         var hpo:Object;
         var scarr:Array;
         var sc:String;
         var c:Class;
         if(this.gameObject.deleted)
         {
            return;
         }
         mid = 0;
         if(objectVo.properties.hasOwnProperty("manId"))
         {
            mid = int(objectVo.properties.manId);
            if(mid > 0)
            {
               if(!manConfig)
               {
                  manConfig = ManModelManager.getIns().getManById(mid,true);
               }
            }
         }
         if(objectVo.properties.hasOwnProperty("campId"))
         {
            gameObject.campId = Number(objectVo.properties.campId);
         }
         else
         {
            gameObject.campId = 0;
         }
         if(objectVo.properties.hasOwnProperty("dres") && objectVo.properties.dres != "")
         {
            url = objectVo.properties.dres;
            if(manConfig)
            {
               url = ResourceManager.getIns().getResourceByID(manConfig.resourceId).getManNormalURL();
               if(this is Pet || this is PetTown || this is Horse || this is HorseTown)
               {
                  url = getAssetUrl();
               }
            }
            f = ManResourceManager.getIns().getResourceByURL(url).dragonFactory;
            ani = new DragonBoneAnimator();
            armature = f.buildArmature("res");
            DragonBoneAnimator(ani).addArmature(armature);
            DragonBoneManager.getIns().addOtherArmature(armature);
            ani.Play("idle");
            gameObject.addComponent(ani);
         }
         else if(objectVo.properties.hasOwnProperty("bres") && objectVo.properties.bres != "")
         {
            url = objectVo.properties.bres;
            if(manConfig)
            {
               url = ResourceManager.getIns().getResourceByID(manConfig.resourceId).getManNormalURL();
            }
            manres = ManResourceManager.getIns().getResourceByURL(url);
            ani = new Animator();
            ani.Fps = 30;
            b = new BuildAnimator(ani,manres,null,null);
            if(objectVo.properties.hasOwnProperty("states") == false)
            {
               ani.Play("idle");
            }
            gameObject.addComponent(ani);
         }
         else if(objectVo.properties.hasOwnProperty("mres") && objectVo.properties.mres != "")
         {
            url = objectVo.properties.mres;
            if(manConfig)
            {
               url = ResourceProxy.getConfigById(manConfig.resourceId).battle;
            }
            if(_assetUrl)
            {
               url = _assetUrl;
            }
            manres = ManResourceManager.getIns().getResourceByURL(url);
            if(objectVo.properties.hasOwnProperty("mres_link"))
            {
               mres_link = JSON.parse(objectVo.properties.mres_link);
            }
            mani = new MovieClipAnimator(manres);
            mcb = new BuildAnimator(mani,manres,mres_link);
            mani.Fps = 30;
            mani.Play("idle");
            gameObject.addComponent(mani);
         }
         else if(objectVo.properties.hasOwnProperty("spriteRender") && objectVo.properties.spriteRender != "")
         {
            assb = objectVo.properties.spriteRender.split(".")[0];
            assetLink = objectVo.properties.spriteRender.split(".")[1];
            if(assb == "map")
            {
               mapurl = GameFrame.battleModelManager.levelInfo.Config.mapURL;
               if(GameFrame.battleModelManager.levelInfo.Config.swfURL)
               {
                  mapurl = GameFrame.battleModelManager.levelInfo.Config.swfURL;
               }
               mapurl = AssetsURL.getMapURL(mapurl) + ".swf";
               mapassetitem = AssetManager.getIns().getAsset(mapurl);
               c = mapassetitem.getClass(assetLink) as Class;
               bd = new c();
               t = new Texture(bd);
               t.pivot = new Point(-bd.width / 2,-bd.height / 2);
            }
            else
            {
               manres = ManResourceManager.getIns().getResourceByURL(assb);
               t = manres.getTextureByName(assetLink);
            }
            spr = new SpriteRender(t);
            gameObject.addComponent(spr);
         }
         else if(objectVo.properties.hasOwnProperty("mcRender") && objectVo.properties.mcRender != "")
         {
            assb = objectVo.properties.mcRender.split(".")[0];
            assetLink = objectVo.properties.mcRender.split(".")[1];
            if(assb == "map")
            {
               mapurl = GameFrame.battleModelManager.levelInfo.Config.mapURL;
               if(GameFrame.battleModelManager.levelInfo.Config.swfURL)
               {
                  mapurl = GameFrame.battleModelManager.levelInfo.Config.swfURL;
               }
               mapurl = AssetsURL.getMapURL(mapurl) + ".swf";
               mapassetitem = AssetManager.getIns().getAsset(mapurl);
               c = mapassetitem.getClass(assetLink) as Class;
               mani = new MovieClipAnimator(manres);
               mani.Fps = 30;
               loop1 = 1;
               if(objectVo.properties.hasOwnProperty("mcLoop"))
               {
                  if(objectVo.properties.mcLoop == false)
                  {
                     loop1 = 2;
                  }
               }
               mani.DirectPlay(c,loop1);
               if(objectVo.properties.hasOwnProperty("gotoPlayFrame"))
               {
                  mani.gotoAndPlay(objectVo.properties.gotoPlayFrame);
               }
               if(objectVo.properties.hasOwnProperty("isStop"))
               {
                  mani.Stop();
               }
               gameObject.addComponent(mani);
               if(GameData.isDevelopLocal && LevelModelManager.canFlashIds.indexOf(BattleModelManager.getIns().levelInfo.Config.id) == -1)
               {
                  lab = new TextField();
                  tf = new TextFormat();
                  tf.color = 16777215;
                  lab.defaultTextFormat = tf;
                  lab.autoSize = "left";
                  lab.text = "2024.7.22后新建地图不再支持fla影片动画，请改骨骼aniPath:url,骨架名";
                  lab.filters = [new GlowFilter(0,1,2,2,4)];
                  gameObject.addChild(lab);
                  setTimeout(function():void
                  {
                     if(lab.parent.contains(lab))
                     {
                        lab.parent.removeChild(lab);
                     }
                  },10000);
               }
            }
         }
         else if(objectVo.properties.hasOwnProperty("dres12") && objectVo.properties.dres12 != "")
         {
            url = objectVo.properties.dres12;
            if(manConfig)
            {
               url = ResourceManager.getIns().getResourceByID(manConfig.resourceId).getManNormalURL();
               if(this is Pet || this is PetTown || this is Horse || this is HorseTown)
               {
                  url = getAssetUrl();
               }
            }
            manres = ManResourceManager.getIns().getResourceByURL(url);
            f = ManResourceManager.getIns().getResourceByURL(url).dragonFactory;
            if(manConfig && manConfig.fastArmature)
            {
               ani = CacheManager.getIns().getSkillView("fast_" + manConfig.id);
               if(!ani)
               {
                  ani = new DragonBoneAnimator();
                  ani.cacheName = "fast_" + manConfig.id;
                  armature1 = f.buildFastArmature("res");
                  DragonBoneAnimator(ani).addFastArmature(armature1,manConfig.fastArmature);
               }
            }
            else
            {
               if(testb)
               {
                  testb = false;
                  ManResourceManager.getIns().Dispose(manres);
               }
               if(manres && manres.Deleted)
               {
                  return;
               }
               ani = new DragonBoneAnimator();
               armature = f.buildArmature("res");
               if(!armature)
               {
                  throw new NullError(url + "没有骨架res");
               }
               DragonBoneAnimator(ani).addArmature(armature);
               DragonBoneManager.getIns().addOtherArmature(armature);
            }
            ani.Play("idle");
            gameObject.addComponent(ani);
         }
         else if(objectVo.properties.hasOwnProperty("aniPath") && objectVo.properties.aniPath != "")
         {
            anipath = objectVo.properties.aniPath.split(",");
            if(anipath)
            {
               new DragonBone13Loader(AssetsURL.getMapURL(anipath[0]),onAniPathLoadComplete);
            }
         }
         orientation = "scalex";
         if(this.objectVo.properties.hasOwnProperty("orientation"))
         {
            orientation = this.objectVo.properties["orientation"];
         }
         gameObject.orientation = orientation;
         if(manConfig)
         {
            gameObject.moveType = manConfig.moveType;
         }
         scalex = 1;
         if(objectVo.properties.hasOwnProperty("direction"))
         {
            scalex = Number(objectVo.properties["direction"]);
         }
         if(orientation == "scalex")
         {
            gameObject.SetDirection(new Vector2D(scalex,0));
         }
         else
         {
            d = Vector2D.right;
            d.angle = MathUtils.jiaoDu2Hudu(scalex);
            gameObject.SetDirection(d);
         }
         gameObject.Position = getPositon();
         if(objectVo.properties.body)
         {
            bodyType = "st";
            if(objectVo.properties.hasOwnProperty("bodyType"))
            {
               bodyType = objectVo.properties.bodyType;
            }
            o = objectVo.properties;
            if(!o.hasOwnProperty("collisionGroup"))
            {
               o.collisionGroup = 1;
            }
            if(!o.hasOwnProperty("sensorGroup"))
            {
               o.sensorGroup = 1;
            }
            if(o.hasOwnProperty("collisionMask"))
            {
               o["collisionMask"] = o["collisionMask"];
            }
            else
            {
               o["collisionMask"] = -1;
            }
            if(o.hasOwnProperty("sensorMask"))
            {
               o["sensorMask"] = o["sensorMask"];
            }
            else
            {
               o["sensorMask"] = -1;
            }
            if(o.hasOwnProperty("fluidGroup"))
            {
               o["fluidGroup"] = o["fluidGroup"];
            }
            else
            {
               o["fluidGroup"] = 1;
            }
            ma = new Material();
            if(o.hasOwnProperty("dynamicFriction"))
            {
               ma.dynamicFriction = o.dynamicFriction;
            }
            if(o.hasOwnProperty("staticFriction"))
            {
               ma.staticFriction = o.staticFriction;
            }
            if(o.hasOwnProperty("elasticity"))
            {
               ma.elasticity = o.elasticity;
            }
            if(o.hasOwnProperty("density"))
            {
               ma.density = o.density;
            }
            if(o.hasOwnProperty("rollingFriction"))
            {
               ma.rollingFriction = o.rollingFriction;
            }
            rigidBody = new RigidBody(bodyType,gameObject.Position);
            if(objectVo.properties.shapeType == "Circle")
            {
               rigidBody.addCircleCollider(objectVo.width / 2,0,0,ma);
            }
            else if(objectVo.properties.shapeType != "")
            {
               if(objectVo.properties.shapeType == "Polygon")
               {
                  rigidBody.addBoxCollider(0,0,objectVo.width,objectVo.height,ma);
               }
               else if(objectVo.properties.shapeType == "Vec")
               {
                  rigidBody.addPolygon(objectVo.polygonPoints,ma);
               }
            }
            rigidBody.collisionGroup = o.collisionGroup;
            rigidBody.sensorGroup = o.sensorGroup;
            rigidBody.collisionMask = o.collisionMask;
            rigidBody.sensorMask = o.sensorMask;
            rigidBody.fluidGroup = o.fluidGroup;
            if(o.hasOwnProperty("fluidEnabled"))
            {
               rigidBody.fluidEnabled = o.fluidEnabled;
               if(o.fluidEnabled == true)
               {
                  fluidProperties = {
                     "density":1,
                     "viscosity":1,
                     "gravity":new Vec2(0,100)
                  };
                  if(o.hasOwnProperty("density"))
                  {
                     fluidProperties.density = o.density;
                  }
                  if(o.hasOwnProperty("viscosity"))
                  {
                     fluidProperties.viscosity = o.viscosity;
                  }
                  rigidBody.setFluidProperties(fluidProperties);
               }
            }
            if(rigidBody.collisionGroup == 512)
            {
               rigidBody.addCbTypes(CBTypes.floorCbType);
               Map.getIns().addFloor(rigidBody);
            }
            if(manConfig && manConfig.moveType == 2)
            {
            }
            if(objectVo.rotation != 0)
            {
               rigidBody.rotation = MathUtils.jiaoDu2Hudu(objectVo.rotation);
            }
            allowRotation = true;
            if(objectVo.properties.hasOwnProperty("allowRotation"))
            {
               rigidBody.allowRotation = objectVo.properties["allowRotation"];
            }
            gameObject.addComponent(rigidBody);
         }
         aiid = -1;
         if(manConfig && manConfig.aiId > 0)
         {
            aiid = manConfig.aiId;
         }
         if(this.objectVo.properties.hasOwnProperty("aiId"))
         {
            aiid = int(this.objectVo.properties["aiId"]);
         }
         if(aiid > 0)
         {
            aic = new AIControl(aiid,manConfig.aiDelay,manConfig.aiRefreshRate);
            hpo = manConfig.hpProtect;
            if(hpo)
            {
               aic.addHpProtectControl(hpo);
            }
            gameObject.addComponent(aic);
         }
         if(objectVo.properties.script && objectVo.properties.script != "")
         {
            scarr = objectVo.properties.script.split(";");
            for each(sc in scarr)
            {
               if(sc != "")
               {
                  c = getDefinitionByName(sc) as Class;
                  gameObject.addComponent(new c());
               }
               scarr = null;
            }
         }
      }
      
      private function onAniPathLoadComplete() : void
      {
         var _loc3_:Array = null;
         var _loc4_:Armature = null;
         var _loc1_:GameObject = null;
         var _loc2_:DragonBoneAnimator = null;
         if(gameObject && !gameObject.deleted)
         {
            _loc3_ = objectVo.properties.aniPath.split(",");
            _loc4_ = DragonBoneManager.getIns().getByUrlAndArmatureName(AssetsURL.getMapURL(_loc3_[0]),_loc3_[1]);
            if(_loc4_)
            {
               _loc4_.animation.play();
               _loc1_ = this.gameObject;
               _loc2_ = new DragonBoneAnimator();
               _loc2_.addArmature(_loc4_);
               _loc1_.addComponent(_loc2_);
            }
         }
      }
      
      public function get animator() : Animator
      {
         return ani;
      }
      
      protected function getPositon() : Vector2D
      {
         return objectVo.getCenter();
      }
      
      public function checkVisibleSkin() : Boolean
      {
         var _loc1_:Boolean = false;
         if(this.gameObject.objectVo.properties.hasOwnProperty("hideItemNoScreen"))
         {
            _loc1_ = Boolean(this.gameObject.objectVo.properties.hideItemNoScreen);
            return _loc1_ != GameFrame.battleModelManager.levelInfo.nowScreen;
         }
         return false;
      }
   }
}

