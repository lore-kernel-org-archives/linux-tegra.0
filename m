Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.84.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974423;
	b=yqGFW6IfLh0PPFZ00wOKHsT2CN3glGQ96Fs/VgScDhR9pfSVKPjSJaXsMqzIxLQQxzj0
	 mRSa0jznHEoVbzkKEPhWFT+uXhMc1r+FrAzRR4RNBLm3GNjgrs3qr/sWwsnYzGxqVtM2Q
	 X2olb/roapDhr4UMKC+9lMpxS3udhUC0DQfgNW5WCO59ciIe9B7DRJRqCZ2cGKQT/AN4k
	 tRsXWwCAljhWIPt9JUu8Ae6sHMNyZ4wcZDVTQFS4N89iGHPkLOSdcSCd3+PU7YuKPrdS0
	 6gPMeAjciPgdV2TIW0mi36XvkDQ/kfl1phWL7nQzpIrIYoQBuGyMM9Qt7+vh2KTvxaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974423;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UyGW1I3gzsJj5fEx2YZsQoDWyL0AAFMHDGx3nzUQMIU=;
	b=UVW224ax0bkEzxY3Uqko/bQubVaH0295BC5yXIr5dD4up4/CeqkLL/3h/oSHvNQS760k
	 3fKFcgJ2jVP7tuu5uJ5nKS+wPTlDDqltTelVnCfiN958SjWhlt4F8Gj0su8u5KzQ5YRcU
	 7Q1QKDNMXdgz2XufVrCMHJ2K4+ie/V40j32m6RY94VuIK0qoDdPWbEsNtjvR/8QEw8xS3
	 r/wGIGXXbgU3U97QeN7H3/KATIEV4ROq9Obs1KKevIp0EJZhR/a1EzBxN6ioEzCDysmvg
	 LGlAsFtfc22W5x0qWZUQUH6stzPBpbhXmlMlUTZstEI3kaT3Q4A7sRdxxWtMEDQPpQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fkr.dev;
	spf=pass smtp.mailfrom=em1020969.fkr.dev;
	dkim=pass header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=s1020969 header.b=ZDc4vliH;
	dkim=pass header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=default header.b="SCh2/Qvu";
	arc=none smtp.remote-ip=158.120.84.197
Received: from e3i197.smtp2go.com (e3i197.smtp2go.com [158.120.84.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560F9606A332
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 17:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 560F9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fkr.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1020969.fkr.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=s1020969 header.b=ZDc4vliH;
	dkim=pass (2048-bit key) header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=default header.b=SCh2/Qvu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fkr.dev;
 i=@fkr.dev; q=dns/txt; s=s1020969; t=1795974420; h=from : subject : to
 : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=UyGW1I3gzsJj5fEx2YZsQoDWyL0AAFMHDGx3nzUQMIU=;
 b=ZDc4vliHeGFL/VyUwpMFfMbkXLf0ViF9CuckWjqY1xeRr2cdTGNvuH3PchsVi7wDWzwbU
 PLwuv5XlojGm29bXCPF9zW5rdW4cK45+ylra8PpAbzteS2o4pe/d/FfObknbYQCgEFCqkyN
 FewhF92UE/0qPpBWVqJrJjLLvimw2VBGqP33NlDsYhYY6JXwotYiCXwt/m1L0EfnryqVO/b
 uAKEWqiJA98ktTjUpgN9M7GxKPO9UWClQSZcfj29G/63yRwrdjg2MJ6Zyo0c02hQ6kNstc1
 TXKBYhzTahHY6YGiw6stRwnZJjM/rcO/0IUbLczUAia3kZh5HLFW5xLtBrpg==
Received: from [10.244.246.9] (helo=fkr.dev)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.1)
	(envelope-from <florian.krischer@fkr.dev>)
	id 1xXizG-AIkwcC8uEkl-IxHW;
	Sun, 29 Nov 2026 17:46:54 +0000
DKIM-Signature: a=rsa-sha256; bh=UyGW1I3gzsJj5fEx2YZsQoDWyL0AAFMHDGx3nzUQMIU=; c=relaxed/relaxed; d=fkr.dev;
 h=Subject:Subject:Sender:To:To:Cc:Cc:From:From:Date:Date:MIME-Version:MIME-Version:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Reply-To:In-Reply-To:In-Reply-To:Message-Id:Message-Id:References:References:Autocrypt:Openpgp;
 i=@fkr.dev; s=default; t=1795974413; v=1; x=1796406413;
 b=SCh2/QvutfDJQiCFC80yJRNoO7c1RJKMhdEXWJt4ETkOedSeX0o+r3IWPpSJQORD6aHMIVoX
 kTp3I+SsF6b0DLBFaX6T5yahgaQCJ7qTkIfTvumAOTMeUDuRCFgOSvRbTxXCSpF249mXLx001If
 LwXk0xxnTEkCaqIdMgxyDtZnudToYkOJ+Py1RhjZCZc00jT5uwvEZ0Cp2+g81g9OASEDx5yMLh2
 pz27mq6JeFym3iHbigrRRbtncdSEEMdMy1NCjJpFeUZT/wh/GOJyRbCYvyFt3uHhihHBWM7aiZM
 zc5oMhgfaJo7QKSqgKQruV/FyMqme+ebsLzW3dOlZUf2A==
Received: by fkr.dev (envelope-sender <florian.krischer@fkr.dev>) with
 ESMTPS id e38ad2b9; Sun, 29 Nov 2026 17:46:53 +0000
X-Mailer: git-send-email 2.56.1
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1020969m:1020969amTSgpp:1020969sS3qD5cokz
X-smtpcorp-track: lB0kHzMQsbV3.s1_kfExJ72Qu.of7JPw7A9qu
From: Florian Krischer <florian.krischer@fkr.dev>
To: Dmitry Osipenko <digetx@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/2] media: tegra-vde: map capture planes bidirectionally
Date: Sun, 29 Nov 2026 18:46:51 +0100
Message-ID: <20261129174651.4117938-2-florian.krischer@fkr.dev>
In-Reply-To: <20261129174651.4117938-1-florian.krischer@fkr.dev>
References: <20261129174651.4117938-1-florian.krischer@fkr.dev>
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

The decoder writes pictures into CAPTURE buffers and reads those
pictures again when they are used as H.264 references. The CAPTURE
queue and the driver's DMA-BUF import path currently describe the
planes as device-write-only.

Mark the CAPTURE queue bidirectional and use the direction set by
videobuf2 for the driver's DMA-BUF imports. This keeps both mapping
paths in sync and preserves the OUTPUT direction. Leave allocation
attributes and auxiliary buffers unchanged.

Signed-off-by: Florian Krischer <florian.krischer@fkr.dev>
---
Build-tested for ARM with W=1 on media-committers/next with the
separately submitted mutex fix applied.
On an ASUS SL101 running v7.4-rc4 with the mutex fix, both the
baseline and the two-patch RFC completed three 60-frame H.264
decodes (4 I-frames, 56 P-frames) with identical I420 hashes.
Ioctl tracing confirmed MMAP CAPTURE on both kernels. Neither
run logged a new VDE warning. DMA-BUF import and cross-direction
reuse remain untested.

Does this scope make sense for CAPTURE planes? I would also welcome
feedback on cache-maintenance costs on noncoherent systems.

Thanks for taking a look.

 drivers/media/platform/nvidia/tegra-vde/v4l2.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-vde/v4l2.c b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
--- a/drivers/media/platform/nvidia/tegra-vde/v4l2.c
+++ b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
@@ -151,7 +151,6 @@
 	struct tegra_ctx *ctx = vb2_get_drv_priv(vq);
 	struct tegra_m2m_buffer *tb = vb_to_tegra_buf(vb);
 	struct tegra_vde *vde = ctx->vde;
-	enum dma_data_direction dma_dir;
 	struct sg_table *sgt;
 	unsigned int i;
 	int err;
@@ -167,17 +166,12 @@
 			return err;
 	}
 
-	if (V4L2_TYPE_IS_OUTPUT(vq->type))
-		dma_dir = DMA_TO_DEVICE;
-	else
-		dma_dir = DMA_FROM_DEVICE;
-
 	for (i = 0; i < vb->num_planes; i++) {
 		if (vq->memory == VB2_MEMORY_DMABUF) {
 			get_dma_buf(vb->planes[i].dbuf);
 
 			err = tegra_vde_dmabuf_cache_map(vde, vb->planes[i].dbuf,
-							 dma_dir, &tb->a[i],
+							 vq->dma_dir, &tb->a[i],
 							 &tb->dma_base[i]);
 			if (err) {
 				dma_buf_put(vb->planes[i].dbuf);
@@ -386,6 +380,8 @@
 	dst_vq->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
 	dst_vq->io_modes = VB2_DMABUF | VB2_MMAP;
 	dst_vq->lock = &vde->v4l2_lock;
+	/* VDE reads decoded pictures back as references. */
+	dst_vq->bidirectional = true;
 	dst_vq->dma_attrs = dma_attrs;
 	dst_vq->mem_ops = mem_ops;
 	dst_vq->ops = &tegra_qops;

base-commit: fb8b2c10a588f1384b98280b1c32307da9db4747
