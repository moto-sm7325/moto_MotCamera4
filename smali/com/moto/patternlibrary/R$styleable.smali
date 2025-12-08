.class public Lcom/moto/patternlibrary/R$styleable;
.super Ljava/lang/Object;


# static fields
.field public static final DropDownGalleryView:[I

.field public static final MotoCardView:[I

.field public static final PaginatedNavigationBar:[I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    const/4 v0, 0x4

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/moto/patternlibrary/R$styleable;->DropDownGalleryView:[I

    const/16 v1, 0xb

    new-array v1, v1, [I

    fill-array-data v1, :array_1

    sput-object v1, Lcom/moto/patternlibrary/R$styleable;->MotoCardView:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lcom/moto/patternlibrary/R$styleable;->PaginatedNavigationBar:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f04019e
        0x7f0403d1
        0x7f0404ec
        0x7f04051b
    .end array-data

    :array_1
    .array-data 4
        0x7f040138
        0x7f04020b
        0x7f040220
        0x7f04034e
        0x7f040373
        0x7f040374
        0x7f040386
        0x7f040387
        0x7f0403ae
        0x7f0403af
        0x7f040467
    .end array-data

    :array_2
    .array-data 4
        0x7f040373
        0x7f0403ae
        0x7f040407
        0x7f040408
    .end array-data
.end method

.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getEdgePath(FFFLcom/google/android/material/shape/ShapePath;)V
    .locals 0

    const/4 p0, 0x0

    invoke-virtual {p4, p1, p0}, Lcom/google/android/material/shape/ShapePath;->lineTo(FF)V

    return-void
.end method
