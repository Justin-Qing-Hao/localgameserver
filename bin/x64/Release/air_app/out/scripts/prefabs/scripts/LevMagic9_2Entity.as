package prefabs.scripts
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.tile.model.ObjectVO;
   import dragonBones.Bone;
   
   public class LevMagic9_2Entity extends ComponentBase
   {
      
      public function LevMagic9_2Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc1_:Bone = null;
         super.Awake();
         var _loc3_:DragonBoneAnimator = this.gameObject.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
         _loc4_ = 1;
         while(_loc4_ <= 8)
         {
            _loc2_ = "g" + _loc4_;
            _loc1_ = _loc3_.armature.getBone(_loc2_);
            if(_loc1_)
            {
               _loc1_.visible = false;
            }
            _loc4_++;
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var ob:ObjectVO;
         var ns:Array;
         var i:int;
         var dragonBoneName:String;
         var ani:DragonBoneAnimator;
         var b:Bone;
         var k:int;
         var g:Object = param1;
         super.TriggerIn(g);
         if(g && g.objectVo)
         {
            ob = g.objectVo;
            if(ob.properties && ob.properties.triggerNames)
            {
               ns = ob.properties.triggerNames.split(";");
               i = 0;
               while(i < ns.length)
               {
                  if(ns[i].indexOf("visible") == 0)
                  {
                     dragonBoneName = ns[i].split("_")[1];
                     ani = this.gameObject.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
                     b = ani.armature.getBone(dragonBoneName);
                     if(b)
                     {
                        b.visible = true;
                        b.display.alpha = 0;
                        GameFrame.juggler.delayCall(function(param1:*):void
                        {
                           var _loc2_:Tween = new Tween(param1.display,1);
                           _loc2_.fadeTo(1);
                           GameFrame.juggler.add(_loc2_);
                        },1,b);
                     }
                  }
                  i = i + 1;
               }
            }
         }
         k = 0;
         i = 1;
         while(i <= 8)
         {
            dragonBoneName = "g" + i;
            b = ani.armature.getBone(dragonBoneName);
            if(b && b.visible)
            {
               k = k + 1;
            }
            i = i + 1;
         }
         if(k >= 8)
         {
            ani = this.gameObject.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
            ani.armature.animation.gotoAndPlay("dead",-1,-1,1);
            ani.armature.addEventListener("complete",function(param1:*):void
            {
               var _loc2_:GameObject = GameObject.FindGameObjectByName("宝箱出现");
               if(_loc2_)
               {
                  _loc2_.TriggerIn(this.gameObject);
               }
            });
         }
      }
   }
}

