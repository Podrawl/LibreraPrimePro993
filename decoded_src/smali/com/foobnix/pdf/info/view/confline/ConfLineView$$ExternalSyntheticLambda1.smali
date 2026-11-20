.class public final synthetic Lcom/foobnix/pdf/info/view/confline/ConfLineView$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/foobnix/pdf/info/view/confline/ConfLineView;

.field public final synthetic f$1:Lcom/foobnix/pdf/info/view/confline/ConfResponse;

.field public final synthetic f$2:Lcom/foobnix/pdf/info/view/confline/ConfAction;


# direct methods
.method public synthetic constructor <init>(Lcom/foobnix/pdf/info/view/confline/ConfLineView;Lcom/foobnix/pdf/info/view/confline/ConfResponse;Lcom/foobnix/pdf/info/view/confline/ConfAction;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView$$ExternalSyntheticLambda1;->f$0:Lcom/foobnix/pdf/info/view/confline/ConfLineView;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView$$ExternalSyntheticLambda1;->f$1:Lcom/foobnix/pdf/info/view/confline/ConfResponse;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView$$ExternalSyntheticLambda1;->f$2:Lcom/foobnix/pdf/info/view/confline/ConfAction;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView$$ExternalSyntheticLambda1;->f$0:Lcom/foobnix/pdf/info/view/confline/ConfLineView;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView$$ExternalSyntheticLambda1;->f$1:Lcom/foobnix/pdf/info/view/confline/ConfResponse;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView$$ExternalSyntheticLambda1;->f$2:Lcom/foobnix/pdf/info/view/confline/ConfAction;

    invoke-static {v0, v1, v2, p1}, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->$r8$lambda$YyuwiHJ-mhjtvY3LtYAH0pUkwXQ(Lcom/foobnix/pdf/info/view/confline/ConfLineView;Lcom/foobnix/pdf/info/view/confline/ConfResponse;Lcom/foobnix/pdf/info/view/confline/ConfAction;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
