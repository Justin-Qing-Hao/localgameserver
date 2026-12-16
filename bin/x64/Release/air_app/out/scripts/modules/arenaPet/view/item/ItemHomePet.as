package modules.arenaPet.view.item
{
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.utils.ColorConst;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import modules.arena.model.ArenaProxy;
   import modules.arena.utils.ArenaConst;
   import modules.arena.view.item.ItemHome;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class ItemHomePet extends ItemHome
   {
      
      protected var mcBtns:Array;
      
      public function ItemHomePet(param1:Sprite, param2:String)
      {
         super(param1,param2);
      }
      
      override protected function createText() : void
      {
         txtName = createTextField(15,107,125,25,"center",18);
         txtRank = createTextField(18,132,122,23,"center",16,16711680);
         txtFight = createTextField(18,156,122,23);
      }
      
      override public function setData(param1:Object) : void
      {
         this.data = param1;
         index = param1.index || 0;
         setName(param1.name);
         txtRank.text = "排名：" + (int(param1.rank + 1));
         txtFight.text = "战力：" + (int(param1.totalScore - param1.battleScore));
         this.setRoleHead();
      }
      
      override protected function setMcButton() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McButton = null;
         mcBtns = [];
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc1_ = createMcButton("p" + _loc2_);
            _loc1_.newAddEventListener("event-over",onMoonHandler);
            _loc1_.newAddEventListener("event-out",onMoonHandler);
            mcBtns.push(_loc1_);
            _loc2_++;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc3_:McButton = null;
         var _loc2_:int = 0;
         var _loc4_:String = null;
         if(param1.type == "event-down")
         {
            if(PetHorseManager.getIns().canFight)
            {
               this.newDispatchEvent("event-click",data);
            }
         }
         else
         {
            if(param1.type == "event-over")
            {
               _loc3_ = param1.currentTarget as McButton;
               _loc2_ = this.mcBtns.indexOf(_loc3_);
               _loc4_ = getTips(_loc2_);
               TipsManager.getIns().showSimple(_loc4_,_loc3_.buttonmc);
            }
            this.setMcFrame(param1.type == "event-over" ? 2 : 1);
         }
      }
      
      protected function setMcFrame(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:McButton = null;
         _loc3_ = 0;
         while(_loc3_ < mcBtns.length)
         {
            _loc2_ = mcBtns[_loc3_];
            _loc2_.buttonmc.gotoAndStop(param1);
            _loc3_++;
         }
      }
      
      override public function setPower(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(param1.self)
         {
            myPower = 0;
            _loc2_ = 0;
            while(_loc2_ < param1.self.pets.length)
            {
               myPower += param1.self.pets[_loc2_].fightPower;
               _loc2_++;
            }
         }
      }
      
      override protected function setRoleHead() : void
      {
         var container:MovieClip;
         var pets:Array;
         var petVo:Object;
         var fid:int;
         var rid:int;
         var btnSweep:SimpleButton;
         var i:int = 0;
         while(i < 3)
         {
            container = mainPanel["p" + (int(i + 1))];
            container.head.removeChildren();
            i = i + 1;
         }
         pets = data.pets;
         i = 0;
         while(i < pets.length)
         {
            petVo = pets[i];
            container = mainPanel["p" + (int(i + 1))];
            container.visible = true;
            fid = int(petVo.facadeId || 0);
            if(fid > 0)
            {
               rid = PetHorseManager.getIns().getResourceId(fid,petVo.sex);
               getPetHeadByRid(container.head,rid);
            }
            else
            {
               getPetHead(container.head,petVo.id,petVo.sex);
            }
            i = i + 1;
         }
         btnSweep = this.getBtn("btnSweep");
         setTimeout(function():void
         {
            var _loc2_:Number = NaN;
            var _loc1_:Number = ArenaProxy.challengeVo.sweepPower * myPower;
            btnSweep.visible = !ArenaConst.isApply;
            if(btnSweep.visible)
            {
               _loc2_ = Number(txtFight.text.split("战力：")[1]);
               btnSweep.visible = _loc1_ >= _loc2_;
            }
         },100);
      }
      
      protected function getTips(param1:int) : String
      {
         var _loc7_:int = 0;
         var _loc3_:Object = null;
         var _loc6_:String = "";
         var _loc5_:Array = data.pets;
         var _loc4_:Array = ColorConst.strings(7);
         var _loc2_:Array = [];
         _loc4_[param1 * 2] = ColorConst.string(15553536);
         _loc4_[param1 * 2 + 1] = ColorConst.string(15553536);
         var _loc8_:Array = ["前排：","中排：","后排："];
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc3_ = _loc5_[_loc7_];
            _loc2_.push(_loc8_[_loc7_] + getPetName(_loc3_),"战力：" + _loc3_.fightPower);
            _loc7_++;
         }
         _loc2_.push("\n点击发起挑战");
         return TipsManager.selectColors(_loc2_,_loc4_,true);
      }
      
      protected function getPetName(param1:Object) : String
      {
         var _loc2_:String = null;
         if(param1.nickName != "")
         {
            _loc2_ = param1.nickName;
         }
         else
         {
            _loc2_ = param1.name;
         }
         return Unify.getSimpleString(_loc2_,15);
      }
   }
}

