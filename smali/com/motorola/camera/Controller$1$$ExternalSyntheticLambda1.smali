.class public final synthetic Lcom/motorola/camera/Controller$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/motorola/camera/Controller$1;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/camera/Controller$1;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/camera/Controller$1$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/camera/Controller$1;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    iget-object p0, p0, Lcom/motorola/camera/Controller$1$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/camera/Controller$1;

    iget-object p0, p0, Lcom/motorola/camera/Controller$1;->this$0:Lcom/motorola/camera/Controller;

    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1}, Lcom/motorola/camera/Controller;->setLayoutChanged(ZZ)V

    return-void
.end method
