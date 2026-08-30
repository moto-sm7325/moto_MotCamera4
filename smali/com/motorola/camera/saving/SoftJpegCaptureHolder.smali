.class public final Lcom/motorola/camera/saving/SoftJpegCaptureHolder;
.super Lcom/motorola/camera/saving/CaptureHolder;
.source "SoftJpegCaptureHolder.java"


# instance fields
.field public mJpegData:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/motorola/camera/saving/CaptureHolder;-><init>()V

    return-void
.end method


# virtual methods
.method public final getImageData()Lcom/motorola/camera/saving/ImageDataHolder;
    .locals 12

    .line 1
    new-instance v11, Lcom/motorola/camera/saving/ImageDataHolder;

    iget-object v2, p0, Lcom/motorola/camera/saving/SoftJpegCaptureHolder;->mJpegData:Ljava/nio/ByteBuffer;

    iget-object v9, p0, Lcom/motorola/camera/saving/CaptureHolder;->mCameraId:Ljava/lang/String;

    iget-object v10, p0, Lcom/motorola/camera/saving/CaptureHolder;->mResult:Landroid/hardware/camera2/TotalCaptureResult;

    const/4 v1, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, v11

    move v3, v5

    move v4, v6

    .line 2
    invoke-direct/range {v0 .. v10}, Lcom/motorola/camera/saving/ImageDataHolder;-><init>(ILjava/nio/ByteBuffer;IIII[IZLjava/lang/String;Landroid/hardware/camera2/TotalCaptureResult;)V

    return-object v11
.end method
