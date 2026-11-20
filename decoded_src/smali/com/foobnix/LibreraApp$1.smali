.class Lcom/foobnix/LibreraApp$1;
.super Lcom/google/android/gms/ads/initialization/OnInitializationCompleteListener;
.source "LibreraApp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/LibreraApp;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Lcom/foobnix/LibreraApp;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 80
    invoke-direct {p0}, Lcom/google/android/gms/ads/initialization/OnInitializationCompleteListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onInitializationComplete(Lcom/google/android/gms/ads/initialization/InitializationStatus;)V
    .locals 1

    const/4 p1, 0x0

    .line 85
    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "ads-complete"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method
