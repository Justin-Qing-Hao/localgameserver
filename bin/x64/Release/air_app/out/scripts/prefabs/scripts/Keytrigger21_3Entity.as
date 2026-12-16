package prefabs.scripts
{
   import com.greensock.TweenLite;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.prefabs.scripts.ChangeOnOffEntity;
   import com.wdcgame.prefabs.scripts.KeyTriggerEntity;
   import com.wdcgame.tile.display.TMXLayer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import viewers.container.BattleMapBase;
   
   public class Keytrigger21_3Entity extends ComponentBase
   {
      
      public static var mc:MovieClip;
      
      private var _mc:MovieClip;
      
      private var removeBuffRange:Rectangle;
      
      private var removeBuffIds:Array;
      
      private var triggerPlayTime:Number;
      
      private var pos:Array;
      
      private var rotationLayers:Array = [];
      
      private var currRangeGa:GameObject;
      
      private var rotationSpeed:Number;
      
      private var currRotationTime:Number = 0;
      
      private var rotationTime:int;
      
      private var currIndex:int = 0;
      
      private var attackNames:Array;
      
      private var switchNames:Array;
      
      private var triggerNames:Array;
      
      private var autoRotationCd:int;
      
      private var curr_autoRotationAddBuffs:Array;
      
      private var autoRotationAddBuffs:Array;
      
      private var currAutoRotationCd:Number;
      
      private var rotationDir:Number = 1;
      
      private var currBuffId:Number;
      
      public function Keytrigger21_3Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         super.Awake();
         Keytrigger_20_3aEntity.mc = null;
         var _loc1_:Class = ModelManager.getMissionClass("presskeyprogress");
         if(_loc1_)
         {
            _mc = new _loc1_();
            this.Display.addChild(_mc);
            if(this.gameObject.objectVo.properties.barOffset)
            {
               _loc4_ = this.gameObject.objectVo.properties.barOffset.split(";");
               _mc.x += int(_loc4_[0]);
               _mc.y += int(_loc4_[1]);
            }
            _mc.mcMask.scaleX = 0;
         }
         this.gameObject.visible = false;
         triggerNames = this.gameObject.objectVo.properties["triggerNames"].split(";");
         attackNames = this.gameObject.objectVo.properties["attackNames"].split(";");
         var _loc2_:Array = this.gameObject.objectVo.properties["rotationLayers"].split(";");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            this.rotationLayers.push(BattleMapBase.Ins.map.GetLayerByName(_loc2_[_loc3_]));
            _loc3_++;
         }
         switchNames = this.gameObject.objectVo.properties["switchNames"].split(";");
         this.rotationTime = 2;
         this.rotationSpeed = 90 / this.rotationTime;
         autoRotationCd = this.gameObject.objectVo.properties["autoRotationCd"];
         autoRotationAddBuffs = this.gameObject.objectVo.properties["autoRotationAddBuffs"].split(";");
      }
      
      private function enabled(param1:Boolean) : void
      {
         KeyTriggerEntity(this.gameObject.getComponent(KeyTriggerEntity)).enabled = param1;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         super.doInAdvance(param1);
         if(this.currRotationTime > 0)
         {
            this.currRotationTime -= param1;
            _loc3_ = 0;
            while(_loc3_ < this.rotationLayers.length)
            {
               _loc2_ = this.rotationLayers[_loc3_];
               _loc2_.rotation += param1 * this.rotationSpeed * this.rotationDir;
               _loc3_++;
            }
         }
         if(this.currAutoRotationCd > 0)
         {
            this.currAutoRotationCd -= param1;
            if(this.currAutoRotationCd <= 0)
            {
               this.logic();
               if(this.curr_autoRotationAddBuffs.length == 0)
               {
                  this.curr_autoRotationAddBuffs = this.autoRotationAddBuffs.concat();
               }
               this.currRotationTime = this.rotationTime;
               this.currAutoRotationCd = this.autoRotationCd;
            }
         }
      }
      
      private function logic() : void
      {
         var _loc8_:int = 0;
         var _loc1_:GameObject = null;
         var _loc5_:CharEntity = null;
         _loc8_ = 0;
         var _loc3_:String = null;
         var _loc6_:GameObject = null;
         var _loc4_:BattleAttackItemEntity = null;
         var _loc2_:Number = this.curr_autoRotationAddBuffs.shift();
         var _loc7_:Vector.<GameObject> = GameFrame.battleModelManager.getManNoMeCamp(2,true);
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc1_ = _loc7_[_loc8_];
            _loc5_ = _loc1_.getComponent(CharEntity) as CharEntity;
            if(_loc5_)
            {
               if(currBuffId > 0)
               {
                  BuffManager.getIns().removeEntityBuffByBuffId(_loc5_,[this.currBuffId]);
               }
               BuffManager.getIns().createBuffs(_loc2_,null,_loc5_);
            }
            _loc8_++;
         }
         this.currBuffId = _loc2_;
         _loc8_ = 0;
         while(_loc8_ < attackNames.length)
         {
            _loc3_ = attackNames[_loc8_];
            _loc6_ = GameObject.FindGameObjectByName(_loc3_);
            if(_loc6_)
            {
               _loc4_ = _loc6_.getComponent(BattleAttackItemEntity) as BattleAttackItemEntity;
               _loc4_.StartAttack("skill" + this.currIndex,this.currIndex);
            }
            _loc8_++;
         }
         this.currIndex++;
         if(this.currIndex > 4)
         {
            this.currIndex = 1;
         }
      }
      
      override public function SendMessage(param1:String, param2:Object) : void
      {
         super.SendMessage(param1,param2);
         if(param1 == "onPressProgress")
         {
            onPressProgress(param2);
         }
      }
      
      public function onPressProgress(param1:Object) : void
      {
         if(param1 > 0)
         {
            this.gameObject.visible = true;
         }
         else
         {
            this.gameObject.visible = false;
         }
         if(param1 >= 1)
         {
            trigger();
         }
         _mc.mcMask.scaleX = Number(param1);
      }
      
      private function trigger() : void
      {
         var _loc1_:String = null;
         var _loc4_:int = 0;
         var _loc2_:BattleAttackItemEntity = null;
         _loc4_ = 0;
         if(deleted)
         {
            return;
         }
         this.enabled(false);
         this.currIndex++;
         this.currRotationTime = this.rotationTime;
         _loc1_ = triggerNames.shift();
         var _loc3_:GameObject = GameObject.FindGameObjectByName(_loc1_);
         if(_loc3_)
         {
            _loc3_.TriggerIn(null);
         }
         _loc4_ = 0;
         while(_loc4_ < attackNames.length)
         {
            _loc1_ = attackNames[_loc4_];
            _loc3_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc3_)
            {
               _loc2_ = _loc3_.getComponent(BattleAttackItemEntity) as BattleAttackItemEntity;
               if(this.currIndex < 5)
               {
                  _loc2_.StartAttack("skill" + this.currIndex,this.currIndex);
               }
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < switchNames.length)
         {
            _loc1_ = switchNames[_loc4_];
            _loc3_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc3_)
            {
               _loc3_.TriggerIn(null);
            }
            _loc4_++;
         }
         if(triggerNames.length == 0)
         {
            this.currAutoRotationCd = this.autoRotationCd;
            this.currIndex = 1;
            this.curr_autoRotationAddBuffs = this.autoRotationAddBuffs.concat();
            this.logic();
            GameFrame.juggler.delayCall(hasNoPickUP,1);
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc4_:GameObject = null;
         var _loc5_:int = 0;
         var _loc3_:ChangeOnOffEntity = null;
         super.TriggerIn(param1);
         _loc5_ = 0;
         while(_loc5_ < switchNames.length)
         {
            _loc2_ = switchNames[_loc5_];
            _loc4_ = GameObject.FindGameObjectByName(_loc2_);
            if(_loc4_)
            {
               _loc3_ = _loc4_.getComponent(ChangeOnOffEntity) as ChangeOnOffEntity;
               if(_loc3_)
               {
                  _loc3_.ToPlaySate("idle",1);
               }
            }
            _loc5_++;
         }
         this.enabled(true);
      }
      
      private function hasNoPickUP() : void
      {
         var i:int;
         var g:GameObject;
         var gs:Vector.<GameObject> = GameObject.FindGameObjectsByName("drop_item_1014");
         var p:GameObject = GameObject.FindGameObjectWithTag("player");
         var rolePos:Point = new Point(940 / 2,590 / 2);
         if(p)
         {
            rolePos.x = p.Position.x;
            rolePos.y = p.Position.y - 60;
         }
         i = 0;
         while(i < gs.length)
         {
            g = gs[i];
            if(!(g && !g.active))
            {
               TweenLite.to(g,0.3,{
                  "x":rolePos.x,
                  "y":rolePos.y,
                  "onComplete":function(param1:*):void
                  {
                     param1.Destroy();
                  },
                  "onCompleteParams":[g]
               });
            }
            i = i + 1;
         }
         GameFrame.juggler.delayCall(reHpMp,0.3);
      }
      
      private function reHpMp() : void
      {
         var _loc5_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:CharEntity = null;
         var _loc1_:int = 0;
         var _loc4_:Vector.<GameObject> = GameFrame.battleModelManager.getManNoMeCamp(2,true);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc5_];
            _loc3_ = _loc2_.getComponent(CharEntity) as CharEntity;
            if(_loc3_ && _loc3_.userVo)
            {
               _loc1_ = _loc3_.userVo.allhpMax - _loc3_.userVo.hp;
               _loc3_.userVo.updateHP(_loc1_,true,"pickupdropitem");
               CommandModelManager.showAddHpNumber(_loc3_,_loc1_,null);
               _loc1_ = _loc3_.userVo.allmpMax - _loc3_.userVo.mp;
               _loc3_.userVo.updateMp(_loc1_,true,"pickupdropitem");
               CommandModelManager.showAddMpNumber(_loc3_,_loc1_,null);
            }
            _loc5_++;
         }
      }
   }
}

