.class public final Lcom/motorola/camera/analytics/WidgetTapEvent;
.super Lcom/motorola/camera/analytics/LogEvent;
.source "WidgetTapEvent.java"


# static fields
.field public static final FIRST_TIME:Lcom/motorola/camera/analytics/Attributes/IntegerAttribute;

.field public static final WIDGET_TYPE:Lcom/motorola/camera/analytics/Attributes/IntegerAttribute;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lcom/motorola/camera/analytics/Attributes/IntegerAttribute;

    const-string v1, "TYPE"

    invoke-direct {v0, v1}, Lcom/motorola/camera/analytics/Attributes/IntegerAttribute;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/motorola/camera/analytics/WidgetTapEvent;->WIDGET_TYPE:Lcom/motorola/camera/analytics/Attributes/IntegerAttribute;

    .line 2
    new-instance v0, Lcom/motorola/camera/analytics/Attributes/IntegerAttribute;

    const/4 v1, 0x0

    const-string v2, "FRSTTME"

    invoke-direct {v0, v2, v1}, Lcom/motorola/camera/analytics/Attributes/IntegerAttribute;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/motorola/camera/analytics/WidgetTapEvent;->FIRST_TIME:Lcom/motorola/camera/analytics/Attributes/IntegerAttribute;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/motorola/camera/analytics/LogEvent;-><init>()V

    return-void
.end method


# virtual methods
.method public final addData(Lcom/motorola/camera/analytics/SynchronizedBundle;Landroid/os/Bundle;Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p3, Lcom/motorola/camera/analytics/WidgetTapData;

    .line 2
    sget-object p0, Lcom/motorola/camera/analytics/WidgetTapEvent;->FIRST_TIME:Lcom/motorola/camera/analytics/Attributes/IntegerAttribute;

    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/motorola/camera/analytics/Attributes/IntegerAttribute;->record(Landroid/os/Bundle;Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 3
    throw p0
.end method

.method public final getEventType$enumunboxing$()I
    .locals 0

    const/4 p0, 0x7

    return p0
.end method

.method public final getEventVersion()Ljava/lang/String;
    .locals 0

    const-string p0, "1.0"

    return-object p0
.end method
