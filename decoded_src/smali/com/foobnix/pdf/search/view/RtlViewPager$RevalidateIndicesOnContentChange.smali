.class Lcom/foobnix/pdf/search/view/RtlViewPager$RevalidateIndicesOnContentChange;
.super Landroid/database/DataSetObserver;
.source "RtlViewPager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/search/view/RtlViewPager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RevalidateIndicesOnContentChange"
.end annotation


# instance fields
.field private final adapter:Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;


# direct methods
.method private constructor <init>(Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;)V
    .locals 0

    .line 230
    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    .line 231
    iput-object p1, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$RevalidateIndicesOnContentChange;->adapter:Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;

    return-void
.end method

.method synthetic constructor <init>(Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;Lcom/foobnix/pdf/search/view/RtlViewPager-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/RtlViewPager$RevalidateIndicesOnContentChange;-><init>(Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;)V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .line 236
    invoke-super {p0}, Landroid/database/DataSetObserver;->onChanged()V

    .line 237
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/RtlViewPager$RevalidateIndicesOnContentChange;->adapter:Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;

    invoke-static {v0}, Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;->-$$Nest$mrevalidateIndices(Lcom/foobnix/pdf/search/view/RtlViewPager$ReverseAdapter;)V

    return-void
.end method
