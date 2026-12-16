package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.geom.Matrix;
   import prefabs.scripts.MonsterEntity;
   
   public class E800901 extends MonsterEntity
   {
      
      public function E800901(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc5_:Number = NaN;
         var _loc8_:BitmapData = null;
         var _loc7_:Matrix = null;
         var _loc6_:Animator = null;
         var _loc10_:Shape = null;
         var _loc4_:GameObject = null;
         var _loc9_:Object = null;
         super.onAttacked(param1,param2,param3);
         if(param1.shootAssetLink == "attack2_1")
         {
            _loc5_ = 400;
            _loc8_ = new BitmapData(_loc5_,_loc5_,true,0);
            _loc7_ = new Matrix();
            if(!(param2.userVo && param2.userVo.isMonsterTransforming))
            {
               param2.gameObject.advanceTime(0.033);
            }
            _loc6_ = param2.gameObject.getComponent(Animator) as Animator;
            if(_loc6_)
            {
               _loc7_.ty = _loc6_.Display.height;
               _loc7_.tx = _loc5_ / 2;
               _loc8_.draw(_loc6_.Display,_loc7_);
            }
            _loc10_ = new Shape();
            _loc7_ = _loc7_.clone();
            _loc7_.a = 1;
            _loc7_.b = 0;
            _loc7_.c = 0;
            _loc7_.d = 1;
            _loc7_.tx *= -1;
            _loc7_.ty *= -1;
            _loc10_.graphics.beginBitmapFill(_loc8_,_loc7_,false,true);
            _loc10_.graphics.drawRect(-_loc8_.width / 2,_loc7_.ty,_loc8_.width,_loc8_.height);
            _loc4_ = new GameObject();
            _loc4_.setPosition(param2.GetPosition().clone());
            _loc4_.zSort = param2.gameObject.zSort + 1;
            _loc9_ = param1.skillConfig.custom;
            _loc4_.addComponent(new FrogDuzi(_loc10_,param2 as CharEntity,this,_loc8_,_loc9_));
            GameFrame.scene.addChild(_loc4_);
            _loc4_.start();
         }
      }
   }
}

