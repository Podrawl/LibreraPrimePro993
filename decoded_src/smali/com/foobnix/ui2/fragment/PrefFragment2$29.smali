.class Lcom/foobnix/ui2/fragment/PrefFragment2$29;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$isCropBookCovers:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;Landroid/widget/CheckBox;)V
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

    .line 1186
    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$29;->val$isCropBookCovers:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 1191
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isBookCoverEffect:Z

    .line 1192
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 1193
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearDiscCache()V

    .line 1195
    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    if-eqz p2, :cond_0

    .line 1197
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$29;->val$isCropBookCovers:Landroid/widget/CheckBox;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 1198
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$29;->val$isCropBookCovers:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void

    .line 1200
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$29;->val$isCropBookCovers:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setEnabled(Z)V

    return-void
.end method
