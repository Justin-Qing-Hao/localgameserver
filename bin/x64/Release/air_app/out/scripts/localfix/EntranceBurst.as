package localfix
{
   import com.wdcgame.net.AssetsURL;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.Matrix;
   import flash.net.URLRequest;
   import flash.utils.getTimer;

   // 单机资源包仅有登场图标。衣柜试穿和副本出场共用一次性特效，不加入战斗资源等待队列。
   public class EntranceBurst extends Sprite
   {
      private var start:int;
      private var group:int;
      private var rank:int;
      private var tint:uint;
      private var gold:uint;
      private var emblem:Loader;
      private var crest:Sprite;
      private static const KEY:String = "localEntranceBurst";

      public static function clear(target:Sprite) : void
      {
         if(!target) return;
         var old:EntranceBurst = target.getChildByName(KEY) as EntranceBurst;
         if(old) old.finish();
      }

      public static function play(target:Sprite,id:int) : void
      {
         if(!target) return;
         clear(target);
         if(id > 0) target.addChild(new EntranceBurst(id));
      }

      public function EntranceBurst(id:int)
      {
         super();
         name = KEY;
         mouseEnabled = mouseChildren = false;
         group = int(id / 1000) % 100;
         rank = id % 1000;
         tint = uint([0,0xE2B2FF,0xFF9A32,0x69DEFF,0x60E7CC][group]);
         gold = group == 3 ? 0xC7ECFF : 0xFFDE85;
         crest = new Sprite();
         addChild(crest);
         emblem = new Loader();
         emblem.contentLoaderInfo.addEventListener(Event.COMPLETE,loaded);
         emblem.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,failed);
         emblem.contentLoaderInfo.addEventListener(SecurityErrorEvent.SECURITY_ERROR,failed);
         crest.addChild(emblem);
         emblem.load(new URLRequest(AssetsURL.getIconUrl("prop/"+id+".png")));
         start = getTimer();
         addEventListener(Event.ENTER_FRAME,draw);
         addEventListener(Event.REMOVED_FROM_STAGE,finish);
      }

      private function loaded(event:Event) : void
      {
         if(emblem.content is Bitmap) Bitmap(emblem.content).smoothing = true;
         emblem.x = -emblem.width * 0.5;
         emblem.y = -emblem.height * 0.5;
      }

      private function failed(event:Event) : void
      {
         crest.visible = false;
      }

      private function finish(event:Event = null) : void
      {
         removeEventListener(Event.ENTER_FRAME,draw);
         removeEventListener(Event.REMOVED_FROM_STAGE,finish);
         emblem.contentLoaderInfo.removeEventListener(Event.COMPLETE,loaded);
         emblem.contentLoaderInfo.removeEventListener(IOErrorEvent.IO_ERROR,failed);
         emblem.contentLoaderInfo.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,failed);
         if(parent) parent.removeChild(this);
         emblem.unload();
      }

      private function draw(event:Event) : void
      {
         var t:Number = (getTimer()-start)/1650;
         if(t >= 1)
         {
            finish();
            return;
         }
         var bloom:Number = 1 - Math.pow(1-t,5);
         var radius:Number = (75+rank*6)*bloom;
         alpha = Math.min(1,t*10,(1-t)*3.6);
         crest.x = 52*bloom;
         crest.y = -20-73*bloom-14*t;
         crest.scaleX = crest.scaleY = (1+rank*0.1)*bloom;
         crest.alpha = Math.min(1,t*5);
         var g:Graphics = graphics;
         g.clear();
         var m:Matrix = new Matrix();
         m.createGradientBox(192,54,0,-96,-29);
         g.beginGradientFill("radial",[0xFFFFFF,tint,tint],[0.72,0.48,0],[0,90,255],m);
         g.drawEllipse(-radius,-26,radius*2,52);
         g.endFill();
         for(var i:int=0;i<3;i++)
         {
            var r:Number = radius*(1-0.14*i+0.07*Math.sin(t*8+i));
            g.lineStyle(1.6-i*0.4,i==1 ? gold : tint,0.95-0.2*i);
            g.drawEllipse(-r,-0.23*r,r*2,0.46*r);
         }
         for(i=0;i<24+rank*4;i++)
         {
            var u:Number = (t*1.2+i*0.618)%1;
            var a:Number = i*2.4+u*(group==2 ? 5 : 1.5);
            var px:Number = radius*Math.cos(a)*(1-0.45*u);
            var py:Number = radius*0.22*Math.sin(a)-u*u*138;
            var k:Number = (1-u)*(i%3+1);
            g.lineStyle(1.2,i%2==0 ? gold : tint,1-u);
            g.moveTo(px-k,py);
            g.lineTo(px+k,py);
            g.moveTo(px,py-k*1.8);
            g.lineTo(px,py+k*1.8);
         }
      }
   }
}
