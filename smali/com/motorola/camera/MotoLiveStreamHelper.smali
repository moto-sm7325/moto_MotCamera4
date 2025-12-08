.class public final Lcom/motorola/camera/MotoLiveStreamHelper;
.super Ljava/lang/Object;
.source "MotoLiveStreamHelper.java"

# interfaces
.implements Lcom/google/firebase/inject/Deferred$DeferredHandler;


# static fields
.field public static final ScrollingPagerIndicator:[I

.field public static final instance:Lcom/motorola/camera/MotoLiveStreamHelper;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/motorola/camera/MotoLiveStreamHelper;

    invoke-direct {v0}, Lcom/motorola/camera/MotoLiveStreamHelper;-><init>()V

    sput-object v0, Lcom/motorola/camera/MotoLiveStreamHelper;->instance:Lcom/motorola/camera/MotoLiveStreamHelper;

    const/16 v0, 0xa

    new-array v0, v0, [I

    .line 2
    fill-array-data v0, :array_0

    sput-object v0, Lcom/motorola/camera/MotoLiveStreamHelper;->ScrollingPagerIndicator:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f040425
        0x7f040426
        0x7f040427
        0x7f040428
        0x7f040429
        0x7f04042a
        0x7f04042b
        0x7f04042c
        0x7f04042d
        0x7f04042e
    .end array-data
.end method

.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createMotoLiveStreamIntent(Z)Landroid/content/Intent;
    .locals 2

    .line 1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.motorola.livestream.intent.ACTION_CREATE_LIVE_STREAM"

    .line 2
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.motorola.livestream"

    .line 3
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-nez p0, :cond_2

    .line 4
    invoke-static {}, Lcom/motorola/camera/settings/SettingsHelper;->isCurrentBackCamera()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 5
    :cond_0
    invoke-static {}, Lcom/motorola/camera/settings/SettingsManager;->getCurrentCameraType()Lcom/motorola/camera/settings/CameraType;

    move-result-object p0

    sget-object v1, Lcom/motorola/camera/settings/CameraType;->FRONT_MAIN:Lcom/motorola/camera/settings/CameraType;

    if-ne p0, v1, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x2

    :goto_0
    const-string v1, "com.motorola.livestream.intent.EXTRA_CAMERA"

    .line 6
    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_2
    return-object v0
.end method
