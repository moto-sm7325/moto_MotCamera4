.class public final Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;
.super Ljava/lang/Object;
.source "FaceUiComponent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FaceFilter"
.end annotation


# instance fields
.field public faceCount:I

.field public index:I

.field public mFaceId:I

.field public final mFaceRects:[Landroid/graphics/Rect;

.field public mSumBottom:I

.field public mSumLeft:I

.field public mSumRight:I

.field public mSumTop:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x2

    .line 2
    iput v0, p0, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->mFaceId:I

    const/4 v0, 0x5

    new-array v0, v0, [Landroid/graphics/Rect;

    .line 3
    iput-object v0, p0, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->mFaceRects:[Landroid/graphics/Rect;

    const/4 v0, 0x0

    .line 4
    iput v0, p0, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->faceCount:I

    .line 5
    iput v0, p0, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->index:I

    .line 6
    iput v0, p0, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->mSumLeft:I

    .line 7
    iput v0, p0, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->mSumTop:I

    .line 8
    iput v0, p0, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->mSumRight:I

    .line 9
    iput v0, p0, Lcom/motorola/camera/ui/widgets/gl/FaceUiComponent$FaceFilter;->mSumBottom:I

    return-void
.end method
