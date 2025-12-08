.class public final Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;
.super Ljava/lang/Object;
.source "CliPhotoPreviewPresentation.kt"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation;->onViewAdded()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic $dateModified:J

.field public final synthetic $dateTaken:J

.field public final synthetic $fileName:Ljava/lang/String;

.field public final synthetic $filePath:Ljava/lang/String;

.field public final synthetic $height:I

.field public final synthetic $orientation:I

.field public final synthetic $this_run:Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation;

.field public final synthetic $uri:Landroid/net/Uri;

.field public final synthetic $width:I


# direct methods
.method public constructor <init>(Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;IIIJJ)V
    .locals 0

    iput-object p1, p0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$this_run:Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation;

    iput-object p2, p0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$uri:Landroid/net/Uri;

    iput-object p3, p0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$fileName:Ljava/lang/String;

    iput-object p4, p0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$filePath:Ljava/lang/String;

    iput p5, p0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$width:I

    iput p6, p0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$height:I

    iput p7, p0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$orientation:I

    iput-wide p8, p0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$dateTaken:J

    iput-wide p10, p0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$dateModified:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .locals 16

    move-object/from16 v0, p0

    .line 1
    iget-object v1, v0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$this_run:Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation;

    iget-object v3, v0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$uri:Landroid/net/Uri;

    iget-object v4, v0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$fileName:Ljava/lang/String;

    iget-object v5, v0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$filePath:Ljava/lang/String;

    iget v2, v0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$width:I

    iget v6, v0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$height:I

    iget v12, v0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$orientation:I

    iget-wide v7, v0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$dateTaken:J

    .line 2
    iget-wide v9, v0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$dateModified:J

    .line 3
    iget-object v11, v1, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation;->cameraData:Lcom/motorola/camera/CameraData;

    if-eqz v11, :cond_0

    goto/16 :goto_2

    .line 4
    :cond_0
    iget-object v11, v1, Lcom/motorola/camera/cli/content/presentation/BaseCliPresentationViewHolder;->view:Landroid/view/View;

    if-eqz v11, :cond_1

    .line 5
    invoke-virtual {v11}, Landroid/view/View;->getMeasuredWidth()I

    move-result v11

    goto :goto_0

    :cond_1
    const/16 v11, 0x320

    :goto_0
    int-to-double v13, v11

    move-object v15, v1

    int-to-double v0, v2

    div-double/2addr v13, v0

    .line 6
    new-instance v0, Landroid/util/Size;

    int-to-double v1, v6

    mul-double/2addr v1, v13

    double-to-int v1, v1

    invoke-direct {v0, v11, v1}, Landroid/util/Size;-><init>(II)V

    .line 7
    new-instance v1, Lcom/motorola/camera/CameraData;

    .line 8
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v11

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v13

    const/4 v14, 0x0

    move-object v2, v1

    move-wide v6, v7

    move-wide v8, v9

    move v10, v11

    move v11, v13

    move v13, v14

    .line 9
    invoke-direct/range {v2 .. v13}, Lcom/motorola/camera/CameraData;-><init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;JJIIII)V

    move-object v2, v15

    iput-object v1, v2, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation;->cameraData:Lcom/motorola/camera/CameraData;

    .line 10
    sget-object v1, Lcom/motorola/camera/CameraApp;->sInstance:Lcom/motorola/camera/CameraApp;

    .line 11
    iget-object v1, v1, Lcom/motorola/camera/CameraApp;->mRawSize:Landroid/graphics/Point;

    .line 12
    iget v3, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 13
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v4

    if-ge v3, v4, :cond_2

    move v3, v4

    :cond_2
    mul-int/2addr v3, v1

    .line 14
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v5

    if-le v4, v5, :cond_3

    move v4, v5

    .line 15
    :cond_3
    div-int/2addr v3, v4

    .line 16
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v0

    if-gt v4, v0, :cond_4

    .line 17
    new-instance v0, Landroid/util/Size;

    invoke-direct {v0, v1, v3}, Landroid/util/Size;-><init>(II)V

    goto :goto_1

    .line 18
    :cond_4
    new-instance v0, Landroid/util/Size;

    invoke-direct {v0, v3, v1}, Landroid/util/Size;-><init>(II)V

    .line 19
    :goto_1
    sget-object v1, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager;->sInstance:Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager;

    .line 20
    invoke-virtual {v1, v2, v0}, Lcom/motorola/camera/ui/widgets/gl/photoroll/ThumbnailManager;->loadThumbnail(Lcom/motorola/camera/ui/widgets/gl/photoroll/iThumbnail;Landroid/util/Size;)V

    :goto_2
    move-object/from16 v0, p0

    .line 21
    iget-object v1, v0, Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation$onViewAdded$2$1$1;->$this_run:Lcom/motorola/camera/cli/content/presentation/CliPhotoPreviewPresentation;

    .line 22
    iget-object v1, v1, Lcom/motorola/camera/cli/content/presentation/BaseCliPresentationViewHolder;->view:Landroid/view/View;

    if-eqz v1, :cond_5

    .line 23
    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v1, v0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_5
    return-void
.end method
