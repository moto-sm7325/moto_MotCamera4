.class public final Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;
.super Ljava/lang/Object;
.source "HistogramComponent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/camera/ui/widgets/gl/HistogramComponent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BufferHolder"
.end annotation


# instance fields
.field public final mHeight:I

.field public mUVBuff:[B

.field public final mWidth:I

.field public mYBuff:[B


# direct methods
.method public constructor <init>(Landroid/media/Image;)V
    .locals 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 3
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v2

    aget-object v2, v2, v1

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v2

    .line 4
    invoke-virtual {p1}, Landroid/media/Image;->getHeight()I

    move-result v3

    iput v3, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mHeight:I

    .line 5
    invoke-virtual {p1}, Landroid/media/Image;->getWidth()I

    move-result v4

    iput v4, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mWidth:I

    .line 6
    div-int/lit8 v3, v3, 0x8

    mul-int/2addr v4, v3

    .line 7
    new-array v4, v4, [B

    move v5, v1

    move v6, v5

    :goto_0
    if-ge v5, v3, :cond_0

    mul-int/lit8 v7, v5, 0x8

    mul-int/2addr v7, v2

    .line 8
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 9
    iget v7, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mWidth:I

    invoke-virtual {v0, v4, v6, v7}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 10
    iget v7, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mWidth:I

    add-int/2addr v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 11
    :cond_0
    iput-object v4, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mYBuff:[B

    .line 12
    sget-object v0, Lcom/motorola/camera/settings/SettingsManager;->HISTOGRAM_STYLE_RGB:Lcom/motorola/camera/settings/SettingsManager$Key;

    invoke-static {v0}, Lcom/motorola/camera/settings/SettingsManager;->get(Lcom/motorola/camera/settings/SettingsManager$Key;)Lcom/motorola/camera/settings/Setting;

    move-result-object v0

    .line 13
    iget-object v0, v0, Lcom/motorola/camera/settings/Setting;->mValue:Ljava/lang/Object;

    .line 14
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 15
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    const/4 v0, 0x1

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 16
    iget v0, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mHeight:I

    div-int/lit8 v0, v0, 0x2

    iget v3, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mWidth:I

    mul-int/2addr v0, v3

    new-array v0, v0, [B

    move v3, v1

    .line 17
    :goto_1
    iget v4, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mHeight:I

    div-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, -0x1

    if-ge v1, v4, :cond_1

    mul-int v4, v1, v2

    .line 18
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 19
    iget v4, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mWidth:I

    invoke-virtual {p1, v0, v3, v4}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 20
    iget v4, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mWidth:I

    add-int/2addr v3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    mul-int/2addr v4, v2

    .line 21
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 22
    iget v1, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mWidth:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v0, v3, v1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 23
    iput-object v0, p0, Lcom/motorola/camera/ui/widgets/gl/HistogramComponent$BufferHolder;->mUVBuff:[B

    :cond_2
    return-void
.end method
