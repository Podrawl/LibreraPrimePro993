.class Lcom/foobnix/pdf/info/AndroidWhatsNew$9$1;
.super Ljava/lang/Object;
.source "AndroidWhatsNew.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/AndroidWhatsNew$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/AndroidWhatsNew$9;Landroid/app/Activity;)V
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

    .line 300
    iput-object p2, p0, Lcom/foobnix/pdf/info/AndroidWhatsNew$9$1;->val$c:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 304
    iget-object v0, p0, Lcom/foobnix/pdf/info/AndroidWhatsNew$9$1;->val$c:Landroid/app/Activity;

    const-string v1, "https://emma.cloud.tabdigital.eu/s/E8froWd87JC6cM5"

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/Urls;->open(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
