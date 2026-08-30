.class public final synthetic Lcom/motorola/camera/ui/controls_2020/capturebar/photo/CaptureBarCameraSwitchComponent$$ExternalSyntheticOutline0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"


# direct methods
.method public static m(Lcom/adobe/xmp/impl/xpath/XMPPath;[Lcom/motorola/camera/fsm/camera/StateKey;Ljava/lang/String;)Ljava/util/Collection;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/adobe/xmp/impl/xpath/XMPPath;->add([Lcom/motorola/camera/fsm/camera/StateKey;)Lcom/adobe/xmp/impl/xpath/XMPPath;

    .line 2
    invoke-virtual {p0}, Lcom/adobe/xmp/impl/xpath/XMPPath;->build()Ljava/util/Collection;

    move-result-object p0

    .line 3
    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
