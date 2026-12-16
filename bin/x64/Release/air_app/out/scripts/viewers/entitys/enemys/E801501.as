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
   import flash.geom.Point;
   import prefabs.scripts.MonsterEntity;
   
   public class E801501 extends MonsterEntity
   {
      
      public function E801501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc8_:Number = NaN;
         var _loc6_:BitmapData = null;
         var _loc12_:Matrix = null;
         var _loc5_:Animator = null;
         var _loc14_:Shape = null;
         var _loc4_:GameObject = null;
         var _loc9_:Object = null;
         var _loc13_:Object = null;
         var _loc7_:int = 0;
         var _loc10_:String = null;
         var _loc11_:Array = null;
         super.onAttacked(param1,param2,param3);
         if(param1.shootAssetLink == "attack2_1")
         {
            _loc8_ = 400;
            _loc6_ = new BitmapData(_loc8_,_loc8_,true,0);
            _loc12_ = new Matrix();
            if(!(param2.userVo && param2.userVo.isMonsterTransforming))
            {
               param2.gameObject.advanceTime(0.033);
            }
            _loc5_ = param2.gameObject.getComponent(Animator) as Animator;
            if(_loc5_)
            {
               _loc12_.ty = _loc5_.Display.height;
               _loc12_.tx = _loc8_ / 2;
               _loc6_.draw(_loc5_.Display,_loc12_);
            }
            _loc14_ = new Shape();
            _loc12_ = _loc12_.clone();
            _loc12_.a = 1;
            _loc12_.b = 0;
            _loc12_.c = 0;
            _loc12_.d = 1;
            _loc12_.tx *= -1;
            _loc12_.ty *= -1;
            _loc14_.graphics.beginBitmapFill(_loc6_,_loc12_,false,true);
            _loc14_.graphics.drawRect(-_loc6_.width / 2,_loc12_.ty,_loc6_.width,_loc6_.height);
            _loc4_ = new GameObject();
            _loc4_.setPosition(param2.GetPosition().clone());
            _loc4_.zSort = param2.gameObject.zSort + 1;
            _loc9_ = param1.skillConfig.custom;
            _loc13_ = JSON.parse(JSON.stringify(_loc9_));
            _loc7_ = this._animator.currentFrame;
            _loc13_.stayTotalFrame = 45 - (_loc7_ + _loc13_.flyTotalFrame) + _loc13_.stayTotalFrame;
            _loc10_ = _loc13_.flyPos;
            _loc11_ = _loc10_.split(";");
            _loc13_.flyPos = new Point(int(_loc11_[0]),int(_loc11_[1]));
            _loc4_.addComponent(new FrogDuzi2(_loc14_,param2 as CharEntity,this,_loc6_,_loc13_));
            GameFrame.scene.addChild(_loc4_);
            _loc4_.start();
         }
      }
   }
}

