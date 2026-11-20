.class Lcom/foobnix/pdf/info/DialogSpeedRead$2;
.super Ljava/lang/Object;
.source "DialogSpeedRead.java"

# interfaces
.implements Lcom/foobnix/android/utils/IntegerResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/DialogSpeedRead;->show(Landroid/content/Context;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(I)Z
    .locals 1

    .line 74
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->fastManyWords:I

    const/4 p1, 0x0

    return p1
.end method
