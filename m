Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797718700;
	b=5KB235sSyxPX4HHcMwLagZ6dzeenoJOzAYmOKGu+iqVkhJA97UZaKoe284pj04es1Etv
	 +esqV9gD4HaEGpTFoZdThlcVjm/hSMAVnAVP4m3c9iTobAHOfAs1QSKjn/nc+zzag3YGi
	 CAmOwOI9QfdOZxEdg5mhby5SBoWCkHa6Lw+DmKWUu7PGLfRurzgid0G5qxIU6VIf85U05
	 TdWSqlkJZTqn2M3256V8Nt9+vDb0hi22fo24a2TSgyeslkrGw0pPDM+Wu+k31fwXGNMmg
	 GKlMyGCDnsLRjzIlqRVF1wLT4WuDvxlCMs0g5+5jXrbJ4VQjuU1uBF184Q2e+guLNpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718700;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gVFQA9ZO0bgucR0IlVQ1+17n5VIE+8WDeDYCDY7wawQ=;
	b=Qd8ydkNvw7nnS9VIFcDtq+WOyrj0Zx8Bj6pMeqJydruC5rY8w3jwnhVqdr38Rz0y1ngb
	 f/wW8zBcA7VsA9OKbGNuh8yjtr4WJYkNeYno8FBcLRrInv5qjB5wZ6FJMedz8ntl/1tVE
	 wtdecUTq+P0GbEUIH88BMRvcE2mK+dkpca4XmlUbE7sMGGGEEu+mAefjhCKk73pY+v8Yz
	 sY/VkmttvdmbF+XcZk8FzlrurNIqdSyIKdMg9GGfeHclEklq1fYZG6MJBdd/fWSHhqS0f
	 TcIaFhNXwLrsX62wm7yVDCBhUnKoadQx6EjOKxK9UlDyY2kkIPhuRX2gef+oVhsUp4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b46sf5At;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4719F606A33D;
	Sat, 19 Dec 2026 22:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b46sf5At
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797718700;
	b=zH45uZHCi+nQM2QVbiEtblYEt5VwUdBMDf3ZesAO88LFCgKFf5vH7fG+TcFq7aT0MpiE
	 dgvmSiKEoxTbMJ1vpmYJuGKO6M/FIgrJxT0Ju/ObqiX7wIxgRk+EYdZHJJdLyHH+FfkCR
	 izW9/AQymMHoRHxCzTqkZ/hbcAzamZ+jwZWpM4y48pa12M2oe0mZ+wMrLqcvr+rbYot/a
	 kzIraorwn2Ewo43pmdV/4k9PZVgwKGbPbKJsG2aEMFYkV9ncGN2BdcIyr8owGwlrJ94ya
	 4kGKZ6fGqMa/Vx/wkTq9TuGwW+p2fxwwFYiL6YcSiyIzjI/44SxFN3hsNvV5N0BKI5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797718700;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gVFQA9ZO0bgucR0IlVQ1+17n5VIE+8WDeDYCDY7wawQ=;
	b=VWoyijo9z/PklAYUyWsPF5FFffbPZBSHQWwnxZHfLmNjspLeY1zgrVV9Dj2Thf8a3HoW
	 e2x4SO7WuwJlBbBJQl8vhT8fvIssrc0fOExI1QOcJNo5QMyjQdr9w2VViOj/3anf6A7x8
	 P9x3V+rlnGdOtmY8aVawsQMUWpfIz69MfHLQuZzI7T06VR9jQnEQ07n9GNJ/fVC4XEJhD
	 CZj5MzBrFwnK9l2V5VKmtYuQ7l20SMUv6jkJ7RoRei26kBiSgjOiELSQ4cVi14FxcojLN
	 yTKkuN01VV/ZKdT7OsVrTPBfh5RWMMZLak0uSE1rhbj5UuOlghAMbRvuk7W485vB2Iw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 838761F000DB;
	Sat, 19 Dec 2026 22:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797718700;
	bh=gVFQA9ZO0bgucR0IlVQ1+17n5VIE+8WDeDYCDY7wawQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b46sf5AtUEOMiPNk++UbB0q5Av28tbE64vnXfFP9o2JC0RcSOn/X67oVKDpr4eOw6
	 jdXFoay/iX/ROsaQ/MuHtGT0EHfIZN7rod93r4Ni2Rr3Bw5DFtTowf+hy3gyoiIl8B
	 LPHSg57D6kfM9D5QTrPMHEd/ifKTUqNH6LbCL/NGUWp8lxqKjQnCTP4w2qzJ13bKMi
	 +QLMBt46CAAGkxUgE+ycPPDfAlgM2wb+zdyS3bvC8hZTvrs1LwySHVUW2zzK8NQjye
	 Zpeee/tmHS/neEYlTRvjslf7hlwn3o3MRHzZzRI6L17CiAm7mSOmB8Kah/5cutcqSR
	 ncatqY/Tz8u/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 17C32559E1;
	Sat, 19 Dec 2026 22:18:19 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 14:18:08 -0800
Subject: [PATCH v3 1/5] media: videobuf2-dma-sg: do not skip the first sync
 of a new buffer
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
Message-Id: <20261219-tegra-vde-fixes-v3-1-4ea951c0f2e2@proton.me>
References: <20261219-tegra-vde-fixes-v3-0-4ea951c0f2e2@proton.me>
In-Reply-To: <20261219-tegra-vde-fixes-v3-0-4ea951c0f2e2@proton.me>
To: Dmitry Osipenko <digetx@gmail.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 linux-media@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
 Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2591;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=RCDYtjTkmFuGapIJOeDPlL7tczB7g8q0Ne8mvBdzH3A=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNnqTMvypXJXHsqJflSeLZDfmzZVOvWD+Hn1O0pXFPfde
 qYTGFPaUcrCIMbFICumyMLaYJg6/wRbQKH+vEMwc1iZQIYwcHEKwESYnRn+yr2KC29adqqD+bXC
 dL3T0cevO8n5HJ4Uk/azlf/zxg8V4gx/JbO1FXL1sm9lb5ggFL31RgZvWLnBz20NwoHNWwtsww3
 ZAQ==
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Reply-To: jerome.berclaz@proton.me
Content-Transfer-Encoding: 7bit

From: Jerome Berclaz <jerome.berclaz@proton.me>

vb2_dma_sg_alloc() allocates the pages with __GFP_ZERO, which zeroes them
through the CPU cache, and maps them with DMA_ATTR_SKIP_CPU_SYNC, leaving
the sync to the first ->prepare(). Since commit dcf3bfe7c71d ("media:
videobuf2: do not sync caches when we are allowed not to"), that sync is
skipped when userspace queues the buffer with
V4L2_BUF_FLAG_NO_CACHE_CLEAN on a queue that allows cache hints. On a
non-coherent system the dirty lines from the zeroing can then be written
back over the data the device has written to the buffer.

The flag tells vb2 that userspace has not written the buffer through the
CPU since the last sync; it cannot know about writes made by the kernel
at allocation time. Ignore the hint on the first ->prepare() after the
allocation, so that a new buffer gets the same sync as without the hint.
Later ->prepare() calls follow the hint as before, and queues without
cache hints are not affected.

Fixes: dcf3bfe7c71d ("media: videobuf2: do not sync caches when we are allowed not to")
Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 drivers/media/common/videobuf2/videobuf2-dma-sg.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/media/common/videobuf2/videobuf2-dma-sg.c b/drivers/media/common/videobuf2/videobuf2-dma-sg.c
index c80d3232436d..5fac1cd4f5b7 100644
--- a/drivers/media/common/videobuf2/videobuf2-dma-sg.c
+++ b/drivers/media/common/videobuf2/videobuf2-dma-sg.c
@@ -53,6 +53,13 @@ struct vb2_dma_sg_buf {
 	struct dma_buf_attachment	*db_attach;
 
 	struct vb2_buffer		*vb;
+
+	/*
+	 * Set by vb2_dma_sg_alloc(): the pages were zeroed through the CPU
+	 * cache, so the first ->prepare() syncs them even if userspace
+	 * passed V4L2_BUF_FLAG_NO_CACHE_CLEAN.
+	 */
+	bool				needs_initial_sync;
 };
 
 static void vb2_dma_sg_put(void *buf_priv);
@@ -155,6 +162,7 @@ static void *vb2_dma_sg_alloc(struct vb2_buffer *vb, struct device *dev,
 	buf->handler.put = vb2_dma_sg_put;
 	buf->handler.arg = buf;
 	buf->vb = vb;
+	buf->needs_initial_sync = true;
 
 	refcount_set(&buf->refcount, 1);
 
@@ -203,10 +211,11 @@ static void vb2_dma_sg_prepare(void *buf_priv)
 	struct vb2_dma_sg_buf *buf = buf_priv;
 	struct sg_table *sgt = buf->dma_sgt;
 
-	if (buf->vb->skip_cache_sync_on_prepare)
+	if (buf->vb->skip_cache_sync_on_prepare && !buf->needs_initial_sync)
 		return;
 
 	dma_sync_sgtable_for_device(buf->dev, sgt, buf->dma_dir);
+	buf->needs_initial_sync = false;
 }
 
 static void vb2_dma_sg_finish(void *buf_priv)

-- 
2.53.0


