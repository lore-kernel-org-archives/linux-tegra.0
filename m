Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797710891;
	b=05o3dT2DzL87BZHS4kzWILz500eQJKfixYqwLkCMQ0aD4hE848lNZRermHVSEpGWN1/c
	 HLRDIAruSCyW0JECGvPipK3EhQEVj9mS4gbgKU86OHZ0pAgsbeSvIlBn85h/z8RhF7LFV
	 YToOAt1Tyuz4NeFFq/A8fbXOniX12Ch/NJeLZtIlATrzbIuA9ktHREshkkb8qjdyY2TgH
	 jlIlvn1a9BrgJ4d+3N8WlL78sYFk0r4YYDz7unNrewCV4EuwVy/aCeoLqYdWoBod/rRYL
	 iTqwxwiwcbypgyc6J07n4NRQ0++Fp+R3c3q4kkVmO4Pb/q5MpvCSrSkpFflBOqP126w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797710891;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dKFlh3o372bc94/X507vdJeJtuPfSbLwN5Qd13akb/Y=;
	b=4ta5FVYVBRH+hx8FfHjwGcunPs43f+4gEgQhg0FUilZ3Tc2EKy46ZhUaZchsLWViZk8g
	 0gx6x01P5ZRw4gtjpYS8lfS45Gj1o9RPJI0w29i2wc9aGPG6lxul0S56kxt+JaPoxE/nC
	 z7uoRiZhgbgdeEilB800zwo0/3ZOTfz+n1UMqKa6D+shyYnocFqi0GysnHsmw0qxKkk0d
	 Q57OD5mypstgukhnvEDHIDj2yNCepJRGm9m438toLGfg5k3OhBOQP+9Gl34LHufbNp8Fv
	 KAYsV+OQ5MaaVBUvmz/pMcI9IC+s3k9dfVps1zcgjb7IDCCtSoLcImF3FUJztSNKyBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjAaVRnU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86D2606A6A3;
	Sat, 19 Dec 2026 20:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjAaVRnU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797710891;
	b=Z/UsMSIhFAm0eVyDNPrlQFFf0mCHAKWYitf/vh38lhzP3XZG3VVRiq34/vOdT8JYt+Xx
	 Mzpf6jCEhqK/wi9QiAE4IzNyMzRiqNgQmSsFUdhpDIfYOWfUAQXJtDVWQxeuNxHliQPbJ
	 sefltDINvJVlB+B7lHLRBp+27/XCGjN4A38uXkt+HzfHKPxhYgKwFl8waeeQXSEJGAkCh
	 rq9lZtPjMkKVbvrONv/Q00g7X6RGilUgjIiZucs2Z+NcM58lfu9gQ5EWkspMqG+oGyBsM
	 CgyAV9oAQy32OlqVIE1sguLshNy/5qcXtjfdGctrKB1VqBTZpw6/WFDeRkdgAseHUrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797710891;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dKFlh3o372bc94/X507vdJeJtuPfSbLwN5Qd13akb/Y=;
	b=2iGgZrHWpdIJe9/VFl+2UNPpb22qCyBiTEWdTjmKqGEeP8SkQW0qszk+/i6mC0D4biAb
	 nKHrBzS9N+K8CPT65gNwWRFzFanWAkGUra4bvO/NEgxTFSfHeW3ecZbR1CuenLtVP4bRa
	 0tJi3Fq2FoMwn+stKkOQZvs4m8+7j25azXEVnuVs9WrbOX0NwT1IAO48cK3cSeDK+wHmz
	 ft5xOoxRtAMoJE3rMNMoqKHr2n2kZgUV3OiZSW0uNdX3dMCf2oPdq2GI1VCaIvHwZAre/
	 hiYuSKis+9RsIXhY+Vxa7ZPVIRhJPCU8bW8rpOf50zdFTLBq8+Q9qwwEslNWKBA4Z2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14D171F000DB;
	Sat, 19 Dec 2026 20:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797710891;
	bh=dKFlh3o372bc94/X507vdJeJtuPfSbLwN5Qd13akb/Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DjAaVRnUkV6bw41ybpMqFtOFOYeJyKIh+qgQKGwe+TIqlMIXJv6Xp2K9lMJsZQLIj
	 wvUwATLx8vhRbiibtdN4t8ZYjLkR/ZoSneWflXccSatNL5SVk7q+U8PwAN56fb5vzH
	 IHeU3CE9WVjZ2uXM5Agr1ZCLQA3z/AU6Ufi6zGeaybDxI+fqU0UaXx0eeDBwHpJkNU
	 iGkyGFXEhCJWaCjOjfLqDisTCOrxum2uGlfo1Wk8O+tNBcWJadNyoRA9oMG5fawJ7a
	 PaVYOth16L4kHE7QNvNfvJIjpfYWPXJ9lpzKLPkoZJLJmdpH9wmjKFV6aYXZ++vYxb
	 OsfGtRJuHh4Ww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BF07559DA;
	Sat, 19 Dec 2026 20:08:10 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 12:08:02 -0800
Subject: [PATCH v2 5/5] media: tegra-vde: reject CABAC in the H.264 PPS
 control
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
Message-Id: <20261219-tegra-vde-fixes-v2-5-e76a84b80847@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2224;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=51xOhgdbY2sgKUCiE6/mtWJQZ25PTBswguXiiAADQVc=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNlqT9QlM0zj376ZOcXN6mvLHEXT3jcaKpUr/txND0rOc
 /d3OJjUUcrCIMbFICumyMLaYJg6/wRbQKH+vEMwc1iZQIYwcHEKwESyPzP8lWbV837t1WdQ8nZi
 uMs8rZNfJH445npOOf+zbir3wfWu/Ay/2VPd3QojJzWzT6xnfTBjWcilg8Z1ftPXPpR403Up1m8
 rNwA=
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Reply-To: jerome.berclaz@proton.me
Content-Transfer-Encoding: 7bit

From: Jerome Berclaz <jerome.berclaz@proton.me>

tegra-vde does not support CABAC: the hardware needs the slice headers
of CABAC streams parsed in software, which the driver does not do. It
notices only when the decode job runs, and then completes the buffers
with an error. Stateless decoders in userspace (FFmpeg's V4L2 request
hwaccel, for one) queue the job asynchronously and do not look at the
buffer error flag, so a CABAC stream plays as broken frames.

Validate the PPS in a try_ctrl handler, as other stateless drivers do for
features they lack, so that setting the controls fails right away. Players
that handle that error fall back to software decoding (mpv does after a
few frames).

Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 drivers/media/platform/nvidia/tegra-vde/v4l2.c | 31 +++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/nvidia/tegra-vde/v4l2.c b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
index 7df81b9739a3..57b9198e5b9c 100644
--- a/drivers/media/platform/nvidia/tegra-vde/v4l2.c
+++ b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
@@ -18,10 +18,39 @@
 
 #include "vde.h"
 
+static int tegra_try_ctrl(struct v4l2_ctrl *ctrl)
+{
+	const struct v4l2_ctrl_h264_pps *pps;
+
+	switch (ctrl->id) {
+	case V4L2_CID_STATELESS_H264_PPS:
+		pps = ctrl->p_new.p_h264_pps;
+
+		/*
+		 * CABAC streams need their slice headers parsed in
+		 * software, which the driver does not do. Reject them here
+		 * rather than failing the decode job later, so that
+		 * userspace gets an error and can fall back to software.
+		 */
+		if (pps->flags & V4L2_H264_PPS_FLAG_ENTROPY_CODING_MODE)
+			return -EINVAL;
+		break;
+	}
+
+	return 0;
+}
+
+static const struct v4l2_ctrl_ops tegra_ctrl_ops = {
+	.try_ctrl = tegra_try_ctrl,
+};
+
 static const struct v4l2_ctrl_config ctrl_cfgs[] = {
 	{	.id = V4L2_CID_STATELESS_H264_DECODE_PARAMS,	},
 	{	.id = V4L2_CID_STATELESS_H264_SPS,		},
-	{	.id = V4L2_CID_STATELESS_H264_PPS,		},
+	{
+		.id = V4L2_CID_STATELESS_H264_PPS,
+		.ops = &tegra_ctrl_ops,
+	},
 	{
 		.id = V4L2_CID_STATELESS_H264_DECODE_MODE,
 		.min = V4L2_STATELESS_H264_DECODE_MODE_FRAME_BASED,

-- 
2.53.0


