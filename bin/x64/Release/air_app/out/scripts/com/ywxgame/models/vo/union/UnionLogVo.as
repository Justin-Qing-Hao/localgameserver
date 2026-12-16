package com.ywxgame.models.vo.union
{
   import com.wdcgame.utils.VoBasic;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.UnionDevoteVo;
   import models.vo.module.UnionVo;
   import org.moon.TipsManager;
   
   public class UnionLogVo extends VoBasic
   {
      
      public var type:int;
      
      public var time:Number;
      
      public var name1:String;
      
      public var name2:String;
      
      public var uid1:String;
      
      public var uid2:String;
      
      public var level:int;
      
      public var devoteId:int;
      
      public var message:String;
      
      public var curDayAllDevote:int;
      
      public var week:int;
      
      public var original:String;
      
      public var addNum:int = 0;
      
      public function UnionLogVo()
      {
         super();
      }
      
      public function buildFromString(param1:String) : void
      {
         this.original = param1;
         var _loc2_:Array = param1.split(" ");
         time = Number(_loc2_[0]);
         type = Number(_loc2_[1]);
         name1 = _loc2_[2];
         if(type == 0)
         {
            name2 = _loc2_[3];
         }
         else if(type == 3)
         {
            level = Number(_loc2_[3]);
            devoteId = Number(_loc2_[4]);
            curDayAllDevote = Number(_loc2_[5]);
            addNum = Number(_loc2_[6]) || 0;
         }
         else if(type == 4)
         {
            message = _loc2_[3];
         }
         else if(type == 5)
         {
            level = Number(_loc2_[3]);
            devoteId = Number(_loc2_[4]);
            curDayAllDevote = Number(_loc2_[5]);
            week = Number(_loc2_[6]);
            addNum = Number(_loc2_[7]) || 0;
         }
         else if(type == 6)
         {
            devoteId = Number(_loc2_[3]);
            curDayAllDevote = Number(_loc2_[4]);
         }
         if(name1)
         {
            uid1 = name1.split("(")[1];
            name1 = name1.split("(")[0];
         }
         if(name2)
         {
            uid2 = name2.split("(")[1];
            name2 = name2.split("(")[0];
         }
      }
      
      public function get log() : String
      {
         var _loc9_:UnionDevoteVo = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:UnionVo = null;
         var _loc4_:int = 0;
         var _loc8_:String = null;
         var _loc11_:Date = null;
         var _loc10_:int = 0;
         var _loc6_:String = null;
         var _loc7_:String = "";
         if(type == 0)
         {
            _loc7_ = name2 + "被" + name1 + "踢出联盟";
         }
         else if(type == 1)
         {
            _loc7_ = name1 + "退出联盟";
         }
         else if(type == 2)
         {
            _loc7_ = name1 + "加入联盟";
         }
         else if(type == 3)
         {
            _loc9_ = ItemVoManager.getIns().getConfigVoById(devoteId,"UnionDevote") as UnionDevoteVo;
            _loc5_ = _loc9_.consume_count;
            _loc3_ = _loc9_.unionExpAdd;
            _loc1_ = _loc9_.roleDevoteAdd;
            if(_loc9_.id == 1)
            {
               _loc2_ = ItemVoManager.getIns().getConfigVoById(level,"Union") as UnionVo;
               _loc4_ = int(_loc2_.unionDevoteMaxs[0]);
               _loc8_ = curDayAllDevote + "/" + _loc4_;
               if(curDayAllDevote == _loc4_)
               {
                  _loc3_ = 0;
               }
               addNum = addNum > 0 ? addNum : _loc1_;
               _loc7_ = name1 + "贡献" + _loc5_ + "灵魂，个人贡献+" + addNum + "，联盟资金+" + _loc3_ + " 【当日资金达到" + _loc8_ + "】";
            }
            else
            {
               addNum = addNum > 0 ? addNum : _loc1_;
               _loc7_ = name1 + "贡献" + _loc5_ + "点券，个人贡献+" + addNum + "，联盟资金+" + _loc3_;
            }
         }
         else if(type == 4)
         {
            _loc7_ = name1 + "：" + message;
         }
         else if(type == 5)
         {
            _loc9_ = ItemVoManager.getIns().getConfigVoById(devoteId,"UnionDevote") as UnionDevoteVo;
            _loc5_ = _loc9_.consume_count;
            _loc3_ = _loc9_.unionExpAdd;
            _loc1_ = _loc9_.roleDevoteAdd;
            if(_loc9_.id == 1)
            {
               _loc2_ = ItemVoManager.getIns().getConfigVoById(level,"Union") as UnionVo;
               _loc4_ = int(_loc2_.unionDevoteMaxs[0]);
               _loc8_ = curDayAllDevote + "/" + _loc4_;
               if(curDayAllDevote == _loc4_)
               {
                  _loc3_ = 0;
               }
               _loc11_ = new Date();
               _loc11_.time = time;
               _loc10_ = _loc11_.day == 0 ? 7 : _loc11_.day;
               _loc11_.setDate(_loc11_.date - (_loc10_ - week));
               _loc6_ = int(_loc11_.month + 1) + "月" + _loc11_.date + "日";
               addNum = addNum > 0 ? addNum : _loc1_;
               _loc7_ = name1 + "补贡成功，个人贡献+" + addNum + "，联盟资金+" + _loc3_ + " 【" + _loc6_ + "资金达到" + _loc8_ + "】";
            }
         }
         else if(type == 6)
         {
            _loc7_ = "挑战联盟BOSS，联盟资金+" + devoteId;
         }
         _loc6_ = DateModelManager.getIns().getFullDateTimeHz(time);
         _loc6_ = _loc6_.split("年")[1];
         return TipsManager.black(_loc6_) + "  " + TipsManager.common(_loc7_);
      }
   }
}

