.class public final synthetic Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FacePolicyLargest$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# static fields
.field public static final synthetic INSTANCE:Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FacePolicyLargest$$ExternalSyntheticLambda1;


# direct methods
.method public static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FacePolicyLargest$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FacePolicyLargest$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FacePolicyLargest$$ExternalSyntheticLambda1;->INSTANCE:Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FacePolicyLargest$$ExternalSyntheticLambda1;

    return-void
.end method

.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;

    const/4 p0, -0x2

    .line 1
    iput p0, p1, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->mFaceId:I

    const/4 p0, 0x0

    .line 2
    iput p0, p1, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->faceCount:I

    .line 3
    iput p0, p1, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->index:I

    .line 4
    iput p0, p1, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->mSumLeft:I

    .line 5
    iput p0, p1, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->mSumTop:I

    .line 6
    iput p0, p1, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->mSumRight:I

    .line 7
    iput p0, p1, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->mSumBottom:I

    return-void
.end method
