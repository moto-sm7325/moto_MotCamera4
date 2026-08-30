.class public final synthetic Lcom/motorola/camera/service/BgJobService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Lcom/motorola/camera/service/BgJobService;

.field public final synthetic f$2:Landroid/os/Bundle;


# direct methods
.method public synthetic constructor <init>(ILcom/motorola/camera/service/BgJobService;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/motorola/camera/service/BgJobService$$ExternalSyntheticLambda0;->f$0:I

    iput-object p2, p0, Lcom/motorola/camera/service/BgJobService$$ExternalSyntheticLambda0;->f$1:Lcom/motorola/camera/service/BgJobService;

    iput-object p3, p0, Lcom/motorola/camera/service/BgJobService$$ExternalSyntheticLambda0;->f$2:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lcom/motorola/camera/service/BgJobService$$ExternalSyntheticLambda0;->f$0:I

    iget-object v1, p0, Lcom/motorola/camera/service/BgJobService$$ExternalSyntheticLambda0;->f$1:Lcom/motorola/camera/service/BgJobService;

    iget-object p0, p0, Lcom/motorola/camera/service/BgJobService$$ExternalSyntheticLambda0;->f$2:Landroid/os/Bundle;

    invoke-static {v0, v1, p0}, Lcom/motorola/camera/service/BgJobService;->handleSaveJob$lambda-3(ILcom/motorola/camera/service/BgJobService;Landroid/os/Bundle;)V

    return-void
.end method
