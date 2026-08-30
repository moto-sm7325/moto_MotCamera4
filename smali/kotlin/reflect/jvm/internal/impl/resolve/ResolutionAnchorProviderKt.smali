.class public final Lkotlin/reflect/jvm/internal/impl/resolve/ResolutionAnchorProviderKt;
.super Ljava/lang/Object;
.source "ResolutionAnchorProvider.kt"


# static fields
.field public static final RESOLUTION_ANCHOR_PROVIDER_CAPABILITY:Landroidx/lifecycle/MethodCallsLogger;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MethodCallsLogger;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroidx/lifecycle/MethodCallsLogger;

    const-string v1, "ResolutionAnchorProvider"

    invoke-direct {v0, v1}, Landroidx/lifecycle/MethodCallsLogger;-><init>(Ljava/lang/String;)V

    sput-object v0, Lkotlin/reflect/jvm/internal/impl/resolve/ResolutionAnchorProviderKt;->RESOLUTION_ANCHOR_PROVIDER_CAPABILITY:Landroidx/lifecycle/MethodCallsLogger;

    return-void
.end method
