.class public final Lcom/motorola/camera/R$styleable;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/datatransport/runtime/scheduling/persistence/SQLiteEventStore$Function;


# static fields
.field public static final IndicatorBubbleSeekBar:[I

.field public static final ProModeSliderBar:[I

.field public static final RoundedImageView:[I

.field public static final instance:Lcom/motorola/camera/R$styleable;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/motorola/camera/R$styleable;

    invoke-direct {v0}, Lcom/motorola/camera/R$styleable;-><init>()V

    sput-object v0, Lcom/motorola/camera/R$styleable;->instance:Lcom/motorola/camera/R$styleable;

    const/4 v0, 0x3

    new-array v0, v0, [I

    .line 2
    fill-array-data v0, :array_0

    sput-object v0, Lcom/motorola/camera/R$styleable;->IndicatorBubbleSeekBar:[I

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/motorola/camera/R$styleable;->ProModeSliderBar:[I

    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lcom/motorola/camera/R$styleable;->RoundedImageView:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f04023a
        0x7f04023b
        0x7f04023c
    .end array-data

    :array_1
    .array-data 4
        0x7f04023d
        0x7f04023e
    .end array-data

    :array_2
    .array-data 4
        0x101011d
        0x7f040076
        0x7f040077
        0x7f040146
        0x7f040147
        0x7f040148
        0x7f040149
        0x7f04014a
        0x7f040351
        0x7f040383
        0x7f0404e6
        0x7f0404e7
        0x7f0404e8
    .end array-data
.end method

.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/database/Cursor;

    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
