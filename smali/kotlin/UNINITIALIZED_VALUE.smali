.class public final Lkotlin/UNINITIALIZED_VALUE;
.super Ljava/lang/Object;
.source "Lazy.kt"

# interfaces
.implements Lcom/google/gson/internal/ObjectConstructor;


# static fields
.field public static final INSTANCE:Lkotlin/UNINITIALIZED_VALUE;

.field public static final ViewPager2:[I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x10100c4

    aput v2, v0, v1

    .line 1
    sput-object v0, Lkotlin/UNINITIALIZED_VALUE;->ViewPager2:[I

    .line 2
    new-instance v0, Lkotlin/UNINITIALIZED_VALUE;

    invoke-direct {v0}, Lkotlin/UNINITIALIZED_VALUE;-><init>()V

    sput-object v0, Lkotlin/UNINITIALIZED_VALUE;->INSTANCE:Lkotlin/UNINITIALIZED_VALUE;

    return-void
.end method

.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public construct()Ljava/lang/Object;
    .locals 0

    new-instance p0, Lcom/google/gson/internal/LinkedTreeMap;

    invoke-direct {p0}, Lcom/google/gson/internal/LinkedTreeMap;-><init>()V

    return-object p0
.end method
