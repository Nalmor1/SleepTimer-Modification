.class public Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;
.super Landroid/widget/LinearLayout;
.source "SleepTimerButton.java"

.field public dlg:Landroid/app/Dialog;
.field public scroll:Landroid/view/View;
.field public downY:F
.field public drag:Z
.field public slop:I


.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    iput v0, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->slop:I
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :cond_notdown
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iput v1, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->downY:F
    const/4 v1, 0x0
    iput-boolean v1, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->drag:Z
    return v1

    :cond_notdown
    const/4 v1, 0x2
    if-ne v0, v1, :cond_false
    iget-boolean v1, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->drag:Z
    if-eqz v1, :cond_check
    const/4 v1, 0x1
    return v1

    :cond_check
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iget v2, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->downY:F
    sub-float/2addr v1, v2
    iget v2, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->slop:I
    int-to-float v2, v2
    cmpl-float v2, v1, v2
    if-lez v2, :cond_false
    iget-object v2, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->scroll:Landroid/view/View;
    if-eqz v2, :cond_start
    invoke-virtual {v2}, Landroid/view/View;->getScrollY()I
    move-result v2
    if-gtz v2, :cond_false

    :cond_start
    const/4 v1, 0x1
    iput-boolean v1, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->drag:Z
    return v1

    :cond_false
    const/4 v1, 0x0
    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :cond_notdown
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F
    move-result v1
    iput v1, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->downY:F
    const/4 v1, 0x1
    return v1

    :cond_notdown
    const/4 v1, 0x2
    if-ne v0, v1, :cond_notmove
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    iget v3, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->downY:F
    sub-float/2addr v2, v3
    const/4 v3, 0x0
    cmpg-float v4, v2, v3
    if-gez v4, :cond_pos
    move v2, v3
    :cond_pos
    invoke-virtual {p0, v2}, Landroid/view/View;->setTranslationY(F)V
    const/4 v1, 0x1
    iput-boolean v1, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->drag:Z
    return v1

    :cond_notmove
    const/4 v1, 0x1
    if-eq v0, v1, :cond_up
    const/4 v1, 0x3
    if-ne v0, v1, :cond_ret

    :cond_up
    invoke-virtual {p0}, Landroid/view/View;->getTranslationY()F
    move-result v2
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I
    move-result v3
    int-to-float v3, v3
    const v4, 0x3e4ccccd
    mul-float/2addr v4, v3
    cmpl-float v4, v2, v4
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v5
    if-lez v4, :cond_back
    invoke-virtual {v5, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    new-instance v1, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Dismiss;
    iget-object v2, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->dlg:Landroid/app/Dialog;
    invoke-direct {v1, v2}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Dismiss;-><init>(Landroid/app/Dialog;)V
    invoke-virtual {v5, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    goto :cond_dur

    :cond_back
    const/4 v1, 0x0
    invoke-virtual {v5, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    :cond_dur
    const-wide/16 v1, 0xc8
    invoke-virtual {v5, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual {v5, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    const/4 v1, 0x0
    iput-boolean v1, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Sheet;->drag:Z

    :cond_ret
    const/4 v1, 0x1
    return v1
.end method
