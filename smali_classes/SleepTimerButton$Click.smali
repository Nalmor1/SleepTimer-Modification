.class public final Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Click;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "SleepTimerButton.java"

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static {v0}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->showMenu(Landroid/content/Context;)V
    return-void
.end method
