.class public final synthetic Lcom/motorola/camera/Camera$$ExternalSyntheticOutline1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"


# static fields
.field public static final synthetic INSTANCE:Lcom/motorola/camera/Camera$$ExternalSyntheticOutline1;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/motorola/camera/Camera$$ExternalSyntheticOutline1;

    invoke-direct {v0}, Lcom/motorola/camera/Camera$$ExternalSyntheticOutline1;-><init>()V

    sput-object v0, Lcom/motorola/camera/Camera$$ExternalSyntheticOutline1;->INSTANCE:Lcom/motorola/camera/Camera$$ExternalSyntheticOutline1;

    return-void
.end method

.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static m(ILjava/util/HashMap;Ljava/lang/Integer;I)Ljava/lang/Integer;
    .locals 0

    .line 1
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 2
    invoke-virtual {p1, p2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
