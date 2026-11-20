.class Lcom/foobnix/ui2/fragment/PrefFragment2$12$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$12;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$12;

.field final synthetic val$k:I


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$12;I)V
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

    .line 524
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$12;

    iput p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12$1;->val$k:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    .line 527
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidthDP()I

    move-result p1

    iget v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12$1;->val$k:I

    div-int/2addr p1, v0

    add-int/lit8 p1, p1, -0x8

    .line 529
    sget v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 530
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->coverBigSize:I

    .line 532
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$12;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$12;->val$columsCount:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12$1;->val$k:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 533
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$12;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$12;->val$columsCount:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 535
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$12;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$12;->val$coverBigSize:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$12;

    iget v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$12;->val$max:I

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->coverBigSize:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 536
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->coverBigSize:I

    const/16 v2, 0x28

    .line 535
    invoke-virtual {p1, v2, v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    const/4 p1, 0x0

    return p1
.end method
