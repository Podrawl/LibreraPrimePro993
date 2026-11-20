.class public Lcom/foobnix/pdf/info/wrapper/ListBoxHelper;
.super Ljava/lang/Object;
.source "ListBoxHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addBookmark(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/String;)V
    .locals 2

    .line 95
    new-instance v0, Lcom/foobnix/model/AppBookmark;

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 97
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPercentage()F

    move-result p0

    invoke-direct {v0, v1, p1, p0}, Lcom/foobnix/model/AppBookmark;-><init>(Ljava/lang/String;Ljava/lang/String;F)V

    .line 98
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/BookmarksData;->add(Lcom/foobnix/model/AppBookmark;)V

    return-void
.end method

.method public static showAddDialog(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/util/List;Ljava/util/List;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/pdf/info/wrapper/DocumentController;",
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;",
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;",
            "Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;",
            "Ljava/lang/String;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 26
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 28
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 30
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget v3, Lcom/foobnix/pdf/info/R$string;->bookmark_on_page_:I

    invoke-virtual {v0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 32
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 33
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 35
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x6

    .line 39
    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setLines(I)V

    const/16 v3, 0x30

    .line 40
    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setGravity(I)V

    move-object/from16 v3, p4

    .line 41
    invoke-virtual {v5, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 42
    invoke-virtual {v5}, Landroid/widget/EditText;->requestFocus()Z

    .line 44
    new-instance v7, Landroid/widget/CheckBox;

    invoke-direct {v7, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 45
    sget v3, Lcom/foobnix/pdf/info/R$string;->floating_bookmark:I

    invoke-virtual {v0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 47
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 48
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 50
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 52
    sget v0, Lcom/foobnix/pdf/info/R$string;->add:I

    new-instance v4, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;

    move-object v6, p0

    move-object v8, p1

    move-object v9, p2

    move-object v10, p3

    move-object/from16 v11, p5

    invoke-direct/range {v4 .. v11}, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;-><init>(Landroid/widget/EditText;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/CheckBox;Ljava/util/List;Ljava/util/List;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v0, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 82
    sget p1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance p2, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$2;

    invoke-direct {p2, v5, p0}, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$2;-><init>(Landroid/widget/EditText;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {v1, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 91
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static showEditDeleteDialog(Lcom/foobnix/model/AppBookmark;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/util/List;Ljava/util/List;Ljava/lang/Runnable;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/model/AppBookmark;",
            "Lcom/foobnix/pdf/info/wrapper/DocumentController;",
            "Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;",
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;",
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 108
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 110
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/info/R$string;->bookmark_on_page_:I

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPage()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 109
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 112
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 113
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 115
    new-instance v4, Landroid/widget/EditText;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v4, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x6

    .line 116
    invoke-virtual {v4, v2}, Landroid/widget/EditText;->setLines(I)V

    const/16 v2, 0x30

    .line 117
    invoke-virtual {v4, v2}, Landroid/widget/EditText;->setGravity(I)V

    .line 118
    invoke-virtual {p0}, Lcom/foobnix/model/AppBookmark;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 119
    invoke-virtual {v4}, Landroid/widget/EditText;->requestFocus()Z

    .line 121
    new-instance v6, Landroid/widget/CheckBox;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v6, v2}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 122
    sget v2, Lcom/foobnix/pdf/info/R$string;->floating_bookmark:I

    invoke-virtual {p1, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 123
    iget-boolean p1, p0, Lcom/foobnix/model/AppBookmark;->isF:Z

    invoke-virtual {v6, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 125
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 126
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 130
    sget p1, Lcom/foobnix/pdf/info/R$string;->save:I

    new-instance v3, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;

    move-object v5, p0

    move-object v7, p2

    move-object v8, p5

    invoke-direct/range {v3 .. v8}, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;-><init>(Landroid/widget/EditText;Lcom/foobnix/model/AppBookmark;Landroid/widget/CheckBox;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 152
    sget p0, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance p1, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$4;

    invoke-direct {p1, v4}, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$4;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v0, p0, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 158
    sget p0, Lcom/foobnix/pdf/info/R$string;->delete:I

    new-instance v3, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;

    move-object v6, p3

    move-object v9, v8

    move-object v8, v7

    move-object v7, p4

    invoke-direct/range {v3 .. v9}, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;-><init>(Landroid/widget/EditText;Lcom/foobnix/model/AppBookmark;Ljava/util/List;Ljava/util/List;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 174
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
