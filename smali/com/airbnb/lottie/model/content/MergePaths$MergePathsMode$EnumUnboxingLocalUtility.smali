.class public final synthetic Lcom/airbnb/lottie/model/content/MergePaths$MergePathsMode$EnumUnboxingLocalUtility;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/exoplayer2/drm/DrmSessionManager$DrmSessionReference;


# static fields
.field public static final synthetic INSTANCE:Lcom/airbnb/lottie/model/content/MergePaths$MergePathsMode$EnumUnboxingLocalUtility;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/airbnb/lottie/model/content/MergePaths$MergePathsMode$EnumUnboxingLocalUtility;

    invoke-direct {v0}, Lcom/airbnb/lottie/model/content/MergePaths$MergePathsMode$EnumUnboxingLocalUtility;-><init>()V

    sput-object v0, Lcom/airbnb/lottie/model/content/MergePaths$MergePathsMode$EnumUnboxingLocalUtility;->INSTANCE:Lcom/airbnb/lottie/model/content/MergePaths$MergePathsMode$EnumUnboxingLocalUtility;

    return-void
.end method

.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic stringValueOf(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "MERGE"

    return-object p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "ADD"

    return-object p0

    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    const-string p0, "SUBTRACT"

    return-object p0

    :cond_2
    const/4 v0, 0x4

    if-ne p0, v0, :cond_3

    const-string p0, "INTERSECT"

    return-object p0

    :cond_3
    const/4 v0, 0x5

    if-ne p0, v0, :cond_4

    const-string p0, "EXCLUDE_INTERSECTIONS"

    return-object p0

    :cond_4
    const-string p0, "null"

    return-object p0
.end method


# virtual methods
.method public release()V
    .locals 0

    return-void
.end method
