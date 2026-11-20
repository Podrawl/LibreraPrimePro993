.class Lcom/foobnix/pdf/info/view/Dialogs$12;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->customValueDialog(Landroid/content/Context;ILcom/foobnix/android/utils/IntegerResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$myValue:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$reponse:Lcom/foobnix/android/utils/IntegerResponse;


# direct methods
.method constructor <init>(Lcom/foobnix/android/utils/IntegerResponse;Lcom/foobnix/pdf/info/view/CustomSeek;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 587
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$12;->val$reponse:Lcom/foobnix/android/utils/IntegerResponse;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$12;->val$myValue:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 591
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$12;->val$reponse:Lcom/foobnix/android/utils/IntegerResponse;

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$12;->val$myValue:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/view/CustomSeek;->getCurrentValue()I

    move-result p2

    invoke-interface {p1, p2}, Lcom/foobnix/android/utils/IntegerResponse;->onResultRecive(I)Z

    return-void
.end method
