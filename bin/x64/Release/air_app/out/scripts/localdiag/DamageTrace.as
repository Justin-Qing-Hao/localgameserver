package localdiag
{
   import flash.net.SharedObject;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getTimer;
   
   public final class DamageTrace
   {
      
      public static var enabled:Boolean = true;
      
      public static const STORE:String = "ZM5LocalDamageTraceV1";
      
      public static const LIMIT:int = 64;
      
      private static var hero:Object;
      
      private static var savedDeath:Boolean = false;
      
      private static var writeCount:int = 0;
      
      private static var ring:Array = [];
      
      public function DamageTrace()
      {
         super();
      }
      
      public static function apply(param1:Object, param2:Number, param3:Object, param4:Object, param5:String) : void
      {
         if(!enabled)
         {
            param1.onDamage(param2);
            return;
         }
         var _loc6_:Object = null;
         try
         {
            if(param2 < 0 && isLocalHero(param1))
            {
               if(hero !== param1 || savedDeath && Number(param1.userVo.hp) > 0)
               {
                  hero = param1;
                  ring = [];
                  savedDeath = false;
               }
               _loc6_ = {
                  "tick":getTimer(),
                  "kind":param5,
                  "delta":param2,
                  "before":Number(param1.userVo.hp),
                  "target":actor(param1),
                  "source":actor(param3),
                  "skill":skillInfo(param4)
               };
            }
         }
         catch(ignoredBefore:Error)
         {
            _loc6_ = null;
         }
         param1.onDamage(param2);
         if(_loc6_ != null)
         {
            try
            {
               _loc6_.after = Number(param1.userVo.hp);
               _loc6_.hpLost = Number(_loc6_.before) - Number(_loc6_.after);
               _loc6_.dead = Boolean(param1.userVo.isDie) || Number(_loc6_.after) <= 0;
               if(Number(_loc6_.hpLost) <= 0)
               {
                  return;
               }
               if(ring.length == 64)
               {
                  ring.shift();
               }
               ring.push(_loc6_);
               if(_loc6_.dead && !savedDeath)
               {
                  savedDeath = true;
                  persist();
               }
            }
            catch(ignoredAfter:Error)
            {
            }
         }
      }
      
      private static function isLocalHero(param1:Object) : Boolean
      {
         return param1 != null && param1.userVo != null && param1.userVo.isMe === true && param1.gameObject != null && param1.gameObject.tags != null && param1.gameObject.tags.indexOf("player") >= 0;
      }
      
      private static function actor(param1:Object) : Object
      {
         if(param1 == null)
         {
            return null;
         }
         var _loc3_:Object = param1.userVo;
         var _loc4_:Object = param1.gameObject;
         var _loc2_:Object = _loc4_ == null ? null : _loc4_.parentGameObject;
         return {
            "className":getQualifiedClassName(param1),
            "charId":(_loc3_ == null ? 0 : int(_loc3_.charId)),
            "camp":int(param1.campId),
            "userCamp":(_loc3_ == null ? 0 : int(_loc3_.campId)),
            "type":(_loc3_ == null ? "" : String(_loc3_.type)),
            "gameId":(_loc4_ == null ? "" : String(_loc4_.Id)),
            "parentId":(_loc2_ == null ? "" : String(_loc2_.Id)),
            "parentCamp":(_loc2_ == null ? 0 : int(_loc2_.campId))
         };
      }
      
      private static function skillInfo(param1:Object) : Object
      {
         if(param1 == null)
         {
            return null;
         }
         var _loc2_:Object = param1.skillConfig;
         return {
            "id":(_loc2_ == null ? 0 : int(_loc2_.id)),
            "camp":int(param1.campId),
            "setBody":Boolean(param1.setBody),
            "collisionGroup":int(param1.collisionGroup),
            "collisionMask":int(param1.collisionMask),
            "asset":String(param1.shootAssetLink)
         };
      }
      
      private static function persist() : void
      {
         var _loc1_:SharedObject = null;
         try
         {
            _loc1_ = SharedObject.getLocal("ZM5LocalDamageTraceV1");
            _loc1_.data.reportJson = "ZM5_DAMAGE_TRACE_V1\n" + JSON.stringify({
               "version":1,
               "createdAt":new Date().toUTCString(),
               "entries":ring.concat(),
               "scope":"DamageControl onHurt direct/reflect/transfer/parent-transfer only"
            });
            _loc1_.flush();
            writeCount = writeCount + 1;
         }
         catch(ignoredStore:Error)
         {
         }
      }
      
      public static function snapshot() : Object
      {
         return JSON.parse(JSON.stringify({
            "enabled":enabled,
            "entries":ring,
            "writes":writeCount
         }));
      }
      
      public static function reset() : void
      {
         ring = [];
         hero = null;
         savedDeath = false;
         writeCount = 0;
      }
   }
}

