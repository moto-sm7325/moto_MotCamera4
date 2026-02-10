.class public final synthetic Lcom/motorola/camera/ui/widgets/AlertPopup$StorageFullPopupData$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/motorola/camera/ui/widgets/AlertPopup$OnClickListener;
.implements Lcom/google/android/exoplayer2/util/ListenerSet$IterationFinishedEvent;
.implements Lcom/google/android/exoplayer2/Bundleable$Creator;


# static fields
.field public static final synthetic INSTANCE:Lcom/motorola/camera/ui/widgets/AlertPopup$StorageFullPopupData$$ExternalSyntheticLambda0;

.field public static final synthetic INSTANCE$com$google$android$exoplayer2$analytics$DefaultAnalyticsCollector$$InternalSyntheticLambda$5$6327731e495d96868705b18cc9db21bcb6547e49f8c3b5d669e7cc57160230f4$0:Lcom/motorola/camera/ui/widgets/AlertPopup$StorageFullPopupData$$ExternalSyntheticLambda0;


# direct methods
.method public static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/motorola/camera/ui/widgets/AlertPopup$StorageFullPopupData$$ExternalSyntheticLambda0;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/motorola/camera/ui/widgets/AlertPopup$StorageFullPopupData$$ExternalSyntheticLambda0;-><init>(I)V

    sput-object v0, Lcom/motorola/camera/ui/widgets/AlertPopup$StorageFullPopupData$$ExternalSyntheticLambda0;->INSTANCE$com$google$android$exoplayer2$analytics$DefaultAnalyticsCollector$$InternalSyntheticLambda$5$6327731e495d96868705b18cc9db21bcb6547e49f8c3b5d669e7cc57160230f4$0:Lcom/motorola/camera/ui/widgets/AlertPopup$StorageFullPopupData$$ExternalSyntheticLambda0;

    new-instance v0, Lcom/motorola/camera/ui/widgets/AlertPopup$StorageFullPopupData$$ExternalSyntheticLambda0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/motorola/camera/ui/widgets/AlertPopup$StorageFullPopupData$$ExternalSyntheticLambda0;-><init>(I)V

    sput-object v0, Lcom/motorola/camera/ui/widgets/AlertPopup$StorageFullPopupData$$ExternalSyntheticLambda0;->INSTANCE:Lcom/motorola/camera/ui/widgets/AlertPopup$StorageFullPopupData$$ExternalSyntheticLambda0;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public fromBundle(Landroid/os/Bundle;)Lcom/google/android/exoplayer2/Bundleable;
    .locals 0

    sget-object p0, Lcom/google/android/exoplayer2/trackselection/TrackSelectionParameters;->DEFAULT_WITHOUT_CONTEXT:Lcom/google/android/exoplayer2/trackselection/TrackSelectionParameters;

    .line 1
    new-instance p0, Lcom/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;

    invoke-direct {p0, p1}, Lcom/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;-><init>(Landroid/os/Bundle;)V

    .line 2
    new-instance p1, Lcom/google/android/exoplayer2/trackselection/TrackSelectionParameters;

    invoke-direct {p1, p0}, Lcom/google/android/exoplayer2/trackselection/TrackSelectionParameters;-><init>(Lcom/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;)V

    return-object p1
.end method

.method public invoke(Ljava/lang/Object;Lcom/google/android/exoplayer2/util/FlagSet;)V
    .locals 0

    check-cast p1, Lcom/google/android/exoplayer2/analytics/AnalyticsListener;

    return-void
.end method

.method public onClick(Lcom/motorola/camera/ui/widgets/AlertPopup;)V
    .locals 3

    .line 1
    new-instance p0, Landroid/content/Intent;

    const-string v0, "android.os.storage.action.MANAGE_STORAGE"

    invoke-direct {p0, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide/32 v0, 0x9600000

    const-string v2, "android.os.storage.extra.REQUESTED_BYTES"

    .line 2
    invoke-virtual {p0, v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object p0

    const/high16 v0, 0x10000000

    .line 3
    invoke-virtual {p0, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p0

    .line 4
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
