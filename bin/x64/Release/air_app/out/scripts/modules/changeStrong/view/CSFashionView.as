package modules.changeStrong.view
{
   import com.ywxgame.models.manager.CSManager;
   import models.vo.module.StrongerShowVo;
   import models.vo.players.ItemVo;
   import modules.changeStrong.utils.LeftItem;
   import org.moon.event.MoonEvent;
   
   public class CSFashionView extends ACSBasicView
   {
      
      public function CSFashionView()
      {
         super();
      }
      
      override protected function initData() : void
      {
         var part:String;
         var isFind:Boolean;
         var j:int;
         var itemVo:ItemVo;
         var parts:Array = CSManager.getIns().helpVo.fashion.split(";");
         var equips:Vector.<ItemVo> = userVo.equipments.fashions;
         var i:int = 0;
         while(i < parts.length)
         {
            part = parts[i];
            isFind = false;
            j = 0;
            while(j < equips.length)
            {
               if(part == equips[j].part)
               {
                  isFind = true;
               }
               j = j + 1;
            }
            if(!isFind)
            {
               itemVo = new ItemVo(-1,0);
               itemVo.part = part;
               equips.push(itemVo);
            }
            i = i + 1;
         }
         equips.sort(function(param1:*, param2:*):int
         {
            var a:* = param1;
            var b:* = param2;
            var sort:* = function(param1:*):int
            {
               return parts.indexOf(param1.part);
            };
            return sort(a) - sort(b);
         });
         j = 0;
         while(j < equips.length)
         {
            this.datas.push(equips[j]);
            j = j + 1;
         }
         createNumPage(this.datas.length);
      }
      
      override protected function onClickLeft(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         currLeftItem = param1.data as LeftItem;
         var _loc2_:Object = param1.data.param;
         var _loc4_:StrongerShowVo = _loc2_.vo;
         this.setShowVo(_loc4_);
         var _loc5_:Number = _loc4_.resourcesType;
         if(801 === _loc5_)
         {
            _loc3_ = CSManager.getIns().getFashionStrong(_loc2_.itemVo);
         }
         if(_loc3_)
         {
            this.updateRightTop(_loc3_);
            this.selectLight(param1.data);
         }
         else
         {
            this.hideRight();
            this.cilckTip(0,_loc4_.describe2);
         }
      }
   }
}

