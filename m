Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756834;
	b=pKsEz6Y3U3I0EcM7/gGYSzgASkyo37T34I0GPfCyQa7xFMPI46DfV5H2YqvpbqczQXLN
	 wcY6XUGXNoBa6FEeIPaWRN+GnqpHxZey1mdTwv3RFafykFKYOKfBCp+2dImBB5TqzKjNC
	 4yWUirlSdn6MzyHHpfDmXC1+O+Cw216AWhp93B+JIkAllyq8xRZMciAYdR5D/12Bf7ZMZ
	 4d/xze0KokkzKPUGPJniTl/WqoJgRSTJGSr8Ec6OTbWBkY8ZHcTOvabf3RnQSGFTgMSMd
	 B4NTF1NfJ3/No8kMPSmAUJjnRj73fB919Vd7DChndZFyHBeWCl1CvDKeAeSSd5fB6tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
	b=bInokbVYy9anhMrVqD47zJyfx2qTLA0EZhxhpJVr9fpbeZ5JOEfTfSLTRjcrG+IE0ie6
	 7CjBBCFuO2/up/h/buUL2rtWJtNfd/1Gedek0r4Mq2cKIiS1XsAQQ1ulGhHIwY8jzTw28
	 CQ5N1m2BD3H7aRfQopeYG8N6FH26f4ImcAYREMjarn8uJBv/xIHz+tqDIaVvcdbG6A45y
	 Z6Nco8AosYPQ+/ZsUDbfbTg95IVTzYK9JGPx7SCX5WWlCvI9Adl1ZT92RsAuHMh0Z9su1
	 VcAp2WRELUaGaVKDfUouBMxPw5nvvRj5UC1GlOQYjQqOIXS8/qIAUgLmdX3lrrinJEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H6/92t+v";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFF3606A6B9
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DFF3606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6/92t+v
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c553eed3da8so7359166b.1
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756833; x=1797361633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=H6/92t+vSikoaOYGSQ1uIf/WdqGKkTGTwJQl/1jvOF6rvvxogQ8CNl++XFaYcBuZMS
         GRsr+d0QQZ79MosxaoF+tIitn8servEypBakv7MwxXKCkv+SLmFemEj07miIn7vysIN/
         739Rz1alKPGPU6CZjnIpJU3uw1NGFLUI6eeMusVfaeAPapN7k1oVEwJiFevuOK2CXBSL
         9+ZCe8JYlOmnEIXQpFO/oWx/Sk19b7aQ+gAvnUUmRUpHW3fsanyPzqehIZkryrWaipZT
         lVpfLL/sw9x+Tt6obYRVjQUXITAFy7IbSDsG8JkNsrjStiz8kTWkuzQ3/Xrh0sBsER5A
         X56g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756833; x=1797361633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=xQ4o/lqIf24mZHwS/FYuadLCYhU4dzo0zx5dZi2SwodCcPOoUvIClO6jgKkkA4dKaJ
         TQUE04iox/zPg+0BX6fGKVfZewqia92mlgr5MzmtDNk+0iKO0vrGHmpPOI4Ps/YqETbZ
         Q2elTvEP97D565f/Y4lex249YJWcWSiDTbHMAo461cHc1C5LgEqaxhtu9tk3vZydXPGz
         1jRU/cNmqo5xg6r1Pe5UGj6hbRFm6/PLKgfDB9P6zFi4JtNva6sB1URbcHZx4y0cO6to
         d8nx1dTbZeWaR75/3O3JL8ah5CVHeowczB4yCD5qpRMvtIYKz/ZkSUCzrhER6eF7JXHP
         mWrQ==
X-Forwarded-Encrypted: i=1; AL+hErFdXzfg3M8/KQVOzoaY2Y5RBwf+1/DXMs95GoTCXXrO1mNlICRVNUCDF5yBj+nlyjO7pGxnVL0WgtpKPg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+g/VKBHphgSEzjvfxgwzYKr9JYpI1remyYSexASP5yFVXya7zb
	yjyqLOMn8wL83r1OqRqdylbu0hwrHwjI+HX1yUYTiVF3bCwgdlhk1bEK
X-Gm-Gg: AZFdTZfvMnMbt6MXKgXLnloo9EUpvaOVqsgQ11juCuByBX1dvrf512/inHlLO+A7d5K
	1C0GwwYWhJyyW/4VttlX6MgSa2lxQoDogezHC7qOsH4V4e4hK6Zvsiik9D31DX4AD+TaxLwPR2Y
	Xr7lVjtwEzuisHN9JhFewbLjg13DbRQ62bljVw0qKdjTz9SP55qZkCo4SyknoKoycdMy1sCBkft
	Q7NGLK4oKjNHH97v0se64v6qLjUnP4C/viW/inbCe6wsyfqm1a17FFBRpm99aa4Df70IWqzUkix
	sP3bYPcBkFwZPKf6a4v2cCxy1SHHCRodaFkbPYYwy/2wax5GNMPnJ73GbK4ZLo7P+dUDU46Hu8R
	Ul3oXw2Z39LGUyhqfX52lGszAgp9D9rHca3NIWbFmba9oVMh2R4cxbId0XbeAMLNl26vmARQjeZ
	YDTc0bf5XwIRmL71SF7Pwg7EKs7+EU97GQVrSBmLiQgk3ch9tmD5LJeYcxsZi9GhXfKRoMFEA9R
	aC6qOl/ongmxgovuAA/fltDMAStLTribnaX/O+JHiajbj2BsIF1uYsEh7K2ACQPUsLK9iPP39oy
	FTL73Ro690ugfNOOiQ2DtLIW1apouBeO231qDk9zwmf2uc8U3JlP8NyE3emA1U4El1vffgK68pg
	IodBCF0OVHg==
X-Received: by 2002:a17:907:2d2c:b0:c46:6a50:40c2 with SMTP id a640c23a62f3a-c55966c9a29mr33727566b.39.1796756832725;
        Tue, 08 Dec 2026 11:07:12 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:12 -0800 (PST)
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
Subject: [PATCH v3 03/16] media: tegra-video: vi: Expose all sub-devices in the pipeline
Date: Tue,  8 Dec 2026 21:06:32 +0200
Message-ID: <20261208190645.69219-4-clamor95@gmail.com>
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

Add support for exposing /dev/v4l-subdev* nodes for the CSI and VIP bridge
sub-devices to userspace by setting V4L2_SUBDEV_FL_HAS_DEVNODE flag. Call
v4l2_device_register_subdev_nodes() in the async complete notifier
callback to expose all devices in the pipeline, including auxiliary ones.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/media/platform/nvidia/tegra-video/Kconfig |  1 +
 drivers/media/platform/nvidia/tegra-video/csi.c   |  1 +
 drivers/media/platform/nvidia/tegra-video/vi.c    | 14 ++++++++++++++
 drivers/media/platform/nvidia/tegra-video/vip.c   |  1 +
 4 files changed, 17 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/Kconfig b/drivers/media/platform/nvidia/tegra-video/Kconfig
index c53441822fdf2..d6cfbbb3870e1 100644
--- a/drivers/media/platform/nvidia/tegra-video/Kconfig
+++ b/drivers/media/platform/nvidia/tegra-video/Kconfig
@@ -5,6 +5,7 @@ config VIDEO_TEGRA
 	depends on VIDEO_DEV
 	select MEDIA_CONTROLLER
 	select VIDEOBUF2_DMA_CONTIG
+	select VIDEO_V4L2_SUBDEV_API
 	select V4L2_FWNODE
 	help
 	  Choose this option if you have an NVIDIA Tegra SoC.
diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index 44bd53dbbf7fd..add526de536f9 100644
--- a/drivers/media/platform/nvidia/tegra-video/csi.c
+++ b/drivers/media/platform/nvidia/tegra-video/csi.c
@@ -680,6 +680,7 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 	v4l2_set_subdevdata(subdev, chan);
 	subdev->fwnode = of_fwnode_handle(chan->of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	/* initialize media entity pads */
 	ret = media_entity_pads_init(&subdev->entity, chan->numpads,
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index 71921931457be..1df4700ab35d6 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -1392,6 +1392,12 @@ int tegra_v4l2_nodes_setup_tpg(struct tegra_video_device *vid)
 		csi_chan = list_next_entry(csi_chan, list);
 	}
 
+	ret = v4l2_device_register_subdev_nodes(&vid->v4l2_dev);
+	if (ret) {
+		dev_err(vi->dev, "failed to register subdev nodes\n");
+		goto cleanup;
+	}
+
 	return 0;
 
 cleanup:
@@ -1548,12 +1554,14 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 	struct tegra_vi_graph_entity *entity;
 	struct v4l2_async_connection *asd;
 	struct v4l2_subdev *subdev;
+	struct tegra_video_device *vid;
 	struct tegra_vi_channel *chan;
 	struct tegra_vi *vi;
 	int ret;
 
 	chan = container_of(notifier, struct tegra_vi_channel, notifier);
 	vi = chan->vi;
+	vid = dev_get_drvdata(vi->client.host);
 
 	dev_dbg(vi->dev, "notify complete, all subdevs registered\n");
 
@@ -1610,6 +1618,12 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 	subdev = tegra_channel_get_remote_source_subdev(chan);
 	v4l2_set_subdev_hostdata(subdev, chan);
 
+	ret = v4l2_device_register_subdev_nodes(&vid->v4l2_dev);
+	if (ret) {
+		dev_err(vi->dev, "failed to register subdev nodes\n");
+		goto unregister_video;
+	}
+
 	return 0;
 
 unregister_video:
diff --git a/drivers/media/platform/nvidia/tegra-video/vip.c b/drivers/media/platform/nvidia/tegra-video/vip.c
index b73ba0eab5573..040776775aacc 100644
--- a/drivers/media/platform/nvidia/tegra-video/vip.c
+++ b/drivers/media/platform/nvidia/tegra-video/vip.c
@@ -165,6 +165,7 @@ static int tegra_vip_channel_init(struct tegra_vip *vip)
 	v4l2_set_subdevdata(subdev, &vip->chan);
 	subdev->fwnode = of_fwnode_handle(vip->chan.of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	err = media_entity_pads_init(&subdev->entity, TEGRA_VIP_PADS_NUM, vip->chan.pads);
 	if (err)
-- 
2.53.0

