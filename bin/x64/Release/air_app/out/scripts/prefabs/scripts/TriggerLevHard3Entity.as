package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.utils.Vector2D;
   import models.vo.UserVO;
   import viewers.container.BattleMapBase;
   
   public class TriggerLevHard3Entity extends ComponentBase
   {
      
      private var hideItems:Array;
      
      private var _itemsPos:Object = {};
      
      private var hideLayers:Array;
      
      private var boosAppearShowLayers:Array;
      
      private var boosAppearHideLayers:Array;
      
      private var bossIds:Array;
      
      private var boosAppearShowItems:Array;
      
      private var boosAppearHideItems:Array;
      
      private var body:RigidBody;
      
      private var _moveBody:RigidBody;
      
      private var _move1Ground:RigidBody;
      
      private var _move2Ground:RigidBody;
      
      public function TriggerLevHard3Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc6_:int = 0;
         var _loc1_:GameObject = null;
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:TMXLayer = null;
         super.Awake();
         hideItems = String(this.gameObject.objectVo.properties.hideItems).split(";");
         _loc6_ = 0;
         while(_loc6_ < hideItems.length)
         {
            if(hideItems[_loc6_] != "")
            {
               _loc1_ = GameObject.FindGameObjectByName(hideItems[_loc6_]);
               _itemsPos[_loc1_.name] = _loc1_.Position.clone();
               _loc1_.setPosition(Vector2D.weak(-2000,0));
            }
            _loc6_++;
         }
         hideLayers = String(this.gameObject.objectVo.properties.hideLayers).split(";");
         _loc5_ = 0;
         while(_loc5_ < hideLayers.length)
         {
            _loc2_ = BattleMapBase.Ins.map.GetLayerByNames(hideLayers[_loc5_]);
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc4_];
               _loc3_.visible = false;
               _loc4_++;
            }
            _loc5_++;
         }
         boosAppearShowLayers = String(this.gameObject.objectVo.properties.boosAppearShowLayers).split(";");
         boosAppearShowItems = String(this.gameObject.objectVo.properties.boosAppearShowItems).split(";");
         boosAppearHideItems = String(this.gameObject.objectVo.properties.boosAppearHideItems).split(";");
         boosAppearHideLayers = String(this.gameObject.objectVo.properties.boosAppearHideLayers).split(";");
         bossIds = String(this.gameObject.objectVo.properties.bossIds).split(";");
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         body.setSensor(true,268435456,128);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(_moveBody && _moveBody.deleted == false)
         {
            if(_moveBody.position.x <= 848)
            {
               _moveBody.Velocity = Vector2D.zero;
               _moveBody.gameObject.setPosition(Vector2D.weak(848,500));
            }
         }
         if(_move1Ground && _move1Ground.deleted == false)
         {
            if(_move1Ground.position.y <= 512)
            {
               _move1Ground.Velocity = Vector2D.zero;
               _move1Ground.gameObject.setPosition(Vector2D.weak(0,512));
            }
         }
         if(_move2Ground && _move2Ground.deleted == false)
         {
            if(_move2Ground.position.y <= 512)
            {
               _move2Ground.Velocity = Vector2D.zero;
               _move2Ground.gameObject.setPosition(Vector2D.weak(837,512));
            }
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         if(param1.body == this.body)
         {
            if(param1.otherGameObject.tags.indexOf(this.gameObject.objectVo.properties.whoTriggerTag) > -1)
            {
               whoEnter(param1.otherGameObject);
            }
         }
      }
      
      private function whoEnter(param1:GameObject) : void
      {
         var _loc12_:UserVO = null;
         var _loc14_:int = 0;
         var _loc20_:Array = null;
         var _loc10_:int = 0;
         var _loc15_:Array = null;
         var _loc5_:int = 0;
         var _loc16_:TMXLayer = null;
         var _loc18_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:GameObject = null;
         var _loc19_:Array = null;
         var _loc8_:int = 0;
         var _loc17_:GameObject = null;
         var _loc13_:Array = null;
         var _loc9_:int = 0;
         var _loc6_:Array = null;
         var _loc3_:int = 0;
         var _loc11_:TMXLayer = null;
         var _loc4_:CharEntity = param1.getComponent(CharEntity) as CharEntity;
         if(_loc4_)
         {
            _loc12_ = _loc4_.userVo as UserVO;
            if(_loc12_ && bossIds.indexOf(String(_loc12_.charId)) > -1)
            {
               _loc14_ = bossIds.indexOf(String(_loc12_.charId));
               _loc20_ = boosAppearShowLayers[_loc14_].split("|");
               _loc10_ = 0;
               while(_loc10_ < _loc20_.length)
               {
                  _loc15_ = BattleMapBase.Ins.map.GetLayerByNames(_loc20_[_loc10_]);
                  _loc5_ = 0;
                  while(_loc5_ < _loc15_.length)
                  {
                     _loc16_ = _loc15_[_loc5_];
                     _loc16_.visible = true;
                     _loc5_++;
                  }
                  _loc10_++;
               }
               _loc18_ = boosAppearShowItems[_loc14_].split("|");
               _loc7_ = 0;
               while(_loc7_ < _loc18_.length)
               {
                  if(_loc18_[_loc7_] != "")
                  {
                     _loc2_ = GameObject.FindGameObjectByName(_loc18_[_loc7_]);
                     _loc2_.setPosition(_itemsPos[_loc2_.name]);
                     if(_loc2_.name == "墙壁（飞诞出现，奖励宝箱删）")
                     {
                        _loc2_.setPosition(Vector2D.weak(1200,500));
                        RigidBody(_loc2_.getComponent(RigidBody)).Velocity = new Vector2D(-60,0);
                        _moveBody = _loc2_.getComponent(RigidBody) as RigidBody;
                     }
                     else if(_loc2_.name == "左边地板（金狗删，飞诞还原）")
                     {
                        _loc2_.setPosition(Vector2D.weak(0,672));
                        RigidBody(_loc2_.getComponent(RigidBody)).Velocity = new Vector2D(0,-60);
                        _move1Ground = _loc2_.getComponent(RigidBody) as RigidBody;
                     }
                     else if(_loc2_.name == "右边地板（金狗删，飞诞还原）")
                     {
                        _loc2_.setPosition(Vector2D.weak(837,672));
                        RigidBody(_loc2_.getComponent(RigidBody)).Velocity = new Vector2D(0,-60);
                        _move2Ground = _loc2_.getComponent(RigidBody) as RigidBody;
                     }
                  }
                  _loc7_++;
               }
               _loc19_ = boosAppearHideItems[_loc14_].split("|");
               _loc8_ = 0;
               while(_loc8_ < _loc19_.length)
               {
                  if(_loc19_[_loc8_] != "")
                  {
                     _loc17_ = GameObject.FindGameObjectByName(_loc19_[_loc8_]);
                     if(!_itemsPos.hasOwnProperty(_loc17_.name))
                     {
                        _itemsPos[_loc17_.name] = _loc17_.Position.clone();
                     }
                     _loc17_.setPosition(Vector2D.weak(-2000,0));
                  }
                  _loc8_++;
               }
               _loc13_ = boosAppearHideLayers[_loc14_].split("|");
               _loc9_ = 0;
               while(_loc9_ < _loc13_.length)
               {
                  if(_loc13_[_loc9_] != "")
                  {
                     _loc6_ = BattleMapBase.Ins.map.GetLayerByNames(_loc13_[_loc9_]);
                     _loc3_ = 0;
                     while(_loc3_ < _loc6_.length)
                     {
                        _loc11_ = _loc6_[_loc3_];
                        _loc11_.visible = false;
                        _loc3_++;
                     }
                  }
                  _loc9_++;
               }
               bossIds.shift();
               boosAppearShowItems.shift();
               boosAppearShowLayers.shift();
               boosAppearHideLayers.shift();
               boosAppearHideItems.shift();
            }
         }
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
      }
   }
}

