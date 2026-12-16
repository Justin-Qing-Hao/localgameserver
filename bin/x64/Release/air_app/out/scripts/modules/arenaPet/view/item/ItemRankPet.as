package modules.arenaPet.view.item
{
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.utils.ColorConst;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import modules.arena.view.item.ItemRank;
   import org.moon.TipsManager;
   
   public class ItemRankPet extends ItemRank
   {
      
      private var containers:Array = [];
      
      public function ItemRankPet(param1:Sprite, param2:String)
      {
         super(param1,param2);
         initPetHead();
      }
      
      private function initPetHead() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = mainPanel["pet" + (int(_loc2_ + 1))];
            _loc1_.head.scaleX = _loc1_.head.scaleY = 0.8;
            _loc1_.addEventListener("mouseOver",onOver);
            containers.push(_loc1_);
            _loc2_++;
         }
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         var _loc4_:MovieClip = param1.currentTarget as MovieClip;
         var _loc5_:Object = _loc4_.data;
         var _loc3_:Array = [ColorConst.string(15553536),ColorConst.string(6233605),ColorConst.string(6233605)];
         var _loc2_:Array = [_loc5_.name,"等级：" + _loc5_.level,"战力：" + _loc5_.fightPower];
         TipsManager.getIns().showSimple(TipsManager.selectColors(_loc2_,_loc3_,true),_loc4_);
      }
      
      override protected function setUnion(param1:Object, param2:String) : void
      {
      }
      
      override protected function setFightPower(param1:Object, param2:String) : void
      {
         txtFight.htmlText = TipsManager.selectColor(String(int(param1.totalScore) - int(param1.battleScore)),param2);
      }
      
      override protected function setRoleHead(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:MovieClip = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         mainPanel.p1.x = 55;
         mainPanel.p2.visible = false;
         mainPanel.p1.head.removeChildren();
         getRoleHead(mainPanel.p1.head,param1.charId || 2001);
         var _loc6_:Array = param1.pets;
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc7_];
            _loc5_ = containers[_loc7_];
            _loc5_.head.removeChildren();
            _loc5_.data = _loc6_[_loc7_];
            _loc2_ = int(_loc4_.facadeId || 0);
            if(_loc2_ > 0)
            {
               _loc3_ = PetHorseManager.getIns().getResourceId(_loc2_,_loc4_.sex);
               getPetHeadByRid(_loc5_.head,_loc3_);
            }
            else
            {
               getPetHead(_loc5_.head,_loc4_.id,_loc4_.sex);
            }
            _loc7_++;
         }
      }
   }
}

