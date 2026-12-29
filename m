Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556790;
	b=Et0qkhpccTtrD2uZenavQozVKD4H8UAmaRYvi0bY0yMk8KDqs3zL2DSSWqbwodojXIEy
	 V/1nO/Ihi5i+ZOCjjtxnYK4AdG5673S4Rb1mzbU4YCQZPlq67YBep+7KdRLdRhNERuIyd
	 cwxpPAmNVLZskxq2Ynh5ASpFIM6n6M15nH29v06HHbSMt/ZbGWB950rjDCsZohB4Pq8kB
	 c2a3WIpLOIWATVBisIeK1aq2ohFse5mlEo9N/9/fybnlS3n7SylPsonS1iZ9MPwMLLnfC
	 U9cGSqz/CsGXdD6WSvVZn6NinVi+DBebJ2P/KTpz3J10DsrY6O87ZRbzAanpd1kmJbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pY9Sc65MHXHHoE3Y1QkhyXjkoTLWnKhS2jNbWYrrQBQ=;
	b=sv+2nuoaqlUGR7nUhBPEYUQ5eLJ9056kwTEVgJZC7U9KtFGaTP+ZHBdl4ayo9HedaKV2
	 yrByfEt2PTVvstg0ebNPdXSY3x5nY7F48bd7uh1Nu8iC4T8DaH7PrH1sRvdNv08f+GBvK
	 Y+x9t/U5Ae9PomhEuehTWrLBBcC3rGXrhFeSr5+5SiQtZD1cwXyIHpyXZBEBFgct/9SB/
	 RzzVTgBSWP6/bg/xGUyiWWOEwZjAf5htGgZDswginBf+5pM5HjOfCtU0/IfgliBfrQq3F
	 f8sueonZFWYMtxBt5VVpuRqYE+bi9gRSv5fGPz/8+IRwKTt5PXLHC8nOECZ5DWx2BlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CtZvvBOL;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9DF0606A68D
	for <linux-tegra@vger.kernel.org>; Tue, 29 Dec 2026 15:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9DF0606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CtZvvBOL
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso3037469a91.1
        for <linux-tegra@vger.kernel.org>; Tue, 29 Dec 2026 07:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556789; x=1799161589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pY9Sc65MHXHHoE3Y1QkhyXjkoTLWnKhS2jNbWYrrQBQ=;
        b=CtZvvBOLw4OwlRC3c7X6CJd2/r9NZZ92aKy7O2qAFVOjXH7h7HGfO+gY2Q3Urzg0bu
         8IrImj3bRP3rqVayTb5Lo8yplf+CIXIWVxMJ9dbqf6qt83h9ahtBVnMuLkgwyOrROdn/
         YMta/5Ju4nKIQ0k8CVBfqrEXQVVtKPL81N8T9tRGl+rdV89pHPt6wmrQuhYDD42K6yUk
         DVYonQy3S0mGmjQYJhb4CKAYUkDW8hGoEdnArBrhFKKLtEXlIeJBbKGTjdCtw6VzHht4
         JAQihirDtAPk630g2HtjJRvwwQq8JQyvEWuXd6hW4Ns568y7DS/FanSqe2gNOGCS9p5Z
         eRtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556789; x=1799161589;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pY9Sc65MHXHHoE3Y1QkhyXjkoTLWnKhS2jNbWYrrQBQ=;
        b=teAMskgWlvnF7FO8i7ZJ482XbZOPGSfj0khmIwYEdHsMtxuFh/vyAPsLVao1OHu4zM
         2oFMtvgEqbyW6fg6zgCF4J4Z1cEkpXLl+r5UVxH/4cQU4d5WCA41bE6yPLfUe8H/eaLj
         qyuGyVqJ1KY8sE5vN0OIEJwvmPuXf0mt+GDbI/ye8bb2I3Z9pG4dwhmuSRNv3x3rwsJS
         y4SqdIgoEMSOMqcTPnLys5VfEh7LQZh9BCvHBsOdaaoHNPQfukLd1D+SEFRTNvAyD6zm
         38Aaks5DwUKMsYhPzmwfvwPqP5TdksNY6Yn9fWB/Q2dhPFCQauZyKKQvf2/yvJXUOFJE
         1OPw==
X-Forwarded-Encrypted: i=1; AL+hErGl9roslATqtgATn70mIB82P0/BCO8pOJvMTyVD5DTZQfzkdrvVb0y2NSvHcyP0JyWovG2dFM4RFqtndw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEPV3RSgIGjaJeEx80aa8xVmdFuDND0Y0VKPgwAoGIx1FxHDGzT
	6PbUdYIi4Sm+fH1qEzLLNfSRllY290WBEvf8fRqFdpFanFiHd0CQZOh9
X-Gm-Gg: AZFdTZelS9qQPcHxgz9TW+6YFMTkCJ7zubDmxHy3z3zPNZBnIGmD1UPry+suXsr5m5y
	rKSCvHCAdbO/8zmjR74ao4BrHW3AEa5IimVSWRuObFy3a5P9SxLHW0i/oDhckAb3igH1FxjQw9S
	0YQ2c55s7cA1ZZJGRTZ94M4BdhM0glqLYcx4X8vAT5T7EXckWH5mSQVwly2b6aVjAScxfRHOyl8
	hShwHDK3aEy0FURD75Zq/jWUCLgRUIeE7cDHohkgO93+GNwMoHeSTZvGwJ15LzK5DwuVnIea72h
	fmQupjO5LX3ZcL0T5j1UnV4RfIFaiPJ4JIEn3PmLkNYXu0Hzn4+bTDk55O6yklA236GVNjA4K2r
	6JwccEKaEEd0CGBZ3itOVf3smXhY/VcDrSk6RK42c589vsAHE4ev4lEL+UgdnfUoYRXC0vS3ccE
	e9rEhzTrhuw0wqUPaNgufKOhx9E2TK8ReGXPNAfuF7JlM3P9PZFvCWO1d1P++RuE7fwLui4ykx+
	NIJ++9+oOrK+dLBcjtO7GgKyTvMyaSAoTiOAvNEihGYBt66DxENq+kSijlAx14dqGLQbUKfuWIh
	cJHouwO13MSNfhz4DfaOGxvRcrOJy7ZsY2b2p2Qspymu1ad3Yr0=
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3bbbb22701amr17252826a91.10.1798556789043;
        Tue, 29 Dec 2026 07:06:29 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:28 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Jon Hunter <jonathanh@nvidia.com>,
	Frank Li <Frank.Li@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	linux-tegra@vger.kernel.org
Subject: [PATCH v6 23/29] dmaengine: tegra20-apb: use channel BH helpers
Date: Tue, 29 Dec 2026 07:03:55 -0800
Message-ID: <bad1593d25bd6c829e3aed797a940ad6350ff9c1.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Switch the per-channel tasklet to dmaengine_*_bh so completion handling
runs through the shared per-channel deferral mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/tegra20-apb-dma.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/tegra20-apb-dma.c b/drivers/dma/tegra20-apb-dma.c
index 7ff8c0241f61f..4c8644690bd74 100644
--- a/drivers/dma/tegra20-apb-dma.c
+++ b/drivers/dma/tegra20-apb-dma.c
@@ -194,9 +194,8 @@ struct tegra_dma_channel {
 	struct list_head	free_dma_desc;
 	struct list_head	cb_desc;
 
-	/* ISR handler and tasklet for bottom half of isr handling */
+	/* ISR handler for bottom-half processing */
 	dma_isr_handler		isr_handler;
-	struct tasklet_struct	tasklet;
 
 	/* Channel-slave specific configuration */
 	unsigned int slave_id;
@@ -632,9 +631,9 @@ static void handle_cont_sngl_cycle_dma_done(struct tegra_dma_channel *tdc,
 	}
 }
 
-static void tegra_dma_tasklet(struct tasklet_struct *t)
+static void tegra_dma_tasklet(struct dma_chan *chan)
 {
-	struct tegra_dma_channel *tdc = from_tasklet(tdc, t, tasklet);
+	struct tegra_dma_channel *tdc = to_tegra_dma_chan(chan);
 	struct dmaengine_desc_callback cb;
 	struct tegra_dma_desc *dma_desc;
 	unsigned int cb_count;
@@ -670,7 +669,7 @@ static irqreturn_t tegra_dma_isr(int irq, void *dev_id)
 	if (status & TEGRA_APBDMA_STATUS_ISE_EOC) {
 		tdc_write(tdc, TEGRA_APBDMA_CHAN_STATUS, status);
 		tdc->isr_handler(tdc, false);
-		tasklet_schedule(&tdc->tasklet);
+		dmaengine_schedule_bh(&tdc->dma_chan);
 		wake_up_all(&tdc->wq);
 		spin_unlock(&tdc->lock);
 		return IRQ_HANDLED;
@@ -819,7 +818,7 @@ static void tegra_dma_synchronize(struct dma_chan *dc)
 	 */
 	wait_event(tdc->wq, tegra_dma_eoc_interrupt_deasserted(tdc));
 
-	tasklet_kill(&tdc->tasklet);
+	dmaengine_kill_bh(&tdc->dma_chan);
 
 	pm_runtime_put(tdc->tdma->dev);
 }
@@ -1317,7 +1316,7 @@ static void tegra_dma_free_chan_resources(struct dma_chan *dc)
 	dev_dbg(tdc2dev(tdc), "Freeing channel %d\n", tdc->id);
 
 	tegra_dma_terminate_all(dc);
-	tasklet_kill(&tdc->tasklet);
+	dmaengine_kill_bh(&tdc->dma_chan);
 
 	list_splice_init(&tdc->pending_sg_req, &sg_req_list);
 	list_splice_init(&tdc->free_sg_req, &sg_req_list);
@@ -1511,7 +1510,7 @@ static int tegra_dma_probe(struct platform_device *pdev)
 		tdc->id = i;
 		tdc->slave_id = TEGRA_APBDMA_SLAVE_ID_INVALID;
 
-		tasklet_setup(&tdc->tasklet, tegra_dma_tasklet);
+		dmaengine_init_bh(&tdc->dma_chan, tegra_dma_tasklet);
 		spin_lock_init(&tdc->lock);
 		init_waitqueue_head(&tdc->wq);
 
@@ -1617,7 +1616,7 @@ static int __maybe_unused tegra_dma_dev_suspend(struct device *dev)
 	for (i = 0; i < tdma->chip_data->nr_channels; i++) {
 		struct tegra_dma_channel *tdc = &tdma->channels[i];
 
-		tasklet_kill(&tdc->tasklet);
+		dmaengine_kill_bh(&tdc->dma_chan);
 
 		spin_lock_irqsave(&tdc->lock, flags);
 		busy = tdc->busy;
-- 
2.43.0

