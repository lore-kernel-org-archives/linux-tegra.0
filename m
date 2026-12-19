Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797718701;
	b=0qd4vfs6kugEY9tDpnLpYLehLbGAgkYNAhZoY/SGBqAhXxZifBxBWrq5B/RQvveq+lV1
	 4zqvI2IZLqdZVVocfYMMVUG9FgcQIkwHljGaBqXpef5jyvm7+o3ZF8yvE/h/8e7GtIaHM
	 6thgznGrQVAdInfD6Dtk9gBBgDH1WCyqCm9wkYMeyZSiy0Hk+u6Iwv/6RxSjzoWE8wpR4
	 O2dIaOlx9zX4SW2sTylK+sqiRkaNfVFwVeFk/oDnWrDNNgb9QWVKCqmOiOGK2dQ26+2+y
	 nnlRvboh9bIzoIjj95zsIw9ALkLETiqXGFEwZMhrTRQrmBX2z+UnIwaMwqAvUjhbX8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718701;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gMGPQfbABcGyGNieuvEeOovgvlQ19aSN4pksLLJ+ZnI=;
	b=IlcGMUJQ+kaI7LN8tK0be7mKSwV0H5VA0ilLJYZe0fAJzaz+1pjH9QlDt4dvre1TkKu1
	 smvYICVKIFeGKd7zmbcqJpceHs0aueCqdr0WVlQdmoK/M+jT3uyOTO3Th0u824zaYaQ8L
	 NScvioTM+UnDE+uHlRYXFAB2aJMKtlOTPXXJjQ3Ibd4SpZf7Yrl/FggJBHco2FUYDTQ34
	 4QivFo45tr4PaVEW+KRdal25xIN/WEUsfzKlJ7gD4WL1fa96u4MxwZEtIo4BT17JyKiXd
	 keVDDAEbJWLWbE5a/2rBacA0bUrG6gWKIXe9qc4JEzxIcn/brdmF166E1vBjugYpRng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=es2Q4Xi5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06620606A693;
	Sat, 19 Dec 2026 22:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=es2Q4Xi5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797718700;
	b=devbYIfZ2j0sd6BUJp+hDCeCPepfOoIb8OJTuqGt79vK1N3mjNYGOBRIIOCZZSd54THg
	 ntP1CD4S3vhZmHxtd/zTbr8rztEtTzkokvi0B55CHWVsF0ozyCbBH9PUHSY0sr3I2HGzx
	 2iJzTTJ460cI8GSAJfShGVzF5AioXhmhfm0eHKY/ZtLV3Rptfn8OmJfX0ZH1WSjMop7qm
	 OIqiJ4lHoFoNrjZPXUgE6T+8o/UgpaWXMNept8IZuQTBUNmefO96TG7FXmpqPHAFhvEKe
	 siApVuXYcU5us/oLia/nxtUwpEbFIzycf00KN1F7FN7ggEVo0dAoF7HpmsAq/sBd5CQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797718700;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gMGPQfbABcGyGNieuvEeOovgvlQ19aSN4pksLLJ+ZnI=;
	b=VSHAAVQrEPseDA55LYvdj1nOV0zt41soJAevnEih+QZfKuPn6/AyBih2u+KfOLo64Vu/
	 vzWS09vZ2ysGLdW2X7n7vKr1denGNvjVmTdWRXLjLJfMHCUrCscCr3i8+GsrxU9SstoAL
	 3fCl9JPb7l0ezRQJqyifs0OdYkpgmlRhqC5QFt2wmGSqQNRswKE8YSE7hYUwCwBVB03Tx
	 gnP9hN/OptkrzXecONrQOlnllr9Ejfu3EtDf94NvXxTN/DTJT3VzUmlsBIgs/elvJfBcH
	 SHbpFmIvE5QXCGgfyM9UobL0U6D8lzy5AxZVNpPwlIs+pJ5YoL5ORVCvX4C4F228LEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 476931F000DA;
	Sat, 19 Dec 2026 22:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797718700;
	bh=gMGPQfbABcGyGNieuvEeOovgvlQ19aSN4pksLLJ+ZnI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=es2Q4Xi53cjRiXw/xJSbRi68DNmdY7lrxqGGwB4pNvUlSh2FnWDR6xNKPOnieUEOE
	 F24xpVMmhh38gO1I42QpUHfZUJfNf1JmCQIBhSdfanbVogsW87TS/6vRc5LGNkrsZV
	 VND4EidPdoU6rZpxdqGFGGmJi0SCgnlKX2Tb+jq8ri5TgC3RxYYkVmAgDEAPHbl/fd
	 6TPf2HmO2sWpQNmKbGnktg67UmMbtL9f261pM1Gb4OtXRIeK6kMkFaySGOhppiDid/
	 sOyjR6JzXwsaGXbwE5Q6E9STHQLFO4aY7ZogfnEQwjtlnAF1FSU+MWVrVmjlQCpov2
	 ThbP27KC1FyVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C5E6055A1E;
	Sat, 19 Dec 2026 22:18:19 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 14:18:11 -0800
Subject: [PATCH v3 4/5] media: tegra-vde: allow cache hints on the capture
 queue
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
Message-Id: <20261219-tegra-vde-fixes-v3-4-4ea951c0f2e2@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1823;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=hGlBQed1FvCVwvopc3gdDmFZDi4WSim/be07QaGqi2o=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNnqTMv3mjleL9tr/UKDo+m6zOPr0gtZK3f5zPN3yL6h2
 7Yne8OpjlIWBjEuBlkxRRbWBsPU+SfYAgr15x2CmcPKBDKEgYtTACaisZGRYY/UvR1yc17xR61i
 +2q7xZ2/cp1k7dSp7A6ZNawd0w4wFDAybOSSnXN/wa0/GpP2PHVOiV7qtG1VX/k558CFSgF3nO+
 68gMA
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Reply-To: jerome.berclaz@proton.me
Content-Transfer-Encoding: 7bit

From: Jerome Berclaz <jerome.berclaz@proton.me>

When the decoder sits behind the SMMU, buffers use vb2_dma_sg_memops,
i.e. cached pages, and vb2 cleans and invalidates every decoded frame
(1.4 MB at 720p) on each QBUF and DQBUF. A client that hands the frames
to the display or GPU as dma-bufs never reads them through the CPU, and
when it does, the dma-buf begin/end_cpu_access ops do the sync.

Set allow_cache_hints on the capture queue in that case, so that such
clients can pass V4L2_BUF_FLAG_NO_CACHE_CLEAN /
V4L2_BUF_FLAG_NO_CACHE_INVALIDATE, as the MediaTek decoder already
allows. Without the SMMU, the buffers come from vb2_dma_contig_memops
with DMA_ATTR_WRITE_COMBINE: they have nothing to sync, and allowing the
hints would let V4L2_MEMORY_FLAG_NON_COHERENT requests reach
dma_alloc_noncontiguous(), which warns about those attributes and fails.

Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 drivers/media/platform/nvidia/tegra-vde/v4l2.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-vde/v4l2.c b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
index 934e01a80ffc..ed785adfc62a 100644
--- a/drivers/media/platform/nvidia/tegra-vde/v4l2.c
+++ b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
@@ -385,6 +385,12 @@ static int tegra_queue_init(void *priv,
 	dst_vq->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_COPY;
 	dst_vq->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
 	dst_vq->io_modes = VB2_DMABUF | VB2_MMAP;
+	/*
+	 * Without the SMMU, buffers are write-combined and need no cache
+	 * sync, and dma_alloc_noncontiguous() would reject their DMA
+	 * attributes for V4L2_MEMORY_FLAG_NON_COHERENT.
+	 */
+	dst_vq->allow_cache_hints = !!vde->domain;
 	dst_vq->lock = &vde->v4l2_lock;
 	dst_vq->dma_attrs = dma_attrs;
 	dst_vq->mem_ops = mem_ops;

-- 
2.53.0


