package modules.editCartoon.view
{
   import com.adobe.images.PNGEncoder;
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.engine.res.ResBundle;
   import com.wdcgame.engine.ui.Camera2;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.net.FileReference;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.PetConfigVO;
   import models.vo.UserVO;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.utils.Scale9Image;
   import prefabs.Role;
   import prefabs.scripts.ManEntity;
   import viewers.container.BScene;
   
   public class EditControlView extends BasicView
   {
      
      protected var man:ManEntity;
      
      protected var skill:SkillEntity;
      
      protected var container:Sprite;
      
      protected var display:GameObject;
      
      protected var btns:Array = [];
      
      private var _bscene:BScene;
      
      private var nape1:Nape;
      
      private var index:int = 0;
      
      private var ani:Animator;
      
      private var xMan:int = 430;
      
      public function EditControlView()
      {
         super();
      }
      
      override protected function render() : void
      {
         nape1 = new Nape(GameData.stage,0,0);
         var _loc1_:Scale9Image = MaterialManager.getIns().getScale9Image("warn_background_2");
         _loc1_.width = this.stage.stageWidth;
         _loc1_.height = this.stage.stageHeight;
         this.addChild(_loc1_);
         createMcBtnByName("关闭",10,20);
         createMcBtnByName("保存",10,60);
         createMcBtnByName("暂停",10,100);
         initView();
         GameFrame.FPS = 100;
      }
      
      public function setData(param1:Object) : void
      {
         container = new Sprite();
         container.visible = false;
         this.addChild(container);
         createRole();
      }
      
      protected function removeRole() : void
      {
         if(display)
         {
            man = null;
            display.Destroy();
            display = null;
         }
      }
      
      private function getMansURls(param1:Array) : Array
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:RoleConfigVO = null;
         var _loc4_:int = 0;
         var _loc5_:ResourceVO = null;
         var _loc2_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc6_ = int(param1[_loc7_]);
            _loc3_ = ManModelManager.getIns().getManById(_loc6_);
            _loc4_ = _loc3_.resourceId;
            _loc5_ = ResourceManager.getIns().getResourceByID(_loc4_);
            _loc2_ = _loc2_.concat(_loc5_.getManNormalURL());
            if(_loc5_.battle)
            {
               _loc2_ = _loc2_.concat(_loc5_.getManBattleURL());
            }
            if(_loc5_.battle2 != null)
            {
               _loc2_ = _loc2_.concat(_loc5_.getManBattle2URLs());
            }
            if(_loc3_ is PetConfigVO)
            {
               _loc4_ = int(PetConfigVO(_loc3_).resource_female);
               _loc5_ = ResourceManager.getIns().getResourceByID(_loc4_);
               if(_loc5_)
               {
                  _loc2_ = _loc2_.concat(_loc5_.getManNormalURL());
               }
            }
            _loc7_++;
         }
         return _loc2_;
      }
      
      private function getRoleAllSkillAssUrl(param1:UserVO) : Array
      {
         var _loc4_:ResourceVO = null;
         var _loc2_:Array = [];
         if(GameData.isDebug)
         {
         }
         for each(var _loc3_:SkillConfigVO in param1.configVo.skills)
         {
            if(_loc3_ && _loc3_.resourceId > 0)
            {
               _loc4_ = ResourceManager.getIns().getResourceByID(_loc3_.resourceId);
               if(_loc4_.battle != null)
               {
                  _loc2_.push(_loc4_.getManBattleURL());
               }
               if(_loc4_.battle2 != null)
               {
                  _loc2_ = _loc2_.concat(_loc4_.getManBattle2URLs());
               }
            }
         }
         return _loc2_;
      }
      
      private function onIoError(param1:String) : void
      {
      }
      
      private function onLoadC(param1:*) : void
      {
         var _loc4_:AssetItem = null;
         var _loc5_:ManResourceVO = null;
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:ResourceVO = null;
         var _loc13_:int = 0;
         var _loc9_:ManResourceVO = null;
         var _loc6_:int = 0;
         var _loc11_:Array = [this.userVo.charId];
         _loc7_ = 0;
         while(_loc7_ < _loc11_.length)
         {
            _loc10_ = int(_loc11_[_loc7_]);
            _loc2_ = ModelManager.getManResVO(_loc10_);
            _loc13_ = 0;
            while(_loc13_ < param1.length)
            {
               _loc4_ = param1[_loc13_];
               if(_loc4_.url == _loc2_.getManNormalURL())
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc4_.url,_loc4_.data,_loc2_.resourceType,null);
               }
               if(_loc4_.url == _loc2_.getManBattleURL())
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc4_.url,_loc4_.data,11,null);
               }
               _loc13_++;
            }
            _loc9_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManBattleURL());
            if(_loc2_.battle2 != null)
            {
               for each(var _loc8_:String in _loc2_.getManBattle2URLs())
               {
                  _loc4_ = AssetManager.getIns().getAsset(_loc8_);
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc8_,_loc4_.data,11,null);
                  _loc5_ = ManResourceManager.getIns().getResourceByURL(_loc8_);
                  _loc9_.AddManResourceVo(_loc5_);
               }
            }
            _loc7_++;
         }
         var _loc3_:Array = getRoleAllSkillAssUrl(this.userVo);
         var _loc12_:ManResourceVO = ManResourceManager.getIns().getResourceByURL(ModelManager.getManBattleUrl(this.userVo.charId));
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc4_ = AssetManager.getIns().getAsset(_loc3_[_loc6_]);
            ManResourceManager.getIns().BuildManResourceVOByLoad(_loc3_[_loc6_],_loc4_.data,11,null);
            _loc5_ = ManResourceManager.getIns().getResourceByURL(_loc3_[_loc6_]);
            _loc12_.AddManResourceVo(_loc5_);
            _loc6_++;
         }
         start();
      }
      
      protected function createRole() : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         removeRole();
         var _loc1_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(1);
         var _loc2_:BattleLevelParam = new BattleLevelParam(_loc1_,1,false,false,null);
         BattleModelManager.getIns().setCurrentLevelInfo(_loc2_);
         _bscene = new BScene();
         GameFrame.setScene(_bscene);
         container.addChild(_bscene);
         new Camera2(_bscene,new Rectangle(0,0,940,590),new Rectangle(0,0,940,590));
         _loc3_ = getMansURls([userVo.charId]);
         _loc3_ = _loc3_.concat(getRoleAllSkillAssUrl(userVo));
         var _loc4_:ResBundle = new ResBundle(onLoadC,null,onIoError);
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.Add(_loc3_[_loc5_],"bytes");
            _loc5_++;
         }
         _loc4_.start();
      }
      
      private function start() : void
      {
         display = ManCreateManager.getIns().Create(userVo,xMan,400,1,userVo.charId,2,1,"player",31,Role,false);
         _bscene.addChild(display);
         this.onAdded();
      }
      
      private function ons1complete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc2_.url,_loc2_.data,11,null);
      }
      
      protected function onAdded() : void
      {
         man = display.getComponent(ManEntity) as ManEntity;
         if(man)
         {
            container.visible = true;
            ani = man.gameObject.getComponent(Animator) as Animator;
         }
         else
         {
            setTimeout(onAdded,1000);
         }
      }
      
      private function createMcBtnByName(param1:String, param2:int = 0, param3:int = 0) : McButton
      {
         var _loc5_:MovieClip = MaterialManager.getIns().getMovieClip("menu_button_background");
         var _loc6_:TextField = createTextField(0,6,100,25,"center",18);
         var _loc4_:McButton = new McButton();
         _loc6_.text = param1;
         _loc5_.addChild(_loc6_);
         _loc5_.x = param2;
         _loc5_.y = param3;
         this.addChild(_loc5_);
         _loc4_.buttonmc = _loc5_;
         _loc4_.name = param1;
         addMcBtnEvent(_loc4_);
         return _loc4_;
      }
      
      private function initView() : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Array = ["待机","行走","跑步","跳起","落下"];
         _loc2_.push("攻击1","攻击2","攻击3","攻击4","攻击5");
         _loc2_.push("技能1","技能2","技能3","技能4","技能5");
         _loc2_.push("跑攻","受伤","二跳","警告","死亡");
         _loc2_.push("坐姿","跳攻");
         var _loc1_:int = 6;
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = 300 + _loc5_ % _loc1_ * 100;
            _loc3_ = 20 + Math.floor(_loc5_ / _loc1_) * 50;
            createMcBtnByName(_loc2_[_loc5_],_loc4_,_loc3_);
            _loc5_++;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc4_:String = param1.currentTarget.name;
         if(_loc4_ == "关闭")
         {
            this.removeFromParent();
            return;
         }
         if(_loc4_ == "保存")
         {
            this.save();
            return;
         }
         if(_loc4_ == "暂停")
         {
            display.x = xMan;
            ani.Pause();
            return;
         }
         if(man == null)
         {
            alert(0,"素材未准备好");
            return;
         }
         man.ToPlayIdle();
         switch(_loc4_)
         {
            case "待机":
               man.ToPlayIdle();
               break;
            case "行走":
               man.ToPlayWalk();
               break;
            case "跑步":
               man.ToPlayRun();
               break;
            case "跳起":
               man.ToPlay("jumpNormal");
               break;
            case "二跳":
               man.ToPlay("jumpTwo");
               break;
            case "落下":
               man.ToPlay("jumpDown");
               break;
            case "跑攻":
               man.ToPlay("runAttack");
               break;
            case "受伤":
               man.ToPlayHurt();
               break;
            case "警告":
               man.ToPlayAlert();
               break;
            case "死亡":
               man.ToPlayDead();
               break;
            case "坐姿":
               man.ToPlay("ride");
               break;
            case "跳攻":
               man.ToPlay("jumpAttack");
         }
         var _loc2_:String = _loc4_.substr(0,2);
         var _loc3_:String = _loc4_.substr(2,1);
         if(_loc2_ == "攻击")
         {
            man.ToAttack("attack" + _loc3_);
         }
         else if(_loc2_ == "技能")
         {
            man.ToAttack("skill" + _loc3_);
         }
      }
      
      private function save() : void
      {
         trace(display.x,display.y);
         var _loc1_:BitmapData = new BitmapData(GameData.STAGE_WIDTH,GameData.STAGE_HEIGHT,true,0);
         _loc1_.draw(container);
         var _loc2_:Bitmap = new Bitmap(_loc1_);
         var _loc3_:FileReference = new FileReference();
         _loc3_.save(PNGEncoder.encode(_loc1_),"imager" + ++index + ".png");
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(nape1)
         {
            nape1.Clear();
         }
      }
   }
}

