.class public final synthetic Lcom/foobnix/ui2/adapter/FileMetaAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/foobnix/pdf/info/IMG$ResourceReady;


# instance fields
.field public final synthetic f$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

.field public final synthetic f$1:I

.field public final synthetic f$2:Z

.field public final synthetic f$3:Lcom/foobnix/dao2/FileMeta;

.field public final synthetic f$4:Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;IZLcom/foobnix/dao2/FileMeta;Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iput p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$$ExternalSyntheticLambda0;->f$1:I

    iput-boolean p3, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$$ExternalSyntheticLambda0;->f$2:Z

    iput-object p4, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$$ExternalSyntheticLambda0;->f$3:Lcom/foobnix/dao2/FileMeta;

    iput-object p5, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$$ExternalSyntheticLambda0;->f$4:Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;

    return-void
.end method


# virtual methods
.method public final onResourceReady(Landroid/graphics/Bitmap;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iget v1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-boolean v2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$$ExternalSyntheticLambda0;->f$2:Z

    iget-object v3, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$$ExternalSyntheticLambda0;->f$3:Lcom/foobnix/dao2/FileMeta;

    iget-object v4, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$$ExternalSyntheticLambda0;->f$4:Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->$r8$lambda$Vs1NNJQ09rfH7M7MXuS_0wJBT6I(Lcom/foobnix/ui2/adapter/FileMetaAdapter;IZLcom/foobnix/dao2/FileMeta;Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;Landroid/graphics/Bitmap;)V

    return-void
.end method
