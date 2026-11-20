.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$19;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

.field final synthetic val$app:Landroid/content/pm/ResolveInfo;

.field final synthetic val$customList:Ljava/util/List;

.field final synthetic val$editText:Landroid/widget/EditText;

.field final synthetic val$intentCustom:Landroid/content/Intent;

.field final synthetic val$intentProccessText:Landroid/content/Intent;

.field final synthetic val$intentSearch:Landroid/content/Intent;

.field final synthetic val$intentSend:Landroid/content/Intent;

.field final synthetic val$proccessTextList:Ljava/util/List;

.field final synthetic val$searchList:Ljava/util/List;

.field final synthetic val$sendList:Ljava/util/List;

.field final synthetic val$sp:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/EditText;Landroid/content/pm/ResolveInfo;Ljava/util/List;Landroid/content/Intent;Ljava/util/List;Landroid/content/Intent;Ljava/util/List;Landroid/content/Intent;Ljava/util/List;Landroid/content/Intent;Landroid/content/SharedPreferences;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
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

    .line 2034
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$editText:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$app:Landroid/content/pm/ResolveInfo;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$customList:Ljava/util/List;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentCustom:Landroid/content/Intent;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$proccessTextList:Ljava/util/List;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentProccessText:Landroid/content/Intent;

    iput-object p8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$searchList:Ljava/util/List;

    iput-object p9, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSearch:Landroid/content/Intent;

    iput-object p10, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$sendList:Ljava/util/List;

    iput-object p11, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSend:Landroid/content/Intent;

    iput-object p12, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$sp:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 2036
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$editText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2037
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->closeDialog()V

    .line 2038
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$app:Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 2039
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2042
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$customList:Ljava/util/List;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$app:Landroid/content/pm/ResolveInfo;

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "android.intent.category.LAUNCHER"

    const/high16 v3, 0x10200000

    const/16 v4, 0x21

    const-string v5, "dict-intent"

    const/4 v6, 0x0

    if-eqz v0, :cond_1

    .line 2043
    const-string v0, "customList"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 2045
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v4, :cond_0

    .line 2046
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentCustom:Landroid/content/Intent;

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 2048
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentCustom:Landroid/content/Intent;

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 2050
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentCustom:Landroid/content/Intent;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2051
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentCustom:Landroid/content/Intent;

    const/high16 v2, 0x10000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2052
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentCustom:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 2054
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentCustom:Landroid/content/Intent;

    const-string v1, "EXTRA_QUERY"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2055
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentCustom:Landroid/content/Intent;

    invoke-static {p1}, Lcom/foobnix/pdf/info/DictsHelper;->updateExtraGoldenDict(Landroid/content/Intent;)V

    .line 2057
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentCustom:Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "intentCustom"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 2060
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentCustom:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3

    :catch_0
    move-exception p1

    .line 2062
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {v0, v1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 2064
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2065
    new-array v0, v6, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 2070
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$proccessTextList:Ljava/util/List;

    iget-object v7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$app:Landroid/content/pm/ResolveInfo;

    invoke-interface {v0, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v7, "android.intent.extra.TEXT"

    if-eqz v0, :cond_3

    .line 2071
    const-string v0, "proccessTextList"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 2073
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v4, :cond_2

    .line 2074
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentProccessText:Landroid/content/Intent;

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 2077
    :cond_2
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentProccessText:Landroid/content/Intent;

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 2079
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentProccessText:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 2081
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentProccessText:Landroid/content/Intent;

    invoke-virtual {v0, v7, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2082
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentProccessText:Landroid/content/Intent;

    const-string v1, "android.intent.extra.PROCESS_TEXT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2083
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentProccessText:Landroid/content/Intent;

    const-string v1, "android.intent.extra.PROCESS_TEXT_READONLY"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2087
    :try_start_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentProccessText:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 2089
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {v0, v1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 2091
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2092
    new-array v0, v6, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 2094
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentProccessText:Landroid/content/Intent;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v5, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 2095
    :cond_3
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$searchList:Ljava/util/List;

    iget-object v8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$app:Landroid/content/pm/ResolveInfo;

    invoke-interface {v0, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 2096
    const-string v0, "searchList"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 2097
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v4, :cond_4

    .line 2098
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSearch:Landroid/content/Intent;

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 2100
    :cond_4
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSearch:Landroid/content/Intent;

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 2102
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSearch:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 2104
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSearch:Landroid/content/Intent;

    const-string v1, "query"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2105
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSearch:Landroid/content/Intent;

    invoke-virtual {v0, v7, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2108
    :try_start_2
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSearch:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    move-exception p1

    .line 2110
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {v0, v1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 2112
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2113
    new-array v0, v6, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 2115
    :goto_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSearch:Landroid/content/Intent;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v5, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_3

    .line 2116
    :cond_5
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$sendList:Ljava/util/List;

    iget-object v8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$app:Landroid/content/pm/ResolveInfo;

    invoke-interface {v0, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 2117
    const-string v0, "sendList"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 2118
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v4, :cond_6

    .line 2119
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSend:Landroid/content/Intent;

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 2121
    :cond_6
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSend:Landroid/content/Intent;

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 2123
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSend:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 2125
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSend:Landroid/content/Intent;

    invoke-virtual {v0, v7, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2127
    :try_start_3
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSend:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_2

    :catch_3
    move-exception p1

    .line 2129
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {v0, v1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 2131
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2132
    new-array v0, v6, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 2134
    :goto_2
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$intentSend:Landroid/content/Intent;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v5, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 2136
    :cond_7
    :goto_3
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->val$app:Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    const-string v1, "last"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 2138
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$11;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->clearSelectedText()V

    return-void
.end method
