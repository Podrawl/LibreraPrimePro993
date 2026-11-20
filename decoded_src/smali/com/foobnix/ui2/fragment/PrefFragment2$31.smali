.class Lcom/foobnix/ui2/fragment/PrefFragment2$31;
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
.field final synthetic val$isBookCoverEffect:Landroid/widget/CheckBox;

.field final synthetic val$isBorderAndShadow:Landroid/widget/CheckBox;

.field final synthetic val$isCropBookCovers:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1226
    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$31;->val$isCropBookCovers:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$31;->val$isBookCoverEffect:Landroid/widget/CheckBox;

    iput-object p4, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$31;->val$isBorderAndShadow:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 1231
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isShowImages:Z

    .line 1232
    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 1233
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$31;->val$isCropBookCovers:Landroid/widget/CheckBox;

    .line 1234
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget-boolean p2, p2, Lcom/foobnix/model/AppState;->isShowImages:Z

    .line 1233
    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 1235
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$31;->val$isBookCoverEffect:Landroid/widget/CheckBox;

    .line 1236
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget-boolean p2, p2, Lcom/foobnix/model/AppState;->isShowImages:Z

    .line 1235
    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 1237
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$31;->val$isBorderAndShadow:Landroid/widget/CheckBox;

    .line 1238
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget-boolean p2, p2, Lcom/foobnix/model/AppState;->isShowImages:Z

    .line 1237
    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setEnabled(Z)V

    return-void
.end method
