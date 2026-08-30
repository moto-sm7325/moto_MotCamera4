.class public final synthetic Lcom/motorola/camera/fsm/camera/CameraFsm$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Ljava/lang/Object;

.field public final synthetic f$2:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p4, p0, Lcom/motorola/camera/fsm/camera/CameraFsm$$ExternalSyntheticLambda2;->$r8$classId:I

    iput-object p1, p0, Lcom/motorola/camera/fsm/camera/CameraFsm$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    iput-object p2, p0, Lcom/motorola/camera/fsm/camera/CameraFsm$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Object;

    iput-object p3, p0, Lcom/motorola/camera/fsm/camera/CameraFsm$$ExternalSyntheticLambda2;->f$2:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    iget v0, p0, Lcom/motorola/camera/fsm/camera/CameraFsm$$ExternalSyntheticLambda2;->$r8$classId:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    iget-object v0, p0, Lcom/motorola/camera/fsm/camera/CameraFsm$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/motorola/camera/fsm/camera/CameraFsm;

    iget-object v2, p0, Lcom/motorola/camera/fsm/camera/CameraFsm$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Object;

    check-cast v2, Lcom/motorola/camera/fsm/camera/iFsmBuilder;

    iget-object p0, p0, Lcom/motorola/camera/fsm/camera/CameraFsm$$ExternalSyntheticLambda2;->f$2:Ljava/lang/Object;

    check-cast p0, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;

    .line 1
    iget-object v3, v0, Lcom/motorola/camera/fsm/camera/CameraFsm;->mCameraFsm:Lcom/motorola/camera/fsm/Fsm;

    .line 2
    iget-object v3, v3, Lcom/motorola/camera/fsm/Fsm;->mFsmContext:Ljava/lang/Object;

    .line 3
    check-cast v3, Lcom/motorola/camera/fsm/camera/FsmContext;

    .line 4
    iget-object v4, v3, Lcom/motorola/camera/fsm/camera/FsmContext;->mSubStateMachineMap:Ljava/util/LinkedHashMap;

    sget-object v5, Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;->AUTO_FOCUS:Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;

    new-instance v6, Lcom/motorola/camera/fsm/camera/subfsms/AutoFocusStateMachine;

    invoke-direct {v6}, Lcom/motorola/camera/fsm/camera/subfsms/AutoFocusStateMachine;-><init>()V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    iget-object v4, v3, Lcom/motorola/camera/fsm/camera/FsmContext;->mSubStateMachineMap:Ljava/util/LinkedHashMap;

    sget-object v5, Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;->ENV_INFO:Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;

    new-instance v6, Lcom/motorola/camera/fsm/camera/subfsms/EnvInfoStateMachine;

    invoke-direct {v6}, Lcom/motorola/camera/fsm/camera/subfsms/EnvInfoStateMachine;-><init>()V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    iget-object v4, v3, Lcom/motorola/camera/fsm/camera/FsmContext;->mSubStateMachineMap:Ljava/util/LinkedHashMap;

    sget-object v5, Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;->EXPOSURE:Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;

    new-instance v6, Lcom/motorola/camera/fsm/camera/subfsms/ExposureStateMachine;

    invoke-direct {v6}, Lcom/motorola/camera/fsm/camera/subfsms/ExposureStateMachine;-><init>()V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    iget-object v4, v3, Lcom/motorola/camera/fsm/camera/FsmContext;->mSubStateMachineMap:Ljava/util/LinkedHashMap;

    sget-object v5, Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;->MULTISHOT:Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;

    new-instance v6, Lcom/motorola/camera/fsm/camera/subfsms/MultiShotStateMachine;

    invoke-direct {v6}, Lcom/motorola/camera/fsm/camera/subfsms/MultiShotStateMachine;-><init>()V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    iget-object v4, v3, Lcom/motorola/camera/fsm/camera/FsmContext;->mSubStateMachineMap:Ljava/util/LinkedHashMap;

    sget-object v5, Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;->ROI:Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;

    new-instance v6, Lcom/motorola/camera/fsm/camera/subfsms/RoiStateMachine;

    invoke-direct {v6}, Lcom/motorola/camera/fsm/camera/subfsms/RoiStateMachine;-><init>()V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    iget-object v4, v3, Lcom/motorola/camera/fsm/camera/FsmContext;->mSubStateMachineMap:Ljava/util/LinkedHashMap;

    sget-object v5, Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;->ZOOM:Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;

    new-instance v6, Lcom/motorola/camera/fsm/camera/subfsms/ZoomStateMachine;

    invoke-direct {v6}, Lcom/motorola/camera/fsm/camera/subfsms/ZoomStateMachine;-><init>()V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    iget-object v4, v3, Lcom/motorola/camera/fsm/camera/FsmContext;->mSubStateMachineMap:Ljava/util/LinkedHashMap;

    sget-object v5, Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;->FACE_DETECT:Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;

    new-instance v6, Lcom/motorola/camera/fsm/camera/subfsms/FaceDetectStateMachine;

    invoke-direct {v6}, Lcom/motorola/camera/fsm/camera/subfsms/FaceDetectStateMachine;-><init>()V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    iget-object v4, v3, Lcom/motorola/camera/fsm/camera/FsmContext;->mSubStateMachineMap:Ljava/util/LinkedHashMap;

    sget-object v5, Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;->MCF:Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;

    new-instance v6, Lcom/motorola/camera/fsm/camera/subfsms/McfStateMachine;

    invoke-direct {v6}, Lcom/motorola/camera/fsm/camera/subfsms/McfStateMachine;-><init>()V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    iget-object v4, v3, Lcom/motorola/camera/fsm/camera/FsmContext;->mSubStateMachineMap:Ljava/util/LinkedHashMap;

    sget-object v5, Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;->MCF_ML:Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;

    new-instance v6, Lcom/motorola/camera/fsm/camera/subfsms/McfMlStateMachine;

    invoke-direct {v6}, Lcom/motorola/camera/fsm/camera/subfsms/McfMlStateMachine;-><init>()V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    iget-object v4, v3, Lcom/motorola/camera/fsm/camera/FsmContext;->mSubStateMachineMap:Ljava/util/LinkedHashMap;

    sget-object v5, Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;->MULTI_CAMERA:Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;

    new-instance v6, Lcom/motorola/camera/fsm/camera/subfsms/MultiCameraStateMachine;

    invoke-direct {v6}, Lcom/motorola/camera/fsm/camera/subfsms/MultiCameraStateMachine;-><init>()V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    sget-boolean v4, Lcom/motorola/camera/fsm/camera/subfsms/TorchControlStateMachine;->mEnable:Z

    if-eqz v4, :cond_0

    .line 15
    iget-object v4, v3, Lcom/motorola/camera/fsm/camera/FsmContext;->mSubStateMachineMap:Ljava/util/LinkedHashMap;

    sget-object v5, Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;->TORCH_CONTROL:Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;

    new-instance v6, Lcom/motorola/camera/fsm/camera/subfsms/TorchControlStateMachine;

    invoke-direct {v6}, Lcom/motorola/camera/fsm/camera/subfsms/TorchControlStateMachine;-><init>()V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    :cond_0
    invoke-static {}, Lcom/motorola/camera/instrumentreport/DeveloperMenu;->isMenuEnabled()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 17
    iget-object v4, v3, Lcom/motorola/camera/fsm/camera/FsmContext;->mSubStateMachineMap:Ljava/util/LinkedHashMap;

    sget-object v5, Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;->DEBUG:Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;

    new-instance v6, Lcom/motorola/camera/fsm/camera/subfsms/DebugStateMachine;

    invoke-direct {v6}, Lcom/motorola/camera/fsm/camera/subfsms/DebugStateMachine;-><init>()V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    :cond_1
    invoke-static {}, Lcom/motorola/camera/fsm/camera/FsmContext$BundleType;->values()[Lcom/motorola/camera/fsm/camera/FsmContext$BundleType;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v5, :cond_2

    aget-object v8, v4, v7

    .line 19
    iget-object v9, v3, Lcom/motorola/camera/fsm/camera/FsmContext;->mBundles:Ljava/util/HashMap;

    new-instance v10, Landroid/os/Bundle;

    invoke-direct {v10}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v9, v8, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 20
    :cond_2
    check-cast v2, Lcom/motorola/camera/fsm/camera/states/CameraFsmFactory$$ExternalSyntheticLambda0;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/Main;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/Main;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 22
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/ErrorState;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/ErrorState;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 23
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/CameraInit;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/CameraInit;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 24
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/CameraModeSwitch;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/CameraModeSwitch;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 25
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/SingleShotStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/SingleShotStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 26
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/Zoom;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/Zoom;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 27
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/SettingsStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/SettingsStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 28
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/FirstUseStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/FirstUseStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 29
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/MultiShotStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/MultiShotStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 30
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/RoiStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/RoiStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 31
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/ExposureStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/ExposureStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 32
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/modes/PhotoStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/modes/PhotoStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 33
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/modes/ProPhotoStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/modes/ProPhotoStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 34
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/modes/VideoStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/modes/VideoStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 35
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/modes/PanoStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/modes/PanoStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 36
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/PanoShotStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/PanoShotStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 37
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/modes/WideSelfieStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/modes/WideSelfieStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 38
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/WideSelfieShotStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/WideSelfieShotStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 39
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/ControlPanelStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/ControlPanelStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 40
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/HistoryState;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/HistoryState;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 41
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/AlwaysAwareStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/AlwaysAwareStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 42
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/SmartCameraStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/SmartCameraStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 43
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/modes/CinemagraphModeStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/modes/CinemagraphModeStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 44
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/GalleryStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/GalleryStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 45
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/BokehStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/BokehStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 46
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/OnlineHelpStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/OnlineHelpStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 47
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/SceneDetectionStates;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/SceneDetectionStates;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 48
    new-instance v2, Lcom/motorola/camera/fsm/camera/states/SpotColorState;

    invoke-direct {v2}, Lcom/motorola/camera/fsm/camera/states/SpotColorState;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->buildState(Lcom/motorola/camera/fsm/camera/states/iCameraState;)V

    .line 49
    iget-object v2, v0, Lcom/motorola/camera/fsm/camera/CameraFsm;->mDelayStates:Ljava/util/EnumMap;

    .line 50
    iget-object p0, p0, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->mDelayStates:Ljava/util/EnumMap;

    .line 51
    invoke-virtual {v2, p0}, Ljava/util/EnumMap;->putAll(Ljava/util/Map;)V

    const/4 p0, 0x1

    new-array v2, p0, [Lcom/motorola/camera/fsm/camera/StateKey$Key;

    .line 52
    sget-object v3, Lcom/motorola/camera/fsm/camera/StateKey$Key;->RESET:Lcom/motorola/camera/fsm/camera/StateKey$Key;

    aput-object v3, v2, v6

    new-array v3, p0, [Lcom/motorola/camera/fsm/camera/StateKey$Key;

    .line 53
    invoke-static {v2, v6, v3, v6, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 54
    iget-object v2, v0, Lcom/motorola/camera/fsm/camera/CameraFsm;->mDelayStates:Ljava/util/EnumMap;

    aget-object v3, v3, v6

    invoke-virtual {v2, v3}, Ljava/util/EnumMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/motorola/camera/fsm/camera/states/iCameraState;

    if-eqz v2, :cond_3

    .line 55
    new-instance v3, Lcom/motorola/camera/fsm/camera/CameraFsm$1;

    invoke-direct {v3, v1}, Lcom/motorola/camera/fsm/camera/CameraFsm$1;-><init>(Lcom/motorola/camera/fsm/camera/iFsmBuilder;)V

    .line 56
    invoke-interface {v2, v3}, Lcom/motorola/camera/fsm/camera/states/iCameraState;->configure(Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;)V

    .line 57
    iget-object v2, v3, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->mStates:Ljava/util/LinkedHashSet;

    .line 58
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/motorola/camera/fsm/camera/CameraState;

    iget-object v4, v0, Lcom/motorola/camera/fsm/camera/CameraFsm;->mCameraFsm:Lcom/motorola/camera/fsm/Fsm;

    invoke-virtual {v4, v3}, Lcom/motorola/camera/fsm/Fsm;->addState(Lcom/motorola/camera/fsm/State;)V

    goto :goto_1

    :cond_3
    new-array v2, p0, [Lcom/motorola/camera/fsm/camera/StateKey$Key;

    .line 59
    sget-object v3, Lcom/motorola/camera/fsm/camera/StateKey$Key;->MODE:Lcom/motorola/camera/fsm/camera/StateKey$Key;

    aput-object v3, v2, v6

    new-array v3, p0, [Lcom/motorola/camera/fsm/camera/StateKey$Key;

    .line 60
    invoke-static {v2, v6, v3, v6, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 61
    iget-object v2, v0, Lcom/motorola/camera/fsm/camera/CameraFsm;->mDelayStates:Ljava/util/EnumMap;

    aget-object v3, v3, v6

    invoke-virtual {v2, v3}, Ljava/util/EnumMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/motorola/camera/fsm/camera/states/iCameraState;

    if-eqz v2, :cond_4

    .line 62
    new-instance v3, Lcom/motorola/camera/fsm/camera/CameraFsm$1;

    invoke-direct {v3, v1}, Lcom/motorola/camera/fsm/camera/CameraFsm$1;-><init>(Lcom/motorola/camera/fsm/camera/iFsmBuilder;)V

    .line 63
    invoke-interface {v2, v3}, Lcom/motorola/camera/fsm/camera/states/iCameraState;->configure(Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;)V

    .line 64
    iget-object v2, v3, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->mStates:Ljava/util/LinkedHashSet;

    .line 65
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/motorola/camera/fsm/camera/CameraState;

    iget-object v4, v0, Lcom/motorola/camera/fsm/camera/CameraFsm;->mCameraFsm:Lcom/motorola/camera/fsm/Fsm;

    invoke-virtual {v4, v3}, Lcom/motorola/camera/fsm/Fsm;->addState(Lcom/motorola/camera/fsm/State;)V

    goto :goto_2

    :cond_4
    new-array v2, p0, [Lcom/motorola/camera/fsm/camera/StateKey$Key;

    .line 66
    sget-object v3, Lcom/motorola/camera/fsm/camera/StateKey$Key;->SINGLE:Lcom/motorola/camera/fsm/camera/StateKey$Key;

    aput-object v3, v2, v6

    new-array v3, p0, [Lcom/motorola/camera/fsm/camera/StateKey$Key;

    .line 67
    invoke-static {v2, v6, v3, v6, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 68
    iget-object p0, v0, Lcom/motorola/camera/fsm/camera/CameraFsm;->mDelayStates:Ljava/util/EnumMap;

    aget-object v2, v3, v6

    invoke-virtual {p0, v2}, Ljava/util/EnumMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/camera/fsm/camera/states/iCameraState;

    if-eqz p0, :cond_5

    .line 69
    new-instance v2, Lcom/motorola/camera/fsm/camera/CameraFsm$1;

    invoke-direct {v2, v1}, Lcom/motorola/camera/fsm/camera/CameraFsm$1;-><init>(Lcom/motorola/camera/fsm/camera/iFsmBuilder;)V

    .line 70
    invoke-interface {p0, v2}, Lcom/motorola/camera/fsm/camera/states/iCameraState;->configure(Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;)V

    .line 71
    iget-object p0, v2, Lcom/motorola/camera/fsm/camera/CameraFsm$Builder;->mStates:Ljava/util/LinkedHashSet;

    .line 72
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/camera/fsm/camera/CameraState;

    iget-object v2, v0, Lcom/motorola/camera/fsm/camera/CameraFsm;->mCameraFsm:Lcom/motorola/camera/fsm/Fsm;

    invoke-virtual {v2, v1}, Lcom/motorola/camera/fsm/Fsm;->addState(Lcom/motorola/camera/fsm/State;)V

    goto :goto_3

    :cond_5
    return-void

    .line 73
    :goto_4
    iget-object v0, p0, Lcom/motorola/camera/fsm/camera/CameraFsm$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    check-cast v0, Lcom/motorola/camera/ui/controls_2020/capturebar/shutter/CaptureBarShutterTouchHandler;

    iget-object p0, p0, Lcom/motorola/camera/fsm/camera/CameraFsm$$ExternalSyntheticLambda2;->f$2:Ljava/lang/Object;

    check-cast p0, Landroid/view/MotionEvent;

    const-string/jumbo v2, "this$0"

    .line 74
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    iget-object v2, v0, Lcom/motorola/camera/ui/controls_2020/capturebar/shutter/CaptureBarShutterTouchHandler;->actionMap:Ljava/util/Map;

    iget-object v3, v0, Lcom/motorola/camera/ui/controls_2020/capturebar/shutter/CaptureBarShutterTouchHandler;->shutter:Lcom/motorola/camera/ui/controls_2020/capturebar/shutter/ShutterButton;

    invoke-virtual {v3}, Lcom/motorola/camera/ui/controls_2020/capturebar/shutter/ShutterButton;->getShutterState()Lcom/motorola/camera/ui/controls_2020/capturebar/shutter/ShutterButton$ShutterState;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    if-eqz v2, :cond_6

    .line 76
    sget-object v3, Lcom/motorola/camera/ui/controls_2020/capturebar/shutter/ShutterEventAction$EventType;->CANCEL:Lcom/motorola/camera/ui/controls_2020/capturebar/shutter/ShutterEventAction$EventType;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/motorola/camera/ui/controls_2020/capturebar/shutter/ShutterEventAction;

    if-eqz v3, :cond_6

    .line 77
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v4

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v6

    iget-object v8, v0, Lcom/motorola/camera/ui/controls_2020/capturebar/shutter/CaptureBarShutterTouchHandler;->eventListener:Lcom/motorola/camera/EventListener;

    invoke-virtual/range {v3 .. v8}, Lcom/motorola/camera/ui/controls_2020/capturebar/shutter/ShutterEventAction;->execute(JJLcom/motorola/camera/EventListener;)V

    .line 78
    :cond_6
    iput-object v1, v0, Lcom/motorola/camera/ui/controls_2020/capturebar/shutter/CaptureBarShutterTouchHandler;->downEvent:Landroid/view/MotionEvent;

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
