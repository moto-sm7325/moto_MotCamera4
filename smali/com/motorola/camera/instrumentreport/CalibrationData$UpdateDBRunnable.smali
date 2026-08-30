.class public final Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;
.super Ljava/lang/Object;
.source "CalibrationData.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/camera/instrumentreport/CalibrationData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "UpdateDBRunnable"
.end annotation


# instance fields
.field public final mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

.field public final synthetic this$0:Lcom/motorola/camera/instrumentreport/CalibrationData;


# direct methods
.method public constructor <init>(Lcom/motorola/camera/instrumentreport/CalibrationData;Lcom/motorola/camera/photometadata/PhotoMetadata;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->this$0:Lcom/motorola/camera/instrumentreport/CalibrationData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->this$0:Lcom/motorola/camera/instrumentreport/CalibrationData;

    .line 2
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 3
    :try_start_0
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->groupDBquery(Ljava/lang/Boolean;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 4
    :try_start_1
    sget-boolean v3, Lcom/motorola/camera/instrumentreport/CalibrationData;->mBuildUpdated:Z

    if-eqz v3, :cond_0

    .line 5
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3}, Lcom/motorola/camera/instrumentreport/CalibrationData;->groupDBquery(Ljava/lang/Boolean;)Landroid/database/Cursor;

    goto :goto_1

    :cond_0
    if-eqz v2, :cond_3

    .line 6
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v3

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_3

    .line 7
    invoke-interface {v2, v4}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 8
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "CalibrationBackCam"

    .line 9
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 10
    sget-boolean v6, Lcom/motorola/camera/instrumentreport/CalibrationData;->mFrontCamUsed:Z

    if-nez v6, :cond_1

    .line 11
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    const-string v6, "CalibrationFrontCam"

    .line 12
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 13
    sget-boolean v5, Lcom/motorola/camera/instrumentreport/CalibrationData;->mFrontCamUsed:Z

    if-eqz v5, :cond_2

    .line 14
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 15
    :goto_1
    invoke-static {v2}, Lcom/motorola/camera/Util;->closeSilently(Ljava/io/Closeable;)V

    goto :goto_3

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    move-object v1, v2

    goto/16 :goto_b

    :catch_0
    move-exception v3

    goto :goto_2

    :catchall_1
    move-exception p0

    goto/16 :goto_b

    :catch_1
    move-exception v2

    move-object v3, v2

    move-object v2, v1

    :goto_2
    :try_start_2
    const-string v4, "CalibrationData"

    .line 16
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Exception;"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 17
    :cond_3
    invoke-static {v2}, Lcom/motorola/camera/Util;->closeSilently(Ljava/io/Closeable;)V

    .line 18
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 19
    :goto_3
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 20
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 21
    sget-boolean v3, Lcom/motorola/camera/instrumentreport/CalibrationData;->mFrontCamUsed:Z

    if-eqz v3, :cond_4

    const-string v3, "CalibrationFrontCam"

    goto :goto_4

    :cond_4
    const-string v3, "CalibrationBackCam"

    :goto_4
    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    aput-object v3, v5, v0

    const-string v0, "RAW_SQL"

    const-string v6, "select keytag from events WHERE keytype = ? "

    .line 22
    invoke-virtual {v2, v0, v6}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SELECTION_ARGS"

    .line 23
    invoke-virtual {v2, v0, v5}, Landroid/os/BaseBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 24
    sget-boolean v0, Lcom/motorola/camera/instrumentreport/CalibrationData;->mOneTimeCalibrationNotUpdated:Z

    if-eqz v0, :cond_b

    .line 25
    sget-object v0, Lcom/motorola/camera/CameraApp;->sInstance:Lcom/motorola/camera/CameraApp;

    .line 26
    invoke-virtual {v0}, Lcom/motorola/camera/CameraApp;->getDebugReportPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 27
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 28
    sget-boolean v6, Lcom/motorola/camera/instrumentreport/CalibrationData;->mOneTimeCalibrationUpdatedBack:Z

    const-string v6, "CALIBRATION_BUILD_STRING"

    sget-object v7, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 29
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_5
    const-string v0, "WHERE_CLAUSE"

    const-string v6, "keytype = ?"

    .line 30
    invoke-virtual {v2, v0, v6}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "WHERE_ARGS"

    .line 31
    invoke-virtual {v2, v0, v5}, Landroid/os/BaseBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 32
    invoke-static {}, Lcom/motorola/camera/instrumentreport/InstrumentReportDBAccessor;->getInstance()Lcom/motorola/camera/instrumentreport/InstrumentReportDBAccessor;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/motorola/camera/instrumentreport/InstrumentReportDBAccessor;->deleteData(Landroid/os/Bundle;)I

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 34
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_SENSOR_NAME:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "SENSOR_NAME"

    .line 35
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->this$0:Lcom/motorola/camera/instrumentreport/CalibrationData;

    iget-object v5, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v6, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_MNF_STATUS:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v5, v6}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$600(Lcom/motorola/camera/instrumentreport/CalibrationData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "MNF Calibration Status"

    .line 37
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->this$0:Lcom/motorola/camera/instrumentreport/CalibrationData;

    iget-object v5, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v6, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_AWB_STATUS:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v5, v6}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$600(Lcom/motorola/camera/instrumentreport/CalibrationData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AWB Calibration Status"

    .line 39
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->this$0:Lcom/motorola/camera/instrumentreport/CalibrationData;

    iget-object v5, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v6, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_AF_STATUS:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v5, v6}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$600(Lcom/motorola/camera/instrumentreport/CalibrationData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AF Calibration Status"

    .line 41
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->this$0:Lcom/motorola/camera/instrumentreport/CalibrationData;

    iget-object v5, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v6, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_LS_STATUS:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v5, v6}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$600(Lcom/motorola/camera/instrumentreport/CalibrationData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "LS Calibration Status"

    .line 43
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->this$0:Lcom/motorola/camera/instrumentreport/CalibrationData;

    iget-object v5, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v6, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_PDAF_STATUS:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v5, v6}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$600(Lcom/motorola/camera/instrumentreport/CalibrationData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "PDAF Calibration Status"

    .line 45
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->this$0:Lcom/motorola/camera/instrumentreport/CalibrationData;

    iget-object v5, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v6, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_DUAL_STATUS:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v5, v6}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$600(Lcom/motorola/camera/instrumentreport/CalibrationData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "DUAL Calibration Status"

    .line 47
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_VERSION:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "CAL_VERSION"

    .line 49
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_OTP_MANUFACTURE_ID:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "MANUFACTURE_ID"

    .line 51
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_OTP_MANUFACTURE_DATE:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "MANUFACTURE_DATE"

    .line 53
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_OTP_MANUFACTURE_LINE:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "MANUFACTURE_LINE"

    .line 55
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_OTP_SENSOR_SERIAL_NUM:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "SENSOR_SERIAL_NUM"

    .line 57
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_OTP_MOT_PART_NUM:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "MOT_PART_NUM"

    .line 59
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_OTP_LENS_ID:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "LENS_ID"

    .line 61
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_OTP_FACTORY_ID:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "FACTORY_ID"

    .line 63
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_OTP_IR_FILTER:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "IR_FILTER"

    .line 65
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_CIE_LIL_X_SOURCE_1:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "CIE_LIL_X_SOURCE_1"

    .line 67
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_CIE_LIL_Y_SOURCE_1:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "CIE_LIL_Y_SOURCE_1"

    .line 69
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_CIE_BIG_Y_SOURCE_1:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "CIE_BIG_Y_SOURCE_1"

    .line 71
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_AWB_SOURCE_1_R:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AWB_SOURCE_1_R"

    .line 73
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_AWB_SOURCE_1_Gr:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AWB_SOURCE_1_Gr"

    .line 75
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_AWB_SOURCE_1_Gb:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AWB_SOURCE_1_Gb"

    .line 77
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_AWB_SOURCE_1_B:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AWB_SOURCE_1_B"

    .line 79
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_AWB_SOURCE_1_GOLDEN_R:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AWB_SOURCE_1_GOLDEN_R"

    .line 81
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_AWB_SOURCE_1_GOLDEN_Gr:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AWB_SOURCE_1_GOLDEN_Gr"

    .line 83
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_AWB_SOURCE_1_GOLDEN_Gb:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AWB_SOURCE_1_GOLDEN_Gb"

    .line 85
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_AWB_SOURCE_1_GOLDEN_B:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AWB_SOURCE_1_GOLDEN_B"

    .line 87
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_BLACK_LEVEL_R:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "BLACK_LEVEL_R"

    .line 89
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_BLACK_LEVEL_Gr:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "BLACK_LEVEL_Gr"

    .line 91
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_BLACK_LEVEL_Gb:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "BLACK_LEVEL_Gb"

    .line 93
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_BLACK_LEVEL_B:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "BLACK_LEVEL_B"

    .line 95
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_AWB_SOURCE_1_RG:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AWB_SOURCE_1_RG"

    .line 97
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_AWB_SOURCE_1_BG:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AWB_SOURCE_1_BG"

    .line 99
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_AWB_SOURCE_1_GRGB:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AWB_SOURCE_1_GRGB"

    .line 101
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_ACTUATOR_CAL_VER:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AF_CAL_VER"

    .line 103
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_ACTUATOR_HW_REV:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AF_HW_REV"

    .line 105
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_ACTUATOR_INF_DAC:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AF_INF_DAC"

    .line 107
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_ACTUATOR_MACRO_DAC:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AF_MACRO_DAC"

    .line 109
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_ACTUATOR_INF_DAC_ORG:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AF_INF_DAC_ORG"

    .line 111
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_ACTUATOR_MACRO_DAC_ORG:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AF_MACRO_DAC_ORG"

    .line 113
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_ACTUATOR_ACTUATOR_ID:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AF_ACTUATOR_ID"

    .line 115
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->this$0:Lcom/motorola/camera/instrumentreport/CalibrationData;

    iget-object v5, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v6, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_CALSTATUS:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v5, v6}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v5

    .line 117
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v5, :cond_6

    move-object v2, v1

    goto :goto_5

    .line 118
    :cond_6
    :try_start_3
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 119
    sget-object v5, Lcom/motorola/camera/instrumentreport/CalibrationData;->mCalibrationStatusMap:Landroid/util/SparseArray;

    invoke-virtual {v5, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_5

    :catch_2
    const-string v2, "Parse Error"

    :goto_5
    const-string v5, "CALSTATUS"

    .line 120
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->this$0:Lcom/motorola/camera/instrumentreport/CalibrationData;

    iget-object v5, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v6, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_COLOR_ENABLED:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v5, v6}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$800(Lcom/motorola/camera/instrumentreport/CalibrationData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "COLOR_ENABLED"

    .line 122
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->this$0:Lcom/motorola/camera/instrumentreport/CalibrationData;

    iget-object v5, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v6, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_ROLLOFF_ENABLED:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v5, v6}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$800(Lcom/motorola/camera/instrumentreport/CalibrationData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "ROLLOFF_ENABLED"

    .line 124
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->this$0:Lcom/motorola/camera/instrumentreport/CalibrationData;

    iget-object v5, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v6, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_AF_CAL_INFO_VALID:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v5, v6}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$800(Lcom/motorola/camera/instrumentreport/CalibrationData;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "AF_CAL_INFO_VALID"

    .line 126
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_CHECK_CIE_OTP:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "CHECK_CIE_OTP"

    .line 128
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_CAL_CHECK_AWB_OTP:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "CHECK_AWB_OTP"

    .line 130
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_BOKEH_BLUR_INTENSITY:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "BLUR_INTENSITY"

    .line 132
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_BOKEH_ROI_LEFT:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "ROI_LEFT"

    .line 134
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_BOKEH_ROI_TOP:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "ROI_TOP"

    .line 136
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_BOKEH_ROI_WIDTH:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "ROI_WIDTH"

    .line 138
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_BOKEH_ROI_HEIGHT:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "ROI_HEIGHT"

    .line 140
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_LIB_VERSION:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "HDRPLUS_LIB_VERSION"

    .line 142
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_DATASET_VERSION:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "HDRPLUS_DATASET_VERSION"

    .line 144
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_SCENE_KPI:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "HDRPLUS_SCENE_KPI"

    .line 146
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_SNAPSHOT_KPI:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "HDRPLUS_SNAPSHOT_KPI"

    .line 148
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_EXPOSURE_COMPENSATION:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    .line 150
    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "LABEL_HDRPLUS_EXPOSURE_COMPENSATION"

    .line 151
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_TARGET_BRIGHTNESS:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "LABEL_HDRPLUS_TARGET_BRIGHTNESS"

    .line 153
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_CURRENT_BRIGHTNESS:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "LABEL_HDRPLUS_CURRENT_BRIGHTNESS"

    .line 155
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_BLACK_LEVEL:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "HDRPLUS_BLACK_LEVEL"

    .line 157
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_WHITE_LEVEL:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "HDRPLUS_WHITE_LEVEL"

    .line 159
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_WHITE_BALANCE:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "HDRPLUS_WHITE_BALANCE"

    .line 161
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_CCM:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "HDRPLUS_CCM"

    .line 163
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_LENS_SHADING:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "HDRPLUS_LENS_SHADING"

    .line 165
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_DESCRIPTOR:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "LABEL_HDRPLUS_DESCRIPTOR"

    .line 167
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_ZOOM:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "LABEL_HDRPLUS_ZOOM"

    .line 169
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v5, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_FACES:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {v2, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "LABEL_HDRPLUS_FACES"

    .line 171
    invoke-static {v2, v0, v3, v5, v2}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    iget-object p0, p0, Lcom/motorola/camera/instrumentreport/CalibrationData$UpdateDBRunnable;->mMetaData:Lcom/motorola/camera/photometadata/PhotoMetadata;

    sget-object v2, Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;->TAG_HDRPLUS_AE_REGION:Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;

    invoke-virtual {p0, v2}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getMnStringValue(Lcom/motorola/camera/photometadata/MotMakerNotesParser$Tags;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "LABEL_HDRPLUS_AE_REGION"

    .line 173
    invoke-static {p0, v0, v3, v2, p0}, Lcom/motorola/camera/instrumentreport/CalibrationData;->access$500(Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    invoke-static {}, Lcom/motorola/camera/instrumentreport/InstrumentReportDBAccessor;->getInstance()Lcom/motorola/camera/instrumentreport/InstrumentReportDBAccessor;

    move-result-object p0

    .line 175
    monitor-enter p0

    .line 176
    :try_start_4
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/InstrumentReportDBAccessor;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-nez v2, :cond_8

    .line 177
    :cond_7
    :try_start_5
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/InstrumentReportDBAccessor;->mInstrumentReportDBHelper:Lcom/motorola/camera/instrumentreport/InstrumentReportDBHelper;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    iput-object v2, p0, Lcom/motorola/camera/instrumentreport/InstrumentReportDBAccessor;->mDB:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_5
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_5 .. :try_end_5} :catch_4
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 178
    :cond_8
    :try_start_6
    iget-object v2, p0, Lcom/motorola/camera/instrumentreport/InstrumentReportDBAccessor;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 179
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ContentValues;

    .line 180
    iget-object v3, p0, Lcom/motorola/camera/instrumentreport/InstrumentReportDBAccessor;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v5, "events"

    invoke-virtual {v3, v5, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    goto :goto_6

    .line 181
    :cond_9
    iget-object v0, p0, Lcom/motorola/camera/instrumentreport/InstrumentReportDBAccessor;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_6
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_7

    :catchall_2
    move-exception v0

    goto :goto_8

    :catch_3
    move-exception v0

    :try_start_7
    const-string v1, "InstrumentReportDBAccessor"

    .line 182
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Exception getting DB connection:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 183
    :goto_7
    :try_start_8
    iget-object v0, p0, Lcom/motorola/camera/instrumentreport/InstrumentReportDBAccessor;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 184
    monitor-exit p0

    goto :goto_9

    .line 185
    :goto_8
    :try_start_9
    iget-object v1, p0, Lcom/motorola/camera/instrumentreport/InstrumentReportDBAccessor;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 186
    throw v0

    :catch_4
    move-exception v0

    const-string v1, "InstrumentReportDBAccessor"

    .line 187
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Exception getting DB connection:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 188
    monitor-exit p0

    .line 189
    :goto_9
    sget-boolean p0, Lcom/motorola/camera/instrumentreport/CalibrationData;->mFrontCamUsed:Z

    if-eqz p0, :cond_a

    .line 190
    sput-boolean v4, Lcom/motorola/camera/instrumentreport/CalibrationData;->mOneTimeCalibrationUpdatedFront:Z

    goto :goto_a

    .line 191
    :cond_a
    sput-boolean v4, Lcom/motorola/camera/instrumentreport/CalibrationData;->mOneTimeCalibrationUpdatedBack:Z

    goto :goto_a

    :catchall_3
    move-exception v0

    .line 192
    monitor-exit p0

    throw v0

    :cond_b
    :goto_a
    return-void

    .line 193
    :goto_b
    invoke-static {v1}, Lcom/motorola/camera/Util;->closeSilently(Ljava/io/Closeable;)V

    .line 194
    throw p0
.end method
