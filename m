Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797718700;
	b=eQ4FqKv72l9lfhnKjrUrqzz6+a8MNIgxNOyZDb48j7H71Ybyn/g94VyH4ca5dJk62f4W
	 zV+IJrfwTq8Egpa+6ZSmxXLplRyTRVW1kr2dOrN/mthxlWeUOJMgkOne6bTn7msEIh0YP
	 qnjiL4JgSSAYJEE0MeiF+VV1MQs2ZMhXjgZu4j/N0SGxUusofREHdaynuTbqdgzfBHsh1
	 l4yW2el4WVbgCdlzrqAnl/5+foaQzrpSnzbeNAALRZ3h8ay8qtpI60P4YILQshczYLX+7
	 ppVkBnXHVqUbYaAEWYZpyrNmMy5tkKhmNvPM0xyYduwrxFfOZ36T4SGAdPCwaylBBag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718700;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LOIV5w3QBkXDPfxdO4zNqcAGnTnq06bZPDDRvv4nZHY=;
	b=hwcOklko85dWZB0mFMWey/NFCZuDB+6CPzsGepWraavnsKFoxdYjxkmudFtzOoFOn/of
	 /i6sdYUAkq+U29mO801bamwXQ1lx4nR3Kszs7IavTHJI7nKV8DFaCGGXTyQzgot3Ru+2e
	 59+vO6cfPdc7WF9zuFWWgqg1E++WT4HblUtJhA6dfHhvGd5He1GxVaLuah3Dm+peCbeU9
	 J7xkqhTtQrpQzLt72UP0oOk8ItT3Pxa3kOZxiFwUtv8qILwhqeqDunCfNQo36Pme8JHGk
	 uoiABSTEiLBPHiFp+b4gt/8V9/71XoaYC47s6d2z8VviN/ZUGpvqd5tW5jdsEjqv0MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9v9rrTJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0E2606A333;
	Sat, 19 Dec 2026 22:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9v9rrTJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797718700;
	b=xwQks3WdM+uebyIgqHAun2OfzEOYzY+XwZDhSK4Ju20m0Ih6nVjrwF++uKDb/T6b6xPY
	 B2Ls+DUTaLk03QIp77zSqVkRJauKpdzxR56k5DKxxuZMUCq4Ht6/O954R5luEhjABQofl
	 SNp/n4xk0c1H506fQXEe+IEKjF2ar8Ocz/DZcflbzPxE3czjADHDOttrMgobwJXIlTLTV
	 DqMe2heXSO6p7MW8SMhhO0N5uQZfJT4fSJ9Jmrr/hW8rJjY2DSRerP8C6scPKS4H4md0s
	 HB0ogLTxkF7CI4dCXX8EWUmB+lIRPFh8F0DsQC67CfaAtVwR6txDP//jWq48fSDENNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797718700;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LOIV5w3QBkXDPfxdO4zNqcAGnTnq06bZPDDRvv4nZHY=;
	b=Qwv6BlCSVzuradTlgnvz3hWC3OUZ8C9PYkhT7K/0hdRDnUmHwAlnmbeA8Qmg1cYlZpHW
	 mJwNo5cHmqwGI3oFkeD7DNuzJ4KC84oVe8Zu8Pr7GFS4p4hrViIke0PLY1QcdkXRHKR+Z
	 uu179qjYpSgjfh9+5KO+HynxLc2Q85eafYKfN0iyyHh/Cj5IRCo/hHfiWa4bpNrhfDH5I
	 7xajX6N/HrJ7ZpYS55jnzhaCEv6V4a7N3dMYN2O6as0b7mchtVrhx8V0Uc04mBBxETxfP
	 g6tGpgGdncXduaP3afflSqBN+Ha+wojlW3MOyOqHWF+jWlRktFK6Pp96VJluE2MpoyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C0DC1F000DD;
	Sat, 19 Dec 2026 22:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797718700;
	bh=LOIV5w3QBkXDPfxdO4zNqcAGnTnq06bZPDDRvv4nZHY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c9v9rrTJqrBjKp5cs14inuriXGuBPanh3CHQGUwfDwroR85JP8d8+3u3j9oplfU8n
	 WdelFelbuSJ8UHUHAm7zp9eOWtNOdce8IxvujsXfF1ibdKoXCBcqOBQK5C8omM+D87
	 M0+74xk0LaNcerh1ZE+p9Kfh6KvplywOqAtGzdZiDHcTVrdBlByVzSYfZx9zEy4jqY
	 L/J46g95uLq0vJd4uYnPB4SZCulFEZiYQfhPuAW1qfxVqJI8+rrkqGdml6sP/cAj5F
	 SviGdKqIMP5fSI67mqrdwOI2sFn8clJ02EQ+zEeSj2F1GwI44qFpO1Y0U5vQoL0Emt
	 rPdEys/VZkPYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E9B155A1A;
	Sat, 19 Dec 2026 22:18:19 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 14:18:10 -0800
Subject: [PATCH v3 3/5] media: tegra-vde: size the bitstream buffer from
 the frame size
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
Message-Id: <20261219-tegra-vde-fixes-v3-3-4ea951c0f2e2@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3650;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=kJHoU0CMEe6RC59IG7EbFer7MMg05Zf4/IQYTbO464Y=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNnqTMt1qgSYVF+GaZb0y+jP3567mSH4zvkLqj9YVOUSP
 KVDubo6SlkYxLgYZMUUWVgbDFPnn2ALKNSfdwhmDisTyBAGLk4BmEh1KyPD7zn+JwN/PvJucli6
 ZOqynQUb3n52OZjacqFw09aSgIoDtxgZJp/+fiHI698J44BNXraLz/32jtOPXKW66tKecyVL5qm
 9ZwUA
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Reply-To: jerome.berclaz@proton.me
Content-Transfer-Encoding: 7bit

From: Jerome Berclaz <jerome.berclaz@proton.me>

tegra_try_coded_fmt() makes every bitstream (OUTPUT) buffer at least 2 MiB.
When the decoder sits behind the SMMU, the buffers use vb2_dma_sg_memops,
i.e. cached pages, and videobuf2 cleans the whole plane for every queued
buffer (once in dma_buf_end_cpu_access() when user space has written the
slice data, once more in __buf_prepare()). With 2 MiB per buffer that is
about 4 MiB of cache maintenance per decoded frame, although a 720p frame
is typically well below 200 KiB.

Use half of a raw 4:2:0 frame as the default minimum instead (704 KiB
at 1280x720, 1.5 MiB at 1920x1080), still aligned to SXE_BUFFER and never
below 256 KiB. User space can still ask for more, now up to 8 MiB,
more than a raw frame at the largest supported size (1920x2032). The old
code took any request up to 2 GiB, and turned larger ones into 2 MiB
only because they overflowed the signed comparison with SZ_2M.

The format set at open is 16x16 and now gets the 256 KiB floor; the
stateless decoder interface has userspace set the coded format with the
stream's resolution before it allocates buffers.

The minimum now follows the resolution, so a resolution change with
OUTPUT buffers allocated (which tegra_s_coded_fmt() allows) keeps the
sizeimage of those buffers rather than reporting a larger one.

Measured on a Microsoft Surface RT (Tegra 30) with GStreamer
v4l2slh264dec on a 720p Constrained Baseline file: the v7/l2c210 clean
and invalidate functions in the decoding thread were about 21% of all CPU
samples before the change.

Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 drivers/media/platform/nvidia/tegra-vde/v4l2.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-vde/v4l2.c b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
index f2ca1c7ed9ba..934e01a80ffc 100644
--- a/drivers/media/platform/nvidia/tegra-vde/v4l2.c
+++ b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
@@ -633,8 +633,9 @@ static int tegra_try_coded_fmt(struct file *file, void *priv,
 	struct v4l2_pix_format_mplane *pix_mp = &f->fmt.pix_mp;
 	struct tegra_ctx *ctx = file_to_tegra_ctx(file);
 	const struct tegra_vde_soc *soc = ctx->vde->soc;
-	int size = pix_mp->plane_fmt[0].sizeimage;
+	unsigned int size = pix_mp->plane_fmt[0].sizeimage;
 	const struct tegra_coded_fmt_desc *desc;
+	unsigned int min_size;
 
 	desc = tegra_find_coded_fmt_desc(ctx, pix_mp->pixelformat);
 	if (!desc) {
@@ -646,7 +647,14 @@ static int tegra_try_coded_fmt(struct file *file, void *priv,
 				       &pix_mp->height,
 				       &desc->frmsize);
 
-	pix_mp->plane_fmt[0].sizeimage = max(ALIGN(size, SXE_BUFFER), SZ_2M);
+	/* half of a raw 4:2:0 frame by default, never below 256 KiB */
+	min_size = ALIGN(pix_mp->width * pix_mp->height * 3 / 4, SXE_BUFFER);
+	min_size = max_t(unsigned int, min_size, SZ_256K);
+
+	/* cap requests at 8 MiB, more than a raw frame at 1920x2032 */
+	size = clamp_t(unsigned int, size, min_size, SZ_8M);
+
+	pix_mp->plane_fmt[0].sizeimage = ALIGN(size, SXE_BUFFER);
 	pix_mp->field = V4L2_FIELD_NONE;
 	pix_mp->num_planes = 1;
 
@@ -691,6 +699,15 @@ static int tegra_s_coded_fmt(struct file *file, void *priv,
 	if (!desc)
 		return -EINVAL;
 
+	/*
+	 * OUTPUT buffers that are already allocated keep their size across
+	 * a resolution change, so keep the sizeimage they were allocated
+	 * with.
+	 */
+	if (vb2_is_busy(vq))
+		f->fmt.pix_mp.plane_fmt[0].sizeimage =
+			ctx->coded_fmt.fmt.pix_mp.plane_fmt[0].sizeimage;
+
 	ctx->coded_fmt_desc = desc;
 	ctx->coded_fmt = *f;
 

-- 
2.53.0


