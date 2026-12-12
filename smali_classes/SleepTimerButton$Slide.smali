.class public Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Slide;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SleepTimerButton.java"

.field public final v:Landroid/view/View;


.method public constructor <init>(Landroid/view/View;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Slide;->v:Landroid/view/View;
    return-void
.end method

.method public run()V
    .locals 5
    iget-object v0, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Slide;->v:Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    const-wide/16 v2, 0x104
    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    return-void
.end method
