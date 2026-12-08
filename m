Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743359;
	b=oikFDPrvqBNIgDx9QSLAi2vnbb3VimoN7dAtjFrMueRnsOuBUH8lx0WUPFApOh94Qy/H
	 L76QQZ4f1lRjxf1GUABCWZG21s1qYv9rAqHLAx0s6b/TOvnCyw/4MMSEqjsL7w3LHe19z
	 Nr1kl8Op+c4LT6uc/tZxYPP0Gj/Vw2Ng0gj2BjOFIR94Nf1kSPtR2+ynM9xrfksDUVLhW
	 qAAl2SlXGOmMmK407/ZrOfSSQOx7wNksmyWsyq3UUO/9lZnTxgtpvSLaCdOePdVLzXYCt
	 IYeHZF5SGyQ7AtlF1DpPfbdiJZ/26P157M60zTcoKuAL74536ex8tD2xRHBl9CTLY0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V4Qe5uORSQd2f+IMpVIHNy+/O74fI97YVfBLwt/vb7I=;
	b=cE2HbWVac4TxcGp8Xq5TK23MplIlotvqAqj4cLaVCegTn/VX67326+EMV2CwWlBfNdtx
	 OHOYBj/f679/U5wYLVTSvuSyPnUPGAGU8DX8kvFv20oLZZ1x/biYhRr0ykZcsWKrusgWy
	 rNPzGGp2GD6GihnbU8NlcIV/PuRwDtova0ZYRkelLwTK7Id9zXVnzQUpUCxQSfcz6Y2Vy
	 ieesDKWNVnfOX6WgFOmxsUGpxOnspRxs1jtbyFTCxW8FrN5pqOfc4OT+1xz7hbLqmYkJQ
	 3NlcONys1O4dKuwAw4bWiGHHJ7txY4Cdz1czTNAAP7STYdPcjz+BPHE54/tcIFrPdKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWm0HOsy;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A1C606A6AC
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 15:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A1C606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWm0HOsy
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce12248de51so1921578a12.0
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 07:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743358; x=1797348158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4Qe5uORSQd2f+IMpVIHNy+/O74fI97YVfBLwt/vb7I=;
        b=DWm0HOsytg2xKfyQR9ZPOUBJ1Qcv/zvhQ9P3xeSlF4IYE/Od0zIJTyxMInZveIquCN
         b4I38kwKHrPphSWDQ/T8PdLgUqWQw3qpVv81mQ+4pE7xxeAtORy7CtTAhDJdYyjmzN5P
         /t2AhA1ju9T958tz33mSi88ZI3v0Qg5Q3NBzOpjE734zKomV7RznbNwaEJt7uAQoC52r
         xbdboA7GQM82Ef9Zgik8rgFR1BZGLO8RlCOBqQX4uDURaHHZqJBPgmvBLkfV7ExJbgZi
         iXaRgUCwyxp6v553QoX+J4h+oG+ogbfWNZL88dNk68ZhWv/Eye7AXENXS9TveulZcike
         S/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743358; x=1797348158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V4Qe5uORSQd2f+IMpVIHNy+/O74fI97YVfBLwt/vb7I=;
        b=by3AVQnx5ZWZJLiia6dj0zXx8DNNdFoxy+7QtfKGqv0Of4O10T17IWpL2P+B6JSWLN
         dz8MEIaDzPttO6YJW67n4kwZqk4XrFYgmySjKkIWtYOG/d0GiXZ9ig35KdNjHws3iR9Z
         PyeZhpW//BKyKNNzSu4KwfIeVa4RLSoHC5SlMQCN2GjCTvnBzt7Tls5vxYDA5FDoQycX
         SHOHWBGumwj8Sl01SfJt1uD9dvEJeH+8Ei7+BVnc3HpnMJCXyBkpoHBCTi8G9TqS3m0W
         6M+6MHKlBYX9FjWzFPPpjuJSwTHvmZpOlWwoCEq76T7gSCJXpQSPv0bPdm3hooBtxoOb
         NBKg==
X-Forwarded-Encrypted: i=1; AL+hErGHnq0BgmujliwLd+vhF49p+f3XCpDaCNlQQcqUJwchaYjSqeiGmzy7GSq1EZvFAW/bccE7iwkCOfo0IQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIjmSTfrFtbsgwFP/MtqlWgqnzResBgg0rypJeaeFvPATF0Dfa
	yq23E+PSAL9tXPsnPhWUzp53+O42w45k7IpJTJ9HxxVLP9DTH/nc2PIa
X-Gm-Gg: AZFdTZcH+CReQfXaDmNn+rz9gYYq1rNr4ydIkC9e3skcYFEUL6rpzb0tO6JpVcvyoo9
	vS/vIoYpu6tiGdhDOVRhHubBa9jH6NuyPaGOhvYescOvIYSJO0oddwoWLmrNHOHT8OsRVpt099x
	q9sBgpVfnjmUwHA3aqJstGYB4QAukX9znVb7odIm+rFyWLx9CeXQz5qE14D30jdYQCbKvepEIGf
	XY2WeyyE0XmjR28HHpHWHrIV0deN0sE3W5wuUTXYgsZIAsfFPw4b44eQ4EwUujVH09SUphgRM98
	QVyQDLvS3jzbnNcgkx46gfKSfRI02CKS/QWqs26bb0iIRpGEbGJiAj1CQcBnoiiQqwEliTT8eOS
	dpshDBgpllyPef+S+XkY2K6kYE7eVqxLHYoz3KqEmkQSOqd1VKbLrXCV3JMVettpXnVkz7B9okV
	1ez5roQV0Zf9dfXUKbxOReaNyPw1DSE90QiLhr3/LEimelrbdgYqsFIJ4Z6u7RYNKeDWEBZQPbk
	K99VgDHDZGwq6GmamifCG/Cs7jP9AGcv5lAFB5ylxgPuseRZkCz47eO+7PDOiXzPjxF7q/FWfib
	ebOSKQ1ZC+FpdPDNK1/lKdTUx00TAt8=
X-Received: by 2002:a17:90b:5483:b0:3a7:f4d:b23d with SMTP id 98e67ed59e1d1-3b5e06a62d5mr13351600a91.52.1796743358231;
        Tue, 08 Dec 2026 07:22:38 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:37 -0800 (PST)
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
Subject: [PATCH v5 23/30] dmaengine: tegra20-apb: use channel BH helpers
Date: Tue,  8 Dec 2026 07:19:40 -0800
Message-ID: <e0bd87865faaf07d6ef8ded60ab88aee8f48075c.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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
---
 drivers/dma/tegra20-apb-dma.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/tegra20-apb-dma.c b/drivers/dma/tegra20-apb-dma.c
index 7ff8c0241f61f..2eca4a2567cb2 100644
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
@@ -632,9 +631,10 @@ static void handle_cont_sngl_cycle_dma_done(struct tegra_dma_channel *tdc,
 	}
 }
 
-static void tegra_dma_tasklet(struct tasklet_struct *t)
+static void tegra_dma_tasklet(struct dma_chan *chan)
 {
-	struct tegra_dma_channel *tdc = from_tasklet(tdc, t, tasklet);
+	struct tegra_dma_channel *tdc = container_of(chan, struct tegra_dma_channel,
+						     dma_chan);
 	struct dmaengine_desc_callback cb;
 	struct tegra_dma_desc *dma_desc;
 	unsigned int cb_count;
@@ -670,7 +670,7 @@ static irqreturn_t tegra_dma_isr(int irq, void *dev_id)
 	if (status & TEGRA_APBDMA_STATUS_ISE_EOC) {
 		tdc_write(tdc, TEGRA_APBDMA_CHAN_STATUS, status);
 		tdc->isr_handler(tdc, false);
-		tasklet_schedule(&tdc->tasklet);
+		dmaengine_schedule_bh(&tdc->dma_chan);
 		wake_up_all(&tdc->wq);
 		spin_unlock(&tdc->lock);
 		return IRQ_HANDLED;
@@ -819,7 +819,7 @@ static void tegra_dma_synchronize(struct dma_chan *dc)
 	 */
 	wait_event(tdc->wq, tegra_dma_eoc_interrupt_deasserted(tdc));
 
-	tasklet_kill(&tdc->tasklet);
+	dmaengine_kill_bh(&tdc->dma_chan);
 
 	pm_runtime_put(tdc->tdma->dev);
 }
@@ -1317,7 +1317,7 @@ static void tegra_dma_free_chan_resources(struct dma_chan *dc)
 	dev_dbg(tdc2dev(tdc), "Freeing channel %d\n", tdc->id);
 
 	tegra_dma_terminate_all(dc);
-	tasklet_kill(&tdc->tasklet);
+	dmaengine_kill_bh(&tdc->dma_chan);
 
 	list_splice_init(&tdc->pending_sg_req, &sg_req_list);
 	list_splice_init(&tdc->free_sg_req, &sg_req_list);
@@ -1511,7 +1511,7 @@ static int tegra_dma_probe(struct platform_device *pdev)
 		tdc->id = i;
 		tdc->slave_id = TEGRA_APBDMA_SLAVE_ID_INVALID;
 
-		tasklet_setup(&tdc->tasklet, tegra_dma_tasklet);
+		dmaengine_init_bh(&tdc->dma_chan, tegra_dma_tasklet);
 		spin_lock_init(&tdc->lock);
 		init_waitqueue_head(&tdc->wq);
 
@@ -1617,7 +1617,7 @@ static int __maybe_unused tegra_dma_dev_suspend(struct device *dev)
 	for (i = 0; i < tdma->chip_data->nr_channels; i++) {
 		struct tegra_dma_channel *tdc = &tdma->channels[i];
 
-		tasklet_kill(&tdc->tasklet);
+		dmaengine_kill_bh(&tdc->dma_chan);
 
 		spin_lock_irqsave(&tdc->lock, flags);
 		busy = tdc->busy;
-- 
2.43.0

