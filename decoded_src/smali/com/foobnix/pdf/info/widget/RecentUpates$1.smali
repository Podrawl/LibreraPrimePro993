.class Lcom/foobnix/pdf/info/widget/RecentUpates$1;
.super Lcom/bumptech/glide/request/target/CustomTarget;
.source "RecentUpates.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/RecentUpates;->updateAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bumptech/glide/request/target/CustomTarget<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$bookFile:Ljava/io/File;

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$recentLast:Lcom/foobnix/dao2/FileMeta;

.field final synthetic val$shortcutManager:Landroid/content/pm/ShortcutManager;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/io/File;Lcom/foobnix/dao2/FileMeta;Landroid/content/pm/ShortcutManager;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$bookFile:Ljava/io/File;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$recentLast:Lcom/foobnix/dao2/FileMeta;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$shortcutManager:Landroid/content/pm/ShortcutManager;

    invoke-direct {p0}, Lcom/bumptech/glide/request/target/CustomTarget;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadCleared(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    return-void
.end method

.method public onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Lcom/bumptech/glide/request/transition/Transition<",
            "-",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 88
    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$c:Landroid/content/Context;

    const-class v1, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 89
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 90
    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$c:Landroid/content/Context;

    const-class v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p2, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 92
    :cond_0
    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 94
    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$bookFile:Ljava/io/File;

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 96
    new-instance v2, Landroid/content/pm/ShortcutInfo$Builder;

    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$c:Landroid/content/Context;

    const-string v4, "last"

    invoke-direct {v2, v3, v4}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$recentLast:Lcom/foobnix/dao2/FileMeta;

    .line 97
    invoke-virtual {v3}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v2

    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$recentLast:Lcom/foobnix/dao2/FileMeta;

    .line 98
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->getFileMetaBookName(Lcom/foobnix/dao2/FileMeta;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/pm/ShortcutInfo$Builder;->setLongLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v2

    .line 99
    invoke-static {p1}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v2

    .line 100
    invoke-virtual {v2, p2}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p2

    .line 101
    invoke-virtual {p2}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object p2

    .line 103
    new-instance v2, Landroid/content/Intent;

    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$c:Landroid/content/Context;

    const-class v4, Lcom/foobnix/tts/TTSActivity;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 104
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$bookFile:Ljava/io/File;

    invoke-static {v3}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 105
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 107
    new-instance v0, Landroid/content/pm/ShortcutInfo$Builder;

    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$c:Landroid/content/Context;

    const-string v4, "tts"

    invoke-direct {v0, v3, v4}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$c:Landroid/content/Context;

    sget v4, Lcom/foobnix/pdf/info/R$string;->reading_out_loud:I

    .line 108
    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v0

    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$c:Landroid/content/Context;

    sget v4, Lcom/foobnix/pdf/info/R$string;->reading_out_loud:I

    .line 109
    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/pm/ShortcutInfo$Builder;->setLongLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v0

    .line 110
    invoke-static {p1}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p1

    .line 111
    invoke-virtual {p1, v2}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p1

    .line 112
    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object p1

    .line 114
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->val$shortcutManager:Landroid/content/pm/ShortcutManager;

    new-array v1, v1, [Landroid/content/pm/ShortcutInfo;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/pm/ShortcutManager;->setDynamicShortcuts(Ljava/util/List;)Z

    return-void
.end method

.method public bridge synthetic onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 83
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/widget/RecentUpates$1;->onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V

    return-void
.end method
