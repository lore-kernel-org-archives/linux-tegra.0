Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797710891;
	b=huXQ4y+e6VvgxxQCBnca7aPhr1m1FJIycwpCPcxjzfir+4T8LaFUuvrUpKYk+Nctprpz
	 FCTlshCawc0UBWn0XYvnbdEr4YrsK5B6GiQpqUkROABTLxYIVR04rN9rLECz8Aik84pp6
	 9AIuz1+aFDl+yERQLb0dWuJqe6TiTxqKLgN8ds2EGVJyceV1x36nzn/8UCxXnJkY3Jlqq
	 TVWUFgxQUgGBCZulhNfx0uI/Xt/3EZNhRhI7UwbUz48VrxteX861pkUiqqBi/vChJhYY+
	 Tf8Kc97PL+ysGqeb/5YhF5Z7o3/2y5Mk3RmufOduNlTTCu61f0GaP234TdHfOnT2ObQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797710891;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XsmXW8XZm98a/5UJwUoj7Y3j1IjRr8YznN7W41QyG44=;
	b=PTM1LrRfYBIp0ARYUrGWKFOWDMeu0cvb6CICUx7p/RC7+4WmD+HjK9/vZYdDvq2vlaEJ
	 zCi/hqp4AinAqCFR3lfJx0uwZo8FCjBtW9uwnl6qKM3YojRDx1+h7+8fdj1Jm6qPulpQq
	 VblLrbJzwytMpMUymC3yllPkeeWIVfjwQveHQLyuJGhOrAzPXRHcXOPrWlv2YlL1VVxcX
	 htejb2lwKctNZoBSxBYP7kPiMXxIkmZ6A8+RkgELIiuVW1wJecpTEy/SuaxfrPwSmtv0I
	 CwZt+Srnxn8XdzVjY0pWxrt7qH5rMns1d1kcfJKn1v+BnMwo+tp4FrFPSRswaAyBVDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGYiRBJm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC26606A680;
	Sat, 19 Dec 2026 20:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGYiRBJm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797710890;
	b=dKZK22VQVYaWpyWiXfLr949PNyAWF6iL0PKgQMLI89HB/TldQ7X2OAgvR6Zb4k4Uer/1
	 u2cgEMVS4jbgopWeo44EWxjY1bPJ7j6vNOjZuBrGCA2Grjwi88IUAeq25QBedsVM5JXOR
	 uzmiCbnPyni3HNQmebbpJ71EvAojzyLnlf2o96bzUv3iafddGKd7yVSY9NtHenD8vnmBX
	 mmmUN2cvbj4bA/x+D97BshDaePUl3MdU5W9F4uxa2tfgzXRHqClEtKH7O1XU/Oa6WwmOm
	 jKykIb3QJGHLMfnq3gzcWd6nkoDIKqov8iI8EhUVMsl5vSYPM7epjmTjdhnV2qsKjlA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797710890;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XsmXW8XZm98a/5UJwUoj7Y3j1IjRr8YznN7W41QyG44=;
	b=0SgQgYd7uwH1aXiTgw9NdTIpDa//7crwGFIzNpVrhJdcBv/n8SbSsWgTzfgZMKSxFVIY
	 0/HQ/ky+wsqlxNW37g5E6VLHxSVLWFEv5iCflp5xEq7EIS5bVGgCwY74OOWUpNgzrmZsI
	 QWFuJ5eYgvZTxmEO9rJEM2F7v+hm9iUpz86MoWOABerZPWHKotkF8TRjIgrgQ+e2w0fas
	 wOTKrsw4wdico8VlNB6U6f1Uv2Ph28ClKVN7CNZWT1GGRAQpgFeH04CO0RdwXs3G8U0ky
	 x24h/sRSf14q7HPNWuR0OKoKUoZXj2BYd8LpY7Obevvi0tyGrn20fkhApOv5RUMUGCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 566D71F000DA;
	Sat, 19 Dec 2026 20:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797710890;
	bh=XsmXW8XZm98a/5UJwUoj7Y3j1IjRr8YznN7W41QyG44=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gGYiRBJmnjtP+Wg3+bfwgM5Miyh5UUcFSd7w57wfTZZsm7QlKm8HjGu3PvJgIWtOi
	 zRaRfFP1+eYQMBBJpnBw2arbJGSkepbPnAJdpF1DSsZNrcqORc55OP/H1joTtx9vcU
	 znq2UHoCfom0kw0bz818YfoOOPZ3dLteYj54TkibgTcba4RN1C28g4hSP1IzY9BUx0
	 zgYe+n+oRhUXwNMB41xeDJoELedpuqjevECLzxMqI8gCdZDGyOuPFhUvXTlYWvdjkD
	 f8emsdPinjEyslIewjtEvEJ5aGk9sqmekHj8uGv/MHsZd4Fb0B3YEhJl2j7qc4qpuT
	 fuObt7OwvwyuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D78FA559CF;
	Sat, 19 Dec 2026 20:08:09 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 12:07:59 -0800
Subject: [PATCH v2 2/5] media: tegra-vde: size the bitstream buffer from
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
Message-Id: <20261219-tegra-vde-fixes-v2-2-e76a84b80847@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2227;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=of+v03Cai+sc1Z1OBE6gFSTjg74YDAkDoxW4asgwOx4=;
 b=kA0DAAoWM75tse0VEHIByyZiAGsm5CaieE/7St8BgYLywS1V2kBgSzMrKy9NQv8gbfmTai1Nd
 4h1BAAWCgAdFiEEBYAxZZ/IBlBxL57CM75tse0VEHIFAmsm5CYACgkQM75tse0VEHIylAD/Z4Nf
 6BmPPyUeWNaVesW1FUZsUGVhTItAINHYRmZfpIgBAI4fZMGJnHtnBJQPzcPDMC4N+jvBrvEIl4L
 KuykwGnYI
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

Use three quarters of a raw 4:2:0 frame as the default minimum instead
(704 KiB at 1280x720, 1.5 MiB at 1920x1080), still aligned to
SXE_BUFFER and never below 256 KiB. User space can still ask for more.

Measured on a Microsoft Surface RT (Tegra 30) with GStreamer
v4l2slh264dec on a 720p Constrained Baseline file: the v7/l2c210 clean
and invalidate functions in the decoding thread were about 21% of all CPU
samples before the change.

Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 drivers/media/platform/nvidia/tegra-vde/v4l2.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/nvidia/tegra-vde/v4l2.c b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
index f2ca1c7ed9ba..9fe31b5c0275 100644
--- a/drivers/media/platform/nvidia/tegra-vde/v4l2.c
+++ b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
@@ -635,6 +635,7 @@ static int tegra_try_coded_fmt(struct file *file, void *priv,
 	const struct tegra_vde_soc *soc = ctx->vde->soc;
 	int size = pix_mp->plane_fmt[0].sizeimage;
 	const struct tegra_coded_fmt_desc *desc;
+	unsigned int min_size;
 
 	desc = tegra_find_coded_fmt_desc(ctx, pix_mp->pixelformat);
 	if (!desc) {
@@ -646,7 +647,11 @@ static int tegra_try_coded_fmt(struct file *file, void *priv,
 				       &pix_mp->height,
 				       &desc->frmsize);
 
-	pix_mp->plane_fmt[0].sizeimage = max(ALIGN(size, SXE_BUFFER), SZ_2M);
+	min_size = ALIGN(pix_mp->width * pix_mp->height * 3 / 4, SXE_BUFFER);
+	min_size = max_t(unsigned int, min_size, SZ_256K);
+
+	pix_mp->plane_fmt[0].sizeimage =
+		max_t(unsigned int, ALIGN(size, SXE_BUFFER), min_size);
 	pix_mp->field = V4L2_FIELD_NONE;
 	pix_mp->num_planes = 1;
 

-- 
2.53.0


