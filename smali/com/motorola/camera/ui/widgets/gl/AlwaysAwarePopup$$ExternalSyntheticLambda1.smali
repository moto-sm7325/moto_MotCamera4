.class public final synthetic Lcom/motorola/camera/ui/widgets/gl/AlwaysAwarePopup$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/camera/ui/widgets/gl/AlwaysAwarePopup;

.field public final synthetic f$1:Lcom/motorola/camera/detector/results/tidbit/Tidbit;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/camera/ui/widgets/gl/AlwaysAwarePopup;Lcom/motorola/camera/detector/results/tidbit/Tidbit;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/camera/ui/widgets/gl/AlwaysAwarePopup$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/camera/ui/widgets/gl/AlwaysAwarePopup;

    iput-object p2, p0, Lcom/motorola/camera/ui/widgets/gl/AlwaysAwarePopup$$ExternalSyntheticLambda1;->f$1:Lcom/motorola/camera/detector/results/tidbit/Tidbit;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/motorola/camera/ui/widgets/gl/AlwaysAwarePopup$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/camera/ui/widgets/gl/AlwaysAwarePopup;

    iget-object p0, p0, Lcom/motorola/camera/ui/widgets/gl/AlwaysAwarePopup$$ExternalSyntheticLambda1;->f$1:Lcom/motorola/camera/detector/results/tidbit/Tidbit;

    .line 1
    invoke-virtual {v0, p0}, Lcom/motorola/camera/ui/widgets/gl/AlwaysAwarePopup;->setupResult(Lcom/motorola/camera/detector/results/tidbit/Tidbit;)V

    const/4 p0, 0x1

    .line 2
    invoke-virtual {v0, p0}, Lcom/motorola/camera/ui/widgets/gl/AlwaysAwarePopup;->showCards(Z)V

    return-void
.end method
