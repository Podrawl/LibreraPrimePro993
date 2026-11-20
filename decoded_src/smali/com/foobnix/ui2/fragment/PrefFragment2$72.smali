.class Lcom/foobnix/ui2/fragment/PrefFragment2$72;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

.field final synthetic val$intColor:I


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;I)V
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

    .line 2201
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$72;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    iput p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$72;->val$intColor:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2204
    iget p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$72;->val$intColor:I

    sput p1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    .line 2205
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$72;->val$intColor:I

    iput v0, p1, Lcom/foobnix/model/AppState;->tintColor:I

    .line 2206
    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 2208
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$72;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->onTintChanged()V

    .line 2209
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$72;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->sendNotifyTintChanged()V

    .line 2211
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$72;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    return-void
.end method
