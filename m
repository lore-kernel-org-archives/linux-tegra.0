Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797710891;
	b=r1qZzSfHXuJs4Fw5K17Mxes3tIs3uvJswx37spispJKwPYW7AjwlU/NKlXsYPUAhh1Z7
	 U8zlGtljzUitXhUNeiaAng/6afI6hrMNXvubPpUzgMW99ZyJs1QK0n5B4B7TcheGvojGF
	 xtvcynWLUbMEBXJAi/QLBzmRVo1zawcaI3k4SCKxdmqENITcqShip/jvobjWjiESW2VHU
	 c+f4ZLLS1NgrtvOYir3k8K+bKekccbgQPFOaBqqQJvLv5FqOyY88mmvQ2xLQusWhjPx1D
	 AKcimA0gc0tBI9NzcGN/vZZyDHiejVvUXVc7CSfAvdZCa18osa6YAjEOsIxX76g5JaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797710891;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ePgat4fQyw8lx2hbBPLBg44RNqLUC4Qh4fIiLPXph0E=;
	b=GPNSL5fpLIVdeVM03Iw5gHgqG52GqXxqtRxFGkxftGZqEqYAlAEivAIYRRVROUHwckqe
	 KkhkEQaHTEVPuAmdGf9KEG9X+ng0ytyolsNZcfnO5gXF0DwUKuuQiRqPmk412fnpMP+Q5
	 UFAgNzbd8NRLdlAmWM1pMcsQmgVCF+A03XWAF3a+9uLJ1MOuUO+0ifM/g4xa6lifs98Cm
	 oUyc9jB684RGqLv1r5yy/mxU7VE2TUQpd3m7jiztoFvNe7cV8FEJjYSq/KWF/2NB1VjTu
	 zIpHKudvFRE9CgWDQWyQPdorQFDMTQy8RanE8NIbQCPxVMdMs964XQ1YUmoYL/O2Pgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNYXZqsq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F8E606A68D;
	Sat, 19 Dec 2026 20:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNYXZqsq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797710891;
	b=jFFK7mQoQDfbdvu4Jq8mYYw6AmvRf+3dNHGot4B5QQtA2HxJx/hzKi7tvy5mRgY3+PEH
	 IWSqdhwCVwYdQzEGCWaOFjQp2qG7a1Op68HkrGKb4mrquMGg7XVkW1FQt98E3doIL7aJ1
	 4OcuWoodczV4H9wyJKPX/iCrLoQqD4lyoqUVAQi2MJ4TgyciGYiExbJsaUjNrpyK+TKqV
	 BuRW1RRaYkDlUqbUTWSqO9+kYsnv8X6OMCrRjUvBLBWHrTpMKKvNm07a/kGWXBbwh1M22
	 qbA7NAzVKilNgTJLmw2aJ6N4VORXBI1/sDuixVJaQgMnlI8u4hdx+BRBRbKyVVIvBtw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797710891;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ePgat4fQyw8lx2hbBPLBg44RNqLUC4Qh4fIiLPXph0E=;
	b=aXXw5OqyTTD8Ff4x8v1JzwK/Myx8BLeOwG8N0x6dduINkH5a8T2mQ+15612Egaa8tiGq
	 u2QLbxjw9z0U+LYU/HafaEONsGdtP/T7jzLMBxv87fqH52xWIyzOEl8KohtpmCPjsbXH4
	 0mT6C1ml9ljG6sRnID+OEl9tyVPhO/b3AwhwrvaIfW4adJcFrd+X9KE/w4avkDdzNovUu
	 s6P6P8sEEN/kVTA4etX/zXxCrf+r8faUG0NG5lUAFxrQHk3OzQfggT2zJVJqQD0of+5jb
	 +j5SmEUqQsvDmxKEYrPNEkft1bqZusFpkzaREoEckm5bum3Cael8TkyCnfsx5HIxOhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 914AD1F000D9;
	Sat, 19 Dec 2026 20:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797710891;
	bh=ePgat4fQyw8lx2hbBPLBg44RNqLUC4Qh4fIiLPXph0E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bNYXZqsqhZAzsGvsB70B1uIU6rTSdSscyhlaAxX+YdvgccdRNfYbk1cvtFGihq73/
	 iA8EWx+EixWidHPXxoTFYrbd7Oq2OOQSA+TIIncIaA9phl9wRFm4cH/722oVk1/JVD
	 anFZL6nSSl1BDsClAabI+GH7uf1dO68U7gehVx94YYh+wHLtfmO0155ifV9zu8fg/A
	 Pldx8a318zR7hZyQxF9vKzYl0jE5wk+IgJMyM4EHxlaHcBDe+jrvn1RA1PiKQjl4Q3
	 Ckf/qrzSed4NRDY57F6iy10go6b0MEWZlqJC8XpMH/azHTQ3BOhExAhGOa5Dk26XW/
	 sKypiXH0y1ZTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B470559D3;
	Sat, 19 Dec 2026 20:08:10 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 12:08:00 -0800
Subject: [PATCH v2 3/5] media: tegra-vde: allow cache hints on the capture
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
Message-Id: <20261219-tegra-vde-fixes-v2-3-e76a84b80847@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1823;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=PmB9G2PqCGDv9W42Gy0fViw3zA7/YsDS+lcBrVvIjWU=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNlqT9TytfJMZpgo9Vr+t05n5DZ1fvTpsE/bZ5c51t3G1
 0VULTk7SlkYxLgYZMUUWVgbDFPnn2ALKNSfdwhmDisTyBAGLk4BmMhXaYb/ft9vzTb6WyZb8vcR
 w7c7Vpln8/meKztKFlxcnyzx/fgWX0aGzf1KXP5FNk8YxQ027t7lq/rR4364zRX1uFsWz+wyVM7
 yAQA=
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
index 9fe31b5c0275..32c3863cf847 100644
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


