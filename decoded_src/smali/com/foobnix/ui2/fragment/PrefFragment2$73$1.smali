.class Lcom/foobnix/ui2/fragment/PrefFragment2$73$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$73;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$73;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$73;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2236
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$73$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$73;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorSelected(Ljava/lang/Integer;)V
    .locals 2

    .line 2239
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/foobnix/model/AppState;->userColor:I

    .line 2240
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/foobnix/model/AppState;->tintColor:I

    .line 2241
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sput v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    .line 2242
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$73$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$73;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$73;->val$img:Landroid/widget/ImageView;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 2244
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$73$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$73;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$73;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->onTintChanged()V

    .line 2245
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$73$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$73;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$73;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->sendNotifyTintChanged()V

    .line 2247
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$73$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$73;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$73;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    .line 2249
    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    return-void
.end method
