package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import models.managers.MusicManager;
   
   public class BgMusicEntity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var body:RigidBody;
      
      private var _mids:Array;
      
      private var _hasEnter:Boolean;
      
      private var ga:GameObject;
      
      private var char:CharEntity;
      
      public function BgMusicEntity(param1:ObjectVO)
      {
         this._objectVo = param1;
         super();
      }
      
      override public function Awake() : void
      {
         var _loc1_:int = 0;
         super.Awake();
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         this._mids = [];
         if(this._objectVo.properties.hasOwnProperty("mids"))
         {
            _mids = String(this._objectVo.properties.mids).split(";");
            _loc1_ = 0;
            while(_loc1_ < _mids.length)
            {
               _mids[_loc1_] = Number(_mids[_loc1_]);
               _loc1_++;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.doInAdvance(param1);
         if(this._objectVo.properties.deleteAfterMonsterDead)
         {
            if(!ga)
            {
               _loc2_ = 0;
               while(_loc2_ < _mids.length)
               {
                  ga = GameFrame.battleModelManager.getEntityByCharId(_mids[_loc2_]);
                  if(ga)
                  {
                     char = ga.getComponent(CharEntity) as CharEntity;
                     break;
                  }
                  _loc2_++;
               }
            }
            if(char && char.userVo.isDie)
            {
               this.deleteAfterMonsterDead();
            }
         }
      }
      
      private function deleteAfterMonsterDead() : void
      {
         MusicManager.getIns().stopBg();
         this.gameObject.Destroy();
      }
      
      override public function Destroy() : void
      {
         if(this._mids.length > 0)
         {
            MusicManager.getIns().stopBg();
         }
         super.Destroy();
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc2_:CharEntity = null;
         super.OnSensorEnter(param1);
         if(param1.body == this.body)
         {
            if(this._mids.length > 0)
            {
               _loc2_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
               if(_loc2_ && _loc2_.manConfig && this._mids.indexOf(_loc2_.manConfig.id) > -1)
               {
                  this.onEnter();
               }
            }
            else if(param1.otherGameObject.tags.indexOf(this._objectVo.properties.whoTriggerTag) > -1)
            {
               onEnter();
            }
         }
      }
      
      private function onEnter() : void
      {
         if(_hasEnter)
         {
            return;
         }
         MusicManager.getIns().loadBgByStageName(this._objectVo.properties.url);
         if(this._objectVo.properties.deleteAfterEnter)
         {
            this.gameObject.Destroy();
         }
         _hasEnter = true;
      }
   }
}

