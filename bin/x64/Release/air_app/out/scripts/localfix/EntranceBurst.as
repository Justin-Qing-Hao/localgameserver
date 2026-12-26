package localfix
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.animation.Juggler;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.net.AssetsURL;
   import dragonBones.Armature;
   import dragonBones.factories.NativeFactory;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import models.managers.DragonBoneManager;
   import models.managers.MusicManager;
   import models.vo.module.EntranceEffectVo;
   import models.vo.module.ItemVoManager;

   // 同一个角色只保留最后一次试穿或登场，异步加载不占用副本的资源等待队列。
   public class EntranceBurst extends Sprite implements IAnimatable
   {
      private static const KEY:String = "localEntranceBurst";
      private var url:String;
      private var request:URLLoader;
      private var sound:Sound;
      private var channel:SoundChannel;
      private var back:Armature;
      private var front:Armature;
      private var clock:Juggler;
      private var lastTime:int;
      private var stopped:Boolean;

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
         if(id <= 0) return;
         var effect:EntranceBurst = new EntranceBurst();
         target.addChild(effect);
         try
         {
            effect.loadEffect(id);
         }
         catch(error:Error)
         {
            effect.finish();
         }
      }

      public function EntranceBurst()
      {
         super();
         name = KEY;
         mouseEnabled = mouseChildren = false;
         addEventListener(Event.REMOVED_FROM_STAGE,finish);
      }

      private function loadEffect(id:int) : void
      {
         var cfg:EntranceEffectVo = ItemVoManager.getIns().getConfigVoById(id,"EntranceEffect") as EntranceEffectVo;
         if(!cfg)
         {
            finish();
            return;
         }
         var res:ResourceVO = ResourceManager.getIns().getResourceByID(cfg.resourceId);
         url = res && res.normal ? res.getManNormalURL() : AssetsURL.getAssetsUrl("man/" + cfg.resourceId + "/1.swf");
         if(cfg.audio)
         {
            sound = new Sound();
            sound.addEventListener(Event.COMPLETE,playAudio);
            sound.addEventListener(IOErrorEvent.IO_ERROR,stopAudio);
            sound.addEventListener(SecurityErrorEvent.SECURITY_ERROR,stopAudio);
            try { sound.load(new URLRequest(AssetsURL.getAssetsUrl(cfg.audio))); }
            catch(error:Error) { stopAudio(); }
         }
         var cached:NativeFactory = DragonBoneManager.getIns().getFac(url);
         if(cached)
         {
            start(cached);
            return;
         }
         request = new URLLoader();
         request.dataFormat = URLLoaderDataFormat.BINARY;
         request.addEventListener(Event.COMPLETE,loaded);
         request.addEventListener(IOErrorEvent.IO_ERROR,finish);
         request.addEventListener(SecurityErrorEvent.SECURITY_ERROR,finish);
         request.load(new URLRequest(url));
      }

      private function loaded(event:Event) : void
      {
         if(stopped) return;
         try
         {
            // 120 型是打包的 DragonBones 数据，由游戏自身解析并缓存骨架工厂。
            var resource:ManResourceVO = new ManResourceVO();
            resource.Url = url;
            resource.buildBytes(request.data as ByteArray,null,120,null);
            releaseLoader();
            resource.execute();
            start(resource.dragonFactory);
         }
         catch(error:Error)
         {
            finish();
         }
      }

      private function start(factory:NativeFactory) : void
      {
         // res 的 eff0 和 eff1 分别在角色背后和身前。两层共用时钟，各播放一次。
         back = factory.buildArmature("res");
         front = factory.buildArmature("res");
         if(!back.animation.gotoAndPlay("eff0",0,-1,1) || !front.animation.gotoAndPlay("eff1",0,-1,1))
         {
            finish();
            return;
         }
         var rear:DisplayObject = back.display as DisplayObject;
         if(parent is GameObject)
         {
            clock = GameFrame.juggler;
         }
         else
         {
            // 衣柜的预览区域比副本小，保持脚底锚点并避免特效遮住上方页签。
            rear.scaleX = rear.scaleY = scaleX = scaleY = 0.58;
         }
         parent.addChildAt(rear,0);
         addChild(front.display as DisplayObject);
         if(clock) clock.add(this);
         else
         {
            lastTime = getTimer();
            addEventListener(Event.ENTER_FRAME,previewFrame);
         }
         playAudio();
      }

      private function playAudio(event:Event = null) : void
      {
         if(stopped || !front || channel || !sound) return;
         if(!event && (!sound.bytesLoaded || sound.bytesLoaded != sound.bytesTotal)) return;
         var music:MusicManager = MusicManager.getIns();
         if(!music.isCloseVom && music.curEffectVom > 0)
            channel = sound.play(0,0,new SoundTransform(music.curEffectVom));
      }

      private function previewFrame(event:Event) : void
      {
         var now:int = getTimer();
         advanceTime((now-lastTime)/1000);
         lastTime = now;
      }

      public function advanceTime(seconds:Number) : void
      {
         if(stopped) return;
         back.advanceTime(seconds);
         front.advanceTime(seconds);
         if(channel)
         {
            var music:MusicManager = MusicManager.getIns();
            var volume:Number = music.isCloseVom ? 0 : music.curEffectVom;
            if(channel.soundTransform.volume != volume) music.setVom(channel,volume);
         }
         if(back.animation.isComplete && front.animation.isComplete) finish();
      }

      private function releaseLoader() : void
      {
         if(!request) return;
         request.removeEventListener(Event.COMPLETE,loaded);
         request.removeEventListener(IOErrorEvent.IO_ERROR,finish);
         request.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,finish);
         try { request.close(); } catch(error:Error) {}
         request = null;
      }

      private function stopAudio(event:Event = null) : void
      {
         if(channel) channel.stop();
         channel = null;
         if(!sound) return;
         sound.removeEventListener(Event.COMPLETE,playAudio);
         sound.removeEventListener(IOErrorEvent.IO_ERROR,stopAudio);
         sound.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,stopAudio);
         try { sound.close(); } catch(error:Error) {}
         sound = null;
      }

      private function finish(event:Event = null) : void
      {
         if(stopped) return;
         stopped = true;
         removeEventListener(Event.REMOVED_FROM_STAGE,finish);
         removeEventListener(Event.ENTER_FRAME,previewFrame);
         if(clock) clock.remove(this);
         releaseLoader();
         stopAudio();
         if(back)
         {
            var layer:DisplayObject = back.display as DisplayObject;
            if(layer && layer.parent) layer.parent.removeChild(layer);
            back.dispose();
         }
         if(front) front.dispose();
         if(parent) parent.removeChild(this);
      }
   }
}
