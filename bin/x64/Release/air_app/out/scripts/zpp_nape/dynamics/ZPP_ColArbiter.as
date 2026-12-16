package zpp_nape.dynamics
{
   import flash.Boot;
   import nape.dynamics.CollisionArbiter;
   import nape.dynamics.Contact;
   import nape.dynamics.ContactList;
   import nape.geom.Vec2;
   import zpp_nape.geom.ZPP_Vec2;
   import zpp_nape.shape.ZPP_Edge;
   import zpp_nape.shape.ZPP_Shape;
   import zpp_nape.util.ZPP_ContactList;
   import zpp_nape.util.ZPP_PubPool;
   
   public class ZPP_ColArbiter extends ZPP_Arbiter
   {
      
      public static var FACE1:int = 0;
      
      public static var FACE2:int = 1;
      
      public static var CIRCLE:int = 2;
      
      public static var zpp_pool:ZPP_ColArbiter = null;
      
      public var wrap_normal:Vec2 = null;
      
      public var wrap_contacts:ContactList = null;
      
      public var userdef_stat_fric:Boolean = false;
      
      public var userdef_rfric:Boolean = false;
      
      public var userdef_restitution:Boolean = false;
      
      public var userdef_dyn_fric:Boolean = false;
      
      public var surfacey:Number = 0;
      
      public var surfacex:Number = 0;
      
      public var stat_fric:Number = 0;
      
      public var stat:Boolean = false;
      
      public var s2:ZPP_Shape = null;
      
      public var s1:ZPP_Shape = null;
      
      public var rt2b:Number = 0;
      
      public var rt2a:Number = 0;
      
      public var rt1b:Number = 0;
      
      public var rt1a:Number = 0;
      
      public var rn2b:Number = 0;
      
      public var rn2a:Number = 0;
      
      public var rn1b:Number = 0;
      
      public var rn1a:Number = 0;
      
      public var rfric:Number = 0;
      
      public var rev:Boolean = false;
      
      public var restitution:Number = 0;
      
      public var radius:Number = 0;
      
      public var rMass:Number = 0;
      
      public var ptype:int;
      
      public var pre_dt:Number = 0;
      
      public var outer_zn:CollisionArbiter = null;
      
      public var oc2:ZPP_Contact = null;
      
      public var oc1:ZPP_Contact = null;
      
      public var ny:Number = 0;
      
      public var nx:Number = 0;
      
      public var next:ZPP_ColArbiter = null;
      
      public var mutable:Boolean = false;
      
      public var lproj:Number = 0;
      
      public var lnormy:Number = 0;
      
      public var lnormx:Number = 0;
      
      public var kMassc:Number = 0;
      
      public var kMassb:Number = 0;
      
      public var kMassa:Number = 0;
      
      public var k2y:Number = 0;
      
      public var k2x:Number = 0;
      
      public var k1y:Number = 0;
      
      public var k1x:Number = 0;
      
      public var jrAcc:Number = 0;
      
      public var innards:ZPP_IContact = null;
      
      public var hpc2:Boolean = false;
      
      public var hc2:Boolean = false;
      
      public var dyn_fric:Number = 0;
      
      public var contacts:ZPP_Contact = null;
      
      public var c2:ZPP_IContact = null;
      
      public var c1:ZPP_IContact = null;
      
      public var biasCoef:Number = 0;
      
      public var __ref_vertex:int = 0;
      
      public var __ref_edge2:ZPP_Edge = null;
      
      public var __ref_edge1:ZPP_Edge = null;
      
      public var Kc:Number = 0;
      
      public var Kb:Number = 0;
      
      public var Ka:Number = 0;
      
      public function ZPP_ColArbiter()
      {
         super();
         pre_dt = -1;
         contacts = new ZPP_Contact();
         innards = new ZPP_IContact();
         type = ZPP_Arbiter.COL;
         colarb = this;
      }
      
      public function setupcontacts() : void
      {
         wrap_contacts = ZPP_ContactList.get(contacts,true);
         wrap_contacts.zpp_inner.immutable = !mutable;
         wrap_contacts.zpp_inner.adder = contacts_adder;
         wrap_contacts.zpp_inner.dontremove = true;
         wrap_contacts.zpp_inner.subber = contacts_subber;
      }
      
      public function normal_validate() : void
      {
         if(cleared)
         {
            Boot.lastError = new Error();
            throw "Error: Arbiter not currently in use";
         }
         wrap_normal.zpp_inner.x = nx;
         wrap_normal.zpp_inner.y = ny;
         if(ws1.id > ws2.id)
         {
            wrap_normal.zpp_inner.x = -wrap_normal.zpp_inner.x;
            wrap_normal.zpp_inner.y = -wrap_normal.zpp_inner.y;
         }
      }
      
      public function getnormal() : void
      {
         var _loc2_:* = null as Vec2;
         var _loc3_:Boolean = false;
         var _loc4_:* = null as ZPP_Vec2;
         var _loc1_:Boolean = false;
         if(ZPP_PubPool.poolVec2 == null)
         {
            _loc2_ = new Vec2();
         }
         else
         {
            _loc2_ = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc2_.zpp_pool;
            _loc2_.zpp_pool = null;
         }
         if(_loc2_.zpp_inner == null)
         {
            _loc3_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc4_ = new ZPP_Vec2();
            }
            else
            {
               _loc4_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc4_.next;
               _loc4_.next = null;
            }
            _loc4_.weak = false;
            _loc4_._immutable = _loc3_;
            _loc4_.x = 0;
            _loc4_.y = 0;
            _loc2_.zpp_inner = _loc4_;
            _loc2_.zpp_inner.outer = _loc2_;
         }
         else
         {
            §§push(false);
            if((_loc4_ = _loc2_.zpp_inner)._validate != null)
            {
               _loc4_._validate();
            }
            if(_loc2_.zpp_inner.x == 0)
            {
               §§pop();
               _loc4_ = _loc2_.zpp_inner;
               if(_loc4_._validate != null)
               {
                  _loc4_._validate();
               }
               §§push(_loc2_.zpp_inner.y == 0);
            }
            if(!§§pop())
            {
               _loc2_.zpp_inner.x = 0;
               _loc2_.zpp_inner.y = 0;
               _loc4_ = _loc2_.zpp_inner;
               if(_loc4_._invalidate != null)
               {
                  _loc4_._invalidate(_loc4_);
               }
            }
            _loc2_;
         }
         _loc2_.zpp_inner.weak = _loc1_;
         wrap_normal = _loc2_;
         wrap_normal.zpp_inner._immutable = true;
         wrap_normal.zpp_inner._inuse = true;
         wrap_normal.zpp_inner._validate = normal_validate;
      }
      
      public function contacts_subber(param1:Contact) : void
      {
         var _loc6_:* = null as ZPP_Contact;
         var _loc7_:* = null as ZPP_Contact;
         var _loc2_:ZPP_Contact = null;
         var _loc3_:ZPP_IContact = null;
         var _loc4_:ZPP_IContact = innards.next;
         var _loc5_:ZPP_Contact = contacts.next;
         while(_loc5_ != null)
         {
            _loc6_ = _loc5_;
            if(_loc6_ == param1.zpp_inner)
            {
               contacts.erase(_loc2_);
               innards.erase(_loc3_);
               _loc7_ = _loc6_;
               _loc7_.arbiter = null;
               _loc7_.next = ZPP_Contact.zpp_pool;
               ZPP_Contact.zpp_pool = _loc7_;
               break;
            }
            _loc2_ = _loc5_;
            _loc3_ = _loc4_;
            _loc4_ = _loc4_.next;
            _loc5_ = _loc5_.next;
         }
      }
      
      public function contacts_adder(param1:Contact) : Boolean
      {
         return false;
      }
   }
}

