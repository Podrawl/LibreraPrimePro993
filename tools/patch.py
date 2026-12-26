import sys
B=sys.argv[1].rstrip('/')+'/smali/'
def rw(p,f):
    s=open(B+p).read(); n=f(s)
    assert n!=s,p
    open(B+p,'w').write(n)
NG='Lorg/ebookdroid/droids/mupdf/codec/NoGaps;'
PK='org/ebookdroid/droids/mupdf/codec/'
def page(s):
    s=s.replace('.field private volatile pageHandle:J','.field volatile pageHandle:J')
    s=s.replace('.field private pageNumber:I','.field pageNumber:I')
    s=s.replace('.method private static renderPageSafe','.method static renderPageSafe')
    a='''    invoke-direct {v1, v2, v3, v4, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v1'''
    assert a in s
    s=s.replace(a,'''    invoke-direct {v1, v2, v3, v4, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {p0, v1}, %s->crop(Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;Landroid/graphics/RectF;)V

    return-object v1'''%NG,1)
    a='''    int-to-float p1, p1

    .line 139
    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;
'''
    assert a in s
    s=s.replace(a,'''    int-to-float p1, p1

    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    neg-float v2, v2

    iget v1, v1, Landroid/graphics/RectF;->top:F

    neg-float v1, v1

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 139
    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;
''',1)
    return s
rw(PK+'MuPdfPage.smali',page)
def doc(s):
    s=s.replace('''.method public getPageCount(III)I
    .locals 6

''','''.method public getPageCount(III)I
    .locals 6

    iget-boolean v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isEpub:Z

    invoke-static {p2, v0}, %s->height(IZ)I

    move-result p2

    invoke-static {}, %s->clear()V

    invoke-static {p1, p2, p3}, %s->layout(III)V

'''%(NG,NG,NG),1)
    s=s.replace('''.method public getPageInfo(I)Lorg/ebookdroid/core/codec/CodecPageInfo;
    .locals 3
''','''.method public getPageInfo(I)Lorg/ebookdroid/core/codec/CodecPageInfo;
    .locals 4

    move v3, p1
''',1)
    u='''.method public getUnifiedPageInfo()Lorg/ebookdroid/core/codec/CodecPageInfo;
    .locals 3
'''
    assert u in s
    s=s.replace(u,u+'''
    invoke-static {}, %s->unified()Z

    move-result v0

    if-nez v0, :ng_unified

    const/4 v0, 0x0

    return-object v0

    :ng_unified
'''%NG,1)
    old='''    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :catchall_0'''
    assert old in s
    return s.replace(old,'''    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    iget-boolean p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isEpub:Z

    invoke-static {p0, v0, v3, p1}, %s->fixInfo(Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;Lorg/ebookdroid/core/codec/CodecPageInfo;IZ)V

    return-object v0

    :catchall_0'''%NG,1)
rw(PK+'MuPdfDocument.smali',doc)
rw('org/ebookdroid/core/VScrollController.smali',lambda s:s.replace('''    const/high16 v2, 0x40400000    # 3.0f
''','''    invoke-static {}, %s->gap()F

    move-result v2
'''%NG,1))
def asp(s):
    assert s.count('0x43000000    # 128.0f')==2
    return s.replace('0x43000000    # 128.0f','0x47800000    # 65536.0f')
rw('org/ebookdroid/core/Page.smali',asp)
def dm(s):
    s=s.replace('invoke-virtual {v0}, Lorg/ebookdroid/common/cache/PageCacheFile;->exists()Z','invoke-static {v0}, %s->exists(Lorg/ebookdroid/common/cache/PageCacheFile;)Z'%NG)
    s=s.replace('invoke-virtual {v0, p2}, Lorg/ebookdroid/common/cache/PageCacheFile;->save([Lorg/ebookdroid/core/codec/CodecPageInfo;)V','invoke-static {v0, p2}, %s->save(Lorg/ebookdroid/common/cache/PageCacheFile;[Lorg/ebookdroid/core/codec/CodecPageInfo;)V'%NG)
    return s
rw('org/ebookdroid/core/models/DocumentModel.smali',dm)
def hook(p,start,call):
    def f(s):
        i=s.index(start); j=s.index('.locals',i); k=s.index('\n',j)
        return s[:k+1]+'\n    invoke-static {}, %s->%s()V\n'%(NG,call)+s[k+1:]
    rw(p,f)
def enter(s):
    st='.method public onCreate(Landroid/os/Bundle;)V'
    i=s.index(st); j=s.index('.locals',i); k=s.index('\n',j)
    return s[:k+1]+'\n    invoke-static {p0}, %s->enter(Landroid/content/Context;)V\n'%NG+s[k+1:]
rw('org/ebookdroid/ui/viewer/VerticalViewActivity.smali',enter)

def lv(s):
    st='.method protected onDestroy()V'
    i=s.index(st); j=s.index('.locals',i); k=s.index('\n',j)
    return s[:k+1]+'\n    invoke-static {p0}, %s->leave(Ljava/lang/Object;)V\n'%NG+s[k+1:]
rw('org/ebookdroid/ui/viewer/VerticalViewActivity.smali',lv)
hook('com/foobnix/pdf/search/activity/HorizontalViewActivity.smali','.method protected onCreate(Landroid/os/Bundle;)V','leave')

def rd(s):
    a='''    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v16'''
    assert a in s
    return s.replace(a,'''    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static/range {v16 .. v16}, %s->addOption(Landroid/view/View;)V

    return-object v16'''%NG,1)
rw('com/foobnix/pdf/info/view/DragingDialogs$39.smali',rd)

def ah(s):
    a='''    invoke-static {v0}, Lcom/foobnix/android/utils/Objects;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method'''
    i=s.index('.method public static appHash()I')
    j=s.index(a,i)
    return s[:j]+'''    invoke-static {v0}, Lcom/foobnix/android/utils/Objects;->hashCode([Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, %s->mix(I)I

    move-result v0

    return v0
.end method'''%NG+s[j+len(a):]
rw('com/foobnix/android/utils/Objects.smali',ah)

# Keep what makes reopening a book quick (see NoGapsCache)
NC='Lorg/ebookdroid/droids/mupdf/codec/NoGapsCache;'
def keep(s):
    a='    invoke-static {v1, v0}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;Ljava/io/File;)V'
    assert s.count(a)==1
    s=s.replace(a,'    invoke-static {v1, v0}, %s->keepRecent([Ljava/io/File;Ljava/io/File;)V'%NC)
    i=s.index('.method public removeTempFilesIfCancel()V'); j=s.index('.end method',i)
    m=s[i:j]
    b='invoke-static {v0}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;)Z'
    assert m.count(b)==2
    m=m.replace(b,'invoke-static {v0}, %s->keepComplete([Ljava/io/File;)Z'%NC)
    return s[:i]+m+s[j:]
rw('org/ebookdroid/core/codec/AbstractCodecContext.smali',keep)
def acc(s):
    a='''    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8
'''
    assert s.count(a)==1
    return s.replace(a,a+'''
    invoke-static {v8}, %s->accel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
'''%NC)
rw('org/ebookdroid/droids/mupdf/codec/MuPdfDocument.smali',acc)

def t0(s):
    i=s.index('.method public openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;')
    j=s.index('.locals',i); k=s.index('\n',j)
    return s[:k+1]+'\n    invoke-static {}, %s->t0()V\n\n'%NC+s[k+1:]
rw('org/ebookdroid/core/codec/AbstractCodecContext.smali',t0)

def cnt(s):
    a='''    invoke-direct/range {v0 .. v5}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getPageCountWithException(JIII)I

    move-result p1
'''
    assert s.count(a)==1
    return s.replace(a,a+'\n    invoke-static {p1}, %s->count(I)V\n'%NG)
rw('org/ebookdroid/droids/mupdf/codec/MuPdfDocument.smali',cnt)
def ok(s):
    i=s.index('.method private static makeKey(Ljava/io/File;)Ljava/lang/String;')
    j=s.index('.end method',i)
    m=s[i:j]
    b='    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n    move-result-object p0\n'
    assert m.count(b)==1
    m=m.replace(b,b+'\n    invoke-static {p0}, %s->outlineKey(Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object p0\n'%NG)
    return s[:i]+m+s[j:]
rw('com/foobnix/ext/CacheZipUtils.smali',ok)

# Fast opening: page table
def fast_doc(s):
    a='    invoke-static/range {v0 .. v9}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->open(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IFILjava/lang/String;I)J'
    assert s.count(a)==1
    s=s.replace(a,'    invoke-static {p1, p3, v5, v6}, %s->doc(Ljava/lang/String;Ljava/lang/String;IF)V\n\n'%NC+a)
    b='    invoke-static {p1, p2, p3, p4, p5}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getPageCount(JIII)I'
    assert s.count(b)==1
    s=s.replace(b,'    invoke-static {p1, p2, p3, p4, p5}, %s->nativeCount(JIII)I'%NC)
    c='.method private static native getPageCount(JIII)I'
    assert s.count(c)==1
    return s.replace(c,'.method static native getPageCount(JIII)I')
rw('org/ebookdroid/droids/mupdf/codec/MuPdfDocument.smali',fast_doc)
def fast_page(s):
    a='    invoke-static {v0, v1, p1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->open(JI)J'
    assert s.count(a)==1
    s=s.replace(a,'    invoke-static {v0, v1, p1}, %s->openPage(JI)J'%NC)
    c='.method private static native open(JI)J'
    assert s.count(c)==1
    return s.replace(c,'.method static native open(JI)J')
rw('org/ebookdroid/droids/mupdf/codec/MuPdfPage.smali',fast_page)
