package edit
{
   public class STypeConst
   {
      
      public static const SkillType_bullet:String = "bullet";
      
      public static const SkillType_jump:String = "jump";
      
      public static const SkillType_move:String = "move";
      
      public static const FIELDS:Array = [{
         "label":"x",
         "vt":"number",
         "v":0,
         "showIntype":[1,2,3,4,13,19,21,31,7,10,15,16,17,23]
      },{
         "label":"y",
         "vt":"number",
         "v":0,
         "showIntype":[1,2,3,4,13,19,21,31,7,10,15,16,17,23]
      },{
         "name":"跟随人物动作",
         "label":"followParent",
         "vt":"b",
         "v":false,
         "showIntype":[1,2,3,4,5,9,13,31,7,10,14,15,16,23],
         "des":";人物一起播放一起消失-followParent"
      },{
         "label":"followParentPostion",
         "vt":"b",
         "v":false,
         "showIntype":[2,7,10,15,16,23]
      },{
         "label":"linkParentState",
         "vt":"b",
         "v":true,
         "showIntype":[1,2,3,4,5,8,9,13,14,31,7,10,15,16,17,23]
      },{
         "label":"mirrorAngle",
         "vt":"b",
         "v":false,
         "showIntype":[1,2,3,4,5,13,31,7,10,14,15,16]
      },{
         "label":"shootAssetLink",
         "vt":"c",
         "showIntype":[1,2,3,4,12,13,19,21,31,7,10,15,16,17,23]
      },{
         "name":"在ui层添加技能动画",
         "label":"uiAssetLink",
         "vt":"c",
         "showIntype":[1,2,3,4,12,13,19,21,31,7,10,15,16,17,23],
         "des":"在ui层添加技能动画，默认位置舞台中心-uiAssetLink"
      },{
         "label":"useParentPos",
         "vt":"b",
         "v":false,
         "showIntype":[2,3,9,12,13,21,10,15,16,19,23]
      },{
         "label":"useParentPosXY",
         "vt":"b",
         "v":false,
         "showIntype":[2,3,9,12,13,21,10,15,16,19,23]
      },{
         "label":"addSkillXY",
         "vt":"b",
         "v":false,
         "showIntype":[0],
         "des":"当useLocateNewest=true,目标位置要不加上x,y"
      },{
         "label":"arrowNum",
         "vt":"number",
         "v":1,
         "showIntype":[2,3,9,12,13,19,21,10,15,16,17,23]
      },{
         "label":"autoRotationDir",
         "vt":"number",
         "v":0,
         "showIntype":[31,16]
      },{
         "label":"arrowAngle",
         "vt":"number",
         "v":0,
         "showIntype":[2,3,21,31,16,17,23]
      },{
         "label":"arrowAngleRndRange",
         "vt":"s",
         "v":"",
         "showIntype":[2,3,21,31,16,17,23]
      },{
         "label":"arrowDisAngle",
         "vt":"number",
         "v":0,
         "showIntype":[2,3,13,21,23]
      },{
         "label":"arrowOffsetX",
         "vt":"number",
         "v":0,
         "showIntype":[2,3,13,21,23]
      },{
         "label":"arrowCenterDistance",
         "vt":"number",
         "v":0,
         "showIntype":[13,16]
      },{
         "label":"shootFrame",
         "vt":"number",
         "v":0,
         "showIntype":[1,2,3,4,5,8,6,9,10,11,12,13,14,15,16,17,19,21,23,31,33,7]
      },{
         "label":"shootSpeed",
         "vt":"number",
         "v":0,
         "showIntype":[1,2,3,4,5,8,12,13,16,17,19,21,23,33]
      },{
         "label":"isFixedSpeed",
         "vt":"b",
         "v":false,
         "showIntype":[19]
      },{
         "label":"onTargetshootSpeedY",
         "vt":"number",
         "v":NaN,
         "showIntype":[5]
      },{
         "label":"onTargetshootSpeedY2",
         "vt":"number",
         "v":NaN,
         "showIntype":[5]
      },{
         "label":"rotationSpeed",
         "vt":"number",
         "v":NaN,
         "showIntype":[31,16]
      },{
         "label":"shootTime",
         "vt":"number",
         "v":0,
         "showIntype":[1,2,3,4,5,8,6,10,13,15,16,17,19,21,23,31,33]
      },{
         "label":"shootThrough",
         "vt":"b",
         "v":true,
         "showIntype":[1,2,3,4,5,8,13,16,17,21,23,19,31,7,33]
      },{
         "label":"targetMove",
         "vt":"s",
         "v":"",
         "showIntype":[1,2,3,4,5,13,19,16,17,21,31,7]
      },{
         "label":"targetMoveTime",
         "vt":"number",
         "v":NaN,
         "showIntype":[0]
      },{
         "label":"targetMoveUseSpeed",
         "vt":"b",
         "v":false,
         "showIntype":[0]
      },{
         "label":"targetMoveNoClearY",
         "vt":"b",
         "v":false,
         "showIntype":[1,2,3,4,5,13,19,16,17,21,31,7]
      },{
         "label":"stiff",
         "vt":"number",
         "v":1,
         "showIntype":[1,2,3,4,5,13,17,19,21,23,31,7,16]
      },{
         "label":"pvpStiff",
         "vt":"number",
         "v":NaN,
         "showIntype":[1,2,3,4,5,13,17,19,21,23,31,7,16]
      },{
         "label":"atkMax",
         "vt":"number",
         "v":1,
         "showIntype":[1,2,3,4,5,13,17,19,21,23,31,7,16]
      },{
         "label":"atkInterval",
         "vt":"number",
         "v":0.1,
         "showIntype":[1,2,3,4,5,13,17,19,21,23,31,7,16]
      },{
         "label":"attackedMoveDir",
         "vt":"number",
         "v":1,
         "showIntype":[1,2,3,4,5,13,17,19,21,23,31,7,16]
      },{
         "label":"attackCenterOffset",
         "vt":"s",
         "v":"0;0",
         "showIntype":[1,2,3,4,5,13,19,21,23,31,7,16,17]
      },{
         "label":"hasDamage",
         "vt":"b",
         "v":true,
         "showIntype":[1,2,3,16,17,23]
      },{
         "label":"hasHitEffect",
         "vt":"b",
         "v":true,
         "showIntype":[1,2,3,16,17,23]
      },{
         "label":"hurtDelay",
         "vt":"number",
         "v":NaN,
         "showIntype":[1,2,3,16,23]
      },{
         "label":"delayDestroy",
         "vt":"number",
         "v":NaN,
         "showIntype":[1,2,3,4,5,6,13,19,21,23,31,7,16]
      },{
         "label":"rotationByVel",
         "vt":"b",
         "v":false,
         "showIntype":[2,3,13,19,21,23,31,16]
      },{
         "label":"rotationMirror",
         "vt":"b",
         "v":false,
         "showIntype":[2,3,13,19,21,31,16]
      },{
         "label":"gravity",
         "vt":"number",
         "v":0,
         "showIntype":[1,2,3,5,8]
      },{
         "label":"attackedAddGravity",
         "vt":"number",
         "v":0,
         "showIntype":[1,2,3,5,8]
      },{
         "label":"attackedAddGravityTime",
         "vt":"number",
         "v":0,
         "showIntype":[1,2,3,5,8]
      },{
         "label":"arrowDisTime",
         "vt":"number",
         "v":0,
         "showIntype":[2,3,13,16]
      },{
         "label":"toTargetDistance",
         "vt":"number",
         "v":0,
         "showIntype":[3,19]
      },{
         "label":"isToTarget",
         "vt":"b",
         "v":false,
         "showIntype":[2,3,19,33,6,5]
      },{
         "label":"toTargetPoint",
         "vt":"s",
         "v":"",
         "showIntype":[2,3,8,23,19]
      },{
         "label":"toTargetPoints",
         "vt":"s",
         "v":"",
         "showIntype":[8]
      },{
         "label":"isToTargetNewest",
         "vt":"b",
         "v":false,
         "showIntype":[2,3,19,33,5]
      },{
         "label":"fixedTarget",
         "vt":"b",
         "v":false,
         "showIntype":[2,3,19,33,5]
      },{
         "label":"locatePostionType",
         "vt":"c",
         "v":"-1",
         "showIntype":[1,2,3,10,19,33,6,5,23]
      },{
         "label":"useLocateFixedPostion",
         "vt":"b",
         "v":false,
         "showIntype":[1,2,3,19,33,6,5]
      },{
         "label":"locateFixedPostion",
         "vt":"s",
         "v":"0;0",
         "showIntype":[1,2,3,19,33,6,5]
      },{
         "label":"useLocateNewest",
         "vt":"b",
         "v":false,
         "showIntype":[1,2,3,19]
      },{
         "label":"useParentNewestDir",
         "vt":"b",
         "v":false,
         "showIntype":[1,2,3,5,6,8,19]
      },{
         "label":"useDefaultAngle",
         "vt":"b",
         "v":false,
         "showIntype":[0]
      },{
         "label":"defaultAngle",
         "vt":"number",
         "v":NaN,
         "showIntype":[0]
      },{
         "label":"isBackTomeOnTimeUp",
         "vt":"b",
         "v":false,
         "showIntype":[2,3]
      },{
         "label":"isBackTomeOnHit",
         "vt":"b",
         "v":false,
         "showIntype":[2,3]
      },{
         "label":"loopNum",
         "vt":"number",
         "v":NaN,
         "showIntype":[17]
      },{
         "label":"backTomeOffse",
         "vt":"s",
         "v":"0;0",
         "showIntype":[2,3,12]
      },{
         "label":"shootStopAssetLink",
         "v":"",
         "vt":"c",
         "showIntype":[4,5,8]
      },{
         "label":"zSort",
         "vt":"number",
         "v":1,
         "showIntype":[1,2,3,4,10,15,21,23,31,9]
      },{
         "label":"skillid",
         "vt":"number",
         "v":0,
         "showIntype":[1,2,3,4]
      },{
         "label":"attackedSwitchAction",
         "vt":"c",
         "v":null,
         "showIntype":[1,2,3,4]
      },{
         "label":"attackedSwitchDelay",
         "vt":"number",
         "v":NaN,
         "showIntype":[1,2,3,4]
      },{
         "label":"attackedSwitchActions",
         "vt":"s",
         "v":"",
         "showIntype":[1,2,3,4]
      },{
         "label":"attackedSwitchProbability",
         "vt":"number",
         "v":NaN,
         "showIntype":[1,2,3,4]
      },{
         "label":"attackedNext",
         "vt":"b",
         "v":false,
         "showIntype":[1,2,3,4,5,11,13,19,21,23,17]
      },{
         "label":"attackedStopMove",
         "vt":"number",
         "v":NaN,
         "showIntype":[2,17]
      },{
         "label":"next",
         "vt":"button",
         "v":1,
         "showIntype":[1,2,3,4,5,11,13,19,21,23,17]
      },{
         "label":"attackedNext2",
         "vt":"b",
         "v":false,
         "showIntype":[1,2,3,4,5,11,13,19,21]
      },{
         "label":"next2",
         "vt":"button2",
         "v":1,
         "showIntype":[1,2,3,4,5,11,13,19,21]
      },{
         "label":"attackedNextSkillId",
         "vt":"number",
         "v":NaN,
         "showIntype":[1,2,3,4,5,11,13,19,21]
      },{
         "label":"useParentDirection",
         "vt":"b",
         "v":false,
         "showIntype":[1,2,3,4,5,11,13,21]
      },{
         "label":"mid",
         "vt":"number",
         "v":3001,
         "showIntype":[9]
      },{
         "label":"summonCoord",
         "vt":"s",
         "v":"0;0;0;0",
         "showIntype":[2,9,11,23]
      },{
         "label":"summonCoordType",
         "vt":"c",
         "v":"0;0;0;0",
         "showIntype":[9,11,23]
      },{
         "label":"scaleXs",
         "vt":"s",
         "v":1,
         "showIntype":[11]
      },{
         "label":"scaleByADKey",
         "vt":"b",
         "v":false,
         "showIntype":[11]
      },{
         "label":"summonCoordScalexs",
         "vt":"s",
         "v":1,
         "showIntype":[0]
      },{
         "label":"summonSurvivalTime",
         "vt":"number",
         "v":NaN,
         "showIntype":[9]
      },{
         "label":"summonDeadWay_Idle",
         "vt":"number",
         "v":NaN,
         "showIntype":[9]
      },{
         "label":"summonDeadWay_AttackAfter",
         "vt":"b",
         "v":false,
         "showIntype":[9]
      },{
         "label":"summonScaleXFaceMid",
         "vt":"number",
         "v":NaN,
         "showIntype":[9]
      },{
         "label":"summonExistCount",
         "vt":"number",
         "v":NaN,
         "showIntype":[9]
      },{
         "label":"summonInheritProperty_hp",
         "vt":"b",
         "v":false,
         "showIntype":[9]
      },{
         "label":"summonInheritProperty",
         "vt":"b",
         "v":false,
         "showIntype":[9]
      },{
         "label":"summonInheritPlayerLv",
         "vt":"b",
         "v":false,
         "showIntype":[9]
      },{
         "label":"hatre",
         "vt":"number",
         "v":NaN,
         "showIntype":[9]
      },{
         "label":"hurtAfterParHurtRatio",
         "vt":"number",
         "v":NaN,
         "showIntype":[9]
      },{
         "label":"scaleX",
         "vt":"number",
         "v":NaN,
         "showIntype":[0]
      },{
         "label":"scaleY",
         "vt":"number",
         "v":NaN,
         "showIntype":[0]
      },{
         "label":"rotation",
         "vt":"number",
         "v":0,
         "showIntype":[1]
      },{
         "label":"scaleTo",
         "vt":"number",
         "v":NaN,
         "showIntype":[0]
      },{
         "label":"arrowAngleMin",
         "vt":"number",
         "v":NaN,
         "showIntype":[31]
      },{
         "label":"arrowAngleMax",
         "vt":"number",
         "v":NaN,
         "showIntype":[31]
      },{
         "label":"jumpSpeed",
         "vt":"number",
         "v":0,
         "showIntype":[6,33]
      },{
         "label":"speedX",
         "vt":"number",
         "v":NaN,
         "showIntype":[6,16]
      },{
         "label":"jumpToOffseScreen",
         "vt":"s",
         "v":"",
         "showIntype":[6]
      },{
         "label":"onGroundStop",
         "vt":"b",
         "v":false,
         "showIntype":[6]
      },{
         "label":"shakeFrame",
         "vt":"s",
         "v":0,
         "showIntype":[1,2,3,4,13,19,21,31]
      },{
         "label":"shakeOnHit",
         "vt":"b",
         "v":false,
         "showIntype":[1,2,3,4,13,19,21,31]
      },{
         "label":"sensor",
         "vt":"b",
         "v":true,
         "showIntype":[1,2,3,4,10,13,15,16,19]
      },{
         "label":"shield",
         "vt":"b",
         "v":false,
         "showIntype":[2,3,4]
      },{
         "label":"bullet",
         "vt":"b",
         "v":false,
         "showIntype":[2,3,4,13,16,19]
      },{
         "label":"bullet2",
         "vt":"b",
         "v":false,
         "showIntype":[2,3,4,13,16,19]
      },{
         "label":"bullet3",
         "vt":"b",
         "v":false,
         "showIntype":[2,3,4,13,16,19]
      },{
         "label":"bullet4",
         "vt":"b",
         "v":false,
         "showIntype":[2,3,4,13,16,19]
      },{
         "label":"setBody",
         "vt":"b",
         "v":false,
         "showIntype":[1,2,3,4,16,31]
      },{
         "label":"bodyType",
         "vt":"s",
         "v":"kc",
         "showIntype":[1,2,3,4,16,19]
      },{
         "label":"collisionGroup",
         "vt":"number",
         "v":NaN,
         "showIntype":[1,2,3,4,16,19,31]
      },{
         "label":"collisionMask",
         "vt":"number",
         "v":NaN,
         "showIntype":[1,2,3,4,16,19,31]
      },{
         "label":"material0",
         "vt":"b",
         "v":true,
         "showIntype":[1,2,3,4,16]
      },{
         "label":"buffTo1Ids",
         "vt":"s",
         "v":"",
         "showIntype":[1,2,10,7,15,16]
      },{
         "label":"attackedBuffTo1Ids",
         "vt":"s",
         "v":"",
         "showIntype":[1,2,16,19]
      },{
         "label":"buffTo1LevInterval",
         "vt":"s",
         "v":"",
         "showIntype":[1,2,7,10,16,19]
      },{
         "label":"buffTo1RandCount",
         "vt":"number",
         "v":NaN,
         "showIntype":[0]
      },{
         "label":"buffTo2Ids",
         "vt":"s",
         "v":"",
         "showIntype":[1,2,10,15,16,19]
      },{
         "label":"buffTo2LevInterval",
         "vt":"s",
         "v":"",
         "showIntype":[0]
      },{
         "label":"buffTo2RandCount",
         "vt":"number",
         "v":NaN,
         "showIntype":[0]
      },{
         "label":"buffToMid",
         "vt":"s",
         "v":"",
         "showIntype":[0]
      },{
         "label":"buffToMids",
         "vt":"s",
         "v":"",
         "showIntype":[0]
      },{
         "label":"buffToMidRand",
         "vt":"s",
         "v":"",
         "showIntype":[0]
      },{
         "label":"removeExit",
         "vt":"b",
         "v":true,
         "showIntype":[10]
      },{
         "label":"removeEnter",
         "vt":"b",
         "v":true,
         "showIntype":[15]
      },{
         "label":"myBuff",
         "vt":"s",
         "v":"",
         "showIntype":[14]
      },{
         "label":"myBuffLevInterval",
         "vt":"s",
         "v":"",
         "showIntype":[14]
      },{
         "label":"myBuffToAll",
         "vt":"b",
         "v":false,
         "showIntype":[14]
      },{
         "label":"replaceRule",
         "vt":"number",
         "v":NaN,
         "showIntype":[10,15]
      },{
         "label":"lockDirection",
         "vt":"number",
         "v":NaN,
         "showIntype":[0]
      },{
         "label":"useTargetDirection",
         "vt":"b",
         "v":0,
         "showIntype":[11]
      },{
         "label":"useTargetOffset",
         "vt":"b",
         "v":0,
         "showIntype":[2,11,5]
      },{
         "label":"useSeparateSpeed",
         "vt":"b",
         "v":0,
         "showIntype":[2,11]
      },{
         "label":"targetOffset",
         "vt":"s",
         "v":"0;0",
         "showIntype":[2,6,5]
      },{
         "label":"rotationBySelfSpeed",
         "vt":"number",
         "v":NaN,
         "showIntype":[1,2,3,4,16,19]
      },{
         "label":"hitWallSwitchAction",
         "vt":"c",
         "v":NaN,
         "showIntype":[5]
      },{
         "label":"hitWallSwitchDelay",
         "vt":"number",
         "v":NaN,
         "showIntype":[5]
      },{
         "label":"hitWallTurnDirection",
         "vt":"b",
         "v":false,
         "showIntype":[5]
      },{
         "label":"attDirUsePar",
         "vt":"b",
         "v":0,
         "showIntype":[0]
      },{
         "label":"campId",
         "vt":"number",
         "v":-1,
         "showIntype":[0]
      },{
         "label":"lockAttDirection",
         "vt":"number",
         "v":NaN,
         "showIntype":[0]
      },{
         "label":"arrowCenterDistanceX",
         "vt":"number",
         "v":NaN,
         "showIntype":[16]
      },{
         "label":"arrowCenterDistanceY",
         "vt":"number",
         "v":NaN,
         "showIntype":[16]
      },{
         "label":"fixedTime",
         "vt":"b",
         "v":0,
         "showIntype":[0]
      },{
         "label":"turnDirectionByTarget",
         "vt":"b",
         "v":false,
         "showIntype":[0,6]
      },{
         "label":"turnDirectionByTargetUseMePos",
         "vt":"b",
         "v":false,
         "showIntype":[0,6]
      },{
         "label":"turnDirectionByLocalPos",
         "vt":"b",
         "v":false,
         "showIntype":[0]
      },{
         "label":"turnDirectionByRange",
         "vt":"b",
         "v":false,
         "showIntype":[0]
      },{
         "label":"directionByRange",
         "vt":"s",
         "v":"",
         "showIntype":[0]
      },{
         "label":"adjustSpeed",
         "vt":"b",
         "v":false,
         "showIntype":[2,3,5]
      },{
         "label":"parentCanCatch",
         "vt":"b",
         "v":false,
         "showIntype":[17]
      },{
         "label":"fixedDirection",
         "vt":"number",
         "v":NaN,
         "showIntype":[9]
      },{
         "label":"onHurtBackToBirth",
         "vt":"number",
         "v":NaN,
         "showIntype":[0]
      },{
         "label":"targetTrans",
         "vt":"s",
         "v":"",
         "showIntype":[0]
      },{
         "label":"targetTransType",
         "vt":"c",
         "v":null,
         "showIntype":[0]
      },{
         "label":"updateManPosBySkill",
         "vt":"b",
         "v":false,
         "showIntype":[0]
      },{
         "label":"noEffectWuDi",
         "vt":"b",
         "v":false,
         "showIntype":[0]
      },{
         "label":"maxDistance",
         "vt":"number",
         "v":NaN,
         "showIntype":[31]
      },{
         "label":"collideGround",
         "vt":"b",
         "v":true,
         "showIntype":[31]
      },{
         "label":"limitXDistanceChangeX",
         "vt":"number",
         "v":true,
         "showIntype":[2]
      },{
         "label":"waveHeight",
         "vt":"number",
         "v":50,
         "showIntype":[19]
      },{
         "label":"attDirUsePlayerX",
         "vt":"b",
         "v":false,
         "showIntype":[2]
      },{
         "label":"noTargetLocateParent",
         "vt":"b",
         "v":false,
         "showIntype":[0]
      },{
         "label":"changeTargetWhenDead",
         "vt":"b",
         "v":false,
         "showIntype":[2]
      },{
         "label":"mustStiff",
         "vt":"b",
         "v":false,
         "showIntype":[0]
      },{
         "label":"hitBody",
         "vt":"b",
         "v":false,
         "showIntype":[0]
      },{
         "label":"hitBodyRadius",
         "vt":"number",
         "v":NaN,
         "showIntype":[0]
      },{
         "label":"setVel",
         "vt":"s",
         "v":"",
         "showIntype":[5]
      },{
         "label":"noSleep",
         "vt":"b",
         "v":false,
         "showIntype":[0]
      },{
         "label":"attackedNumShare",
         "vt":"b",
         "v":false,
         "showIntype":[0]
      },{
         "label":"attackedNumShareParent",
         "vt":"b",
         "v":false,
         "showIntype":[0]
      },{
         "label":"attackedNumShareGroup",
         "vt":"number",
         "v":"",
         "showIntype":[0]
      },{
         "label":"immDestroy",
         "vt":"b",
         "v":0,
         "showIntype":[0]
      },{
         "label":"noDamageNoHurtTime",
         "vt":"b",
         "v":0,
         "showIntype":[0]
      },{
         "name":"不重置保护分的时间",
         "label":"noRestProtectTime",
         "vt":"b",
         "v":0,
         "showIntype":[0],
         "des":"不记录最后被打时间"
      }];
      
      public static const locate_names:Array = [{
         "label":"1相对召唤者多少位置",
         "value":1
      },{
         "label":"2当前屏的固定点",
         "value":2
      },{
         "label":"3屏幕范围内随机生",
         "value":3
      },{
         "label":"4固定坐标中随机一个",
         "value":4
      },{
         "label":"5从敌方阵营中选一个",
         "value":5
      },{
         "label":"6 从前方敌营选一最近的",
         "value":6
      },{
         "label":"61 从前方敌营选一最近的X,自己Y",
         "value":61
      },{
         "label":"62 从前方敌营选最近的X,自己Y",
         "value":62
      },{
         "label":"64 前方范围内",
         "value":64
      },{
         "label":"7 从前方敌营选一最远的",
         "value":7
      },{
         "label":"71 从前方敌营选一最远的x,自己Y",
         "value":71
      },{
         "label":"8 当前屏固定坐标中随机一个",
         "value":8
      },{
         "label":"9从敌阵选一个X，固定Y",
         "value":9
      },{
         "label":"9从敌阵不随机选一个X，固定Y",
         "value":91
      },{
         "label":"92从敌方阵营中选一个玩家优先X，固定Y",
         "value":92
      },{
         "label":"10选择玩家角色屏幕限制",
         "value":10
      },{
         "label":"101选择玩家角色随机屏幕限制",
         "value":101
      },{
         "label":"11选择玩家角色",
         "value":11
      },{
         "label":"15从敌营中选最近的",
         "value":15
      },{
         "label":"16从屏幕内敌方阵营中选一个",
         "value":16
      },{
         "label":"17选择玩家角色固定Y",
         "value":17
      },{
         "label":"18从atkRange中最近的",
         "value":18
      },{
         "label":"19相对当前屏的固定Y",
         "value":19
      },{
         "label":"20相对召唤者多少位置屏幕限制",
         "value":20
      },{
         "label":"21上次攻击到的人",
         "value":21
      },{
         "label":"22上次攻击到的人固定Y",
         "value":22
      },{
         "label":"23 跟随目标的位置",
         "value":23
      },{
         "label":"24 相对召唤者固定Y",
         "value":24
      },{
         "label":"25 当前屏幕在范围内随机",
         "value":25
      },{
         "label":"26 从屏幕内敌方阵营中选一个，玩家优先",
         "value":26
      },{
         "label":"261 从屏幕内敌方阵营中选一个，玩家优先固定Y",
         "value":261
      },{
         "label":"262 从屏幕内敌方阵营中选一个，玩家优先固定X",
         "value":262
      },{
         "label":"263 从当前屏敌方阵营中选一个，玩家优先固定Y",
         "value":263
      },{
         "label":"264 从当前屏敌方阵营中选一个，玩家优先",
         "value":264
      },{
         "label":"265从当前屏敌方阵营中选一个，玩家优先",
         "value":265
      },{
         "label":"27 根据玩家上下",
         "value":27
      },{
         "label":"28 相对上级技能",
         "value":28
      },{
         "label":"29 根据当前位置选",
         "value":29
      }];
      
      public static const skillId:Object = {
         "field":"skillId",
         "v":0,
         "label":"指定技能Id",
         "type":"int"
      };
      
      public static const shootTime:Object = {
         "field":"shootTime",
         "v":1000,
         "label":"总时长毫秒",
         "type":"int"
      };
      
      public static const shootFrame:Object = {
         "field":"shootFrame",
         "v":3,
         "label":"第几帧开始",
         "type":"int"
      };
      
      public static const x:Object = {
         "field":"x",
         "v":0,
         "label":"偏移x",
         "type":"int"
      };
      
      public static const y:Object = {
         "field":"y",
         "v":0,
         "label":"偏移y",
         "type":"int"
      };
      
      public static const shootSpeedX:Object = {
         "field":"shootSpeedX",
         "v":100,
         "label":"水平速度",
         "type":"int"
      };
      
      public static const shootSpeedY:Object = {
         "field":"shootSpeedY",
         "v":0,
         "label":"垂直速度",
         "type":"int"
      };
      
      public static const onceSpeedY:Object = {
         "field":"onceSpeedY",
         "v":0,
         "label":"一次性速度Y",
         "type":"int"
      };
      
      public static const angle:Object = {
         "field":"angle",
         "v":0,
         "label":"角度0-360顺时针",
         "type":"int"
      };
      
      public static const fixedAssetDir:Object = {
         "field":"fixedAssetDir",
         "v":0,
         "label":"素材固定朝向\n【0】不作处理\n【1】朝右\n【-1】朝左\n",
         "type":"int"
      };
      
      public static const dir:Object = {
         "field":"dir",
         "v":0,
         "label":"子弹固定朝向\n【0】默认随角色朝向\n【1】朝右\n【-1】朝左\n",
         "type":"int"
      };
      
      public static const buffIds:Object = {
         "field":"buffIds",
         "v":"",
         "label":"buffId多个,隔开",
         "type":"array"
      };
      
      public static const buffId_has_interval:Object = {
         "field":"buffId_has_interval",
         "v":"",
         "label":"有等级的buffId多个,隔开，不要填等级",
         "type":"array"
      };
      
      public static const assetLink:Object = {
         "field":"assetLink",
         "v":"",
         "label":"特效链接",
         "type":"array"
      };
      
      public static const arrow:Object = {
         "field":"arrow",
         "v":1,
         "label":"可以旋转的子弹【1】是【0】否",
         "type":"int"
      };
      
      public static const alone:Object = {
         "field":"alone",
         "v":0,
         "label":"独立打击次数【1】是【0】否",
         "type":"int"
      };
      
      public static const stayGround:Object = {
         "field":"stayGround",
         "v":0,
         "label":"碰到地板、浮台，墙，停止【1】是【0】否",
         "type":"int"
      };
      
      public static const reverseCollideWall:Object = {
         "field":"reverseCollideWall",
         "v":0,
         "label":"碰墙反向【>=1】是【0】否",
         "type":"int"
      };
      
      public static const circleBody:Object = {
         "field":"circleBody",
         "v":0,
         "label":"创建球形刚体",
         "type":"int"
      };
      
      public static const locateTarget:Object = {
         "field":"locateTarget",
         "v":0,
         "label":"朝目标\n【0】不需要目标\n【1】玩家\n【12】-血量最多敌方\n【13】-前方血量最多敌方\n【14】-最近的敌人\n【11】-自己-\n【12】-血量最多敌方\n【15】-仇恨最高\n【20】-屏幕边缘-怪\n【21】-屏幕左边缘-人坐骑用\n【22】-屏幕右边缘-人坐骑用\n【23】-屏幕正中央\n【24】-相对当前屏固定点\n【25】-仇恨最高X屏固定点Y\n【26】-定位敌人的x，释放者自身的y\n【27】-屏幕固定点随机一个x,y,x,y\n【28】-相对自己前方x,y\n【31】-相对自己前方(摄像机视野内)x,y\n【32】-根据自身在当前屏所处的x轴范围，\n\t取坐标x01,x02,x1,y1,x01,x02,x2,y2\n\t在x01-x02内取x1,y1\n【100】-classType特殊处理\n",
         "type":"int"
      };
      
      public static const changeDir:Object = {
         "field":"changeDir",
         "v":0,
         "label":"朝目标转向【1是0否】",
         "type":"int"
      };
      
      public static const fixedSpeed:Object = {
         "field":"fixedSpeed",
         "v":0,
         "label":"固定速度【1是0否】",
         "type":"int"
      };
      
      public static const calSpeedByDistance:Object = {
         "field":"calSpeedByDistance",
         "v":0,
         "label":"速度用距离算【1是0否】",
         "type":"int"
      };
      
      public static const dirToTarget:Object = {
         "field":"dirToTarget",
         "v":0,
         "label":"角度朝向目标【1是0否】",
         "type":"int"
      };
      
      public static const target:Object = {
         "field":"target",
         "v":1,
         "label":"1玩家位置",
         "type":"int"
      };
      
      public static const endSpeedY:Object = {
         "field":"endSpeedY",
         "v":0,
         "label":"线束后人物y速度",
         "type":"int"
      };
      
      public static const canMoveX:Object = {
         "field":"canMoveX",
         "v":0,
         "label":"人物是否可以左右移动【1】是【0】否",
         "type":"int"
      };
      
      public static const layerIndex:Object = {
         "field":"layerIndex",
         "v":-1,
         "label":"层级【100】角色【200】法宝【10】怪",
         "type":"int"
      };
      
      public static const attackedRemoveBuffs:Object = {
         "field":"attackedRemoveBuffs",
         "v":"",
         "label":"攻击到删除指定buff多个,隔开",
         "type":"array"
      };
      
      public static const targetFixedPos:Object = {
         "field":"targetFixedPos",
         "v":"0,",
         "label":"固定位置,隔开",
         "type":"array"
      };
      
      public static const collideGroundBomb:Object = {
         "field":"collideGroundBomb",
         "v":0,
         "label":"碰到地板爆炸【1】是【0】否",
         "type":"int"
      };
      
      public static const collideWallBomb:Object = {
         "field":"collideWallBomb",
         "v":0,
         "label":"碰到墙爆炸【1】是【0】否",
         "type":"int"
      };
      
      public static const gravMassScale:Object = {
         "field":"gravMassScale",
         "v":0,
         "label":"重力倍数",
         "type":"int"
      };
      
      public static const nextSkillId:Object = {
         "field":"nextSkillId",
         "v":0,
         "label":"nextSkillId下一技能id",
         "type":"int"
      };
      
      public static const nextInheritAngle:Object = {
         "field":"nextInheritAngle",
         "v":0,
         "label":"nextSkillId继承当前角度",
         "type":"int"
      };
      
      public static const nextInheritAngle2:Object = {
         "field":"nextInheritAngle2",
         "v":0,
         "label":"nextSkillId继承当前角度",
         "type":"int"
      };
      
      public static const assetNoVertical:Object = {
         "field":"assetNoVertical",
         "v":0,
         "label":"子弹反向时不反转",
         "type":"int"
      };
      
      public static const scaleVertical:Object = {
         "field":"scaleVertical",
         "v":0,
         "label":"子弹反向时要垂直",
         "type":"int"
      };
      
      public static const noDamge:Object = {
         "field":"noDamge",
         "v":0,
         "label":"没伤害",
         "type":"int"
      };
      
      public static const toClearShoot:Object = {
         "field":"toClearShoot",
         "v":1,
         "label":"toClearShoot结束速度置0",
         "type":"int"
      };
      
      public static const mids:Object = {
         "field":"mids",
         "v":"1,1",
         "label":"mids召唤[id,num,id,num....]",
         "type":"array"
      };
      
      public static const summonOffsetDir:Object = {
         "field":"summonOffsetDir",
         "v":1,
         "label":"summonOffsetDir \n根据召唤者的朝向偏移x【1】是【0】否",
         "type":"int"
      };
      
      public static const syncAcState:Object = {
         "field":"syncAcState",
         "v":0,
         "label":"syncAcState \n释放前检查是否当前动作【1】是【0】否",
         "type":"int"
      };
      
      public static const posArr:Object = {
         "field":"posArr",
         "v":0,
         "label":"posArr \n多个位置x1,y1,x2,y2",
         "type":"array"
      };
      
      public static const buff1:Object = {
         "field":"buff1",
         "v":0,
         "label":"给同一阵营上buff,多个,隔",
         "type":"array"
      };
      
      public static const buff2:Object = {
         "field":"buff2",
         "v":0,
         "label":"给敌方阵营上buff,多个,隔",
         "type":"array"
      };
      
      public static const width:Object = {
         "field":"width",
         "v":0,
         "label":"宽",
         "type":"int"
      };
      
      public static const height:Object = {
         "field":"height",
         "v":0,
         "label":"高",
         "type":"int"
      };
      
      public static const exitRemoveBuff:Object = {
         "field":"exitRemoveBuff",
         "v":1,
         "label":"离开范围就删除buff【1】是【0】否",
         "type":"int"
      };
      
      public static const isSzSkill:Object = {
         "field":"isSzSkill",
         "v":0,
         "label":"是否时装技【1】是【0】否",
         "type":"int"
      };
      
      public static const destroyDelay:Object = {
         "field":"destroyDelay",
         "v":0,
         "label":"子弹飞完停几毫秒后销毁",
         "type":"int"
      };
      
      public static const shootThrough:Object = {
         "field":"shootThrough",
         "v":0,
         "label":" 0一碰到就特效就消失  1继续向前;",
         "type":"int"
      };
      
      public static const useBulletPosition:Object = {
         "field":"useBulletPosition",
         "v":0,
         "label":" 1当前是下一段用当前位置",
         "type":"int"
      };
      
      public static const useTargetCenter:Object = {
         "field":"useTargetCenter",
         "v":0,
         "label":" 使用怪物表targetCenter",
         "type":"int"
      };
      
      public static const types:Array = [{
         "label":"跳跃",
         "type":"jump",
         "values":[shootFrame,shootSpeedX,shootSpeedY,shootTime,targetFixedPos,locateTarget,changeDir]
      },{
         "label":"移动",
         "type":"move",
         "values":[syncAcState,shootFrame,shootSpeedX,shootSpeedY,shootTime,targetFixedPos,locateTarget,fixedSpeed,calSpeedByDistance,toClearShoot]
      },{
         "label":"瞬移",
         "type":"teleport",
         "values":[shootFrame,x,y,locateTarget,posArr]
      },{
         "label":"下落",
         "type":"down",
         "values":[shootFrame,shootSpeedX,shootSpeedY]
      },{
         "label":"下落2",
         "type":"down2",
         "values":[shootFrame,shootSpeedX,shootSpeedY]
      },{
         "label":"加buff",
         "type":"addBuff",
         "values":[shootFrame,buffIds,buffId_has_interval]
      },{
         "label":"子弹",
         "type":"bullet",
         "values":[syncAcState,assetLink,x,y,shootFrame,shootSpeedX,shootSpeedY,onceSpeedY,shootTime,destroyDelay,arrow,alone,shootThrough,layerIndex,attackedRemoveBuffs,dir,skillId,stayGround,reverseCollideWall,circleBody,collideGroundBomb,collideWallBomb,gravMassScale,nextSkillId,nextInheritAngle2,assetNoVertical]
      },{
         "label":"固定角度的子弹",
         "type":"bulletAngle",
         "values":[syncAcState,assetLink,x,y,angle,shootFrame,shootSpeedX,shootTime,destroyDelay,arrow,alone,shootThrough,locateTarget,layerIndex,attackedRemoveBuffs,dir,skillId,stayGround,reverseCollideWall,circleBody,collideGroundBomb,collideWallBomb,gravMassScale,nextSkillId,nextInheritAngle2,assetNoVertical]
      },{
         "label":"朝目标发射的子弹",
         "type":"bulletLocateTarget",
         "values":[syncAcState,assetLink,x,y,shootFrame,shootSpeedX,shootSpeedY,shootTime,destroyDelay,arrow,alone,shootThrough,locateTarget,fixedAssetDir,dir,scaleVertical,attackedRemoveBuffs,skillId,nextSkillId,nextInheritAngle2,stayGround,collideGroundBomb,collideWallBomb,layerIndex,assetNoVertical,targetFixedPos,useBulletPosition,useTargetCenter]
      },{
         "label":"朝目标素材不反转(3868普攻2)",
         "type":"bulletLocateTarget2",
         "values":[syncAcState,assetLink,x,y,shootFrame,shootSpeedX,shootSpeedY,shootTime,alone,locateTarget,attackedRemoveBuffs,skillId,nextSkillId,nextInheritAngle2,stayGround,collideGroundBomb,collideWallBomb,layerIndex]
      },{
         "label":"在目标出现的子弹",
         "type":"bulletLocate",
         "values":[syncAcState,assetLink,x,y,shootFrame,shootSpeedX,shootSpeedY,shootTime,arrow,alone,shootThrough,layerIndex,locateTarget,dirToTarget,nextSkillId,nextInheritAngle2,assetNoVertical,attackedRemoveBuffs,dir,skillId,stayGround,collideGroundBomb,collideWallBomb,targetFixedPos]
      },{
         "label":"在空中停留",
         "type":"gravity",
         "values":[shootFrame,shootTime,endSpeedY,canMoveX]
      },{
         "label":"打到人停止水平移动",
         "type":"stopMoveX",
         "values":[shootFrame,shootTime]
      },{
         "label":"跟随自身的子弹",
         "type":"bulletFollwSelf",
         "values":[syncAcState,assetLink,x,y,shootFrame,shootTime,arrow,alone,shootThrough,layerIndex,attackedRemoveBuffs,dir,skillId,stayGround,collideGroundBomb,collideWallBomb]
      },{
         "label":"抛物线子弹",
         "type":"bulletParabola",
         "values":[syncAcState,assetLink,x,y,shootSpeedX,shootSpeedY,shootFrame,shootTime,arrow,alone,shootThrough,layerIndex,locateTarget,targetFixedPos,attackedRemoveBuffs,dir,skillId,nextSkillId,stayGround,collideGroundBomb,collideWallBomb]
      },{
         "label":"转向",
         "type":"changeDir",
         "values":[shootFrame,dir,locateTarget]
      },{
         "label":"召唤",
         "type":"summon",
         "values":[shootFrame,mids,x,y,summonOffsetDir,locateTarget,posArr,dir]
      },{
         "label":"范围buff",
         "type":"rangeBuff",
         "values":[syncAcState,assetLink,x,y,width,height,shootFrame,shootSpeedX,shootSpeedY,shootTime,arrow,alone,layerIndex,locateTarget,dirToTarget,nextSkillId,attackedRemoveBuffs,dir,skillId,buff1,buff2,exitRemoveBuff,targetFixedPos]
      },{
         "label":"跟随敌方子弹不旋转",
         "type":"bulletFollowTarget",
         "values":[syncAcState,assetLink,x,y,shootFrame,shootSpeedX,shootSpeedY,shootTime,destroyDelay,arrow,alone,shootThrough,locateTarget,fixedAssetDir,dir,scaleVertical,attackedRemoveBuffs,skillId,nextSkillId,nextInheritAngle2,stayGround,collideGroundBomb,collideWallBomb,layerIndex,assetNoVertical]
      }];
      
      public function STypeConst()
      {
         super();
      }
      
      public static function getLabel(param1:String) : String
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < types.length)
         {
            if(types[_loc2_].type == param1)
            {
               return types[_loc2_].label;
            }
            _loc2_++;
         }
         return null;
      }
      
      public static function getSkillData(param1:Object) : Object
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Object = {};
         _loc2_.type = param1.type;
         _loc4_ = 0;
         while(_loc4_ < FIELDS.length)
         {
            _loc3_ = FIELDS[_loc4_];
            if(_loc3_.showIntype.indexOf(param1.type) > -1 || _loc3_.showIntype.indexOf(0) > -1)
            {
            }
            _loc2_[_loc3_.label] = _loc3_.v;
            _loc4_++;
         }
         return _loc2_;
      }
      
      public static function getField(param1:String) : Object
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < FIELDS.length)
         {
            _loc2_ = FIELDS[_loc3_];
            if(_loc2_.label == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public static function hasDes(param1:String) : String
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < FIELDS.length)
         {
            _loc2_ = FIELDS[_loc3_];
            if(_loc2_.label == param1)
            {
               return _loc2_.des;
            }
            _loc3_++;
         }
         return null;
      }
   }
}

