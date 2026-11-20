.class Lcom/foobnix/pdf/info/view/DragingDialogs$21$3;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$21;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2321
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onItemLongClick$0(Lcom/foobnix/pdf/info/wrapper/DocumentController;ILandroid/view/MenuItem;)Z
    .locals 1

    .line 2330
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2331
    const-string v0, "text/plain"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2332
    const-string v0, "android.intent.extra.TEXT"

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getTextForPage(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2333
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    .line 2334
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p0

    sget v0, Lcom/foobnix/pdf/info/R$string;->share:I

    .line 2335
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 2333
    invoke-static {p2, p0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$onItemLongClick$1(Lcom/foobnix/pdf/info/wrapper/DocumentController;ILandroid/view/MenuItem;)Z
    .locals 0

    .line 2342
    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/ExtUtils;->sharePage(Lcom/foobnix/pdf/info/wrapper/DocumentController;I)V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$onItemLongClick$2(Lcom/foobnix/pdf/info/wrapper/DocumentController;ILandroid/view/MenuItem;)Z
    .locals 1

    .line 2349
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p2

    const-string v0, "clipboard"

    invoke-virtual {p2, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/ClipboardManager;

    .line 2351
    sget v0, Lcom/foobnix/pdf/info/R$string;->copy_text:I

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 2352
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getTextForPage(I)Ljava/lang/String;

    move-result-object p1

    .line 2351
    invoke-static {v0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    .line 2353
    invoke-virtual {p2, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 2354
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p0

    sget p1, Lcom/foobnix/pdf/info/R$string;->copy_text:I

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 2323
    invoke-static {}, Lcom/foobnix/android/utils/Vibro;->vibrate()V

    .line 2325
    new-instance p1, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-direct {p1, p2}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/view/View;)V

    .line 2326
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p2

    sget p4, Lcom/foobnix/pdf/info/R$string;->share_as_text:I

    .line 2327
    invoke-virtual {p2, p4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p2

    sget p4, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_578_share:I

    .line 2328
    invoke-virtual {p2, p4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p2

    iget-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object p4, p4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance p5, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3$$ExternalSyntheticLambda0;

    invoke-direct {p5, p4, p3}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;I)V

    .line 2329
    invoke-virtual {p2, p5}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 2338
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p2

    sget p4, Lcom/foobnix/pdf/info/R$string;->share_as_image:I

    .line 2339
    invoke-virtual {p2, p4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p2

    sget p4, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_38_picture:I

    .line 2340
    invoke-virtual {p2, p4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p2

    iget-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object p4, p4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance p5, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3$$ExternalSyntheticLambda1;

    invoke-direct {p5, p4, p3}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3$$ExternalSyntheticLambda1;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;I)V

    .line 2341
    invoke-virtual {p2, p5}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 2345
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p2

    sget p4, Lcom/foobnix/pdf/info/R$string;->copy_text:I

    .line 2346
    invoke-virtual {p2, p4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p2

    sget p4, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_614_copy:I

    .line 2347
    invoke-virtual {p2, p4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p2

    iget-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object p4, p4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance p5, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3$$ExternalSyntheticLambda2;

    invoke-direct {p5, p4, p3}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3$$ExternalSyntheticLambda2;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;I)V

    .line 2348
    invoke-virtual {p2, p5}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 2357
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    const/4 p1, 0x1

    return p1
.end method
