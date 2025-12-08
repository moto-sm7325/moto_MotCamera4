.class public final Lcom/motorola/camera/mcfmanagers/McfMlSettingManager$ShowMlResults$1;
.super Lcom/motorola/camera/fsm/camera/subfsms/McfMlStateMachine$McfMlStateAdapter;
.source "McfMlSettingManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/camera/mcfmanagers/McfMlSettingManager$ShowMlResults;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic this$0:Lcom/motorola/camera/mcfmanagers/McfMlSettingManager$ShowMlResults;


# direct methods
.method public constructor <init>(Lcom/motorola/camera/mcfmanagers/McfMlSettingManager$ShowMlResults;)V
    .locals 0

    iput-object p1, p0, Lcom/motorola/camera/mcfmanagers/McfMlSettingManager$ShowMlResults$1;->this$0:Lcom/motorola/camera/mcfmanagers/McfMlSettingManager$ShowMlResults;

    invoke-direct {p0}, Lcom/motorola/camera/fsm/camera/subfsms/McfMlStateMachine$McfMlStateAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final declared-synchronized onModelResults(Lcom/motorola/camera/mcf/McfCallbackModelResults;)V
    .locals 0

    monitor-enter p0

    .line 1
    :try_start_0
    iget p1, p1, Lcom/motorola/camera/mcf/McfCallbackModelResults;->mStatus:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final onModelStarted()V
    .locals 0

    return-void
.end method
