.class Lcom/foobnix/ui2/MainTabs2$10;
.super Ljava/lang/Object;
.source "MainTabs2.java"

# interfaces
.implements Lcom/google/android/ump/UserMessagingPlatform$OnConsentFormLoadSuccessListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/MainTabs2;->loadForm(Lcom/google/android/ump/ConsentInformation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/MainTabs2;

.field final synthetic val$consentInformation:Lcom/google/android/ump/ConsentInformation;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/MainTabs2;Lcom/google/android/ump/ConsentInformation;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 667
    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2$10;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iput-object p2, p0, Lcom/foobnix/ui2/MainTabs2$10;->val$consentInformation:Lcom/google/android/ump/ConsentInformation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onConsentFormLoadSuccess$0(Lcom/google/android/ump/ConsentInformation;Lcom/google/android/ump/FormError;)V
    .locals 0

    .line 672
    invoke-virtual {p0}, Lcom/google/android/ump/ConsentInformation;->getConsentStatus()Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    sget-object p0, Lcom/google/android/ump/ConsentInformation$ConsentStatus;->OBTAINED:Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    if-eqz p1, :cond_0

    .line 675
    invoke-interface {p1}, Lcom/google/android/ump/FormError;->getErrorCode()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1}, Lcom/google/android/ump/FormError;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "formError"

    invoke-static {p1, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onConsentFormLoadSuccess(Lcom/google/android/ump/ConsentForm;)V
    .locals 3

    .line 670
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$10;->val$consentInformation:Lcom/google/android/ump/ConsentInformation;

    invoke-virtual {v0}, Lcom/google/android/ump/ConsentInformation;->getConsentStatus()Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    move-result-object v0

    sget-object v1, Lcom/google/android/ump/ConsentInformation$ConsentStatus;->REQUIRED:Lcom/google/android/ump/ConsentInformation$ConsentStatus;

    if-ne v0, v1, :cond_0

    .line 671
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$10;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v1, p0, Lcom/foobnix/ui2/MainTabs2$10;->val$consentInformation:Lcom/google/android/ump/ConsentInformation;

    new-instance v2, Lcom/foobnix/ui2/MainTabs2$10$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/foobnix/ui2/MainTabs2$10$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/ump/ConsentInformation;)V

    invoke-virtual {p1, v0, v2}, Lcom/google/android/ump/ConsentForm;->show(Ljava/lang/Object;Lcom/google/android/ump/ConsentInformation$OnConsentInfoUpdateFailureListener;)V

    :cond_0
    return-void
.end method
