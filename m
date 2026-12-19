Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797710890;
	b=WkmSlQGjker6li6L/mWpPYNk/rQOnr2G609Dtav1PmYOIANY5t8qEJUvueUPYC3hj6Ms
	 CcA7G5HHZl+xEuxx4x5kIP3uQbAktqnRODYS9YBobKG0jpvzQQAftN42iOhzgFXm5MqVC
	 P3pOP7mBDC2a1Fih3vLPOyoM0l01m4jNbaAKPYoolOnIxuy2hSHLO/8kqDJtBA6jgvTsa
	 kxJrEorl0jZM5ptj0LsCg/ILdQeRD42VagKXoo0ztdp/3vtaCTexOjbShCkD8ZYdjtM4E
	 5p9GBUSqPL1hn0jeqa4PEN+WGctxZHvXM/FD6TpnJ7bORA7f8aFxchSA6i7BrJvzQ1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797710890;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L0mmomIUdPy6y0xcFMYLF7PCiRYW9oPcnxcLf4dLVZQ=;
	b=PKS9d0Y0H14FZD3TnslDXTO/+pb0+4ZpBylwq+BNPNvPG8kBEjmgCtL92DP4Lna5qPhL
	 KW+BI84F0RyZ0kTd4qUU/xv2rxGPiHq3ZjWRjiUbhMf56ZMhaSrv3tq2Leb7txOe2LJO0
	 gBa1cfB9ayQY1D4GylgjjKuNNtklr9J2ysXz9AcXseU1ZpiBWLAidYTkFM9goeqVzCSbE
	 iU0MC3x/n4XHo7mbAQ3sPUmBacC8POlruNVLmmyNT9m8g/yHmMIJhjL5ibMwRTFQXTvh4
	 w3Mi5aAVBlEegvGOb44S+VyXF2UYqIoCEI3AfxAMfvNPYWcZK5dMlhhHB3yhk2PHODA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpnI+7DX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91E8606A338;
	Sat, 19 Dec 2026 20:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpnI+7DX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797710890;
	b=rpyvhT3x6vt+vyfLyOq8IKtX4rlf5z/P+mkSsX/8so47ybZII5UXveJVurKZVJsZU15L
	 ay0xR9izcp5LUWGHjlEsihI9kXzyD7A3r/RoU9gdTlsghHB8BEJa32X9Yp0RwegatJH/m
	 Qo1OuAsI+cpLNo05hJG6eKh+Qh5Dse5IAUd/SzVBvTVO72zFLNDy4TyNMNIjx9ruyGz93
	 ft5iIAPwvuTazehhDjX1DiMg6IrzVvcRim52QGK86PwJ5co2JuRP2YI4ksJlTnHu+1Q38
	 SZ9iB17UGcGkcJzAXWsd3n4VD2ooSvmDzWxmXWWH4555zTXO+N4XMPQ5iIyu+35V6Mg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797710890;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L0mmomIUdPy6y0xcFMYLF7PCiRYW9oPcnxcLf4dLVZQ=;
	b=0Squ0MV5twUrS0Ivcz5rbnHjuLrp49KqzVmCS4w6AzJk31RCvFfUfmm1L/PY0lLppsW3
	 4t8cdudYtc1JGBfJYoz8/JX1FIM/3iehdZfMWwwExEnrWnokcoYro9b8CxPCFa/q5d0Mt
	 BzB+jgfyBuWPdeytKjJnDi+UN4JT810dfvOslHM3Q6r6nA8+k+tIzp+bjuw38DfRVeVvV
	 90SVt7WgvMGbCOhtnjVu7ofnaVccGoKnHNOmKTjrmfBI1V3FnZkhlNCn/oFwgM4j+NDUu
	 03IGxfEqUNm57Q2NHoW3oLJifxrt9Rsu+EkDSz5Q1K1eg3aMJOGFjxCXMZ1+XjTy/zQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 224FB1F000DB;
	Sat, 19 Dec 2026 20:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797710890;
	bh=L0mmomIUdPy6y0xcFMYLF7PCiRYW9oPcnxcLf4dLVZQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PpnI+7DXTvMlSHnzT59HVBgEHfHPbbesx3bTIP2EAP/i41R0Cd1aG0CG+jsfTnSJP
	 Zu0VVnPXlHCdBXTRmYMDQnHLGd2wm+cuKJKA6nrtOghOAkTfbQhoUFWu+w22gnG7QR
	 8Z6mY+II5RciEBQyvqpBnVtqcWsA9X1y0+IUmMbI2X8yTYFzKCAGYscso6cqSg6Rfm
	 kiE40dBszjClHZv02bxLJrhJjK2BRgMMHJCwHsbkbbxISuM7LsYYkyGJVfm3FCy9hG
	 VVZcXHRvkiYva/hhPp8FboKgWmUqG21ecKFnEwKMmGDjZV+uBR8FL0Ow6MG1BuT6VU
	 ouwy1mTODdjPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A02AF559A9;
	Sat, 19 Dec 2026 20:08:09 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 12:07:58 -0800
Subject: [PATCH v2 1/5] media: videobuf2-dma-sg: sync new buffers to the
 device when mapping them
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
Message-Id: <20261219-tegra-vde-fixes-v2-1-e76a84b80847@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2014;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=WI9ThAe2J1K/yRPA79nc1lOrlo4NJ1MQ3dgsnF1rU8E=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNlqT1RfxSz7y6cXHPJ0NqMof8z2mhKOe1kFFhY2tf7Nt
 oaT+j51lLIwiHExyIopsrA2GKbOP8EWUKg/7xDMHFYmkCEMXJwCMBEnJkaGu4EBW744/DVxVdBm
 FOfvtT3e9epm5jeDiIq2xNjG1UfFGBmaixe6Bi7usD7JeOixqc+ba/+VOFoEagJe/19suiSj/gM
 rAA==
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
the sync to the first ->prepare(). Since commit cde513fd9b35 ("media:
videobuf2: move cache_hints handling to allocators"), ->prepare() skips
that sync when userspace queues the buffer with
V4L2_BUF_FLAG_NO_CACHE_CLEAN on a queue that allows cache hints. On a
non-coherent system the dirty lines from the zeroing can then be written
back over the data the device has written to the buffer.

The flag tells vb2 that userspace has not written the buffer through the
CPU since the last sync; it cannot know about writes made by the kernel
at allocation time. Map the buffer without DMA_ATTR_SKIP_CPU_SYNC, so
that it is synced once when it is allocated, whatever userspace passes
later.

Fixes: cde513fd9b35 ("media: videobuf2: move cache_hints handling to allocators")
Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 drivers/media/common/videobuf2/videobuf2-dma-sg.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/common/videobuf2/videobuf2-dma-sg.c b/drivers/media/common/videobuf2/videobuf2-dma-sg.c
index c80d3232436d..61e539987e6a 100644
--- a/drivers/media/common/videobuf2/videobuf2-dma-sg.c
+++ b/drivers/media/common/videobuf2/videobuf2-dma-sg.c
@@ -144,11 +144,11 @@ static void *vb2_dma_sg_alloc(struct vb2_buffer *vb, struct device *dev,
 
 	sgt = &buf->sg_table;
 	/*
-	 * No need to sync to the device, this will happen later when the
-	 * prepare() memop is called.
+	 * Sync to the device here: the pages were zeroed through the CPU
+	 * cache, and ->prepare() skips the sync when userspace passes
+	 * V4L2_BUF_FLAG_NO_CACHE_CLEAN.
 	 */
-	if (dma_map_sgtable(buf->dev, sgt, buf->dma_dir,
-			    DMA_ATTR_SKIP_CPU_SYNC))
+	if (dma_map_sgtable(buf->dev, sgt, buf->dma_dir, 0))
 		goto fail_map;
 
 	buf->handler.refcount = &buf->refcount;

-- 
2.53.0


