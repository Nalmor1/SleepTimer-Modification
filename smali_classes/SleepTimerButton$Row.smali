.class public final Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Row;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "SleepTimerButton.java"

.field public final ctx:Landroid/content/Context;
.field public final dlg:Landroid/app/Dialog;
.field public final idx:I

.method public constructor <init>(Landroid/content/Context;Landroid/app/Dialog;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Row;->ctx:Landroid/content/Context;
    iput-object p2, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Row;->dlg:Landroid/app/Dialog;
    iput p3, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Row;->idx:I
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    iget-object v0, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Row;->dlg:Landroid/app/Dialog;
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    iget-object v0, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Row;->ctx:Landroid/content/Context;
    iget v1, p0, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton$Row;->idx:I
    invoke-static {v0, v1}, Lapp/morphe/extension/youtube/videoplayer/SleepTimerButton;->handle(Landroid/content/Context;I)V
    return-void
.end method
