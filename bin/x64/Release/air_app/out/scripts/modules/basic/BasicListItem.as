package modules.basic
{
   import com.ywxgame.face.IData;
   import com.ywxgame.face.IUpdate;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.text.TextField;
   import modules.utils.CreateComponent;
   import modules.utils.RoleLoad;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class BasicListItem extends BasicView implements IData, IUpdate
   {
      
      protected var txtName:TextField;
      
      protected var txtLevel:TextField;
      
      protected var txtRank:TextField;
      
      protected var txtFight:TextField;
      
      protected var txtUnion:TextField;
      
      public function BasicListItem(param1:Sprite, param2:Number = 0, param3:Number = 0, param4:String = null)
      {
         this.moduleName = param4;
         if(param1)
         {
            param1.addChild(this);
         }
         this.x = param2;
         this.y = param3;
         super();
      }
      
      public function updateItem() : void
      {
      }
      
      public function setData(param1:Object) : void
      {
      }
      
      public function getRoleHead(param1:DisplayObjectContainer, param2:int) : RoleLoad
      {
         return CreateComponent.getRoleHead(param1,param2);
      }
      
      public function getPetHead(param1:DisplayObjectContainer, param2:int, param3:int = 1) : RoleLoad
      {
         return CreateComponent.getPetHead(param1,param2,param3);
      }
      
      public function getPetHeadByRid(param1:DisplayObjectContainer, param2:int) : RoleLoad
      {
         return CreateComponent.getPetHeadByResourceId(param1,param2);
      }
      
      protected function setName(param1:String, param2:int = 6) : void
      {
         this.txtName.text = Unify.getSimpleString(param1,param2);
      }
      
      protected function getStrColors(param1:Array, param2:Array, param3:Boolean = false) : String
      {
         return TipsManager.selectColors(param1,param2,param3);
      }
      
      protected function getStrColor(param1:String, param2:String) : String
      {
         return TipsManager.selectColor(param1,param2);
      }
      
      public function setTxtFightX(param1:Number) : void
      {
         this.txtFight.x = param1;
      }
   }
}

