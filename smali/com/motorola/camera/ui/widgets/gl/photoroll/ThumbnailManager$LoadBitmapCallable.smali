.class public final Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;
.super Ljava/lang/Object;
.source "ThumbnailManager.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LoadBitmapCallable"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field public final mCameraData:Lcom/motorola/camera/CameraData;

.field public final mLoadBitmapTask:Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapTask;

.field public final mTargetSize:Landroid/util/Size;


# direct methods
.method public constructor <init>(Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager;Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager;Lcom/motorola/camera/ui/widgets/gl/photoroll/iThumbnail;Landroid/util/Size;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-interface {p3}, Lcom/motorola/camera/ui/widgets/gl/photoroll/iThumbnail;->getCameraData()Lcom/motorola/camera/CameraData;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mCameraData:Lcom/motorola/camera/CameraData;

    .line 3
    iput-object p4, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mTargetSize:Landroid/util/Size;

    .line 4
    new-instance p4, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapTask;

    invoke-direct {p4, p1, p2, p3, p0}, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapTask;-><init>(Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager;Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager;Lcom/motorola/camera/ui/widgets/gl/photoroll/iThumbnail;Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;)V

    iput-object p4, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mLoadBitmapTask:Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapTask;

    .line 5
    iget-object p0, p1, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager;->executor:Ljava/util/concurrent/ExecutorService;

    .line 6
    invoke-interface {p0, p4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 2
    iget-object v2, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mTargetSize:Landroid/util/Size;

    invoke-static {v2}, Lcom/motorola/camera/utility/SizeUtility;->isSizeValid(Landroid/util/Size;)Z

    move-result v2

    const-string v3, ".dng"

    if-eqz v2, :cond_3

    .line 3
    iget-object v2, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mCameraData:Lcom/motorola/camera/CameraData;

    iget-object v4, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mTargetSize:Landroid/util/Size;

    sget-boolean v5, Lcom/motorola/camera/Util;->USERDEBUG_BUILD:Z

    .line 4
    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 5
    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v6

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 6
    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v7

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v8

    if-ge v7, v8, :cond_0

    .line 7
    invoke-virtual {v2}, Lcom/motorola/camera/CameraData;->getOrientation()I

    move-result v7

    const/16 v8, 0x5a

    if-eq v7, v8, :cond_1

    invoke-virtual {v2}, Lcom/motorola/camera/CameraData;->getOrientation()I

    move-result v7

    const/16 v8, 0x10e

    if-eq v7, v8, :cond_1

    .line 8
    :cond_0
    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v7

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v4

    if-le v7, v4, :cond_2

    .line 9
    invoke-virtual {v2}, Lcom/motorola/camera/CameraData;->getOrientation()I

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v2}, Lcom/motorola/camera/CameraData;->getOrientation()I

    move-result v4

    const/16 v7, 0xb4

    if-ne v4, v7, :cond_2

    .line 10
    :cond_1
    new-instance v4, Landroid/util/Size;

    invoke-direct {v4, v6, v5}, Landroid/util/Size;-><init>(II)V

    goto :goto_0

    .line 11
    :cond_2
    new-instance v4, Landroid/util/Size;

    invoke-direct {v4, v5, v6}, Landroid/util/Size;-><init>(II)V

    .line 12
    :goto_0
    invoke-static {v2, v4}, Lcom/motorola/camera/Util;->loadThumbnailByTargetSize(Lcom/motorola/camera/CameraData;Landroid/util/Size;)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_1

    .line 13
    :cond_3
    iget-object v2, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mCameraData:Lcom/motorola/camera/CameraData;

    invoke-virtual {v2}, Lcom/motorola/camera/CameraData;->getId()J

    move-result-wide v4

    iget-object v2, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mCameraData:Lcom/motorola/camera/CameraData;

    .line 14
    invoke-virtual {v2}, Lcom/motorola/camera/CameraData;->getDataType()I

    move-result v2

    .line 15
    invoke-static {v4, v5, v2}, Lcom/motorola/camera/Util;->loadThumbnailByMediaStore(JI)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 16
    iget-object v4, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mCameraData:Lcom/motorola/camera/CameraData;

    invoke-virtual {v4}, Lcom/motorola/camera/CameraData;->getFileName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 17
    iget-object v4, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mCameraData:Lcom/motorola/camera/CameraData;

    invoke-virtual {v4}, Lcom/motorola/camera/CameraData;->getOrientation()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v2, v4}, Lcom/motorola/camera/Util;->rotateImage(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 18
    :cond_4
    :goto_1
    iget-object v4, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mCameraData:Lcom/motorola/camera/CameraData;

    .line 19
    invoke-virtual {v4}, Lcom/motorola/camera/CameraData;->getFileName()Ljava/lang/String;

    move-result-object v4

    .line 20
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_5

    move v3, v6

    goto :goto_2

    .line 21
    :cond_5
    invoke-virtual {v4, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    :goto_2
    const/4 v4, 0x1

    if-eqz v3, :cond_9

    .line 22
    iget-object v3, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mCameraData:Lcom/motorola/camera/CameraData;

    invoke-virtual {v3}, Lcom/motorola/camera/CameraData;->getId()J

    move-result-wide v7

    .line 23
    sget-object v3, Lcom/motorola/camera/provider/photos/PhotosProvider;->mRawFiles:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    .line 24
    new-instance v5, Landroid/util/Size;

    iget-object v7, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mCameraData:Lcom/motorola/camera/CameraData;

    invoke-virtual {v7}, Lcom/motorola/camera/CameraData;->getThumbWidth()I

    move-result v7

    iget-object v8, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mCameraData:Lcom/motorola/camera/CameraData;

    invoke-virtual {v8}, Lcom/motorola/camera/CameraData;->getThumbHeight()I

    move-result v8

    invoke-direct {v5, v7, v8}, Landroid/util/Size;-><init>(II)V

    .line 25
    invoke-static {v5}, Lcom/motorola/camera/utility/SizeUtility;->isSizeValid(Landroid/util/Size;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 26
    iget-object v7, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mCameraData:Lcom/motorola/camera/CameraData;

    invoke-static {v7, v5}, Lcom/motorola/camera/Util;->loadPostViewThumbnail(Lcom/motorola/camera/CameraData;Landroid/util/Size;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 27
    iget-object p0, p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager$LoadBitmapCallable;->mCameraData:Lcom/motorola/camera/CameraData;

    invoke-virtual {p0}, Lcom/motorola/camera/CameraData;->getId()J

    move-result-wide v7

    const-string p0, "PhotosProvider"

    if-eqz v5, :cond_9

    .line 28
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v9

    if-eqz v9, :cond_6

    goto :goto_5

    .line 29
    :cond_6
    :try_start_0
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    new-array v9, v6, [Ljava/lang/Long;

    invoke-interface {v3, v9}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/Long;

    .line 30
    array-length v9, v3

    move v10, v6

    :goto_3
    if-ge v10, v9, :cond_8

    aget-object v11, v3, v10

    .line 31
    sget-object v12, Lcom/motorola/camera/provider/photos/PhotosProvider;->mRawFiles:Ljava/util/Map;

    invoke-interface {v12, v11}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/motorola/camera/provider/photos/PhotosProvider$ProcessingThumbnail;

    .line 32
    iget-object v11, v11, Lcom/motorola/camera/provider/photos/PhotosProvider$ProcessingThumbnail;->mThumbnail:Ljava/io/File;

    .line 33
    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    move-result v12

    .line 34
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Delete file: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    if-eqz v12, :cond_7

    const-string v11, " success"

    goto :goto_4

    :cond_7
    const-string v11, " failed"

    :goto_4
    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {p0, v11}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_8
    const-string v3, "_processing_"

    .line 35
    invoke-static {v7, v8, v3, v5, v4}, Lcom/motorola/camera/provider/photos/PhotosProvider;->saveThumbnailToFile(JLjava/lang/String;Landroid/graphics/Bitmap;Z)Ljava/io/File;

    move-result-object v3

    .line 36
    sget-object v5, Lcom/motorola/camera/provider/photos/PhotosProvider;->mRawFiles:Ljava/util/Map;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    new-instance v8, Lcom/motorola/camera/provider/photos/PhotosProvider$ProcessingThumbnail;

    invoke-direct {v8, v3}, Lcom/motorola/camera/provider/photos/PhotosProvider$ProcessingThumbnail;-><init>(Ljava/io/File;)V

    invoke-interface {v5, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-exception v3

    .line 37
    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 38
    :cond_9
    :goto_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v0

    .line 39
    sget-boolean p0, Lcom/motorola/camera/Util;->KPI_DEBUG:Z

    if-eqz p0, :cond_a

    .line 40
    sget-object p0, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager;->sInstance:Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager;

    new-array p0, v4, [Ljava/lang/Object;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, p0, v6

    const-string v0, "LoadBitmapTask.doInBackground dur:%s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "ThumbnailManager"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    return-object v2
.end method
