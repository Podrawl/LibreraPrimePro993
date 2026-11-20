.class Lcom/foobnix/pdf/info/AndroidWhatsNew$4;
.super Ljava/lang/Object;
.source "AndroidWhatsNew.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/AndroidWhatsNew;->show2(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 157
    iput-object p1, p0, Lcom/foobnix/pdf/info/AndroidWhatsNew$4;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 161
    iget-object p1, p0, Lcom/foobnix/pdf/info/AndroidWhatsNew$4;->val$c:Landroid/content/Context;

    invoke-static {p1}, Lcom/foobnix/pdf/info/AndroidWhatsNew;->rateIT(Landroid/content/Context;)V

    return-void
.end method
