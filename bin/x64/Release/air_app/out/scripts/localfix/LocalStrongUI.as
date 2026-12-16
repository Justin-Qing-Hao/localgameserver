package localfix
{
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public final class LocalStrongUI
   {
      
      private static var snapshot:Object;
      
      private static var formations:Object;
      
      private static var views:Dictionary = new Dictionary(true);
      
      public function LocalStrongUI()
      {
         super();
      }
      
      public static function isLocal() : Boolean
      {
         return Boolean(getDefinitionByName("models.GameData").isDevelopLocal);
      }
      
      public static function scoring() : Boolean
      {
         return snapshot != null;
      }
      
      private static function owner() : Object
      {
         return getDefinitionByName("models.managers.UserModelManager").getIns().playerUserVo1;
      }
      
      private static function rid() : String
      {
         return String(getDefinitionByName("modules.utils.Unify").rid);
      }
      
      private static function live(h:Object, s:Object) : Boolean
      {
         return views[h] === s && owner() === s.owner && rid() == s.rid;
      }
      
      public static function detach(h:Object) : void
      {
         delete views[h];
      }
      
      public static function load(h:Object) : void
      {
         var p:Object;
         var delivered:Boolean;
         var c:Class;
         var fail:Function;
         var s:Object = {
            "owner":owner(),
            "rid":rid()
         };
         views[h] = s;
         c = getDefinitionByName("models.proxys.RequestProxy") as Class;
         p = new c();
         delivered = false;
         fail = function(r:Object = null):void
         {
            if(!live(h,s))
            {
               return;
            }
            getDefinitionByName("modules.utils.CreateComponent").createAutoWarnBar(r && r.msg ? String(r.msg) : "培养评分读取失败，请重新打开我要变强");
         };
         p.sendMessage("scene.characterHandler.getPower",function(r:Object):void
         {
            if(delivered || !live(h,s))
            {
               return;
            }
            delivered = true;
            if(!r || r.code != 200 || !r.localStrong || !r.localStrong.formation || !r.localStrong.halo)
            {
               fail(r);
               return;
            }
            try
            {
               h.updateFight(r);
            }
            catch(e:Error)
            {
               fail();
            }
         },{},function(r:Object):void
         {
            if(!r || r.code != 200)
            {
               fail(r);
            }
         },fail);
      }
      
      public static function score(fn:Function, r:Object) : void
      {
         var itemClass:Class = null;
         var item:Object = null;
         var part:String = null;
         var previous:Object = snapshot;
         var oldFormations:Object = formations;
         snapshot = r.localStrong;
         formations = {};
         try
         {
            itemClass = getDefinitionByName("models.vo.players.ItemVo") as Class;
            for each(var raw:Object in snapshot.formation)
            {
               item = new itemClass();
               item.buildFromObject(raw);
               part = String(item.part);
               var id:Number = Number(part.substr(1));
               if(formations[id] == null)
               {
                  formations[id] = {};
               }
               formations[id][part] = item;
            }
            fn();
         }
         finally
         {
            snapshot = previous;
            formations = oldFormations;
         }
      }
      
      public static function formation(id:Number) : Object
      {
         return formations ? formations[id] : null;
      }
      
      public static function halo(id:int) : Object
      {
         return snapshot && snapshot.halo ? snapshot.halo[id] : null;
      }
   }
}

