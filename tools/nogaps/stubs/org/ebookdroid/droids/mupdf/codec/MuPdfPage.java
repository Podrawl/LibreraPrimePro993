package org.ebookdroid.droids.mupdf.codec;
public class MuPdfPage {
  MuPdfDocument muPdfDocument; volatile long pageHandle; int pageNumber;
  static native long open(long h,int p);
  static MuPdfPage createPage(MuPdfDocument d,int p){return null;}
  static void renderPageSafe(MuPdfDocument d,long h,int[] a,float[] b,int[] c,int r,int g,int bl){}
  public boolean isRecycled(){return false;} public int getHeight(){return 0;} public void recycle(){}
}
