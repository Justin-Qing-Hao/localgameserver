package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ImageLayerVO;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.EventManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Matrix;
   import viewers.container.BattleMapBase;
   
   public class Lev22_2Entity extends ComponentBase
   {
      
      private var rnd:Array;
      
      private var curr_queue:Array = [];
      
      private var queue:Array = [];
      
      private var onCompleteActiveNames:Array;
      
      private var randItems:Array;
      
      private var mc:MovieClip;
      
      private var frameLable:String;
      
      private var triggerNames:Object;
      
      private var bd:BitmapData;
      
      public function Lev22_2Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc6_:int = 0;
         var _loc1_:* = undefined;
         var _loc3_:Matrix = null;
         var _loc2_:Bitmap = null;
         super.Awake();
         frameLable = "f";
         rnd = MathUtils.randNum(1,3);
         randItems = this.gameObject.objectVo.properties.randItems.split(";");
         rnd.unshift(0);
         _loc6_ = 0;
         while(_loc6_ < rnd.length)
         {
            queue.push(randItems[rnd[_loc6_]]);
            frameLable += rnd[_loc6_] + 1;
            _loc6_++;
         }
         EventManager.on("Keytrigger22_2Entity_trigger",this.onKeytrigger22_2Entity_trigger);
         var _loc5_:String = this.gameObject.objectVo.properties.randBg;
         var _loc4_:TMXLayer = BattleMapBase.Ins.map.GetLayerByName(_loc5_);
         if(_loc4_)
         {
            mc = ImageLayerVO(_loc4_.layerVo).displayObject as MovieClip;
            mc.gotoAndStop(frameLable);
            _loc1_ = mc.getBounds(null);
            _loc3_ = mc.transform.matrix;
            _loc3_.tx = -_loc1_.x;
            _loc3_.ty = -_loc1_.y;
            bd = new BitmapData(mc.width,mc.height,true,0);
            bd.draw(mc,_loc3_);
            _loc2_ = new Bitmap(bd);
            mc.visible = false;
            mc.parent.addChild(_loc2_);
            _loc2_.x = mc.x + _loc1_.x;
            _loc2_.y = mc.y + _loc1_.y;
         }
         onCompleteActiveNames = [];
         if(this.gameObject.objectVo.properties.hasOwnProperty("onCompleteActiveNames"))
         {
            onCompleteActiveNames = this.gameObject.objectVo.properties.onCompleteActiveNames.split(";");
         }
         triggerNames = [];
         if(this.gameObject.objectVo.properties.hasOwnProperty("triggerNames"))
         {
            triggerNames = this.gameObject.objectVo.properties["triggerNames"].split(";");
         }
      }
      
      private function onKeytrigger22_2Entity_trigger(param1:Keytrigger22_2Entity) : void
      {
         curr_queue.push(param1.gameObject.objectVo.name);
         var _loc2_:int = curr_queue.length - 1;
         if(this.queue[_loc2_] != curr_queue[_loc2_])
         {
            toRest();
         }
         else
         {
            param1.Next();
         }
         check();
      }
      
      private function toRest() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:Keytrigger22_2Entity = null;
         _loc4_ = 0;
         while(_loc4_ < randItems.length)
         {
            _loc1_ = randItems[_loc4_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            _loc3_ = _loc2_.getComponent(Keytrigger22_2Entity) as Keytrigger22_2Entity;
            if(_loc3_)
            {
               _loc3_.ReSet();
            }
            _loc4_++;
         }
         this.curr_queue.length = 0;
      }
      
      private function check() : void
      {
         var _loc6_:int = 0;
         var _loc2_:String = null;
         var _loc5_:GameObject = null;
         var _loc1_:TriggerEntity = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         if(curr_queue.length == this.queue.length)
         {
            _loc6_ = 0;
            while(_loc6_ < onCompleteActiveNames.length)
            {
               _loc2_ = onCompleteActiveNames[_loc6_];
               _loc5_ = GameObject.FindGameObjectByName(_loc2_);
               if(_loc5_)
               {
                  _loc5_.active = true;
               }
               _loc6_++;
            }
            _loc6_ = 0;
            while(_loc6_ < triggerNames.length)
            {
               _loc2_ = triggerNames[_loc6_];
               _loc5_ = GameObject.FindGameObjectByName(_loc2_);
               if(_loc5_)
               {
                  _loc5_.TriggerIn(this.gameObject);
               }
               _loc6_++;
            }
            _loc1_ = this.gameObject.getComponent(TriggerEntity) as TriggerEntity;
            _loc1_.TriggerEnter();
            if(this.gameObject.objectVo.properties.hasOwnProperty("onCompleteDelNames"))
            {
               _loc3_ = this.gameObject.objectVo.properties.onCompleteDelNames;
               _loc4_ = _loc3_.split(";");
               _loc6_ = 0;
               while(_loc6_ < _loc4_.length)
               {
                  _loc2_ = _loc4_[_loc6_];
                  _loc5_ = GameObject.FindGameObjectByName(_loc2_);
                  if(_loc5_)
                  {
                     _loc5_.Destroy();
                  }
                  else
                  {
                     SimpleTextLog.getIns().log2("onDeleteDelotherNames找不到=" + _loc2_);
                  }
                  _loc6_++;
               }
            }
            if(this.gameObject.objectVo.properties.deleteAfterEnter)
            {
               this.gameObject.Destroy();
               EventManager.off("Keytrigger22_2Entity_trigger",this.onKeytrigger22_2Entity_trigger);
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override public function Destroy() : void
      {
         if(bd)
         {
            bd.dispose();
            bd = null;
         }
         EventManager.off("Keytrigger22_2Entity_trigger",this.onKeytrigger22_2Entity_trigger);
         super.Destroy();
      }
   }
}

