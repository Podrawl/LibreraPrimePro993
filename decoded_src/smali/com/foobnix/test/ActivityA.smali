.class public Lcom/foobnix/test/ActivityA;
.super Landroid/app/Activity;
.source "ActivityA.java"


# direct methods
.method public static synthetic $r8$lambda$9BNZsVAFy-hu9VTA6QRmJfNGqKY(Lcom/foobnix/test/ActivityA;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/test/ActivityA;->lambda$onCreate$0(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Landroid/view/View;)V
    .locals 1

    .line 27
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/foobnix/test/ActivityB;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 28
    invoke-virtual {p0, p1}, Lcom/foobnix/test/ActivityA;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 18
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 19
    invoke-virtual {p0}, Lcom/foobnix/test/ActivityA;->isTaskRoot()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/foobnix/test/ActivityA;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "android.intent.category.LAUNCHER"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasCategory(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/foobnix/test/ActivityA;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.action.MAIN"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 20
    invoke-virtual {p0}, Lcom/foobnix/test/ActivityA;->finish()V

    return-void

    .line 23
    :cond_0
    new-instance p1, Landroid/widget/Button;

    invoke-direct {p1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 24
    const-string v0, "Activity A"

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 26
    new-instance v0, Lcom/foobnix/test/ActivityA$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/foobnix/test/ActivityA$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/test/ActivityA;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 31
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x64

    const/16 v2, 0x3e8

    const/4 v3, 0x0

    .line 32
    invoke-virtual {v0, v1, v2, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 33
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 34
    invoke-virtual {p0, v0}, Lcom/foobnix/test/ActivityA;->setContentView(Landroid/view/View;)V

    return-void
.end method
