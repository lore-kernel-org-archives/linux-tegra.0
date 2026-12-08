Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756848;
	b=jQd6X+j1uQaoCE+i6M00YvjfWKiOQQsU0hugClrisWm0qebuQA/3dxE9yimteLTK14AO
	 B1VUjaTNb7v0qw9Q2dnmL9FJ4ZBlRwIYQfy8AbKOVFak4Hx4xzQdUVK5DrwYG9pnD9/rw
	 HeEJk2deg8XzCa5cowUQTfTiJhs7PaM/8bZ8ZgSELipf7TLi573SB+ejQijoG4d3HceVv
	 /ZDBWWlSVkP3CgNU1Pepmo9WIbuqddZLDLSepGQGQXi+ZVWmSdrQrt9es99vR0k8VmHN5
	 vy/CVRDsd2RbupA59nqO1BqmcXz4qoR9YD0pnBqlLi+yHs6VMlzW+x33X1mV2Pg0rZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Edbc8B3wamoMxKH1bE85SuwpDixjKkS60olIIwx3sns=;
	b=mmWJYD0g9baAeS9u8RrR+DA56DG7MdPt3FUcLTLZaxlqkmvIAuUKAudYtX4Ifsead69g
	 IwPUxpZFQevoSb3HVx2GqydqKT1OAIennVHE76JdAFAmc5vOj07B9PgpY2aqqxj3Cy1D/
	 wAFwUbhDU4viG4MGE0G6lKyHCPdvPEZFIyzWaeP2wgQPWyFgySY2IcBwde/s9Ape/qAqQ
	 9nQTzSd8jt5WDptY2xrpfQD852hyX9mmKRkKlnDcg8I7/TyjSUsW8/fU11Cgx7zNv3X1h
	 7HHqVXHPGDHUVLiyN83NbxbzzVm+KxkXHaJjEEl0s5uLPOWbjbNfglbQt5Heas/wD7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6iAkUp7;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC96A60A3828
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC96A60A3828
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6iAkUp7
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so9355566b.1
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756846; x=1797361646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Edbc8B3wamoMxKH1bE85SuwpDixjKkS60olIIwx3sns=;
        b=h6iAkUp7OmqufcdwFSpbrNDDwruCx2cs28qfuWd8gdqFdczHWC+IkF0XPhhorlvfSS
         ITpYmFzaI7VlBQH6QwhuNe5nQrfzxst/qfEIcRv6O2fYL/k4Cc9Sjiqi9pQkDqp1Taws
         AwxjZotB50ZrhCCHjPKRsY4FXUmfCgtI+BEy07ER1mMybyyFysJB5njxd9Yyd5Rw+Ocp
         WfhRrOr7+A6Set4XmDzhbGii4QTy3LtWppE2t02jBGJbzOjzpw/N35MbQHqudJ6WNlgm
         WbPFFSizLtidLFo4409xUw1iojFP2IipTTawPGVCLlegLHtAH4L7nl/00GXo/NZbk9Ae
         EnaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756846; x=1797361646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Edbc8B3wamoMxKH1bE85SuwpDixjKkS60olIIwx3sns=;
        b=1Np8wH3n8gL3wjkxpvTiNB6kB93H2f2+vZDKCrio/VsqrK25dWGLbDIblg5Muu8mWg
         iqRo0bHybrP3RBHY/tTpdRV0B/qg7VO7wnjYQLl4k1eA4vGGwJaMu3j8oeVc+j6pMJP8
         wUtgXiUy2srVGmMy9u4IbuQIglfVQtqBMR9gBlGAbgR6dr7YfAHi0m867sfQ3Tix3udL
         7vbji41FefbDqVa5uyTVkcfGCibhu6YYOolW0WYCANNzGyHHjnizlDnvDgLuGT8iAWYL
         MW8uYJuRzab8V6TFk+PCBM3t2dSvTOovN0ZFgwZf1zIJlq+hpMuOq39UCuRdKck1TPMk
         27Nw==
X-Forwarded-Encrypted: i=1; AL+hErHbnnnCHLBmLECqLc34QABNAMqdD/+mToDxRKK+yICaac8oskgzo4JRQ/RzbF3xS+Mk9piR2Hpxdfd6pw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+tV/xvu/iivIVf7dP+psa1yRx1uzvK8casPXWyTmuLbO6E7HvI
	pJvPjRXvMOno/17EyQNILXm+lhBFh/KFo69oLh39Bo0JAN+z19Co/2nY
X-Gm-Gg: AZFdTZfv62RKQ32f7HNwnj+D0EPn4iASVxYyHm4kqGg3MerOnwBLdHzkwrnMAhCJDpu
	/elvcgLoTtX0fDyYB2NUEXyEQB+jfDD39bts4cblm5202sOD5ybmN8JLvejTrP7OJHoQZuHZFBI
	xjxBntod7MJ1IC5kQ/dndCKC2PaZPp1SFotBhy3MMG9nKRElQ9y0aJkqWj88BDtLIpnvLMm5J8j
	DO5aK2IboSQLt7cE7aI1nvpyOqKUrH8W3Kudylejz05QaGVB7Yc4B9IU0fS1+E9lqgZ+9Cl8rkg
	hE5gJJmO/d1kiC8H4NmjwROMa1Dy0ykf8+eqIRfqtE/wJDuhZR2hvOT0hn1Uy3Wp3Mrd548p4yS
	pDbwtWleMdP56xLU7Tkpak+V80Ala3Pf9rEpwfYKk7+e1l9XSg8YLBVHNi+sYTEYER/GQdk7Elk
	5JpOKN3/hJ+tfp9JRCaZtMVfTiCSQ6lyqcRF/mud68a3nmlbq5zbemJrxwhQYON9CtSfBBVf/Un
	w5kuEoFOS97MTqgKZF0Y1a3hnemd5p1fKlj/4BCvm7XWQUDkMX2mUA0uwedk8rTUx8EK45e/v/v
	BOs/zcF1U7MmTvZEGJY/xqdZLD0bS+tRad1XdHcr82ZKWzc2noOjL/ZI5i6ncKH6wHZkglKXloa
	P7rqOOeknS93t9/U0aS8fNt70zK53kv8=
X-Received: by 2002:a17:907:3e0d:b0:c50:d92b:6f40 with SMTP id a640c23a62f3a-c55960acd73mr41639666b.20.1796756846305;
        Tue, 08 Dec 2026 11:07:26 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:25 -0800 (PST)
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
Subject: [PATCH v3 13/16] media: tegra-video: Remove remote source subdev helper
Date: Tue,  8 Dec 2026 21:06:42 +0200
Message-ID: <20261208190645.69219-14-clamor95@gmail.com>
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

Look up the remote source subdevice directly via
media_entity_remote_source_pad_unique() in csi_get_pixel_rate(),
tegra_csi_enable_stream(), and tegra_csi_disable_stream(), allowing
tegra_channel_get_remote_source_subdev() and its subdev hostdata setup in
VI to be removed.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/csi.c   | 38 +++++++++++++------
 .../media/platform/nvidia/tegra-video/vi.c    | 30 ---------------
 .../media/platform/nvidia/tegra-video/vi.h    |  2 -
 3 files changed, 27 insertions(+), 43 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index add526de536f9..e67f57d41c7d8 100644
--- a/drivers/media/platform/nvidia/tegra-video/csi.c
+++ b/drivers/media/platform/nvidia/tegra-video/csi.c
@@ -282,12 +282,18 @@ static int csi_init_state(struct v4l2_subdev *sd,
 
 static unsigned int csi_get_pixel_rate(struct tegra_csi_channel *csi_chan)
 {
-	struct tegra_vi_channel *chan;
+	struct v4l2_subdev *subdev = &csi_chan->subdev;
 	struct v4l2_subdev *src_subdev;
 	struct v4l2_ctrl *ctrl;
+	struct media_pad *pad;
+
+	pad = media_entity_remote_source_pad_unique(&subdev->entity);
+	if (IS_ERR(pad) || !is_media_entity_v4l2_subdev(pad->entity)) {
+		dev_err(csi_chan->csi->dev, "failed to get source entity\n");
+		return 0;
+	}
 
-	chan = v4l2_get_subdev_hostdata(&csi_chan->subdev);
-	src_subdev = tegra_channel_get_remote_source_subdev(chan);
+	src_subdev = media_entity_to_v4l2_subdev(pad->entity);
 	ctrl = v4l2_ctrl_find(src_subdev->ctrl_handler, V4L2_CID_PIXEL_RATE);
 	if (ctrl)
 		return v4l2_ctrl_g_ctrl_int64(ctrl);
@@ -383,6 +389,8 @@ static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 
 	if (csi_chan->mipi) {
 		struct v4l2_subdev *src_subdev;
+		struct media_pad *pad;
+
 		/*
 		 * TRM has incorrectly documented to wait for done status from
 		 * calibration logic after CSI interface power on.
@@ -392,9 +400,14 @@ static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 		 * CSI subdev stream-on triggers start of MIPI pads calibration.
 		 * Wait for calibration to finish here after sensor subdev stream-on.
 		 */
-		src_subdev = tegra_channel_get_remote_source_subdev(chan);
-		ret = v4l2_subdev_call(src_subdev, video, s_stream, true);
+		pad = media_entity_remote_source_pad_unique(&subdev->entity);
+		if (IS_ERR(pad) || !is_media_entity_v4l2_subdev(pad->entity)) {
+			ret = -ENODEV;
+			goto disable_csi_stream;
+		}
 
+		src_subdev = media_entity_to_v4l2_subdev(pad->entity);
+		ret = v4l2_subdev_call(src_subdev, video, s_stream, true);
 		if (ret < 0 && ret != -ENOIOCTLCMD)
 			goto disable_csi_stream;
 
@@ -425,7 +438,6 @@ static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 
 static int tegra_csi_disable_stream(struct v4l2_subdev *subdev)
 {
-	struct tegra_vi_channel *chan = v4l2_get_subdev_hostdata(subdev);
 	struct tegra_csi_channel *csi_chan = to_csi_chan(subdev);
 	struct tegra_csi *csi = csi_chan->csi;
 	int err;
@@ -436,11 +448,15 @@ static int tegra_csi_disable_stream(struct v4l2_subdev *subdev)
 	 */
 	if (csi_chan->mipi) {
 		struct v4l2_subdev *src_subdev;
-
-		src_subdev = tegra_channel_get_remote_source_subdev(chan);
-		err = v4l2_subdev_call(src_subdev, video, s_stream, false);
-		if (err < 0 && err != -ENOIOCTLCMD)
-			dev_err_probe(csi->dev, err, "source subdev stream off failed\n");
+		struct media_pad *pad;
+
+		pad = media_entity_remote_source_pad_unique(&subdev->entity);
+		if (pad && is_media_entity_v4l2_subdev(pad->entity)) {
+			src_subdev = media_entity_to_v4l2_subdev(pad->entity);
+			err = v4l2_subdev_call(src_subdev, video, s_stream, false);
+			if (err < 0 && err != -ENOIOCTLCMD)
+				dev_err(csi->dev, "source subdev stream off failed: %d\n", err);
+		}
 	}
 
 	csi->ops->csi_stop_streaming(csi_chan);
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index b8be1d1c4c47d..d18765189f493 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -181,33 +181,6 @@ tegra_channel_get_remote_bridge_subdev(struct tegra_vi_channel *chan)
 	return media_entity_to_v4l2_subdev(pad->entity);
 }
 
-/*
- * Walk up the chain until the initial source (e.g. image sensor)
- */
-struct v4l2_subdev *
-tegra_channel_get_remote_source_subdev(struct tegra_vi_channel *chan)
-{
-	struct media_pad *pad;
-	struct v4l2_subdev *subdev;
-	struct media_entity *entity;
-
-	subdev = tegra_channel_get_remote_bridge_subdev(chan);
-	if (!subdev)
-		return NULL;
-
-	pad = &subdev->entity.pads[0];
-	while (!(pad->flags & MEDIA_PAD_FL_SOURCE)) {
-		pad = media_pad_remote_pad_first(pad);
-		if (!pad || !is_media_entity_v4l2_subdev(pad->entity))
-			break;
-		entity = pad->entity;
-		pad = &entity->pads[0];
-		subdev = media_entity_to_v4l2_subdev(entity);
-	}
-
-	return subdev;
-}
-
 static int tegra_channel_enable_stream(struct tegra_vi_channel *chan)
 {
 	struct v4l2_subdev *subdev;
@@ -1301,9 +1274,6 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 
 	v4l2_set_subdev_hostdata(subdev, chan);
 
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	v4l2_set_subdev_hostdata(subdev, chan);
-
 	ret = v4l2_device_register_subdev_nodes(&vid->v4l2_dev);
 	if (ret) {
 		dev_err(vi->dev, "failed to register subdev nodes\n");
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.h b/drivers/media/platform/nvidia/tegra-video/vi.h
index 8788a88b9528f..0e2a32ecef7df 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.h
+++ b/drivers/media/platform/nvidia/tegra-video/vi.h
@@ -303,8 +303,6 @@ extern const struct tegra_vi_soc tegra210_vi_soc;
 
 struct v4l2_subdev *
 tegra_channel_get_remote_csi_subdev(struct tegra_vi_channel *chan);
-struct v4l2_subdev *
-tegra_channel_get_remote_source_subdev(struct tegra_vi_channel *chan);
 int tegra_channel_set_stream(struct tegra_vi_channel *chan, bool on);
 void tegra_channel_release_buffers(struct tegra_vi_channel *chan,
 				   enum vb2_buffer_state state);
-- 
2.53.0

