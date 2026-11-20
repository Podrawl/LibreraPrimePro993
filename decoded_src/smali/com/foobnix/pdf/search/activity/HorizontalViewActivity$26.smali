.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 642
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 646
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    if-nez v0, :cond_0

    return-void

    .line 650
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 651
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$string;->one_page:I

    .line 652
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_two_page_one:I

    .line 653
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$1;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$1;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;)V

    .line 654
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 681
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$string;->two_pages:I

    .line 682
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_two_pages_12:I

    .line 683
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$2;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$2;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;)V

    .line 684
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 712
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat()Z

    move-result v1

    if-nez v1, :cond_1

    .line 713
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$string;->two_pages_cover:I

    .line 714
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_two_pages_23:I

    .line 715
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$3;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$3;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;)V

    .line 716
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 744
    :cond_1
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat()Z

    move-result v1

    if-nez v1, :cond_2

    .line 745
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$string;->half_page:I

    .line 746
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_page_split:I

    .line 747
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$4;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$4;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;)V

    .line 748
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 773
    :cond_2
    sget-boolean v1, Lcom/foobnix/pdf/info/AppsConfig;->IS_FDROID:Z

    if-nez v1, :cond_3

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isExperimental:Z

    if-eqz v1, :cond_4

    :cond_3
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat()Z

    move-result v1

    if-nez v1, :cond_4

    .line 774
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    sget v3, Lcom/foobnix/pdf/info/R$string;->smart_reflow:I

    .line 775
    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_108_text_resize:I

    .line 776
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$5;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$5;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;)V

    .line 777
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 802
    :cond_4
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    sget v3, Lcom/foobnix/pdf/info/R$string;->rotate:I

    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;

    invoke-direct {v2, p0, p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 818
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    .line 819
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    return-void
.end method
