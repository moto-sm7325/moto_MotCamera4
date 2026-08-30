.class public final Lcom/motorola/camera/service/BgJobService;
.super Landroid/app/Service;
.source "BgJobService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/camera/service/BgJobService$MessageHandler;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBgJobService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BgJobService.kt\ncom/motorola/camera/service/BgJobService\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,512:1\n1043#2:513\n1849#2:514\n1849#2,2:515\n1850#2:517\n1849#2,2:518\n1#3:520\n*S KotlinDebug\n*F\n+ 1 BgJobService.kt\ncom/motorola/camera/service/BgJobService\n*L\n157#1:513\n159#1:514\n243#1:515,2\n159#1:517\n298#1:518,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {}
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001:\u0001\u0004B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003\u00a8\u0006\u0005"
    }
    d2 = {
        "Lcom/motorola/camera/service/BgJobService;",
        "Landroid/app/Service;",
        "<init>",
        "()V",
        "MessageHandler",
        "MotCamera4-v9.0.30.78_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x6,
        0x0
    }
.end annotation


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public final messenger:Landroid/os/Messenger;

.field public final responseMap:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/motorola/camera/background/common/TaskId;",
            "Landroid/os/Messenger;",
            ">;"
        }
    .end annotation
.end field

.field public final saveListener:Lcom/motorola/camera/service/BgJobService$saveListener$1;

.field public final subTaskCount:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/motorola/camera/background/common/TaskId;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/motorola/camera/service/BgJobService;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 2
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/camera/service/BgJobService;->responseMap:Ljava/util/LinkedHashMap;

    .line 3
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/camera/service/BgJobService;->subTaskCount:Ljava/util/LinkedHashMap;

    .line 4
    new-instance v0, Landroid/os/Messenger;

    new-instance v1, Lcom/motorola/camera/service/BgJobService$MessageHandler;

    invoke-direct {v1, p0}, Lcom/motorola/camera/service/BgJobService$MessageHandler;-><init>(Lcom/motorola/camera/service/BgJobService;)V

    invoke-direct {v0, v1}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/motorola/camera/service/BgJobService;->messenger:Landroid/os/Messenger;

    .line 5
    new-instance v0, Lcom/motorola/camera/service/BgJobService$saveListener$1;

    invoke-direct {v0, p0}, Lcom/motorola/camera/service/BgJobService$saveListener$1;-><init>(Lcom/motorola/camera/service/BgJobService;)V

    iput-object v0, p0, Lcom/motorola/camera/service/BgJobService;->saveListener:Lcom/motorola/camera/service/BgJobService$saveListener$1;

    return-void
.end method

.method public static final handleSaveJob$lambda-3(ILcom/motorola/camera/service/BgJobService;Landroid/os/Bundle;)V
    .locals 32

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    const-string/jumbo v4, "this$0"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "$data"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/16 v8, 0x64

    if-eq v1, v8, :cond_5

    const/16 v8, 0xc8

    if-eq v1, v8, :cond_1

    const/16 v4, 0x12c

    if-eq v1, v4, :cond_0

    goto/16 :goto_1e

    .line 1
    :cond_0
    invoke-virtual/range {p1 .. p2}, Lcom/motorola/camera/service/BgJobService;->cancelSaveImage(Landroid/os/Bundle;)V

    goto/16 :goto_1e

    :cond_1
    const-string v1, "data.taskID"

    const-string v8, "ERROR_CASE"

    const-string v9, "URI"

    const-string v10, "FILE_NAME"

    const-string v11, "DATE_TYPE"

    const-string v12, "Failed to save Image "

    const-string/jumbo v13, "task_id"

    .line 2
    invoke-virtual/range {p1 .. p2}, Lcom/motorola/camera/service/BgJobService;->isValidData(Landroid/os/Bundle;)Z

    move-result v14

    const-string v15, "BgJobService"

    if-nez v14, :cond_2

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Duplicate job. Job will be ignored. Data received:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    invoke-virtual/range {p1 .. p2}, Lcom/motorola/camera/service/BgJobService;->cancelSaveImage(Landroid/os/Bundle;)V

    goto/16 :goto_1e

    .line 5
    :cond_2
    :try_start_0
    invoke-virtual/range {p1 .. p2}, Lcom/motorola/camera/service/BgJobService;->getTaskID(Landroid/os/Bundle;)Lcom/motorola/camera/background/common/TaskId;

    move-result-object v14

    if-eqz v14, :cond_3

    iget-object v4, v2, Lcom/motorola/camera/service/BgJobService;->subTaskCount:Ljava/util/LinkedHashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v14, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "applicationContext"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v4, v3}, Lcom/motorola/camera/service/BgJobService;->retrieveCaptureData(Landroid/content/Context;Landroid/os/Bundle;)Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    move-result-object v4

    .line 7
    iget-object v5, v4, Lcom/motorola/camera/capturedmediadata/CapturedMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    if-eqz v5, :cond_4

    .line 8
    check-cast v5, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;

    sget-object v14, Lcom/motorola/camera/mcf/Mcf$InstanceType;->NORMAL:Lcom/motorola/camera/mcf/Mcf$InstanceType;

    iput-object v14, v5, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mInstanceType:Lcom/motorola/camera/mcf/Mcf$InstanceType;

    .line 9
    invoke-virtual {v2, v4, v3}, Lcom/motorola/camera/service/BgJobService;->addMetadataToJpeg(Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;Landroid/os/Bundle;)V

    .line 10
    invoke-static {v4}, Lcom/motorola/camera/saving/SaveImageService;->saveImage(Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;)V

    goto/16 :goto_1e

    .line 11
    :cond_4
    new-instance v4, Ljava/lang/NullPointerException;

    const-string v5, "null cannot be cast to non-null type com.motorola.camera.fsm.camera.record.ImageCaptureRecord"

    invoke-direct {v4, v5}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    move-object v4, v0

    .line 12
    invoke-static {v15, v12, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-array v4, v6, [B

    .line 13
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 14
    monitor-enter v4

    .line 15
    :try_start_1
    invoke-virtual {v5, v11, v6}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 16
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 17
    monitor-enter v4

    const/4 v6, 0x0

    .line 18
    :try_start_2
    invoke-virtual {v5, v10, v6}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 20
    monitor-enter v4

    .line 21
    :try_start_3
    invoke-virtual {v5, v9, v6}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 22
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 23
    monitor-enter v4

    .line 24
    :try_start_4
    invoke-virtual {v5, v3}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 25
    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 26
    monitor-enter v4

    .line 27
    :try_start_5
    invoke-virtual {v5, v8, v7}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 28
    monitor-exit v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 29
    iget-object v3, v2, Lcom/motorola/camera/service/BgJobService;->responseMap:Ljava/util/LinkedHashMap;

    .line 30
    monitor-enter v4

    .line 31
    :try_start_6
    invoke-virtual {v5, v13}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v6

    monitor-exit v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 32
    check-cast v6, Lcom/motorola/camera/background/common/TaskId;

    .line 33
    invoke-virtual {v3, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Messenger;

    if-eqz v3, :cond_18

    .line 34
    monitor-enter v4

    .line 35
    :try_start_7
    invoke-virtual {v5, v13}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    monitor-exit v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 36
    check-cast v5, Lcom/motorola/camera/background/common/TaskId;

    .line 37
    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x6

    .line 38
    invoke-virtual {v2, v1, v5}, Lcom/motorola/camera/service/BgJobService;->getResponseMessage(ILcom/motorola/camera/background/common/TaskId;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    goto/16 :goto_1e

    :catchall_0
    move-exception v0

    move-object v1, v0

    .line 39
    :try_start_8
    monitor-exit v4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    throw v1

    :catchall_1
    move-exception v0

    move-object v1, v0

    .line 40
    :try_start_9
    monitor-exit v4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    throw v1

    :catchall_2
    move-exception v0

    move-object v1, v0

    .line 41
    :try_start_a
    monitor-exit v4
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    throw v1

    :catchall_3
    move-exception v0

    move-object v1, v0

    .line 42
    :try_start_b
    monitor-exit v4
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    throw v1

    :catchall_4
    move-exception v0

    move-object v1, v0

    .line 43
    :try_start_c
    monitor-exit v4
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    throw v1

    :catchall_5
    move-exception v0

    move-object v1, v0

    .line 44
    :try_start_d
    monitor-exit v4
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    throw v1

    :catchall_6
    move-exception v0

    move-object v1, v0

    .line 45
    :try_start_e
    monitor-exit v4
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    throw v1

    :catch_1
    move-exception v0

    move-object v4, v0

    .line 46
    invoke-static {v15, v12, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-array v4, v6, [B

    .line 47
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 48
    monitor-enter v4

    .line 49
    :try_start_f
    invoke-virtual {v5, v11, v6}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 50
    monitor-exit v4
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_d

    .line 51
    monitor-enter v4

    const/4 v6, 0x0

    .line 52
    :try_start_10
    invoke-virtual {v5, v10, v6}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    monitor-exit v4
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_c

    .line 54
    monitor-enter v4

    .line 55
    :try_start_11
    invoke-virtual {v5, v9, v6}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 56
    monitor-exit v4
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_b

    .line 57
    monitor-enter v4

    .line 58
    :try_start_12
    invoke-virtual {v5, v3}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 59
    monitor-exit v4
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_a

    .line 60
    monitor-enter v4

    .line 61
    :try_start_13
    invoke-virtual {v5, v8, v7}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 62
    monitor-exit v4
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    .line 63
    iget-object v3, v2, Lcom/motorola/camera/service/BgJobService;->responseMap:Ljava/util/LinkedHashMap;

    .line 64
    monitor-enter v4

    .line 65
    :try_start_14
    invoke-virtual {v5, v13}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v6

    monitor-exit v4
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    .line 66
    check-cast v6, Lcom/motorola/camera/background/common/TaskId;

    .line 67
    invoke-virtual {v3, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Messenger;

    if-eqz v3, :cond_18

    .line 68
    monitor-enter v4

    .line 69
    :try_start_15
    invoke-virtual {v5, v13}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    monitor-exit v4
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_7

    .line 70
    check-cast v5, Lcom/motorola/camera/background/common/TaskId;

    .line 71
    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x6

    .line 72
    invoke-virtual {v2, v1, v5}, Lcom/motorola/camera/service/BgJobService;->getResponseMessage(ILcom/motorola/camera/background/common/TaskId;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    goto/16 :goto_1e

    :catchall_7
    move-exception v0

    move-object v1, v0

    .line 73
    :try_start_16
    monitor-exit v4
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_7

    throw v1

    :catchall_8
    move-exception v0

    move-object v1, v0

    .line 74
    :try_start_17
    monitor-exit v4
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_8

    throw v1

    :catchall_9
    move-exception v0

    move-object v1, v0

    .line 75
    :try_start_18
    monitor-exit v4
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_9

    throw v1

    :catchall_a
    move-exception v0

    move-object v1, v0

    .line 76
    :try_start_19
    monitor-exit v4
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_a

    throw v1

    :catchall_b
    move-exception v0

    move-object v1, v0

    .line 77
    :try_start_1a
    monitor-exit v4
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_b

    throw v1

    :catchall_c
    move-exception v0

    move-object v1, v0

    .line 78
    :try_start_1b
    monitor-exit v4
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_c

    throw v1

    :catchall_d
    move-exception v0

    move-object v1, v0

    .line 79
    :try_start_1c
    monitor-exit v4
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_d

    throw v1

    :cond_5
    const-string v1, "data.taskID"

    const-string v4, "ERROR_CASE"

    const-string v5, "URI"

    const-string v8, "FILE_NAME"

    const-string v9, "DATE_TYPE"

    const-string v10, "Failed to save Image: "

    const-string/jumbo v11, "task_id"

    .line 80
    invoke-virtual/range {p1 .. p2}, Lcom/motorola/camera/service/BgJobService;->isValidData(Landroid/os/Bundle;)Z

    move-result v12

    const-string v13, "BgJobService"

    if-nez v12, :cond_6

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Duplicate job. Job will be ignored. Data received: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-virtual/range {p1 .. p2}, Lcom/motorola/camera/service/BgJobService;->cancelSaveImage(Landroid/os/Bundle;)V

    goto/16 :goto_1e

    :cond_6
    :try_start_1d
    const-string v12, "JOB_CONTEXT"
    :try_end_1d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_1d} :catch_22
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_1d} :catch_20

    .line 83
    :try_start_1e
    invoke-virtual {v3, v12}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 84
    sget-object v14, Lcom/motorola/camera/background/provider/BgJobContext;->Companion:Lcom/motorola/camera/background/provider/BgJobContext$Companion;

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v14, v12}, Lcom/motorola/camera/background/provider/BgJobContext$Companion;->parseJobContext(Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v12

    .line 85
    invoke-virtual/range {p1 .. p2}, Lcom/motorola/camera/service/BgJobService;->getTaskID(Landroid/os/Bundle;)Lcom/motorola/camera/background/common/TaskId;

    move-result-object v14
    :try_end_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1e .. :try_end_1e} :catch_21
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_1e} :catch_20

    if-eqz v14, :cond_7

    .line 86
    :try_start_1f
    iget-object v15, v2, Lcom/motorola/camera/service/BgJobService;->subTaskCount:Ljava/util/LinkedHashMap;

    invoke-virtual {v12}, Ljava/util/HashMap;->size()I

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v15, v14, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f .. :try_end_1f} :catch_3
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_1f} :catch_2

    goto :goto_0

    :catch_2
    move-exception v0

    move-object v3, v0

    move-object/from16 v16, v1

    move-object/from16 v18, v4

    move-object/from16 v26, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v29, v10

    move-object/from16 v17, v11

    move-object v1, v13

    goto/16 :goto_1b

    :catch_3
    move-exception v0

    move-object v7, v5

    move-object v6, v8

    move-object v5, v9

    move-object v8, v3

    move-object v9, v4

    move-object v4, v10

    move-object v10, v11

    move-object v3, v0

    move-object v11, v1

    move-object v1, v13

    goto/16 :goto_1d

    .line 87
    :cond_7
    :goto_0
    :try_start_20
    invoke-static {v12}, Lkotlin/collections/MapsKt___MapsKt;->toList(Ljava/util/Map;)Ljava/util/List;

    move-result-object v6

    .line 88
    new-instance v14, Lcom/motorola/camera/service/BgJobService$saveBgProcessImage$$inlined$sortedBy$1;

    invoke-direct {v14}, Lcom/motorola/camera/service/BgJobService$saveBgProcessImage$$inlined$sortedBy$1;-><init>()V

    invoke-static {v6, v14}, Lkotlin/collections/CollectionsKt___CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v6

    .line 89
    invoke-static {}, Lcom/motorola/camera/BurstShotFileUtils;->generateBurstGroupID()Ljava/lang/String;

    move-result-object v14

    .line 90
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v15, 0x0

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_18

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v7, v16

    check-cast v7, Lkotlin/Pair;

    .line 91
    iget-object v7, v7, Lkotlin/Pair;->second:Ljava/lang/Object;

    .line 92
    check-cast v7, Lcom/motorola/camera/background/provider/BgJobContext$JpegContext;

    move-object/from16 p0, v6

    .line 93
    iget-object v6, v7, Lcom/motorola/camera/background/provider/BgJobContext$JpegContext;->jpegFids:Ljava/util/ArrayList;
    :try_end_20
    .catch Ljava/lang/IllegalArgumentException; {:try_start_20 .. :try_end_20} :catch_21
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_20} :catch_20

    move-object/from16 v16, v1

    .line 94
    :try_start_21
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1
    :try_end_21
    .catch Ljava/lang/IllegalArgumentException; {:try_start_21 .. :try_end_21} :catch_1f
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_21} :catch_1e

    move-object/from16 v17, v11

    const/4 v11, 0x5

    if-lt v1, v11, :cond_17

    .line 95
    :try_start_22
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v11, "applicationContext"

    invoke-static {v1, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v1, v3}, Lcom/motorola/camera/service/BgJobService;->retrieveCaptureData(Landroid/content/Context;Landroid/os/Bundle;)Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    move-result-object v1
    :try_end_22
    .catch Ljava/lang/IllegalArgumentException; {:try_start_22 .. :try_end_22} :catch_1b
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_22} :catch_1a

    .line 96
    :try_start_23
    iget-object v11, v1, Lcom/motorola/camera/capturedmediadata/CapturedMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;
    :try_end_23
    .catch Ljava/lang/IllegalArgumentException; {:try_start_23 .. :try_end_23} :catch_19
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_23} :catch_18

    if-eqz v11, :cond_16

    .line 97
    :try_start_24
    check-cast v11, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;
    :try_end_24
    .catch Ljava/lang/IllegalArgumentException; {:try_start_24 .. :try_end_24} :catch_1b
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_24} :catch_1a

    move-object/from16 v18, v4

    .line 98
    :try_start_25
    iget-wide v3, v7, Lcom/motorola/camera/background/provider/BgJobContext$JpegContext;->slot:J

    .line 99
    invoke-static {}, Lcom/motorola/camera/mcf/Mcf$ShotSlot;->values()[Lcom/motorola/camera/mcf/Mcf$ShotSlot;

    move-result-object v7

    long-to-int v3, v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    aget-object v3, v7, v3

    .line 100
    invoke-virtual {v12}, Ljava/util/HashMap;->size()I

    move-result v7
    :try_end_25
    .catch Ljava/lang/IllegalArgumentException; {:try_start_25 .. :try_end_25} :catch_17
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_25} :catch_16

    if-le v7, v4, :cond_9

    .line 101
    :try_start_26
    iput-object v3, v1, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mShotSlot:Lcom/motorola/camera/mcf/Mcf$ShotSlot;

    .line 102
    iget-object v3, v1, Lcom/motorola/camera/capturedmediadata/CapturedMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    .line 103
    iget-object v3, v3, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mShotBundle:Landroid/os/Bundle;

    const-string v7, "ALTERNATE_SHOT"

    invoke-virtual {v3, v7, v4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 104
    iget-object v3, v1, Lcom/motorola/camera/capturedmediadata/CapturedMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    .line 105
    iget-object v3, v3, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mShotBundle:Landroid/os/Bundle;

    const-string v4, "UUID"

    invoke-virtual {v3, v4, v14}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "alternate_shot_index_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    iget-object v4, v1, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mShotSlot:Lcom/motorola/camera/mcf/Mcf$ShotSlot;

    .line 108
    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 109
    iget-object v4, v1, Lcom/motorola/camera/capturedmediadata/CapturedMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    .line 110
    iget-object v4, v4, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mShotBundle:Landroid/os/Bundle;

    add-int/lit8 v7, v15, 0x1

    invoke-virtual {v4, v3, v15}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 111
    iget-object v3, v1, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mShotSlot:Lcom/motorola/camera/mcf/Mcf$ShotSlot;

    .line 112
    sget-object v4, Lcom/motorola/camera/mcf/Mcf$ShotSlot;->DEFAULT:Lcom/motorola/camera/mcf/Mcf$ShotSlot;

    if-eq v3, v4, :cond_8

    const/4 v3, 0x0

    .line 113
    invoke-virtual {v1, v3}, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->setMotionVideoFile(Ljava/io/File;)V
    :try_end_26
    .catch Ljava/lang/IllegalArgumentException; {:try_start_26 .. :try_end_26} :catch_5
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_26} :catch_4

    :cond_8
    move v15, v7

    goto :goto_4

    :catch_4
    move-exception v0

    move-object v1, v0

    goto :goto_2

    :catch_5
    move-exception v0

    move-object v1, v0

    goto :goto_3

    .line 114
    :cond_9
    :try_start_27
    sget-object v4, Lcom/motorola/camera/mcf/Mcf$ShotSlot;->AI_LLS:Lcom/motorola/camera/mcf/Mcf$ShotSlot;
    :try_end_27
    .catch Ljava/lang/IllegalArgumentException; {:try_start_27 .. :try_end_27} :catch_17
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_27} :catch_16

    if-ne v3, v4, :cond_a

    .line 115
    :try_start_28
    sget-object v3, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData$SnapType;->AI_LLS:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData$SnapType;

    .line 116
    iput-object v3, v1, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mSnapType:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData$SnapType;
    :try_end_28
    .catch Ljava/lang/IllegalArgumentException; {:try_start_28 .. :try_end_28} :catch_5
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_28} :catch_4

    goto :goto_4

    .line 117
    :cond_a
    :try_start_29
    sget-object v4, Lcom/motorola/camera/mcf/Mcf$ShotSlot;->AI_IST:Lcom/motorola/camera/mcf/Mcf$ShotSlot;
    :try_end_29
    .catch Ljava/lang/IllegalArgumentException; {:try_start_29 .. :try_end_29} :catch_17
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_29} :catch_16

    if-ne v3, v4, :cond_b

    .line 118
    :try_start_2a
    sget-object v3, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData$SnapType;->AI_IST:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData$SnapType;

    .line 119
    iput-object v3, v1, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mSnapType:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData$SnapType;
    :try_end_2a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2a .. :try_end_2a} :catch_5
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_2a} :catch_4

    goto :goto_4

    .line 120
    :cond_b
    :try_start_2b
    sget-object v4, Lcom/motorola/camera/mcf/Mcf$ShotSlot;->AI_CUD:Lcom/motorola/camera/mcf/Mcf$ShotSlot;
    :try_end_2b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2b .. :try_end_2b} :catch_17
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_2b} :catch_16

    if-ne v3, v4, :cond_c

    .line 121
    :try_start_2c
    sget-object v3, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData$SnapType;->AI_CUD:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData$SnapType;

    .line 122
    iput-object v3, v1, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mSnapType:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData$SnapType;
    :try_end_2c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2c .. :try_end_2c} :catch_5
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_2c} :catch_4

    goto :goto_4

    :goto_2
    move-object v3, v1

    move-object/from16 v26, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object v4, v10

    move-object v1, v13

    goto/16 :goto_1c

    :goto_3
    move-object v3, v1

    move-object/from16 v26, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v29, v10

    move-object v1, v13

    goto/16 :goto_1a

    .line 123
    :cond_c
    :goto_4
    :try_start_2d
    sget-object v3, Lcom/motorola/camera/background/provider/BgJobContext;->Companion:Lcom/motorola/camera/background/provider/BgJobContext$Companion;

    invoke-virtual {v3, v6}, Lcom/motorola/camera/background/provider/BgJobContext$Companion;->parseAlgContext(Ljava/util/ArrayList;)Lcom/motorola/camera/background/provider/BgJobContext$AlgContext;

    move-result-object v3

    .line 124
    iget-object v4, v3, Lcom/motorola/camera/background/provider/BgJobContext$AlgContext;->jpegFids:Ljava/util/ArrayList;

    .line 125
    iget-wide v6, v3, Lcom/motorola/camera/background/provider/BgJobContext$AlgContext;->thumbFid:J

    move-object/from16 v19, v14

    move/from16 v20, v15

    .line 126
    iget-wide v14, v3, Lcom/motorola/camera/background/provider/BgJobContext$AlgContext;->exifFid:J
    :try_end_2d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2d .. :try_end_2d} :catch_17
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_2d} :catch_16

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    .line 127
    :try_start_2e
    iget-wide v8, v3, Lcom/motorola/camera/background/provider/BgJobContext$AlgContext;->makerNoteFid:J
    :try_end_2e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2e .. :try_end_2e} :catch_15
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_2e} :catch_14

    move-object/from16 v24, v12

    move-object/from16 v23, v13

    .line 128
    :try_start_2f
    iget-wide v12, v3, Lcom/motorola/camera/background/provider/BgJobContext$AlgContext;->app6Fid:J
    :try_end_2f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2f .. :try_end_2f} :catch_13
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_2f} :catch_12

    .line 129
    :try_start_30
    iget-wide v2, v3, Lcom/motorola/camera/background/provider/BgJobContext$AlgContext;->auxliaryDataFid:J

    .line 130
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v25
    :try_end_30
    .catch Ljava/lang/IllegalArgumentException; {:try_start_30 .. :try_end_30} :catch_11
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_30} :catch_10

    move-object/from16 v26, v5

    if-nez v25, :cond_15

    const-wide/16 v27, -0x1

    cmp-long v25, v6, v27

    if-eqz v25, :cond_15

    cmp-long v25, v14, v27

    if-eqz v25, :cond_15

    cmp-long v25, v8, v27

    if-eqz v25, :cond_15

    cmp-long v25, v12, v27

    if-eqz v25, :cond_15

    .line 131
    :try_start_31
    sget-object v5, Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract;->Companion:Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract$Companion;
    :try_end_31
    .catch Ljava/lang/IllegalArgumentException; {:try_start_31 .. :try_end_31} :catch_f
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_31} :catch_e

    move-object/from16 v29, v10

    :try_start_32
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v5, v10, v14, v15}, Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract$Companion;->retrieveFileInBuffer(Landroid/content/Context;J)[B

    move-result-object v10

    .line 132
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v14

    invoke-virtual {v5, v14, v8, v9}, Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract$Companion;->retrieveFileInBuffer(Landroid/content/Context;J)[B

    move-result-object v8

    .line 133
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v5, v9, v12, v13}, Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract$Companion;->retrieveFileInBuffer(Landroid/content/Context;J)[B

    move-result-object v5

    if-eqz v8, :cond_14

    if-eqz v5, :cond_14

    .line 134
    invoke-virtual {v1}, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->getByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 135
    new-instance v12, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v13

    .line 136
    invoke-virtual {v9}, Ljava/nio/Buffer;->position()I

    move-result v14

    invoke-virtual {v9}, Ljava/nio/Buffer;->limit()I

    move-result v9

    .line 137
    invoke-direct {v12, v13, v14, v9}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    const/4 v9, 0x0

    .line 138
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v13, Lcom/motorola/camera/background/provider/BgJobContext$JpegFileId;

    .line 139
    iget-wide v13, v13, Lcom/motorola/camera/background/provider/BgJobContext$JpegFileId;->fid:J

    .line 140
    iget-object v9, v11, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mSceneMode:Lcom/motorola/camera/mcf/Mcf$SceneMode;

    invoke-virtual {v9}, Lcom/motorola/camera/mcf/Mcf$SceneMode;->isBokeh()Z

    move-result v9
    :try_end_32
    .catch Ljava/lang/IllegalArgumentException; {:try_start_32 .. :try_end_32} :catch_d
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_32} :catch_c

    if-eqz v9, :cond_f

    .line 141
    :try_start_33
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_e

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/motorola/camera/background/provider/BgJobContext$JpegFileId;

    .line 142
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v25, v9

    .line 143
    iget-object v9, v15, Lcom/motorola/camera/background/provider/BgJobContext$JpegFileId;->category:Ljava/lang/String;

    move-wide/from16 v30, v13

    const-string v13, "RENDER"

    .line 144
    invoke-static {v9, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_d

    .line 145
    iget-wide v13, v15, Lcom/motorola/camera/background/provider/BgJobContext$JpegFileId;->fid:J
    :try_end_33
    .catch Ljava/lang/IllegalArgumentException; {:try_start_33 .. :try_end_33} :catch_7
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_33} :catch_6

    goto :goto_6

    :cond_d
    move-wide/from16 v13, v30

    :goto_6
    move-object/from16 v9, v25

    goto :goto_5

    :cond_e
    move-wide/from16 v30, v13

    goto :goto_9

    :catch_6
    move-exception v0

    move-object v1, v0

    move-object/from16 v2, p1

    move-object v3, v1

    :goto_7
    move-object/from16 v1, v23

    goto/16 :goto_1b

    :catch_7
    move-exception v0

    move-object v1, v0

    move-object/from16 v2, p1

    move-object v3, v1

    :goto_8
    move-object/from16 v1, v23

    goto/16 :goto_1a

    .line 146
    :cond_f
    :goto_9
    :try_start_34
    sget-object v9, Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract;->Companion:Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract$Companion;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v15

    invoke-virtual {v9, v15, v13, v14}, Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract$Companion;->retrieveFileInBuffer(Landroid/content/Context;J)[B

    move-result-object v15

    if-eqz v15, :cond_13

    .line 147
    new-instance v13, Lcom/motorola/camera/photometadata/PhotoMetadata;

    new-instance v14, Ljava/io/ByteArrayInputStream;

    invoke-direct {v14, v15}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v13, v14}, Lcom/motorola/camera/photometadata/PhotoMetadata;-><init>(Ljava/io/InputStream;)V

    .line 148
    new-instance v14, Lcom/motorola/camera/photometadata/PhotoMetadata;

    invoke-direct {v14, v12}, Lcom/motorola/camera/photometadata/PhotoMetadata;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v13, v14}, Lcom/motorola/camera/photometadata/PhotoMetadata;->copyPhotoMetadata(Lcom/motorola/camera/photometadata/PhotoMetadata;)V

    if-eqz v10, :cond_10

    const-string v10, "Exif currently not supported by BgProcessing"
    :try_end_34
    .catch Ljava/lang/IllegalArgumentException; {:try_start_34 .. :try_end_34} :catch_d
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_34} :catch_c

    move-object/from16 v12, v23

    .line 149
    :try_start_35
    invoke-static {v12, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a

    :cond_10
    move-object/from16 v12, v23

    .line 150
    :goto_a
    invoke-virtual {v13, v8}, Lcom/motorola/camera/photometadata/PhotoMetadata;->setMakernoteByteArray([B)V

    .line 151
    invoke-virtual {v13, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->setApp6ByteArray([B)V

    .line 152
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v9, v5, v6, v7}, Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract$Companion;->retrieveFileInBuffer(Landroid/content/Context;J)[B

    move-result-object v5

    if-eqz v5, :cond_11

    .line 153
    invoke-virtual {v13, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->setThumbnailBytes([B)Z

    .line 154
    :cond_11
    invoke-virtual {v13}, Lcom/motorola/camera/photometadata/PhotoMetadata;->saveAttributesToByteArray()[B

    move-result-object v5

    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 155
    iput-object v5, v1, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mByteBuffer:Ljava/nio/ByteBuffer;

    .line 156
    iget-object v5, v11, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mSceneMode:Lcom/motorola/camera/mcf/Mcf$SceneMode;

    invoke-virtual {v5}, Lcom/motorola/camera/mcf/Mcf$SceneMode;->isBokeh()Z

    move-result v5
    :try_end_35
    .catch Ljava/lang/IllegalArgumentException; {:try_start_35 .. :try_end_35} :catch_9
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_35} :catch_8

    if-eqz v5, :cond_12

    cmp-long v5, v2, v27

    if-eqz v5, :cond_12

    move-wide v5, v2

    move-object/from16 v2, p1

    .line 157
    :try_start_36
    invoke-virtual {v2, v5, v6, v4, v11}, Lcom/motorola/camera/service/BgJobService;->loadAuxiliaryData(JLjava/util/ArrayList;Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;)V

    goto :goto_b

    :cond_12
    move-object/from16 v2, p1

    .line 158
    :goto_b
    invoke-static {v1}, Lcom/motorola/camera/saving/SaveImageService;->saveImage(Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;)V

    move-object/from16 v6, p0

    move-object/from16 v3, p2

    move-object v13, v12

    move-object/from16 v1, v16

    move-object/from16 v11, v17

    move-object/from16 v4, v18

    move-object/from16 v14, v19

    move/from16 v15, v20

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    move-object/from16 v12, v24

    move-object/from16 v5, v26

    move-object/from16 v10, v29

    const/4 v7, 0x1

    goto/16 :goto_1

    :catch_8
    move-exception v0

    move-object/from16 v2, p1

    :goto_c
    move-object v3, v0

    move-object v1, v12

    goto/16 :goto_1b

    :catch_9
    move-exception v0

    move-object/from16 v2, p1

    :goto_d
    move-object v3, v0

    move-object v1, v12

    goto/16 :goto_1a

    :cond_13
    move-object/from16 v2, p1

    move-object/from16 v12, v23

    .line 159
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "BG Jpeg is null for shot:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    new-instance v1, Ljava/io/FileNotFoundException;

    const-string v3, "no file to retrieve"

    invoke-direct {v1, v3}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_14
    move-object/from16 v2, p1

    move-object/from16 v12, v23

    .line 161
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "missing meta data: [exif="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", makerNote="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", app6="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v3, 0x5d

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    new-instance v1, Ljava/io/IOException;

    const-string v3, "missing meta data"

    invoke-direct {v1, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_36
    .catch Ljava/lang/IllegalArgumentException; {:try_start_36 .. :try_end_36} :catch_b
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_36} :catch_a

    :catch_a
    move-exception v0

    goto :goto_c

    :catch_b
    move-exception v0

    goto :goto_d

    :catch_c
    move-exception v0

    move-object/from16 v2, p1

    goto :goto_e

    :catch_d
    move-exception v0

    move-object/from16 v2, p1

    goto :goto_f

    :catch_e
    move-exception v0

    move-object/from16 v2, p1

    move-object/from16 v29, v10

    :goto_e
    move-object v3, v0

    goto/16 :goto_7

    :catch_f
    move-exception v0

    move-object/from16 v2, p1

    move-object/from16 v29, v10

    :goto_f
    move-object v3, v0

    goto/16 :goto_8

    :cond_15
    move-object/from16 v2, p1

    move-object/from16 v29, v10

    move-object/from16 v1, v23

    .line 163
    :try_start_37
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "invalid Jpeg file Id(s): [thumbFid="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", exifFid="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", makerNoteFid="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ", app6Fid="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v4, 0x5d

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    new-instance v3, Ljava/io/IOException;

    const-string v4, "invalid Jpeg file Id(s)"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    :catch_10
    move-exception v0

    move-object/from16 v2, p1

    :goto_10
    move-object/from16 v26, v5

    move-object/from16 v29, v10

    move-object/from16 v1, v23

    :goto_11
    move-object v3, v0

    goto/16 :goto_1b

    :catch_11
    move-exception v0

    move-object/from16 v2, p1

    :goto_12
    move-object/from16 v26, v5

    move-object/from16 v29, v10

    move-object/from16 v1, v23

    :goto_13
    move-object v3, v0

    goto/16 :goto_1a

    :catch_12
    move-exception v0

    goto :goto_10

    :catch_13
    move-exception v0

    goto :goto_12

    :catch_14
    move-exception v0

    move-object/from16 v26, v5

    :goto_14
    move-object/from16 v29, v10

    goto :goto_17

    :catch_15
    move-exception v0

    move-object/from16 v26, v5

    :goto_15
    move-object/from16 v29, v10

    goto :goto_19

    :catch_16
    move-exception v0

    :goto_16
    move-object/from16 v26, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v29, v10

    :goto_17
    move-object v1, v13

    goto :goto_11

    :catch_17
    move-exception v0

    :goto_18
    move-object/from16 v26, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v29, v10

    :goto_19
    move-object v1, v13

    goto :goto_13

    :cond_16
    move-object/from16 v18, v4

    move-object/from16 v26, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v29, v10

    move-object v1, v13

    .line 165
    new-instance v3, Ljava/lang/NullPointerException;

    const-string v4, "null cannot be cast to non-null type com.motorola.camera.fsm.camera.record.ImageCaptureRecord"

    invoke-direct {v3, v4}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v3

    :catch_18
    move-exception v0

    move-object/from16 v18, v4

    move-object/from16 v26, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    goto :goto_14

    :catch_19
    move-exception v0

    move-object/from16 v18, v4

    move-object/from16 v26, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    goto :goto_15

    :catch_1a
    move-exception v0

    move-object/from16 v18, v4

    goto :goto_16

    :catch_1b
    move-exception v0

    move-object/from16 v18, v4

    goto :goto_18

    :cond_17
    move-object/from16 v18, v4

    move-object/from16 v26, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v29, v10

    move-object v1, v13

    .line 166
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "missing Jpeg components: jpeg/thumb/exit/makenote/app6, component count = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 168
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " which should be >= 5"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    new-instance v3, Ljava/io/IOException;

    const-string v4, "missing Jpeg components"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_37
    .catch Ljava/lang/IllegalArgumentException; {:try_start_37 .. :try_end_37} :catch_1d
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_37} :catch_1c

    :catch_1c
    move-exception v0

    goto/16 :goto_11

    :catch_1d
    move-exception v0

    goto/16 :goto_13

    :catch_1e
    move-exception v0

    move-object/from16 v18, v4

    move-object/from16 v26, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v29, v10

    move-object/from16 v17, v11

    goto :goto_17

    :catch_1f
    move-exception v0

    move-object/from16 v18, v4

    move-object/from16 v26, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v29, v10

    move-object/from16 v17, v11

    goto/16 :goto_19

    :catch_20
    move-exception v0

    move-object/from16 v16, v1

    move-object/from16 v18, v4

    move-object/from16 v26, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v29, v10

    move-object/from16 v17, v11

    goto/16 :goto_17

    :catch_21
    move-exception v0

    move-object/from16 v16, v1

    move-object/from16 v18, v4

    move-object/from16 v26, v5

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v29, v10

    move-object/from16 v17, v11

    goto/16 :goto_19

    :goto_1a
    move-object/from16 v8, p2

    move-object/from16 v11, v16

    move-object/from16 v10, v17

    move-object/from16 v9, v18

    move-object/from16 v6, v21

    move-object/from16 v5, v22

    move-object/from16 v7, v26

    move-object/from16 v4, v29

    goto/16 :goto_1d

    :goto_1b
    move-object/from16 v4, v29

    .line 170
    :goto_1c
    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    new-array v3, v1, [B

    .line 171
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 172
    monitor-enter v3

    move-object/from16 v5, v22

    .line 173
    :try_start_38
    invoke-virtual {v4, v5, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 174
    monitor-exit v3
    :try_end_38
    .catchall {:try_start_38 .. :try_end_38} :catchall_14

    .line 175
    monitor-enter v3

    move-object/from16 v6, v21

    const/4 v1, 0x0

    .line 176
    :try_start_39
    invoke-virtual {v4, v6, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    monitor-exit v3
    :try_end_39
    .catchall {:try_start_39 .. :try_end_39} :catchall_13

    .line 178
    monitor-enter v3

    move-object/from16 v7, v26

    .line 179
    :try_start_3a
    invoke-virtual {v4, v7, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 180
    monitor-exit v3
    :try_end_3a
    .catchall {:try_start_3a .. :try_end_3a} :catchall_12

    .line 181
    monitor-enter v3

    move-object/from16 v8, p2

    .line 182
    :try_start_3b
    invoke-virtual {v4, v8}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 183
    monitor-exit v3
    :try_end_3b
    .catchall {:try_start_3b .. :try_end_3b} :catchall_11

    .line 184
    monitor-enter v3

    move-object/from16 v9, v18

    const/4 v1, 0x1

    .line 185
    :try_start_3c
    invoke-virtual {v4, v9, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 186
    monitor-exit v3
    :try_end_3c
    .catchall {:try_start_3c .. :try_end_3c} :catchall_10

    .line 187
    iget-object v1, v2, Lcom/motorola/camera/service/BgJobService;->responseMap:Ljava/util/LinkedHashMap;

    .line 188
    monitor-enter v3

    move-object/from16 v10, v17

    .line 189
    :try_start_3d
    invoke-virtual {v4, v10}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    monitor-exit v3
    :try_end_3d
    .catchall {:try_start_3d .. :try_end_3d} :catchall_f

    .line 190
    check-cast v5, Lcom/motorola/camera/background/common/TaskId;

    .line 191
    invoke-virtual {v1, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Messenger;

    if-eqz v1, :cond_18

    .line 192
    monitor-enter v3

    .line 193
    :try_start_3e
    invoke-virtual {v4, v10}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    monitor-exit v3
    :try_end_3e
    .catchall {:try_start_3e .. :try_end_3e} :catchall_e

    .line 194
    check-cast v4, Lcom/motorola/camera/background/common/TaskId;

    move-object/from16 v11, v16

    .line 195
    invoke-static {v4, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x6

    .line 196
    invoke-virtual {v2, v3, v4}, Lcom/motorola/camera/service/BgJobService;->getResponseMessage(ILcom/motorola/camera/background/common/TaskId;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    goto/16 :goto_1e

    :catchall_e
    move-exception v0

    move-object v1, v0

    .line 197
    :try_start_3f
    monitor-exit v3
    :try_end_3f
    .catchall {:try_start_3f .. :try_end_3f} :catchall_e

    throw v1

    :catchall_f
    move-exception v0

    move-object v1, v0

    .line 198
    :try_start_40
    monitor-exit v3
    :try_end_40
    .catchall {:try_start_40 .. :try_end_40} :catchall_f

    throw v1

    :catchall_10
    move-exception v0

    move-object v1, v0

    .line 199
    :try_start_41
    monitor-exit v3
    :try_end_41
    .catchall {:try_start_41 .. :try_end_41} :catchall_10

    throw v1

    :catchall_11
    move-exception v0

    move-object v1, v0

    .line 200
    :try_start_42
    monitor-exit v3
    :try_end_42
    .catchall {:try_start_42 .. :try_end_42} :catchall_11

    throw v1

    :catchall_12
    move-exception v0

    move-object v1, v0

    .line 201
    :try_start_43
    monitor-exit v3
    :try_end_43
    .catchall {:try_start_43 .. :try_end_43} :catchall_12

    throw v1

    :catchall_13
    move-exception v0

    move-object v1, v0

    .line 202
    :try_start_44
    monitor-exit v3
    :try_end_44
    .catchall {:try_start_44 .. :try_end_44} :catchall_13

    throw v1

    :catchall_14
    move-exception v0

    move-object v1, v0

    .line 203
    :try_start_45
    monitor-exit v3
    :try_end_45
    .catchall {:try_start_45 .. :try_end_45} :catchall_14

    throw v1

    :catch_22
    move-exception v0

    move-object v7, v5

    move-object v6, v8

    move-object v5, v9

    move-object v8, v3

    move-object v9, v4

    move-object v4, v10

    move-object v10, v11

    move-object v11, v1

    move-object v1, v13

    move-object v3, v0

    .line 204
    :goto_1d
    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    new-array v3, v1, [B

    .line 205
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 206
    monitor-enter v3

    .line 207
    :try_start_46
    invoke-virtual {v4, v5, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 208
    monitor-exit v3
    :try_end_46
    .catchall {:try_start_46 .. :try_end_46} :catchall_1b

    .line 209
    monitor-enter v3

    const/4 v1, 0x0

    .line 210
    :try_start_47
    invoke-virtual {v4, v6, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    monitor-exit v3
    :try_end_47
    .catchall {:try_start_47 .. :try_end_47} :catchall_1a

    .line 212
    monitor-enter v3

    .line 213
    :try_start_48
    invoke-virtual {v4, v7, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 214
    monitor-exit v3
    :try_end_48
    .catchall {:try_start_48 .. :try_end_48} :catchall_19

    .line 215
    monitor-enter v3

    .line 216
    :try_start_49
    invoke-virtual {v4, v8}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 217
    monitor-exit v3
    :try_end_49
    .catchall {:try_start_49 .. :try_end_49} :catchall_18

    .line 218
    monitor-enter v3

    const/4 v1, 0x1

    .line 219
    :try_start_4a
    invoke-virtual {v4, v9, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 220
    monitor-exit v3
    :try_end_4a
    .catchall {:try_start_4a .. :try_end_4a} :catchall_17

    .line 221
    iget-object v1, v2, Lcom/motorola/camera/service/BgJobService;->responseMap:Ljava/util/LinkedHashMap;

    .line 222
    monitor-enter v3

    .line 223
    :try_start_4b
    invoke-virtual {v4, v10}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v5

    monitor-exit v3
    :try_end_4b
    .catchall {:try_start_4b .. :try_end_4b} :catchall_16

    .line 224
    check-cast v5, Lcom/motorola/camera/background/common/TaskId;

    .line 225
    invoke-virtual {v1, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Messenger;

    if-eqz v1, :cond_18

    .line 226
    monitor-enter v3

    .line 227
    :try_start_4c
    invoke-virtual {v4, v10}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    monitor-exit v3
    :try_end_4c
    .catchall {:try_start_4c .. :try_end_4c} :catchall_15

    .line 228
    check-cast v4, Lcom/motorola/camera/background/common/TaskId;

    .line 229
    invoke-static {v4, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x6

    .line 230
    invoke-virtual {v2, v3, v4}, Lcom/motorola/camera/service/BgJobService;->getResponseMessage(ILcom/motorola/camera/background/common/TaskId;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    goto :goto_1e

    :catchall_15
    move-exception v0

    move-object v1, v0

    .line 231
    :try_start_4d
    monitor-exit v3
    :try_end_4d
    .catchall {:try_start_4d .. :try_end_4d} :catchall_15

    throw v1

    :cond_18
    :goto_1e
    return-void

    :catchall_16
    move-exception v0

    move-object v1, v0

    .line 232
    :try_start_4e
    monitor-exit v3
    :try_end_4e
    .catchall {:try_start_4e .. :try_end_4e} :catchall_16

    throw v1

    :catchall_17
    move-exception v0

    move-object v1, v0

    .line 233
    :try_start_4f
    monitor-exit v3
    :try_end_4f
    .catchall {:try_start_4f .. :try_end_4f} :catchall_17

    throw v1

    :catchall_18
    move-exception v0

    move-object v1, v0

    .line 234
    :try_start_50
    monitor-exit v3
    :try_end_50
    .catchall {:try_start_50 .. :try_end_50} :catchall_18

    throw v1

    :catchall_19
    move-exception v0

    move-object v1, v0

    .line 235
    :try_start_51
    monitor-exit v3
    :try_end_51
    .catchall {:try_start_51 .. :try_end_51} :catchall_19

    throw v1

    :catchall_1a
    move-exception v0

    move-object v1, v0

    .line 236
    :try_start_52
    monitor-exit v3
    :try_end_52
    .catchall {:try_start_52 .. :try_end_52} :catchall_1a

    throw v1

    :catchall_1b
    move-exception v0

    move-object v1, v0

    .line 237
    :try_start_53
    monitor-exit v3
    :try_end_53
    .catchall {:try_start_53 .. :try_end_53} :catchall_1b

    throw v1
.end method


# virtual methods
.method public final acknowledgeJob(Landroid/os/Message;Lcom/motorola/camera/background/common/TaskId;)V
    .locals 2

    const-string p0, "msg"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    if-eqz p0, :cond_0

    .line 2
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    const-string/jumbo v0, "task_id"

    .line 3
    invoke-virtual {p0, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 4
    :try_start_0
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x7

    .line 5
    iput v1, v0, Landroid/os/Message;->what:I

    .line 6
    invoke-virtual {v0, p0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 7
    iget-object p0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    invoke-virtual {p0, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Can Not acknowledge job "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BgJobService"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public final addMetadataToJpeg(Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;Landroid/os/Bundle;)V
    .locals 4

    const-string p0, "JOB_CONTEXT"

    .line 1
    invoke-virtual {p2, p0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lez p2, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    move p2, v0

    :goto_0
    if-eqz p2, :cond_6

    const-string p2, "metadataContext"

    .line 3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    const/4 v2, 0x0

    const-string v3, "BgJobContext"

    if-eqz v1, :cond_2

    const-string p0, "Cannot parse empty string"

    .line 4
    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 5
    :cond_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 6
    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "Missing metadataContext object"

    .line 7
    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 8
    :cond_3
    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p2, "makerNotes"

    .line 9
    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string p0, "Missing makernotes object"

    .line 10
    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 11
    :cond_4
    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 12
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p2

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 13
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    .line 14
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    :goto_2
    if-ge v0, v2, :cond_5

    .line 15
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getInt(I)I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 16
    :cond_5
    new-instance v2, Lcom/motorola/camera/background/provider/BgJobContext$MetadataContext;

    invoke-direct {v2, p2}, Lcom/motorola/camera/background/provider/BgJobContext$MetadataContext;-><init>(Ljava/nio/ByteBuffer;)V

    :goto_3
    if-eqz v2, :cond_6

    .line 17
    new-instance p0, Lcom/motorola/camera/photometadata/PhotoMetadata;

    new-instance p2, Ljava/io/ByteArrayInputStream;

    invoke-virtual {p1}, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->getByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p0, p2}, Lcom/motorola/camera/photometadata/PhotoMetadata;-><init>(Ljava/io/InputStream;)V

    .line 18
    iget-object p2, v2, Lcom/motorola/camera/background/provider/BgJobContext$MetadataContext;->makerNotesData:Ljava/nio/ByteBuffer;

    .line 19
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/motorola/camera/photometadata/PhotoMetadata;->setMakernoteByteArray([B)V

    .line 20
    invoke-virtual {p0}, Lcom/motorola/camera/photometadata/PhotoMetadata;->saveAttributesToByteArray()[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 21
    iput-object p0, p1, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mByteBuffer:Ljava/nio/ByteBuffer;

    :cond_6
    return-void
.end method

.method public final cancelSaveImage(Landroid/os/Bundle;)V
    .locals 5

    const-string/jumbo v0, "task_id"

    .line 1
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/motorola/camera/background/common/TaskId;

    .line 2
    iget-object v0, p0, Lcom/motorola/camera/service/BgJobService;->responseMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Messenger;

    const-string v1, "BgJobService"

    if-eqz p1, :cond_1

    .line 3
    sget-object v2, Lcom/motorola/camera/saving/SaveImageService$LazyLoader;->INSTANCE:Lcom/motorola/camera/saving/SaveImageService;

    .line 4
    new-instance v3, Lcom/motorola/camera/saving/SaveImageService$$ExternalSyntheticLambda8;

    const/4 v4, 0x0

    invoke-direct {v3, v2, p1, v4}, Lcom/motorola/camera/saving/SaveImageService$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v2, v3}, Lcom/motorola/camera/saving/SaveImageService;->addSaveRunnable(Ljava/lang/Runnable;)V

    if-eqz v0, :cond_0

    const/4 v1, 0x5

    .line 5
    invoke-virtual {p0, v1, p1}, Lcom/motorola/camera/service/BgJobService;->getResponseMessage(ILcom/motorola/camera/background/common/TaskId;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    goto :goto_0

    :cond_0
    const-string p0, "resultReceiver is null"

    .line 6
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    const-string p0, "Missing taskID/callback information"

    .line 7
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public final getResponseMessage(ILcom/motorola/camera/background/common/TaskId;)Landroid/os/Message;
    .locals 1

    .line 1
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p0

    .line 2
    iput p1, p0, Landroid/os/Message;->what:I

    .line 3
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-class v0, Lcom/motorola/camera/background/common/TaskId;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 4
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string/jumbo v0, "task_id"

    invoke-virtual {p1, v0, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    return-object p0
.end method

.method public final getTaskID(Landroid/os/Bundle;)Lcom/motorola/camera/background/common/TaskId;
    .locals 0

    .line 1
    const-class p0, Lcom/motorola/camera/background/common/TaskId;

    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string/jumbo p0, "task_id"

    .line 2
    invoke-virtual {p1, p0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/motorola/camera/background/common/TaskId;

    return-object p0
.end method

.method public final isValidData(Landroid/os/Bundle;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-eqz p1, :cond_2

    const-string/jumbo p0, "task_id"

    .line 1
    invoke-virtual {p1, p0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/motorola/camera/background/common/TaskId;

    if-eqz p0, :cond_1

    .line 2
    sget-object p1, Lcom/motorola/camera/saving/SaveImageService$LazyLoader;->INSTANCE:Lcom/motorola/camera/saving/SaveImageService;

    .line 3
    iget-object p1, p1, Lcom/motorola/camera/saving/SaveImageService;->mProcessingRecords:Ljava/util/Map;

    .line 4
    iget-wide v0, p0, Lcom/motorola/camera/background/common/TaskId;->jobNum:J

    long-to-int p0, v0

    .line 5
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/camera/CameraData;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0

    .line 6
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "TaskID data can not be null "

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 7
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Bundle data can not be null "

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final loadAuxiliaryData(JLjava/util/ArrayList;Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/ArrayList<",
            "Lcom/motorola/camera/background/provider/BgJobContext$JpegFileId;",
            ">;",
            "Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;",
            ")V"
        }
    .end annotation

    .line 1
    sget-object v0, Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract;->Companion:Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract$Companion;

    .line 2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 3
    invoke-virtual {v0, v1, p1, p2}, Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract$Companion;->retrieveFileInBuffer(Landroid/content/Context;J)[B

    move-result-object p1

    .line 4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    new-instance v0, Ljava/lang/String;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 5
    :try_start_0
    iget-object p1, p4, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mMcfAuxData:Lcom/motorola/camera/mcf/McfAuxiliaryData;

    invoke-virtual {p1, p2, v0}, Lcom/motorola/camera/mcf/McfAuxiliaryData;->parseFromJson(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 6
    iget-object p1, p4, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mMcfAuxData:Lcom/motorola/camera/mcf/McfAuxiliaryData;

    sget-object p2, Lcom/motorola/camera/mcf/McfAuxiliaryData;->DEPTHRENDER:Lcom/motorola/camera/mcf/McfAuxiliaryData$Key;

    invoke-virtual {p1, p2}, Lcom/motorola/camera/mcf/McfAuxiliaryData;->get(Lcom/motorola/camera/mcf/McfAuxiliaryData$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/motorola/camera/mcf/McfDepthRender;

    if-eqz p1, :cond_3

    .line 7
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-wide/16 p2, -0x1

    move-wide v0, p2

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/motorola/camera/background/provider/BgJobContext$JpegFileId;

    .line 8
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 9
    iget-object v3, v2, Lcom/motorola/camera/background/provider/BgJobContext$JpegFileId;->category:Ljava/lang/String;

    const-string v4, "ORIGIN"

    .line 10
    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 11
    iget-wide v0, v2, Lcom/motorola/camera/background/provider/BgJobContext$JpegFileId;->fid:J

    goto :goto_0

    :cond_1
    cmp-long p1, v0, p2

    if-eqz p1, :cond_2

    .line 12
    sget-object p1, Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract;->Companion:Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract$Companion;

    .line 13
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 14
    invoke-virtual {p1, p0, v0, v1}, Lcom/motorola/camera/background/provider/filedatacontract/FileDataContract$Companion;->retrieveFileInBuffer(Landroid/content/Context;J)[B

    move-result-object p0

    .line 15
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 16
    iget-object p1, p4, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mAuxImages:Ljava/util/HashMap;

    .line 17
    sget-object p2, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord$AuxiliaryImage;->DEPTH_RENDER_ORIGINAL:Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord$AuxiliaryImage;

    .line 18
    invoke-virtual {p1, p2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    const-string p0, "missing origin image for depth capture"

    const-string p1, "BgJobService"

    .line 19
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 20
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_1
    return-void

    :catch_0
    move-exception p0

    .line 21
    throw p0
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const-string v0, "intent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/motorola/camera/service/BgJobService;->messenger:Landroid/os/Messenger;

    invoke-virtual {p0}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public final onCreate()V
    .locals 0

    .line 1
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 2
    iget-object p0, p0, Lcom/motorola/camera/service/BgJobService;->saveListener:Lcom/motorola/camera/service/BgJobService$saveListener$1;

    invoke-static {p0}, Lcom/motorola/camera/saving/SaveImageService;->addSaveListener(Lcom/motorola/camera/saving/SaveListener;)V

    return-void
.end method

.method public final onDestroy()V
    .locals 0

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final onUnbind(Landroid/content/Intent;)Z
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Service;->onUnbind(Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method

.method public final retrieveCaptureData(Landroid/content/Context;Landroid/os/Bundle;)Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string p0, "DB_URI"

    .line 1
    invoke-virtual {p2, p0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 2
    invoke-static {p1, p0}, Lcom/motorola/camera/utility/FileUtility$FileContentProviderUtility;->readByteRecord(Landroid/content/Context;Landroid/net/Uri;)[B

    move-result-object p0

    .line 3
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([B)V

    .line 4
    new-instance p0, Lcom/google/gson/GsonBuilder;

    invoke-direct {p0}, Lcom/google/gson/GsonBuilder;-><init>()V

    const/4 v1, 0x1

    .line 5
    iput-boolean v1, p0, Lcom/google/gson/GsonBuilder;->prettyPrinting:Z

    .line 6
    new-instance v1, Lcom/motorola/camera/utility/GsonUtility$ImageCaptureRecordTypeAdapterFactory;

    invoke-direct {v1}, Lcom/motorola/camera/utility/GsonUtility$ImageCaptureRecordTypeAdapterFactory;-><init>()V

    .line 7
    iget-object v2, p0, Lcom/google/gson/GsonBuilder;->factories:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 8
    invoke-virtual {p0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object p0

    const/4 v1, 0x0

    .line 9
    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 10
    invoke-virtual {p0, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_1

    .line 11
    :try_start_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xf4240

    .line 12
    div-long/2addr v0, v2
    :try_end_1
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object v1, p0

    goto :goto_0

    :catch_1
    move-exception p0

    move-object v0, p0

    :goto_0
    const-string p0, "GsonUtility"

    const-string v2, "failed while converting json to media record. Error : "

    .line 13
    invoke-static {p0, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object p0, v1

    :goto_1
    if-eqz p0, :cond_0

    .line 14
    iget-object v0, p0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mByteBufferUri:Landroid/net/Uri;

    .line 15
    invoke-static {p1, v0}, Lcom/motorola/camera/utility/FileUtility$FileContentProviderUtility;->readByteRecord(Landroid/content/Context;Landroid/net/Uri;)[B

    move-result-object p1

    .line 16
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 17
    iput-object p1, p0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mByteBuffer:Ljava/nio/ByteBuffer;

    .line 18
    iget-object p1, p0, Lcom/motorola/camera/capturedmediadata/CapturedMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    .line 19
    iget-object p1, p1, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mShotBundle:Landroid/os/Bundle;

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    return-object p0

    .line 20
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Failed to deserialize json to CapturedImageMediaData."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 21
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "DB URL can not be empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
