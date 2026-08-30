.class public final synthetic Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$$ExternalSyntheticLambda0;->$r8$classId:I

    iput-object p1, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    iput-object p2, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 16

    move-object/from16 v0, p0

    iget v1, v0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$$ExternalSyntheticLambda0;->$r8$classId:I

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_e

    :pswitch_0
    iget-object v1, v0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast v1, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent;

    iget-object v0, v0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    check-cast v0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;

    .line 1
    iget-object v2, v1, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent;->mTexture:Lcom/motorola/camera/ui/widgets/gl/textures/HistogramTexture;

    const/4 v3, 0x1

    if-eqz v2, :cond_f

    .line 2
    iget-object v2, v0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mYBuff:[B

    .line 3
    iget v4, v0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mWidth:I

    .line 4
    sget-object v5, Lcom/motorola/camera/settings/SettingsManager;->HISTOGRAM_STYLE_RGB:Lcom/motorola/camera/settings/SettingsManager$Key;

    invoke-static {v5}, Lcom/motorola/camera/settings/SettingsManager;->get(Lcom/motorola/camera/settings/SettingsManager$Key;)Lcom/motorola/camera/settings/Setting;

    move-result-object v5

    .line 5
    iget-object v5, v5, Lcom/motorola/camera/settings/Setting;->mValue:Ljava/lang/Object;

    .line 6
    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    const/16 v6, 0x80

    const/4 v7, 0x0

    if-eqz v5, :cond_a

    .line 7
    iget-object v5, v0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mUVBuff:[B

    if-nez v5, :cond_0

    const-string v0, "HistogramComponent"

    const-string/jumbo v2, "uv buffer is null."

    .line 8
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    goto/16 :goto_b

    .line 9
    :cond_0
    iget v0, v0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mHeight:I

    mul-int/2addr v0, v4

    .line 10
    div-int/lit8 v0, v0, 0x8

    div-int/lit8 v0, v0, 0x8

    .line 11
    new-array v8, v0, [I

    .line 12
    new-array v9, v0, [I

    .line 13
    new-array v10, v0, [I

    const/4 v11, -0x1

    move v12, v7

    .line 14
    :goto_0
    array-length v13, v2

    if-ge v12, v13, :cond_5

    .line 15
    aget-byte v13, v2, v12

    if-lez v13, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit16 v13, v13, 0x100

    .line 16
    :goto_1
    div-int v14, v12, v4

    div-int/lit8 v14, v14, 0x2

    rem-int v15, v12, v4

    add-int/2addr v15, v14

    .line 17
    rem-int/lit8 v14, v15, 0x2

    if-ne v14, v3, :cond_2

    add-int/lit8 v15, v15, -0x1

    .line 18
    :cond_2
    aget-byte v14, v5, v15

    if-lez v14, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit16 v14, v14, 0x100

    :goto_2
    add-int/lit8 v15, v15, 0x1

    .line 19
    aget-byte v15, v5, v15

    if-lez v15, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit16 v15, v15, 0x100

    :goto_3
    add-int/2addr v11, v3

    sub-int/2addr v15, v6

    mul-int/lit16 v3, v15, 0x168

    shr-int/lit8 v3, v3, 0x8

    add-int/2addr v3, v13

    .line 20
    aput v3, v8, v11

    sub-int/2addr v14, v6

    mul-int/lit8 v3, v14, 0x58

    mul-int/lit16 v15, v15, 0xb8

    add-int/2addr v15, v3

    shr-int/lit8 v3, v15, 0x8

    sub-int v3, v13, v3

    .line 21
    aput v3, v9, v11

    mul-int/lit16 v14, v14, 0x1c7

    shr-int/lit8 v3, v14, 0x8

    add-int/2addr v13, v3

    .line 22
    aput v13, v10, v11

    add-int/lit8 v12, v12, 0x8

    const/4 v3, 0x1

    goto :goto_0

    :cond_5
    const/16 v2, 0x180

    new-array v3, v2, [I

    move v4, v7

    :goto_4
    if-ge v4, v2, :cond_6

    .line 23
    aput v7, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_6
    move v2, v7

    :goto_5
    if-ge v2, v0, :cond_7

    .line 24
    aget v4, v8, v2

    invoke-virtual {v1, v4, v7, v3}, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent;->countPixel(II[I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_7
    move v2, v7

    :goto_6
    if-ge v2, v0, :cond_8

    .line 25
    aget v4, v9, v2

    invoke-virtual {v1, v4, v6, v3}, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent;->countPixel(II[I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_8
    :goto_7
    if-ge v7, v0, :cond_9

    .line 26
    aget v2, v10, v7

    const/16 v4, 0x100

    invoke-virtual {v1, v2, v4, v3}, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent;->countPixel(II[I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_9
    move-object v0, v3

    goto :goto_b

    :cond_a
    new-array v0, v6, [I

    move v3, v7

    :goto_8
    if-ge v3, v6, :cond_b

    .line 27
    aput v7, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_b
    move v3, v7

    .line 28
    :goto_9
    array-length v4, v2

    if-ge v3, v4, :cond_d

    .line 29
    aget-byte v4, v2, v3

    if-lez v4, :cond_c

    goto :goto_a

    :cond_c
    add-int/lit16 v4, v4, 0x100

    :goto_a
    invoke-virtual {v1, v4, v7, v0}, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent;->countPixel(II[I)V

    add-int/lit8 v3, v3, 0x8

    goto :goto_9

    :cond_d
    :goto_b
    if-nez v0, :cond_e

    const/4 v2, 0x1

    .line 30
    iput-boolean v2, v1, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent;->mInIdle:Z

    goto :goto_d

    .line 31
    :cond_e
    iget-object v2, v1, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent;->mTexture:Lcom/motorola/camera/ui/widgets/gl/textures/HistogramTexture;

    .line 32
    monitor-enter v2

    .line 33
    :try_start_0
    iput-object v0, v2, Lcom/motorola/camera/ui/widgets/gl/textures/HistogramTexture;->mDataList:[I

    .line 34
    invoke-virtual {v2}, Lcom/motorola/camera/ui/widgets/gl/textures/HistogramTexture;->updateHistogram()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    monitor-exit v2

    const/4 v0, 0x1

    goto :goto_c

    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0

    :cond_f
    move v0, v3

    .line 36
    :goto_c
    iput-boolean v0, v1, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent;->mInIdle:Z

    :goto_d
    return-void

    .line 37
    :goto_e
    iget-object v1, v0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    check-cast v1, Lcom/motorola/camera/device/callables/CreateCaptureSessionCallable$2;

    iget-object v0, v0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    check-cast v0, Lcom/motorola/camera/mcf/McfCallbackAutoCapture;

    .line 38
    iget-object v1, v1, Lcom/motorola/camera/device/callables/CreateCaptureSessionCallable$2;->this$0:Lcom/motorola/camera/device/callables/CreateCaptureSessionCallable;

    .line 39
    iget-object v1, v1, Lcom/motorola/camera/device/callables/CreateCaptureSessionCallable;->mCreateCaptureSessionListener:Lcom/motorola/camera/device/callables/CreateCaptureSessionListener;

    .line 40
    check-cast v1, Lcom/motorola/camera/fsm/camera/states/runnables/CreateCaptureSessionRunnable$1;

    .line 41
    iget-object v1, v1, Lcom/motorola/camera/fsm/camera/states/runnables/CreateCaptureSessionRunnable$1;->this$0:Lcom/motorola/camera/fsm/camera/states/runnables/CreateCaptureSessionRunnable;

    .line 42
    iget-object v1, v1, Lcom/motorola/camera/fsm/camera/CameraRunnable;->mFsmContext:Lcom/motorola/camera/fsm/camera/FsmContext;

    .line 43
    sget-object v2, Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;->MCF:Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;

    .line 44
    invoke-virtual {v1, v2}, Lcom/motorola/camera/fsm/camera/FsmContext;->getSubStateMachine(Lcom/motorola/camera/fsm/camera/FsmContext$SubStateMachineType;)Lcom/motorola/camera/fsm/camera/subfsms/SubStateMachine;

    move-result-object v1

    check-cast v1, Lcom/motorola/camera/fsm/camera/subfsms/McfStateMachine;

    .line 45
    monitor-enter v1

    .line 46
    :try_start_1
    iget-object v2, v1, Lcom/motorola/camera/fsm/camera/subfsms/SubStateMachine;->mStateListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 47
    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/motorola/camera/fsm/camera/subfsms/McfStateMachine$McfStateAdapter;

    invoke-virtual {v3, v0}, Lcom/motorola/camera/fsm/camera/subfsms/McfStateMachine$McfStateAdapter;->onAutoCapture(Lcom/motorola/camera/mcf/McfCallbackAutoCapture;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_f

    .line 48
    :cond_10
    monitor-exit v1

    return-void

    :catchall_1
    move-exception v0

    monitor-exit v1

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
