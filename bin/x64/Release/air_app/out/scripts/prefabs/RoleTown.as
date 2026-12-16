package prefabs
{
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.ywxgame.models.manager.UnionManager;
   import models.GameData;
   import models.managers.ModelManager;
   import models.vo.UserVO;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import prefabs.controls.ManInTownControl;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.RoleTownEntity;
   
   public class RoleTown extends PrefabBasic
   {
      
      private var uservo:UserVO;
      
      private var char:ManEntity;
      
      private var otherData:Object;
      
      public function RoleTown(param1:ObjectVO, param2:UserVO, param3:SkillParam, param4:Object, param5:Boolean = true)
      {
         this.otherData = param4;
         this.uservo = param2;
         super(param1);
      }
      
      override protected function onReady1(param1:ManResourceVO) : void
      {
         onReady2();
      }
      
      override protected function inInit() : void
      {
         var _loc1_:Array = null;
         var _loc5_:Array = null;
         var _loc9_:Object = null;
         var _loc7_:String = null;
         var _loc6_:String = null;
         var _loc10_:ResourceVO = null;
         var _loc8_:int = 0;
         super.inInit();
         this.rigidBody.addCbTypes(CBTypes.manCbType);
         this.rigidBody.addCircleCollider(16,0,-16);
         if(this.uservo.isMe)
         {
            this.rigidBody.addCollisionMask(16384);
         }
         this.rigidBody.addCollisionMask(256);
         this.rigidBody.addCollisionMask(1024);
         this.rigidBody.addCollisionMask(512);
         this.rigidBody.gravMass = 0;
         var _loc2_:ManResourceVO = ManResourceManager.getIns().getResourceByURL(ModelManager.getManResVO(manConfig.id).getManBattleURL());
         if(!_loc2_)
         {
         }
         char = new RoleTownEntity(false,this.manConfig,_loc2_,false,false,1);
         char.userVo = this.uservo;
         this.gameObject.addComponent(char);
         this.gameObject.addComponent(new ManInTownControl(otherData));
         this.gameObject.moveType = 2;
         var _loc4_:* = 16776960;
         if(char.userVo.isMe == false)
         {
            _loc4_ = 16777215;
         }
         else
         {
            this.gameObject.mouseEnabled = this.gameObject.mouseChildren = false;
         }
         char.ShowName(_loc4_,TextManager.fonts[TextManager.fontName],-100);
         var _loc3_:int = 0;
         if(uservo.userId == GameData.uid && UnionManager.getIns().myUnionId != "")
         {
            _loc3_ = 1;
         }
         else if(uservo.unionData.name)
         {
            _loc3_ = 2;
         }
         if(_loc3_ != 0)
         {
            _loc1_ = ["盟主","副盟主","护法","精英","成员","见习成员"];
            _loc5_ = [65280,65520,65520,65520,65520,65520];
            if(_loc3_ == 1)
            {
               _loc9_ = UnionManager.getIns().unionData;
            }
            else
            {
               _loc9_ = uservo.unionData;
            }
            if(_loc9_.job > -1)
            {
               _loc7_ = Unify.getSimpleString(_loc9_.name) + "-" + _loc1_[_loc9_.job];
               _loc4_ = uint(_loc5_[_loc9_.job]);
               char.ShowUnionInfo(_loc7_,_loc4_,TextManager.fonts[TextManager.fontName],-116);
            }
         }
         if(uservo.equipments.title != null)
         {
            _loc10_ = ResourceManager.getIns().getTitleResourceByUserVo(uservo);
            if(_loc10_)
            {
               _loc6_ = _loc10_.getIcon1Url();
               _loc8_ = -100;
               if(_loc3_)
               {
                  _loc8_ = -110;
               }
               char.showManTitle(_loc6_,-110);
            }
         }
      }
      
      override protected function endInit() : void
      {
         super.endInit();
         char.ToPlayIdle();
         if(char.userVo.isMe == false)
         {
            gameObject.visible = ModelManager.getIns().isTownCityShowOtherPlayer;
         }
      }
   }
}

