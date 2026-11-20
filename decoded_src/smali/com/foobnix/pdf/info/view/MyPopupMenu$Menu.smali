.class public Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;
.super Ljava/lang/Object;
.source "MyPopupMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/view/MyPopupMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Menu"
.end annotation


# instance fields
.field active:Ljava/lang/Boolean;

.field checkboxState:Z

.field checkboxString:Ljava/lang/String;

.field checkedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field click:Landroid/view/MenuItem$OnMenuItemClickListener;

.field drawable:Landroid/graphics/drawable/Drawable;

.field private fontPath:Ljava/lang/String;

.field iconRes:I

.field letter:Ljava/lang/String;

.field onLongClick:Landroid/view/MenuItem$OnMenuItemClickListener;

.field stringRes:Ljava/lang/String;

.field final synthetic this$0:Lcom/foobnix/pdf/info/view/MyPopupMenu;


# direct methods
.method static bridge synthetic -$$Nest$fgetfontPath(Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->fontPath:Ljava/lang/String;

    return-object p0
.end method

.method public constructor <init>(Lcom/foobnix/pdf/info/view/MyPopupMenu;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 611
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->this$0:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public active(Ljava/lang/Boolean;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;
    .locals 0

    .line 663
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->active:Ljava/lang/Boolean;

    return-object p0
.end method

.method public add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;
    .locals 1

    if-lez p1, :cond_0

    .line 626
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->this$0:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;->c:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->stringRes:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;
    .locals 1

    .line 632
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 633
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->stringRes:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public add(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;
    .locals 0

    .line 646
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->stringRes:Ljava/lang/String;

    .line 647
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->fontPath:Ljava/lang/String;

    return-object p0
.end method

.method public addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;
    .locals 0

    .line 639
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->checkboxString:Ljava/lang/String;

    .line 640
    iput-boolean p2, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->checkboxState:Z

    .line 641
    iput-object p3, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->checkedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    return-object p0
.end method

.method public setDrawable(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;
    .locals 0

    .line 657
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->drawable:Landroid/graphics/drawable/Drawable;

    .line 658
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->letter:Ljava/lang/String;

    return-object p0
.end method

.method public setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;
    .locals 0

    .line 652
    iput p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->iconRes:I

    return-object p0
.end method

.method public setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;
    .locals 0

    .line 668
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->click:Landroid/view/MenuItem$OnMenuItemClickListener;

    return-object p0
.end method

.method public setOnMenuItemLongClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;
    .locals 0

    .line 673
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->onLongClick:Landroid/view/MenuItem$OnMenuItemClickListener;

    return-object p0
.end method
