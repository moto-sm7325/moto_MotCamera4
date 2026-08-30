.class public final Lcom/motorola/camera/panorama/PanoramaService;
.super Ljava/lang/Object;
.source "PanoramaService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/camera/panorama/PanoramaService$PanoHandlerThread;,
        Lcom/motorola/camera/panorama/PanoramaService$LazyLoader;
    }
.end annotation


# instance fields
.field public volatile mServiceHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Lcom/motorola/camera/panorama/PanoramaService$PanoHandlerThread;

    invoke-direct {v0}, Lcom/motorola/camera/panorama/PanoramaService$PanoHandlerThread;-><init>()V

    .line 3
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 4
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    .line 5
    new-instance v1, Landroid/os/Handler;

    new-instance v2, Lcom/motorola/camera/panorama/PanoramaService$1;

    invoke-direct {v2}, Lcom/motorola/camera/panorama/PanoramaService$1;-><init>()V

    invoke-direct {v1, v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lcom/motorola/camera/panorama/PanoramaService;->mServiceHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final addCallable(Lcom/motorola/camera/panorama/PanoCallable;)V
    .locals 2

    iget-object v0, p0, Lcom/motorola/camera/panorama/PanoramaService;->mServiceHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/motorola/camera/panorama/PanoramaService;->mServiceHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
