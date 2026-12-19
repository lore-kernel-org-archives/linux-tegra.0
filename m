Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797718700;
	b=QclP1+TJ8ZmPbfJI3i/0Dl5pzXi3jhjazWumGXOGqnAUknLR2Dbb3UFWLcTgrRok1CvV
	 fYaZWgQeky34EAp42OW9rhIFac3XEG8E1hh/YOVTeVmatr2PKFJEh+dLjKCiBal7z9mLf
	 71oOj0u0hzEMTP2E8/WrMFUazZrG0YeDRxAU9bXQixGge83kPOKHHfm7tj5SQu2V+yG4N
	 msstUKf0tkorw6Fds4HxR0s9BAVkLJv+034wT+WJIETIdU8vEEhA/OMmYANOFGB68bfpn
	 jul02vfnoYPbgkLZHH/IZfJlGi68PWHpkpTpCKvqgI80uCZh77DkwrNIVSgpF/FxcmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718700;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qgdUzy09ItypG9LJcSf5c9ewBwY3OlEdbFY+kyZd0dU=;
	b=jh4wVQNtJcwk09l/83FbxH/Yv6fJgtRvyflu09v7bd59lBNgVNUSO2k2uKh+x5DgMx9y
	 16T9yCj7SVVyxOHc/N04lKlGpBa7HCD6JFkaoGEnYEKrT7Q9nVxS2DVx6I5TzD/Yr0nko
	 NQzVgBapvCxrSdCe85eWA0Wu2rF6Vjs/Lx29ezVJ86Hxiylnqj+nW7pmIyWrcSTtOjQsU
	 pxATBj5GdChNlxZ8tJm/XCtE2gchCfn1ZpGdAlrHKzRG9gaOWAqXb3NLAvEU9vGmpAj78
	 vpvaWH2q7XN5iEpHFnuEgk04IILVszFmMGn1r96zjbn5gpPifhGD+mUHfkvFV+liB+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7ANFlcc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963A8606A686;
	Sat, 19 Dec 2026 22:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7ANFlcc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797718700;
	b=jDOUT0TRHRlVR5G5QEoD/aAnAH9woHwqcsnejy1u8R+1ZsNQTAaawHheK+3RiKiyDkDX
	 bc/q5/Hu2b9AqWjh97Wq1WgRjAvW8PwSbL1MfRZrmBls12AcHbkLRSE8PjY2V5fgUEs7w
	 Pzm6PnFUzUCHrjQOOnw7nD/UGHsukraCBHE7cmF7a64zfuUGw97Odhsnkl1rHEXxS9hli
	 VSUCfaQgnTpxN8l486nL6suWcjPTLcnbE8kaqNfoOPmkXo5vJvBoeL6wt9HNQ1m8c8lgm
	 7xpOzAOy8ezdYV/R+u4CwR9UErJarqhhBnSjWe2WxK4wuCEAWHp6QwyhoiQbDTrN7FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797718700;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qgdUzy09ItypG9LJcSf5c9ewBwY3OlEdbFY+kyZd0dU=;
	b=D6hAq/nHPc7cmpkOp0Q02iqmyopAtO/KgiZYzsNjog6rnvSoklzC5XZP5ItheqLG52/y
	 myztrppwYo+SsuGYZEPKjsH2dP1Zwv7k1VAm1C68VlxFApm8lU+HEnMeGTnqoAczuKM2O
	 fAHK2AIJVmQx1zQA2525dmJHw+6QEJtN+3ueYnjGSbFhHhGvX3Opij1hmrqZQ1htmm0Zu
	 8ozX5/JtPbs8UVH2/o38gea4NgOM/6pUrO3QMLO/ZP6rmIG+ctjfloUvlnG9f3fQwcrEq
	 kCnzpF3h317GJ5XaWKUJD00XmSs+kLCFF1Pvkjbe0pQ/Zkd8yU2CCRkB+cmRUqi1nqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C755E1F000DC;
	Sat, 19 Dec 2026 22:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797718700;
	bh=qgdUzy09ItypG9LJcSf5c9ewBwY3OlEdbFY+kyZd0dU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y7ANFlccLFUMjZCi4yO3UPidz10HqaaVKJQQGsn+FXOcGbJvEgeslZHM9vdVZrgze
	 +A3Vp6yFj78wi4HhTv4O9QAWoYcqTJth/hexFwZ3pZTUzZTtWkYzkTMBW86WRDw4xS
	 q3Qyrsni5x4DnhPAZzXBBPrSmAdzM1djdvuYB3Ai14ewVJsClgNC9RYU1BZEL4hP1C
	 aMi9pTd1T3eS9SrrY0/jL6S/Xs/SwF9LlY3p6S0HnJ8s6SYvJceQQLKiN/txuFBwFx
	 8GJRtm/WKejuyVWY1n4Ey1p3PLwzoYpm7N7LV0PVqE8rqB9YIDtGQ7fxI3rKZedDzv
	 HH0OWnMa/ccbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5769555A16;
	Sat, 19 Dec 2026 22:18:19 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 14:18:09 -0800
Subject: [PATCH v3 2/5] media: videobuf2-dma-contig: do not skip the first
 sync of a new buffer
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
Message-Id: <20261219-tegra-vde-fixes-v3-2-4ea951c0f2e2@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2518;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=jj5xYDx0Nq6zImeLovOk8OuLFlMJUoM/8B9LcnOTjBM=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNnqTMs8Waamzlvg+lekkX9yxCaeq6Jmkz9s3uysvWX2b
 mNOTbmSjlIWBjEuBlkxRRbWBsPU+SfYAgr15x2CmcPKBDKEgYtTACYyQY2RYe4vuxv/FRZHP373
 XlPdL7n4TjenEM8Wtwx20RhmqUuf9jAyXPmzLv+TVihDb6nLx8dhHReUDgYU/ivPWDlhscxtjaj
 /DAA=
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Reply-To: jerome.berclaz@proton.me
Content-Transfer-Encoding: 7bit

From: Jerome Berclaz <jerome.berclaz@proton.me>

Non-coherent MMAP buffers come from dma_alloc_noncontiguous(), whose
memory has to be synced with dma_sync_sgtable_for_device() before the
device uses it (Documentation/core-api/dma-api.rst). The direct mapping
allocator zeroes the pages through the CPU cache with memset() and does
not sync them. vb2_dc_prepare() does that sync, but skips it when
userspace queues the buffer with V4L2_BUF_FLAG_NO_CACHE_CLEAN, so on the
first QBUF the dirty lines from the zeroing can be written back over the
data the device writes.

As for videobuf2-dma-sg, ignore the hint on the first ->prepare() after
the allocation. Coherent buffers, USERPTR and DMABUF are not affected.

Fixes: de27891f675e ("media: videobuf2: handle non-contiguous DMA allocations")
Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 drivers/media/common/videobuf2/videobuf2-dma-contig.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/media/common/videobuf2/videobuf2-dma-contig.c b/drivers/media/common/videobuf2/videobuf2-dma-contig.c
index 94e00e6bc0fb..3a546be7b328 100644
--- a/drivers/media/common/videobuf2/videobuf2-dma-contig.c
+++ b/drivers/media/common/videobuf2/videobuf2-dma-contig.c
@@ -44,6 +44,13 @@ struct vb2_dc_buf {
 
 	struct vb2_buffer		*vb;
 	bool				non_coherent_mem;
+
+	/*
+	 * Set for new non-coherent MMAP buffers, which have not been synced
+	 * for the device yet: the first ->prepare() syncs them even if
+	 * userspace passed V4L2_BUF_FLAG_NO_CACHE_CLEAN.
+	 */
+	bool				needs_initial_sync;
 };
 
 /*********************************************/
@@ -126,7 +133,7 @@ static void vb2_dc_prepare(void *buf_priv)
 	struct sg_table *sgt = buf->dma_sgt;
 
 	/* This takes care of DMABUF and user-enforced cache sync hint */
-	if (buf->vb->skip_cache_sync_on_prepare)
+	if (buf->vb->skip_cache_sync_on_prepare && !buf->needs_initial_sync)
 		return;
 
 	if (!buf->non_coherent_mem)
@@ -138,6 +145,7 @@ static void vb2_dc_prepare(void *buf_priv)
 
 	/* For both USERPTR and non-coherent MMAP */
 	dma_sync_sgtable_for_device(buf->dev, sgt, buf->dma_dir);
+	buf->needs_initial_sync = false;
 }
 
 static void vb2_dc_finish(void *buf_priv)
@@ -220,6 +228,7 @@ static int vb2_dc_alloc_non_coherent(struct vb2_dc_buf *buf)
 		return -ENOMEM;
 
 	buf->dma_addr = sg_dma_address(buf->dma_sgt->sgl);
+	buf->needs_initial_sync = true;
 
 	/*
 	 * For non-coherent buffers the kernel mapping is created on demand

-- 
2.53.0


