.class public final synthetic Lcom/foobnix/ui2/MainTabs2$10$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/ump/ConsentInformation$OnConsentInfoUpdateFailureListener;


# instance fields
.field public final synthetic f$0:Lcom/google/android/ump/ConsentInformation;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/ump/ConsentInformation;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2$10$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/ump/ConsentInformation;

    return-void
.end method


# virtual methods
.method public final onConsentInfoUpdateFailure(Lcom/google/android/ump/FormError;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$10$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/ump/ConsentInformation;

    invoke-static {v0, p1}, Lcom/foobnix/ui2/MainTabs2$10;->lambda$onConsentFormLoadSuccess$0(Lcom/google/android/ump/ConsentInformation;Lcom/google/android/ump/FormError;)V

    return-void
.end method
