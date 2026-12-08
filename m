Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756849;
	b=PmcPrZk6m2z2iDIunZCT/Rhe3JYsM6JsKCp9pld1EkFVoX2FN9t/b4p9S8uFTGimW/Kt
	 sxQeEAvGaX0CAv2LAz4HKuXovy8/ziSimg162aZRWukDZwL806gbjCguuSAEAj0EsgDIZ
	 g0o6F/cAAQUNsQEaMyiQngkcyYCBRKMno0/yH89HFmaNwyhiZlFJpvlHorAsIv3A+lLHu
	 gsHZN2ksEDRIQnMdyFAGSeW0rK8/fkoutA9NmY8CO4ZIb3KNJjWcOevenhfEtwmypdyKq
	 sPtWo6S8JMkYkWwJ75ssrA3eqRRj8CBVnTaaNSZsCAy9kfcxSiQU9qPMtmaxHZqSC7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EmQ6+e2evVpXwKUf8QhamCwrjtS3Z+FGZ6ox6vuP8cg=;
	b=s6DD3xihixkduGS/C9at8VZOVv4/OZHUKoJ8Z9iI2yyJTPRO4WemNFt4Ch8H4giAq6p2
	 hb6DOkOK2ckQzgRN0RsCOOrFn9Vv8REKIiPl3Z4UobvEAPSqFj4S70zgndgBA5rK2nJpd
	 d/kqOXqk5WCX0dj4SqgN3pAkItgTd9ART9kW5uYMjAHaIUeTnjv4DDOqi+zqf9S3Uqirq
	 ru2kAJyPylVIjsnottulPVO58lH6QplyISChIy7HTGNVkkd5BoJjxmJShNH/4EcbYDPv+
	 EkC6o1OFlvX5/BcntPPM4yzyRVoMkn1qmbpSWxZXabmh/BvuoAVsk8Pm5t/KMaY4ZyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djohZtBU;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F9860A5BCE
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F9860A5BCE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djohZtBU
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5273da69b9so12008466b.0
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756848; x=1797361648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EmQ6+e2evVpXwKUf8QhamCwrjtS3Z+FGZ6ox6vuP8cg=;
        b=djohZtBUS8JOmvydfDuoDu4Lg2TNk49uLZjk5wtYOnYssBHsWqhDTxPHwXd+5hGDsR
         GmxYv/DPWP5NwvJa5AcVjfhp315o+LYG6cpzNdjBgh0H5bNYo5tdUMlXyXwe2EoPIv9Y
         VLjBLswwFxXVKuFPLLvYWuqksAIjXYredh7N5y7At4I6NyFlZ/Vj+G3cz0HfwOFgZ4q7
         ukbA2jwr++L5Z9qpvrTPJpqwXt+eujxN8iPVsg1BVJPFdxUIb0DTo7ie3dZKATqo/6NI
         yWQbH0Xyt9lgeXlSL00j+oaMJZ10Uj6EKv4ObhSe5JioBi69rTCX9K4BfD3lqdy+MvOP
         WTJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756848; x=1797361648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EmQ6+e2evVpXwKUf8QhamCwrjtS3Z+FGZ6ox6vuP8cg=;
        b=E09XdVJdco8lfvOAywCYg6stTXDSeZzdBvRvfjrWnATbTg6TrVI9X3UOQt2bBNAIPq
         SZYfDUdQoIT7KrIr8oWFNonSPu6Kso6EYzisQuuq6v1GmgI7gfexS0nAzY70DpxSHp4A
         tZC4suSNv3+EBJzmVveIe0l2ZzxdrRQUSFJyxxbE0wbIxLV0ekcHDVxj6Is67t+MS4FJ
         pT+mKofcjwixlD/A2w14/f1jh9owAt/bcMaZ3lpXBx6aGBh0DtTj8M2zWlnaK4nRruWl
         R6VSdSohtHrWWCEvDmX6vB3HJdK6jGZOSPcJJ6fD9r6O9b9+zenay9xOM7B0rJ+sOSAK
         bD/A==
X-Forwarded-Encrypted: i=1; AL+hErEIYQoYDLn2bFgALJbDGOpiharQ4upBFLI/u6k1BlVUJdFeRS88f/E4YmvGHx8RumcZJKXV5QHk/qn4gg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/T5EIO2qRyLpP0ocaOw47r/tiDYIlzx/m+TLva6dDxYWbfq9Iy
	OSSkXnfeJJrYUsIrBEpn6zftYJbaVCBw8TmEm3phzApwmyRVxhLmwOWI
X-Gm-Gg: AZFdTZcVi1qhVdO8ekuXhVSHvAPA4xJQTqBXI73UU5cukl61x5bNcUPaKy9VhBxDYZK
	Mx1rITHHgYmPajByy9w8Xrd3bwNSBGmkWMZGoMpkNKA6bQ+316trxbobp6gZxOtAOtFYBoKRmCX
	RjfHZHaIZyGe5fVSne+IfQM4OcTlDKEk7jxnnCODqagq/TOhE1TMs25d+TGlfvf3xrNzugxJOc0
	L6dNSYmsd1qfXVdT1xaMw0WGIOGSKLbOw794BbRGNRd9Ht8Vp5c5AlcFshVv8yjvqBfIIyNpc2X
	q0AjokJPj4VQ66ciTWwnD/WdlvVavdhyUAg50uTXg3lQJH91wA4yqV7ITGZqdHWi3YlAawGiZUR
	TeZ/57HWkKJqKH/IY0vFkm+qeH+AAJDgZ7qpOIh2P2nyBNr/oNgcSfcv7Qpy7v1yEd7cVy+oWIN
	eAacHp91E1N1LNqWolRLpAipLt6girHxOjGCWkf+fhepfHd9/L8gChB5FTxh5RJyHFACUcyxqvZ
	VJv+dN9clObWa3YseyEUI30HNbP+RNO6HHYAZ/rTG761zqsuoBHmx3S2iIG6L1BNIA/AXpyDaBG
	+guC713x3sneIDVgY6jtVIbFrHPZA8WMLdmecdHEVzGz0ERWDMg46fEdsQU9LS20yTtVHPhmtuw
	MSNHYUE33tw==
X-Received: by 2002:a17:907:1c93:b0:c55:930d:ff34 with SMTP id a640c23a62f3a-c55966f0818mr31760666b.44.1796756847649;
        Tue, 08 Dec 2026 11:07:27 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:27 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v3 14/16] media: tegra-video: csi: Scope pad and state ops to TPG mode
Date: Tue,  8 Dec 2026 21:06:43 +0200
Message-ID: <20261208190645.69219-15-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Rename the CSI pad, state, and frame-interval callbacks to
tegra_csi_tpg_*(), remove per-function CONFIG_VIDEO_TEGRA_TPG checks, and
only attach pad ops, internal ops, and TPG blank-interval setup when
CONFIG_VIDEO_TEGRA_TPG is enabled.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/csi.c   | 122 ++++++++----------
 1 file changed, 56 insertions(+), 66 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index e67f57d41c7d8..f6cf1481fc9ba 100644
--- a/drivers/media/platform/nvidia/tegra-video/csi.c
+++ b/drivers/media/platform/nvidia/tegra-video/csi.c
@@ -21,6 +21,10 @@
 
 #define MHZ			1000000
 
+/*
+ * Test pattern generator configuration
+ */
+
 /*
  * CSI is a separate subdevice which has 6 source pads to generate
  * test pattern. CSI subdevice pad ops are used only for TPG and
@@ -52,13 +56,10 @@ static const struct v4l2_frmsize_discrete tegra_csi_tpg_sizes[] = {
 /*
  * V4L2 Subdevice Pad Operations
  */
-static int csi_enum_bus_code(struct v4l2_subdev *subdev,
-			     struct v4l2_subdev_state *sd_state,
-			     struct v4l2_subdev_mbus_code_enum *code)
+static int tegra_csi_tpg_enum_bus_code(struct v4l2_subdev *subdev,
+				       struct v4l2_subdev_state *sd_state,
+				       struct v4l2_subdev_mbus_code_enum *code)
 {
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	if (code->index >= ARRAY_SIZE(tegra_csi_tpg_fmts))
 		return -EINVAL;
 
@@ -67,15 +68,12 @@ static int csi_enum_bus_code(struct v4l2_subdev *subdev,
 	return 0;
 }
 
-static int csi_get_format(struct v4l2_subdev *subdev,
-			  struct v4l2_subdev_state *sd_state,
-			  struct v4l2_subdev_format *fmt)
+static int tegra_csi_tpg_get_format(struct v4l2_subdev *subdev,
+				    struct v4l2_subdev_state *sd_state,
+				    struct v4l2_subdev_format *fmt)
 {
 	struct tegra_csi_channel *csi_chan = to_csi_chan(subdev);
 
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	fmt->format = csi_chan->format;
 
 	return 0;
@@ -114,15 +112,12 @@ static void csi_chan_update_blank_intervals(struct tegra_csi_channel *csi_chan,
 	}
 }
 
-static int csi_enum_framesizes(struct v4l2_subdev *subdev,
-			       struct v4l2_subdev_state *sd_state,
-			       struct v4l2_subdev_frame_size_enum *fse)
+static int tegra_csi_tpg_enum_framesizes(struct v4l2_subdev *subdev,
+					 struct v4l2_subdev_state *sd_state,
+					 struct v4l2_subdev_frame_size_enum *fse)
 {
 	unsigned int i;
 
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	if (fse->index >= ARRAY_SIZE(tegra_csi_tpg_sizes))
 		return -EINVAL;
 
@@ -141,18 +136,15 @@ static int csi_enum_framesizes(struct v4l2_subdev *subdev,
 	return 0;
 }
 
-static int csi_enum_frameintervals(struct v4l2_subdev *subdev,
-				   struct v4l2_subdev_state *sd_state,
-				   struct v4l2_subdev_frame_interval_enum *fie)
+static int tegra_csi_tpg_enum_frameintervals(struct v4l2_subdev *subdev,
+					     struct v4l2_subdev_state *sd_state,
+					     struct v4l2_subdev_frame_interval_enum *fie)
 {
 	struct tegra_csi_channel *csi_chan = to_csi_chan(subdev);
 	struct tegra_csi *csi = csi_chan->csi;
 	const struct tpg_framerate *frmrate = csi->soc->tpg_frmrate_table;
 	int index;
 
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	/* one framerate per format and resolution */
 	if (fie->index > 0)
 		return -EINVAL;
@@ -168,10 +160,10 @@ static int csi_enum_frameintervals(struct v4l2_subdev *subdev,
 	return 0;
 }
 
-static int csi_set_format(struct v4l2_subdev *subdev,
-			  const struct v4l2_subdev_client_info *ci,
-			  struct v4l2_subdev_state *sd_state,
-			  struct v4l2_subdev_format *fmt)
+static int tegra_csi_tpg_set_format(struct v4l2_subdev *subdev,
+				    const struct v4l2_subdev_client_info *ci,
+				    struct v4l2_subdev_state *sd_state,
+				    struct v4l2_subdev_format *fmt)
 {
 	struct tegra_csi_channel *csi_chan = to_csi_chan(subdev);
 	struct v4l2_mbus_framefmt *format = &fmt->format;
@@ -181,9 +173,6 @@ static int csi_set_format(struct v4l2_subdev *subdev,
 	struct v4l2_fract *interval;
 	int index;
 
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	sizes = v4l2_find_nearest_size(tegra_csi_tpg_sizes,
 				       ARRAY_SIZE(tegra_csi_tpg_sizes),
 				       width, height,
@@ -225,13 +214,10 @@ static int csi_set_format(struct v4l2_subdev *subdev,
 /*
  * V4L2 Subdevice Video Operations
  */
-static int tegra_csi_get_frame_interval(struct v4l2_subdev *subdev,
-					struct v4l2_subdev_state *sd_state,
-					struct v4l2_subdev_frame_interval *vfi)
+static int tegra_csi_tpg_get_frame_interval(struct v4l2_subdev *subdev,
+					    struct v4l2_subdev_state *sd_state,
+					    struct v4l2_subdev_frame_interval *vfi)
 {
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	if (vfi->pad >= subdev->entity.num_pads)
 		return -EINVAL;
 
@@ -240,13 +226,10 @@ static int tegra_csi_get_frame_interval(struct v4l2_subdev *subdev,
 	return 0;
 }
 
-static int tegra_csi_set_frame_interval(struct v4l2_subdev *subdev,
-					struct v4l2_subdev_state *sd_state,
-					struct v4l2_subdev_frame_interval *vfi)
+static int tegra_csi_tpg_set_frame_interval(struct v4l2_subdev *subdev,
+					    struct v4l2_subdev_state *sd_state,
+					    struct v4l2_subdev_frame_interval *vfi)
 {
-	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
-		return -ENOIOCTLCMD;
-
 	if (vfi->pad >= subdev->entity.num_pads)
 		return -EINVAL;
 
@@ -255,8 +238,8 @@ static int tegra_csi_set_frame_interval(struct v4l2_subdev *subdev,
 	return 0;
 }
 
-static int csi_init_state(struct v4l2_subdev *sd,
-			  struct v4l2_subdev_state *state)
+static int tegra_csi_tpg_init_state(struct v4l2_subdev *sd,
+				    struct v4l2_subdev_state *state)
 {
 	struct tegra_csi_channel *csi_chan = to_csi_chan(sd);
 	const struct tpg_framerate *frmrate;
@@ -492,23 +475,27 @@ static const struct v4l2_subdev_video_ops tegra_csi_video_ops = {
 	.s_stream = tegra_csi_s_stream,
 };
 
-static const struct v4l2_subdev_pad_ops tegra_csi_pad_ops = {
-	.enum_mbus_code		= csi_enum_bus_code,
-	.enum_frame_size	= csi_enum_framesizes,
-	.enum_frame_interval	= csi_enum_frameintervals,
-	.get_fmt		= csi_get_format,
-	.set_fmt		= csi_set_format,
-	.get_frame_interval	= tegra_csi_get_frame_interval,
-	.set_frame_interval	= tegra_csi_set_frame_interval,
+static const struct v4l2_subdev_pad_ops tegra_csi_tpg_pad_ops = {
+	.enum_mbus_code = tegra_csi_tpg_enum_bus_code,
+	.enum_frame_size = tegra_csi_tpg_enum_framesizes,
+	.enum_frame_interval = tegra_csi_tpg_enum_frameintervals,
+	.get_fmt = tegra_csi_tpg_get_format,
+	.set_fmt = tegra_csi_tpg_set_format,
+	.get_frame_interval = tegra_csi_tpg_get_frame_interval,
+	.set_frame_interval = tegra_csi_tpg_set_frame_interval,
+};
+
+static const struct v4l2_subdev_ops tegra_csi_tpg_ops = {
+	.video = &tegra_csi_video_ops,
+	.pad = &tegra_csi_tpg_pad_ops,
 };
 
 static const struct v4l2_subdev_ops tegra_csi_ops = {
-	.video  = &tegra_csi_video_ops,
-	.pad    = &tegra_csi_pad_ops,
+	.video = &tegra_csi_video_ops,
 };
 
-static const struct v4l2_subdev_internal_ops tegra_csi_internal_ops = {
-	.init_state = csi_init_state,
+static const struct v4l2_subdev_internal_ops tegra_csi_tpg_internal_ops = {
+	.init_state = tegra_csi_tpg_init_state,
 };
 
 struct v4l2_subdev *tegra_channel_get_remote_csi_subdev(struct tegra_vi_channel *chan)
@@ -524,7 +511,8 @@ struct v4l2_subdev *tegra_channel_get_remote_csi_subdev(struct tegra_vi_channel
 	if (!subdev)
 		return NULL;
 
-	return subdev->ops == &tegra_csi_ops ? subdev : NULL;
+	return (subdev->ops == &tegra_csi_ops ||
+		subdev->ops == &tegra_csi_tpg_ops) ? subdev : NULL;
 }
 
 static int tegra_csi_channel_alloc(struct tegra_csi *csi,
@@ -679,20 +667,23 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 	chan->format.colorspace = V4L2_COLORSPACE_SRGB;
 	chan->format.width = TEGRA_DEF_WIDTH;
 	chan->format.height = TEGRA_DEF_HEIGHT;
-	csi_chan_update_blank_intervals(chan, chan->format.code,
-					chan->format.width,
-					chan->format.height);
+
 	/* initialize V4L2 subdevice and media entity */
 	subdev = &chan->subdev;
-	v4l2_subdev_init(subdev, &tegra_csi_ops);
-	subdev->dev = csi->dev;
-	if (IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
+	if (IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))	{
+		v4l2_subdev_init(subdev, &tegra_csi_tpg_ops);
+		csi_chan_update_blank_intervals(chan, chan->format.code,
+						chan->format.width,
+						chan->format.height);
+		subdev->internal_ops = &tegra_csi_tpg_internal_ops;
 		snprintf(subdev->name, sizeof(subdev->name), "%s-%d", "tpg",
 			 chan->csi_port_nums[0]);
-	else
+	} else {
 		snprintf(subdev->name, sizeof(subdev->name), "%s",
 			 kbasename(chan->of_node->full_name));
+	}
 
+	subdev->dev = csi->dev;
 	v4l2_set_subdevdata(subdev, chan);
 	subdev->fwnode = of_fwnode_handle(chan->of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
@@ -708,7 +699,6 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 		return ret;
 	}
 
-	subdev->internal_ops = &tegra_csi_internal_ops;
 	ret = v4l2_subdev_init_finalize(subdev);
 	if (ret < 0) {
 		dev_err(csi->dev,
-- 
2.53.0

