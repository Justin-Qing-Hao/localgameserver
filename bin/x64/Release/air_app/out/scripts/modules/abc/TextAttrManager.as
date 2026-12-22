package modules.abc
{
   import com.wdcgame.utils.VoBasic;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.AttributeValue;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.basic.BasicUI;
   
   public class TextAttrManager extends VoBasic
   {
      
      public var name:TextField;
      
      public var level:TextField;
      
      public var quality:TextField;
      
      public var exp:TextField;
      
      public var hpMax:TextField;
      
      public var mpMax:TextField;
      
      public var atk:TextField;
      
      public var phyDef:TextField;
      
      public var magRes:TextField;
      
      public var reduceMagDef:TextField;
      
      public var hit:TextField;
      
      public var dodge:TextField;
      
      public var critical:TextField;
      
      public var toughness:TextField;
      
      public var lucky:TextField;
      
      public var guardian:TextField;
      
      public var reHP:TextField;
      
      public var reMP:TextField;
      
      public var soar:TextField;
      
      public var sprint:TextField;
      
      public var xMove:TextField;
      
      public var fatigueMax:TextField;
      
      public var reFatigue:TextField;
      
      public var grow:TextField;
      
      public var wish:TextField;
      
      public var physical:TextField;
      
      public var bone:TextField;
      
      public var capacity:TextField;
      
      public var hpQualification:TextField;
      
      public var reHpQualification:TextField;
      
      public var atkQualification:TextField;
      
      public var defQualification:TextField;
      
      public var scope_physical:TextField;
      
      public var scope_bone:TextField;
      
      public var scope_capacity:TextField;
      
      public var scope_hpQualification:TextField;
      
      public var scope_reHpQualification:TextField;
      
      public var scope_atkQualification:TextField;
      
      public var scope_defQualification:TextField;
      
      public var password:TextField;
      
      public var txts:Array = [];
      
      public var isAddEvent:Boolean;
      
      public var rects:Array = [];
      
      private var contaier:Sprite;
      
      public function TextAttrManager(param1:Sprite)
      {
         super();
         this.contaier = param1;
      }
      
      public function role() : void
      {
         level = createText(129,299,57,28,20,16777011,true);
         var modern:Boolean = contaier.getChildByName("btnChangeEquip") != null;
         exp = createText(modern ? 262 : 247,modern ? 326 : 304,163);
         var _loc5_:int = 178;
         var _loc3_:int = modern ? 356 : 334;
         var _loc4_:int = 0;
         var _loc2_:int = 27;
         var _loc1_:int = 111;
         hpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         atk = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reHP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         hit = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         critical = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         lucky = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         _loc5_ = 347;
         _loc4_ = 0;
         mpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         phyDef = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reMP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         dodge = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         toughness = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         guardian = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         if(isAddEvent)
         {
            _loc1_ = 166;
            _loc5_ = 130;
            _loc4_ = 0;
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,134);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,136);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,144);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,138);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,140);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,142);
            _loc5_ = 300;
            _loc4_ = 0;
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,135);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,137);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,145);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,139);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,141);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,143);
         }
      }
      
      public function chapterRole() : void
      {
         name = createText(213,72,133,25,18);
         level = createText(111,307,57,28,20,16777011,true);
         exp = createText(230,311,163);
         var _loc5_:int = 161;
         var _loc3_:int = 348;
         var _loc4_:int = 0;
         var _loc2_:int = 27;
         var _loc1_:int = 111;
         hpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         atk = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reHP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         hit = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         critical = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         _loc5_ = 330;
         _loc4_ = 0;
         phyDef = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         lucky = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         dodge = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         toughness = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         guardian = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
      }
      
      public function chapterFabao() : void
      {
         var _loc5_:int = 525;
         var _loc3_:int = 121;
         var _loc4_:int = 0;
         var _loc2_:int = 27;
         var _loc1_:int = 111;
         hpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         atk = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reHP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         hit = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         critical = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         _loc5_ = 694;
         _loc4_ = 0;
         phyDef = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         lucky = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         dodge = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         toughness = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         guardian = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
      }
      
      public function roleStarMaze() : void
      {
         level = createText(214,112,50,27,20,16776960,true,"left");
         exp = createText(247,304,163);
         var _loc5_:int = 260;
         var _loc3_:int = 149;
         var _loc4_:int = 0;
         var _loc2_:int = 27;
         var _loc1_:int = 111;
         hpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         atk = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reHP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         mpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         phyDef = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reMP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         hit = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         critical = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         lucky = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         dodge = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         toughness = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         guardian = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
      }
      
      public function petFcade() : void
      {
         var _loc5_:int = 688;
         var _loc3_:int = 149;
         var _loc4_:int = 0;
         var _loc2_:int = 28;
         var _loc1_:int = 111;
         hpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         atk = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         hit = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         critical = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         lucky = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reHP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         phyDef = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         dodge = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         toughness = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         guardian = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
      }
      
      public function petHorse() : void
      {
         level = createText(123,355,57,28,20,16777011,true);
         exp = createText(235,359,159);
         var _loc5_:int = 167;
         var _loc3_:int = 389;
         var _loc4_:int = 0;
         var _loc2_:int = 27;
         var _loc1_:int = 110;
         hpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         atk = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         hit = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         critical = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         lucky = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         _loc5_ = 347;
         _loc4_ = 0;
         reHP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         phyDef = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         dodge = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         toughness = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         guardian = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         if(isAddEvent)
         {
            _loc1_ = 166;
            _loc5_ = 120;
            _loc4_ = 0;
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,134);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,136);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,138);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,140);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,142);
            _loc5_ = 300;
            _loc4_ = 0;
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,144);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,137);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,139);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,141);
            createRect(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_,143);
         }
      }
      
      public function magicweapon(param1:Number, param2:Number, param3:Boolean = true) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 28;
         var _loc4_:int = 150;
         level = createText(param1,param2 + _loc6_++ * _loc5_,_loc4_);
         if(param3)
         {
            quality = createText(param1,param2 + _loc6_++ * _loc5_,_loc4_);
         }
         grow = createText(param1,param2 + _loc6_++ * _loc5_,_loc4_);
         wish = createText(param1,param2 + _loc6_++ * _loc5_,_loc4_);
         hpMax = createText(param1,param2 + _loc6_++ * _loc5_,_loc4_);
         mpMax = createText(param1,param2 + _loc6_++ * _loc5_,_loc4_);
         atk = createText(param1,param2 + _loc6_++ * _loc5_,_loc4_);
         phyDef = createText(param1,param2 + _loc6_++ * _loc5_,_loc4_);
         reHP = createText(param1,param2 + _loc6_++ * _loc5_,_loc4_);
         reMP = createText(param1,param2 + _loc6_++ * _loc5_,_loc4_);
      }
      
      public function magicweaponRun(param1:Number, param2:Number) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 28;
         var _loc3_:int = 90;
         hit = createText(param1,param2 + _loc5_++ * _loc4_,_loc3_);
         critical = createText(param1,param2 + _loc5_++ * _loc4_,_loc3_);
         lucky = createText(param1,param2 + _loc5_++ * _loc4_,_loc3_);
         param1 = 733;
         _loc5_ = 0;
         dodge = createText(param1,param2 + _loc5_++ * _loc4_,_loc3_);
         toughness = createText(param1,param2 + _loc5_++ * _loc4_,_loc3_);
         guardian = createText(param1,param2 + _loc5_++ * _loc4_,_loc3_);
      }
      
      public function wingFeather() : void
      {
         var _loc5_:int = 45;
         var _loc3_:int = 37;
         var _loc4_:int = 0;
         var _loc2_:int = 27;
         var _loc1_:int = 82;
         name = createText(18,4,242,25,18,0);
         hpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         atk = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reHP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         hit = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         critical = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         lucky = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         _loc5_ = 180;
         _loc4_ = 0;
         mpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         phyDef = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reMP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         dodge = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         toughness = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         guardian = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
      }
      
      public function fairy() : void
      {
         var _loc5_:int = 578;
         var _loc3_:int = 260;
         var _loc4_:int = 0;
         var _loc2_:int = 27;
         var _loc1_:int = 84;
         atk = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         hit = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         _loc5_ = 728;
         _loc4_ = 0;
         critical = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         lucky = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
      }
      
      public function fairyHalo() : void
      {
         var _loc5_:int = 580;
         var _loc3_:int = 158;
         var _loc4_:int = 0;
         var _loc2_:int = 27;
         var _loc1_:int = 94;
         name = createText(18,4,242,25,18,0);
         hpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         atk = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reHP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         hit = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         critical = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         lucky = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         _loc5_ = 728;
         _loc4_ = 0;
         mpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         phyDef = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reMP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         dodge = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         toughness = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         guardian = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
      }
      
      public function petUpRecommand(param1:Number, param2:Number) : void
      {
         var _loc11_:int = 0;
         var _loc5_:int = 32;
         var _loc4_:int = 31;
         var _loc3_:int = 90;
         var _loc8_:int = param1 + 31;
         var _loc6_:int = param2 - 1;
         physical = createInputTextField(param1,param2 + _loc11_++ * _loc5_,_loc3_,23,16,16777215);
         bone = createInputTextField(param1,param2 + _loc11_++ * _loc5_,_loc3_,23,16,16777215);
         capacity = createInputTextField(param1,param2 + _loc11_++ * _loc5_,_loc3_,23,16,16777215);
         hpQualification = createInputTextField(_loc8_,_loc6_ + _loc11_++ * _loc4_,_loc3_,23,16,16777215,4);
         reHpQualification = createInputTextField(_loc8_,_loc6_ + _loc11_++ * _loc4_,_loc3_,23,16,16777215,4);
         atkQualification = createInputTextField(_loc8_,_loc6_ + _loc11_++ * _loc4_,_loc3_,23,16,16777215,4);
         defQualification = createInputTextField(_loc8_,_loc6_ + _loc11_++ * _loc4_,_loc3_,23,16,16777215,4);
         password = createInputTextField(89,401,62,23,16,16777215,6);
         var _loc9_:int = 112;
         var _loc10_:int = 141;
         var _loc7_:int = 220;
         _loc11_ = 0;
         scope_physical = createText(_loc9_,param2 + _loc11_++ * _loc5_,_loc7_,23,16,6233605,false,"left");
         scope_bone = createText(_loc9_,param2 + _loc11_++ * _loc5_,_loc7_,23,16,6233605,false,"left");
         scope_capacity = createText(_loc9_,param2 + _loc11_++ * _loc5_,_loc7_,23,16,6233605,false,"left");
         scope_hpQualification = createText(_loc10_,param2 + _loc11_++ * _loc4_,_loc7_,23,16,6233605,false,"left");
         scope_reHpQualification = createText(_loc10_,param2 + _loc11_++ * _loc4_,_loc7_,23,16,6233605,false,"left");
         scope_atkQualification = createText(_loc10_,param2 + _loc11_++ * _loc4_,_loc7_,23,16,6233605,false,"left");
         scope_defQualification = createText(_loc10_,param2 + _loc11_++ * _loc4_,_loc7_,23,16,6233605,false,"left");
      }
      
      public function formation() : void
      {
         var _loc5_:int = 88;
         var _loc3_:int = 445;
         var _loc4_:int = 0;
         var _loc2_:int = 29;
         var _loc1_:int = 110;
         hpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         phyDef = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         hit = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         toughness = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         _loc5_ = 252;
         _loc4_ = 0;
         mpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reMP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         dodge = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         lucky = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         _loc5_ = 417;
         _loc4_ = 0;
         atk = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reHP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         critical = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         guardian = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
      }
      
      public function halo() : void
      {
         var _loc5_:int = 596;
         var _loc3_:int = 119;
         var _loc4_:int = 0;
         var _loc2_:int = 28;
         var _loc1_:int = 94;
         hpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         atk = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reHP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         hit = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         critical = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         lucky = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         _loc5_ = 733;
         _loc4_ = 0;
         mpMax = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         phyDef = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         reMP = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         dodge = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         toughness = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
         guardian = createText(_loc5_,_loc3_ + _loc4_++ * _loc2_,_loc1_);
      }
      
      public function commonSix(param1:int, param2:int, param3:int, param4:int = 27, param5:int = 124) : void
      {
         var _loc11_:int = 0;
         var _loc10_:int = 20;
         var _loc7_:int = 14;
         var _loc8_:Number = 6233605;
         var _loc6_:Boolean = false;
         var _loc9_:String = "left";
         hpMax = createText(param1,param2 + _loc11_++ * param4,param5,_loc10_,_loc7_,_loc8_,_loc6_,_loc9_);
         atk = createText(param1,param2 + _loc11_++ * param4,param5,_loc10_,_loc7_,_loc8_,_loc6_,_loc9_);
         reHP = createText(param1,param2 + _loc11_++ * param4,param5,_loc10_,_loc7_,_loc8_,_loc6_,_loc9_);
         hit = createText(param1,param2 + _loc11_++ * param4,param5,_loc10_,_loc7_,_loc8_,_loc6_,_loc9_);
         critical = createText(param1,param2 + _loc11_++ * param4,param5,_loc10_,_loc7_,_loc8_,_loc6_,_loc9_);
         lucky = createText(param1,param2 + _loc11_++ * param4,param5,_loc10_,_loc7_,_loc8_,_loc6_,_loc9_);
         param1 = param3;
         _loc11_ = 0;
         mpMax = createText(param1,param2 + _loc11_++ * param4,param5,_loc10_,_loc7_,_loc8_,_loc6_,_loc9_);
         phyDef = createText(param1,param2 + _loc11_++ * param4,param5,_loc10_,_loc7_,_loc8_,_loc6_,_loc9_);
         reMP = createText(param1,param2 + _loc11_++ * param4,param5,_loc10_,_loc7_,_loc8_,_loc6_,_loc9_);
         dodge = createText(param1,param2 + _loc11_++ * param4,param5,_loc10_,_loc7_,_loc8_,_loc6_,_loc9_);
         toughness = createText(param1,param2 + _loc11_++ * param4,param5,_loc10_,_loc7_,_loc8_,_loc6_,_loc9_);
         guardian = createText(param1,param2 + _loc11_++ * param4,param5,_loc10_,_loc7_,_loc8_,_loc6_,_loc9_);
         this.updateCommon();
      }
      
      public function updateCommon(param1:ItemVo = null) : void
      {
         var _loc4_:Object = null;
         var _loc7_:Array = null;
         var _loc6_:int = 0;
         var _loc2_:Object = null;
         var _loc8_:String = "       ";
         var _loc3_:Object = this.cloneToObject();
         for(var _loc5_:String in _loc3_)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_ && !(_loc4_ is Array))
            {
               _loc4_.text = AttrManager.attributeToName(_loc5_) + _loc8_ + "0";
            }
         }
         if(param1)
         {
            _loc7_ = AttributeValue.getNameValues(param1);
            _loc6_ = 0;
            while(_loc6_ < _loc7_.length)
            {
               _loc2_ = _loc7_[_loc6_];
               if(_loc3_[_loc2_.attrName] is TextField)
               {
                  _loc3_[_loc2_.attrName].text = _loc2_.name + _loc8_ + _loc2_.num;
               }
               _loc6_++;
            }
         }
      }
      
      private function createInputTextField(param1:int, param2:int, param3:int, param4:int, param5:int = 14, param6:uint = 6233605, param7:int = 2) : TextField
      {
         var _loc8_:TextField = TextManager.createInputTextField(param1,param2,param3,param4,"none",param5,param6);
         _loc8_.maxChars = param7;
         _loc8_.restrict = "0-9";
         txts.push(_loc8_);
         contaier.addChild(_loc8_);
         return _loc8_;
      }
      
      public function createText(param1:int, param2:int, param3:int, param4:int = 20, param5:int = 14, param6:uint = 6233605, param7:Boolean = false, param8:String = "center") : TextField
      {
         var _loc9_:TextField = TextManager.createTextField(param1,param2,param3,param4,param8,param5,param6,param7);
         txts.push(_loc9_);
         contaier.addChild(_loc9_);
         return _loc9_;
      }
      
      public function createRect(param1:int, param2:int, param3:int, param4:int = 0, param5:int = 20, param6:Number = 0, param7:String = null) : void
      {
         var _loc8_:Sprite = BasicUI.getRect(param3,param5,0,0,0);
         _loc8_.x = param1;
         _loc8_.y = param2;
         _loc8_.alpha = param6;
         if(param7 == null)
         {
            _loc8_.name = "id;" + param4;
         }
         else
         {
            _loc8_.name = "str;" + param7;
         }
         contaier.addChild(_loc8_);
         rects.push(_loc8_);
         _loc8_.addEventListener("mouseOver",onOver);
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc3_:Sprite = param1.currentTarget as Sprite;
         var _loc2_:Array = _loc3_.name.split(";");
         if(_loc2_[0] == "id")
         {
            _loc4_ = TipsManager.common(ItemVoManager.getIns().getTipsContentById(int(_loc2_[1])));
         }
         else
         {
            _loc4_ = TipsManager.common(_loc2_[1]);
         }
         TipsManager.getIns().showSimple(_loc4_,_loc3_);
      }
      
      public function setTextEmpty() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < txts.length)
         {
            txts[_loc1_].text = "";
            _loc1_++;
         }
      }
      
      public function removeRects() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Sprite = null;
         if(rects)
         {
            _loc2_ = 0;
            while(_loc2_ < rects.length)
            {
               _loc1_ = rects[_loc2_];
               if(contaier.contains(_loc1_))
               {
                  contaier.removeChild(_loc1_);
               }
               _loc1_.removeEventListener("mouseOver",onOver);
               _loc1_ = null;
               _loc2_++;
            }
            rects.length = 0;
         }
      }
      
      public function dispose() : void
      {
         if(rects)
         {
            removeRects();
            rects = null;
         }
         if(txts)
         {
            txts.length = 0;
            txts = null;
         }
      }
   }
}

