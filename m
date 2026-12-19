Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797710892;
	b=cakjH+x5tFhyCYiOktSa9pUNUZM3CUEIIREhiG9+Ni9rID/7KmehzyAgwpzkkYu+BI7I
	 LWijmoAWihG6Ju5ATGKeQvdU947Ceb4w+8qXaCMEQYvwjmhZpdxbXnt9T1HbBGBXPhDel
	 SzTlIbzlLpyAO3YGAnfhUQjb3mg9dW7CrmnR47mR5jPyv1T+uyd9LzCOK7m/8/Z8NQD+n
	 LbuATK38foOtBqS8x522SRq42OnLvp9+XrpLdpv4DtXKypATOr89P0nCiCmLhqdOSKndr
	 E77OtYx46eLXE3H2grqe59oNBkSdHKJCc/8gBs+qLBKBOwYmEywcKM/RSrmNUM2dS0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797710892;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s3j3XhAQh9r9UHh8Rq7oABRWCbtBKDI5Xa+yChOFAaM=;
	b=D9KOKinSmN2/1s8DElliC5IG9v0hnaEQAE98QzwE5C0bVUjwkqUBr0eCQ2AUky+WWZDM
	 b/jgnLYYYZ0wXv/ufbLlUhYzKTTFEhWzWXarmNWMl8Z82HfiTCLr8oTi4MW75mAAjZ119
	 zwW+r0aBA35HA1NGiO0klpOi6AxeecBcpFkGAfcfBJPjk1u7trc1FMhtE+O++79ExjUyM
	 FjlK2P1By3PwaODH+i77+WJjqOSgd1o1qYeQ/DE9a1KQiUee2TPwjksrzthtCBggE7W7L
	 lscLQt2WAY9pRAVcfZ68XuhWbYo4DZJtPZMIcKhHx3LxrOl95bDBpgJwnCCNP6a1uUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ic4CDRIk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E071A606A6A4;
	Sat, 19 Dec 2026 20:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ic4CDRIk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797710891;
	b=xjg+dOzq+UJ9iSft2SP+6peDhGgwtg4Idi3CVojER6UyFnHqv+rObDRofQFhmJzV98KX
	 /VT87RQ55mv7Bvemu0UPssCL5UY46QnWgfJthcYkNjZHsvqe2nb1F96rlVmPQFDmpjcEY
	 HXhNvw4UxBXcqZ9nH2RogyO+tzcNOybQHYHOc8m6vXbzJ0TLR36aBEKjk8IVl0MjjwN/J
	 mck7mjfBPVeJkdlat3Vphr8+NPbenrk2sx0ZZVFyCAH3AV+GuqPOuIM3ibrJ8v6PSD5Rr
	 OWL1ilvww39o1jtY9R54N1B4zudfcVzYlXFJhfAtVMWnE/G7bHgcjK8CO4J70fDnsbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797710891;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s3j3XhAQh9r9UHh8Rq7oABRWCbtBKDI5Xa+yChOFAaM=;
	b=H5vcJ+ahea4MfKZ8iN0jZTriA3dZ9XVqVduKHPZjmKgHov1NQmeu7z4nYG0pkENaVOjQ
	 IPRnfi7CzUbis3PITShU0LkU2FE4eAllSYE0Z5zP27Fl6hlUS40h3+YWs/4ub3kmHfUdC
	 XuUuRfT3+/qnf3b0zcl0Q+LPartfXAyc/LLDPFIqScSYbrvw2S/Lc9f9cLwd2Hp2n8W0q
	 QQDyaAWD+7YDTPOeR9iBOxS71o1lRx9SVG8asDkjh5YiPEsIjvzfvraiMH3wKNwnbCzR0
	 1181NqgHTAGA9LYSTaEg74afCVCBJDh5Jq3dmxjvzJIx4gxnvqRRlmzHOdfZlJF2w8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF35D1F000DD;
	Sat, 19 Dec 2026 20:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797710891;
	bh=s3j3XhAQh9r9UHh8Rq7oABRWCbtBKDI5Xa+yChOFAaM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ic4CDRIkfDv0wP4nv2lOW9TXr8GDizzHxsypiPT9QadTxulFT4WIg41luSLj//N5A
	 eGPA77NbhkSw0PMhVUfkAQlMIwFtsWMjB0izVM1gIoNwBFuhmIDIXeMaKYAulhFQrc
	 WStPkn/Sdg85dat8u+f0NkWEtsOuiqFR3RwAe4PW+r9FT2/X83ZXSUOAET4sr/kD2p
	 I8kef/U267psHZRC2mrzI+Q0xFdVudcW/dlD8AwFwBemFjoc040Zb1RaLmiVAsJmsQ
	 kewfJw6uZlkEahdwSMRNnJiQl34KCZXqASZ/SyyYcWeMUP3hFk61CAqGG+HCsAzb6v
	 2YhD3yjYeGedw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5578C559D6;
	Sat, 19 Dec 2026 20:08:10 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 12:08:01 -0800
Subject: [PATCH v2 4/5] media: tegra-vde: clean only the used part of the
 bitstream buffer
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-tegra-vde-fixes-v2-4-e76a84b80847@proton.me>
References: <20261219-tegra-vde-fixes-v2-0-e76a84b80847@proton.me>
In-Reply-To: <20261219-tegra-vde-fixes-v2-0-e76a84b80847@proton.me>
To: Dmitry Osipenko <digetx@gmail.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 linux-media@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2968;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=QGzuKKb5twkRbC6Lv4805xFdZyT/0mlNgVHi3QsO5KQ=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNlqT9QrH+uo5m5t4T73fJr0eYnjpgmp4nMvcMrVBSvcm
 DSt6sfWjlIWBjEuBlkxRRbWBsPU+SfYAgr15x2CmcPKBDKEgYtTACai0sPIsF7m8Kf1ggpMU2wn
 9fDczT7YcbJto8vyOb9EtdXjtrboWjD84T4capArtE8lxcKV2+/v0dmXlBddMG5YcPhf8+X0PZI
 FfAA=
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Reply-To: jerome.berclaz@proton.me
Content-Transfer-Encoding: 7bit

From: Jerome Berclaz <jerome.berclaz@proton.me>

When the decoder sits behind the SMMU, buffers use vb2_dma_sg_memops,
i.e. cached pages, and vb2 cleans the whole bitstream (OUTPUT) buffer
from the CPU caches on every QBUF. FFmpeg's V4L2 request decoder makes
these buffers width * height * 3 / 2 bytes, 1.4 MB at 720p, while a coded
frame is usually a few KB, so most of that work is wasted: it was the
largest remaining kernel cost of hardware H.264 playback on a Tegra30.

The hardware only reads the coded data and the zero padding that
tegra_buf_prepare() writes after it. Clean that range from
tegra_buf_prepare() and let vb2 skip its whole-buffer sync. OUTPUT
buffers are never synced for the CPU on DQBUF already (DMA_TO_DEVICE).

Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 drivers/media/platform/nvidia/tegra-vde/v4l2.c | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-vde/v4l2.c b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
index 32c3863cf847..7df81b9739a3 100644
--- a/drivers/media/platform/nvidia/tegra-vde/v4l2.c
+++ b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
@@ -12,6 +12,7 @@
  * Copyright (C) 2019 Boris Brezillon <boris.brezillon@collabora.com>
  */
 
+#include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/slab.h>
 
@@ -214,6 +215,30 @@ static void tegra_buf_cleanup(struct vb2_buffer *vb)
 	__tegra_buf_cleanup(vb, vb->num_planes);
 }
 
+/*
+ * With the SMMU the buffers are cached pages (vb2_dma_sg), and vb2 would
+ * clean the whole bitstream buffer on every QBUF, although the hardware
+ * only reads the coded data and its padding. Clean just that range.
+ */
+static void tegra_sync_coded_data(struct vb2_buffer *vb, unsigned int plane,
+				  size_t size)
+{
+	struct device *dev = vb->vb2_queue->dev;
+	struct sg_table *sgt = vb2_dma_sg_plane_desc(vb, plane);
+	struct scatterlist *sg;
+	unsigned int i;
+
+	for_each_sgtable_dma_sg(sgt, sg, i) {
+		size_t len = min_t(size_t, sg_dma_len(sg), size);
+
+		dma_sync_single_for_device(dev, sg_dma_address(sg), len,
+					   DMA_TO_DEVICE);
+		size -= len;
+		if (!size)
+			break;
+	}
+}
+
 static int tegra_buf_prepare(struct vb2_buffer *vb)
 {
 	struct vb2_queue *vq = vb->vb2_queue;
@@ -264,11 +289,19 @@ static int tegra_buf_prepare(struct vb2_buffer *vb)
 			if (vb_data)
 				memset(vb_data + offset + size, 0,
 				       hw_size - offset - size);
+
+			if (ctx->vde->domain && vb->memory == VB2_MEMORY_MMAP)
+				tegra_sync_coded_data(vb, i, hw_size);
 		}
 
 		tb->dma_addr[i] = tb->dma_base[i] + offset;
 	}
 
+	/* the range in use was synced above, skip vb2's whole-buffer sync */
+	if (V4L2_TYPE_IS_OUTPUT(vq->type) && ctx->vde->domain &&
+	    vb->memory == VB2_MEMORY_MMAP)
+		vb->skip_cache_sync_on_prepare = 1;
+
 	switch (pixfmt->pixelformat) {
 	case V4L2_PIX_FMT_YVU420M:
 		swap(tb->dma_addr[1], tb->dma_addr[2]);

-- 
2.53.0


