Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797718701;
	b=dhqU3seTOthIhAKIPQ3okzbS8/UnJWQs07elxdAuxi+tJxFuaxb9/bNEaqyMTGqHpAfs
	 QwV1YcgmP/vABGZbkBbdRUX65xi1RoO6ub98BIZU1jxb0o2TTom2UJ5tDmVuGLJ+gXL3w
	 0DV00AiqHI3Qg52gQApDZb0Tbxf2GSRKTYFY/IYpy7cxC3kx29SZgVfYt6Y14nQRxYm0W
	 Ru3NGQrUQpSKpZegvQLUxRz2fdTqjNSEM9L474/UcAPKpU1w9t4ld4/mK5/pZr28N4t8K
	 TGfm1Z8tgcQdi+FyYTUJklsheS4UV1+X8R33hfuZ9ROe/fLP7l1cWmP7I6MulItrVqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718701;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zoBTAoNIkS1092Rj8aU5IUxq/ugxMQzTX2RdSQeHris=;
	b=ySx1mx7Q8GUlUtXPjgle6PXMOCuAT0UgcH3gfeeCNGDRMVstkwfaD+AktqOry56L95Id
	 NnY5xoLmrQnyZxuMUCfYinZrtYtJiZPlRE/X19/GnxW2bYwwvIKZ3RdXHBxh8PieYjQCl
	 QcYdWItumlePMF6doDCBMbeVwLydgThuazpYYOZW7B9R7eIzflIry1TYazxSedJGJKMYw
	 JlMnEjODdrjUdFH2A1ouecCrIIK0uP9t/pXhjZe7bqyZQwMU1HZ9x852OTEfddGADHP4A
	 /0K0UnBTIj6rcnrmqWr1vvw8pcjUJbj8xf1A5oC4YU8KYhtQSJtuPZ3M6K2WfqTZiBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PpZ/He4z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EE1606A6A0;
	Sat, 19 Dec 2026 22:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpZ/He4z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797718701;
	b=hJnxtu8Uup2bGP4voCbhistEZbAsE5TEG6gCW8gpVGARLMNgT69i/JT/WVjfNMyLndi3
	 Ak6FnVGXTbYqFRnlDoEv4Wsfu1AC8iUJ8pZOMAz2CI6cmV8nupR67Mvtl2GTGbRKrjLhX
	 kaY/SbxM8qosCZ0at1iIq9ecDDm6KCPi3xW3WCssaPor0UZkKgdc1RM1sB+ium9uFontZ
	 cOsDYnCjYB9t2S9T9SB/ufLLE16TFkag03HgEuZXHV43ZIM0NKqB42CJf2U+PtSpHdQtq
	 7rH5s5r8pYMfmsY6uPQxEJ11Qokg2XaLyk6sFh+oZvnHdiFEdeoYO24E7EhnzNZv1Jg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797718701;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zoBTAoNIkS1092Rj8aU5IUxq/ugxMQzTX2RdSQeHris=;
	b=t/LiHfNYOabL07E4Mg2h20TmWBEBEqsMWjS3MeLC+MkmqFKYXFg7dfoTMpNkwESEPuug
	 prAoWhcWtV9skrfAewPJpSn5K8S9uNp2l/kry+U1HgY5fqTmeTUXPJXoS1JJpc7Wc977f
	 9CwEVLxz8ys2zNlZoXu7Y2Br1z5aMB68NvPrIF8628NpZvduWqW9lebneU68MIpbtpb83
	 4E7kgMdRYP7sGj/t4EDRycRk8MQZ2oC+HUNIv2hbHvVXP5l63u3D0KC92AUKv8XMsuwkQ
	 eo+oLCPfILQ7Fuo/soK956xEhgFPd7M6rPCnjgmH2TP6JuvHLMc7R87Za+acm66stdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 785861F000DB;
	Sat, 19 Dec 2026 22:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797718701;
	bh=zoBTAoNIkS1092Rj8aU5IUxq/ugxMQzTX2RdSQeHris=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PpZ/He4z3JsfEJsj0jmAzHXbEQJ3pKbACrKqS3tBT6EIYGectO1xGIUNfDzQ2R8Iz
	 p/bnwBXvWBWInsnx1IMscudoFoAxR2Abw7UDSR4ez6yEG/wjm6HvV+Y/nuhVuocL1c
	 NoWs/qvFCuHXbA8HHJQAJ9QGRVDqvIhJb7RASje1vPOpYJSyftKzKkR6ZmYrBJJU9H
	 3e9OdtDpiNlsbXulODC2fdhmPIuZTRwCObESC2ll/s0aEXZgQ+mlVol2iHZbqHBe4F
	 QXinYUrvATcmIAzfnTJARtFJwRc6g3yLU15pJ9vruqoT7gfxFmPOAImzxvGQr3Wfgm
	 LUHXdKHuMdykQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 07E0455A22;
	Sat, 19 Dec 2026 22:18:20 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Sat, 19 Dec 2026 14:18:12 -0800
Subject: [PATCH v3 5/5] media: tegra-vde: reject CABAC in the H.264 PPS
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
Message-Id: <20261219-tegra-vde-fixes-v3-5-4ea951c0f2e2@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2316;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=Jw8dyFUpAEjng0EropLjgKV6oOd9NhYVOATlA/Sd4FU=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNnqTMv3eay3SVty8rul14o7iQ9XMRx5mCK9ITVou81pb
 omLd9aLdZSyMIhxMciKKbKwNhimzj/BFlCoP+8QzBxWJqAhKxi4OAVgIs5mDP+rRab+uceuVS3z
 /WDP+gmf3z70XDXHICAq/KGe8F3h4It7GX4yujYa/r3T1v6OQ+GMW0/c6X4NqY8na9zuzzA3XbQ
 keyUvAA==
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

Fixes: 24d5d2bafb46 ("media: staging: tegra-vde: Support V4L stateless video decoder API")
Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 drivers/media/platform/nvidia/tegra-vde/v4l2.c | 31 +++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/nvidia/tegra-vde/v4l2.c b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
index ed785adfc62a..2bd94bde0b4a 100644
--- a/drivers/media/platform/nvidia/tegra-vde/v4l2.c
+++ b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
@@ -17,10 +17,39 @@
 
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


