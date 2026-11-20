.class public final synthetic Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

.field public final synthetic f$1:Landroid/widget/CheckBox;

.field public final synthetic f$10:Ljava/lang/Runnable;

.field public final synthetic f$11:Landroid/app/AlertDialog;

.field public final synthetic f$2:Landroid/widget/CheckBox;

.field public final synthetic f$3:Landroid/widget/CheckBox;

.field public final synthetic f$4:Landroid/widget/CheckBox;

.field public final synthetic f$5:Landroid/widget/CheckBox;

.field public final synthetic f$6:Landroid/widget/CheckBox;

.field public final synthetic f$7:Landroid/widget/CheckBox;

.field public final synthetic f$8:Landroid/widget/CheckBox;

.field public final synthetic f$9:Landroid/os/Handler;


# direct methods
.method public synthetic constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$1:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$2:Landroid/widget/CheckBox;

    iput-object p4, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$3:Landroid/widget/CheckBox;

    iput-object p5, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$4:Landroid/widget/CheckBox;

    iput-object p6, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$5:Landroid/widget/CheckBox;

    iput-object p7, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$6:Landroid/widget/CheckBox;

    iput-object p8, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$7:Landroid/widget/CheckBox;

    iput-object p9, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$8:Landroid/widget/CheckBox;

    iput-object p10, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$9:Landroid/os/Handler;

    iput-object p11, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$10:Ljava/lang/Runnable;

    iput-object p12, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$11:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 14

    .line 0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$1:Landroid/widget/CheckBox;

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$2:Landroid/widget/CheckBox;

    iget-object v3, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$3:Landroid/widget/CheckBox;

    iget-object v4, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$4:Landroid/widget/CheckBox;

    iget-object v5, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$5:Landroid/widget/CheckBox;

    iget-object v6, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$6:Landroid/widget/CheckBox;

    iget-object v7, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$7:Landroid/widget/CheckBox;

    iget-object v8, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$8:Landroid/widget/CheckBox;

    iget-object v9, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$9:Landroid/os/Handler;

    iget-object v10, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$10:Ljava/lang/Runnable;

    iget-object v11, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda0;->f$11:Landroid/app/AlertDialog;

    move-object v12, p1

    move/from16 v13, p2

    invoke-static/range {v0 .. v13}, Lcom/foobnix/ui2/fragment/PrefFragment2;->$r8$lambda$ZZGVAqOpIRinaikbci3W4MpJmqc(Lcom/foobnix/ui2/fragment/PrefFragment2;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/app/AlertDialog;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
