.class Lcom/foobnix/ui2/fragment/SearchFragment2$3;
.super Landroid/content/BroadcastReceiver;
.source "SearchFragment2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 154
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 158
    sget-object p1, Lcom/foobnix/ui2/BooksService;->RESULT_SEARCH_FINISH:Ljava/lang/String;

    const-string v0, "android.intent.extra.TEXT"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 159
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderAsync()V

    .line 160
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget p2, Lcom/foobnix/pdf/info/R$string;->search:I

    invoke-virtual {p1, p2}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    .line 161
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->onRefresh:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setActivated(Z)V

    .line 163
    sget-boolean p1, Lcom/foobnix/pdf/info/AppsConfig;->IS_LOG:Z

    if-eqz p1, :cond_5

    .line 164
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {p2}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/foobnix/android/utils/Apps;->getApplicationName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/AutoCompleteTextView;->setHint(Ljava/lang/CharSequence;)V

    return-void

    .line 167
    :cond_0
    sget-object p1, Lcom/foobnix/ui2/BooksService;->RESULT_SEARCH_COUNT:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_2

    .line 168
    const-string p1, "android.intent.extra.INDEX"

    invoke-virtual {p2, p1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-lez p1, :cond_1

    .line 170
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p2, p2, Lcom/foobnix/ui2/fragment/SearchFragment2;->countBooks:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    :cond_1
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget p2, Lcom/foobnix/pdf/info/R$string;->searching_please_wait_:I

    invoke-virtual {p1, p2}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    .line 173
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->onRefresh:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setActivated(Z)V

    return-void

    .line 174
    :cond_2
    sget-object p1, Lcom/foobnix/ui2/BooksService;->RESULT_BUILD_LIBRARY:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 175
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->onRefresh:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setActivated(Z)V

    .line 176
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget p2, Lcom/foobnix/pdf/info/R$string;->extracting_information_from_books:I

    invoke-virtual {p1, p2}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    return-void

    .line 177
    :cond_3
    sget-object p1, Lcom/foobnix/ui2/BooksService;->RESULT_SEARCH_MESSAGE_TXT:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 178
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    const-string v0, "TEXT"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/AutoCompleteTextView;->setHint(Ljava/lang/CharSequence;)V

    return-void

    .line 179
    :cond_4
    sget-object p1, Lcom/foobnix/ui2/BooksService;->RESULT_NOTIFY_ALL:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 180
    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/2addr p1, v1

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 181
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;

    invoke-direct {p2}, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;-><init>()V

    .line 182
    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_5
    return-void
.end method
