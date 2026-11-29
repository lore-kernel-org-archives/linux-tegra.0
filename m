Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975667;
	b=IcV28tQ75NvXARJNm3Fjno4DFC5aU0/MRSOrd+y1HseeifPVROg6wfXEl0Gfm25VzKbm
	 FsFbo21tyXu9Lir/fuTRfHFdRWAOFImCSk+srnUD4PGLr3D2edr/Tl9J7Njojl3aO+ISm
	 C3q+Su5Eyc4F/crDo1+S4x7rhjMpESq0Wfgi/8HTdQEXhxFrrx5kZPWkl+iyOC+iwIMEU
	 ZlLr0pd/Qt6YAbvf8ZmLh5VXAWgT+Jnp8rZV9IiZFzFnM+8fD9vD/O0+iGf4YSvpQYUyR
	 NtwgJAbtJ7RQ0jdYLiq4kEu+Ye9yjeDrHptZx1XQ2rdx52Vdox/s0gkbSZxnuhuB9lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
	b=nkIIxF0c/GZoaIoZD9WusxCgmCZV83s+djtXpscWMOg21nMuE+0EtATqYmVOswTH1XhF
	 rTIvtlcMyjD/6QOv5OE0Okhk1IGKrRmY8ATAIayBtssCHnbDiGbERM/9+Lsp3NsH0UQh5
	 +ekGbhy8iCEYDdhuzMp7BEjOrSfYHrcZc2ymbjLkvHRx8YchNcBVkwGs0ifvfwi7J+qFC
	 04awIDzzFggO+rmMe8FlaZT/aVhZib91NQ3TbcVlt1q6rTcy0qK6TVx1hZGShJ/56cVZA
	 Z9+dHzwPCvprRJbJUuH8Rl+uvpn/XfUNu2/t2e3TOrP1fgSmxzxS2faEDTjPa7d3gVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nW+4llOj;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635E5606A69A
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 18:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635E5606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nW+4llOj
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a574bffso597293166b.3
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 10:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975665; x=1796580465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=nW+4llOjmx4bDy9lGsQQye5Xd8bhVj0Yue0sHhSl88g6b9jxsieOR3xF6BKzYsgRdQ
         ZnqAzSW4eRKdzulHH4IpMBLfjtznWycPV8zKUt2kCPaw0yxjg1/d/fFIb/G2zjiVg84e
         hH9CM9ZB2MSvFjU7L4CDO2RIjPCz/k2elgJaBzGTsRdbX2zeEULG4KBqqBwt5UV9/aVq
         kuLjD1zv6pl5WglVY3h8fleQ8i9WEzZYG53N21U+btIMqrNp2apxfJyq93CYcmYTFg4v
         LFo2DD87zdPFY7FOtvQWs+KFEthOihdnf7cbfrexwjFolocc+xPuc+EkVPPkr/8OuIFx
         8HoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975665; x=1796580465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=ryzpnCvwOhe7Pmg5ilUsI+ocphqek4v0dJRScY9L65OZvZ0ps/m8+jH6giivkwOaFI
         VFSP5eSK7dV1GwOlbHjKa9HeplzmIibsBi513lOE1N4IlRuEtBugBc1HnPWMcn5pVDHO
         s+f8f5ogb9xkhbjllMkcE+cVGwZ0Yw1FIfnqcocSVVBh1iRbn4Wz4ywARYoeAU2eNiIc
         ympioUxGH9HzzvMhAw5ItigPtaYERgwIeRQGpRpeYVc4vqr57W1KbBghoQQY88XyovNW
         hq4momO9Dwb4j/9n2bNlbU7WyU/ppPr+A5291tOqPll4rHHNyncVnxxDCsn9IxbcuC6W
         ey6Q==
X-Forwarded-Encrypted: i=1; AL+hErEZh44ExqoSg/Vc6/yHnLu18Mlvg+RhjgZToE6TooISnd6x89aFDLIQaxX/cv2isde50BMkizHOVZw0Og==@vger.kernel.org
X-Gm-Message-State: APuU4Z8N1Hr9nEnsyb5wAhAnGMXs6pm95iAAULk8PEa0u6hrRKwPwy6w
	BheRv1ZR3Usnsw2RL952HV717iSol/oW0fYzHWqYMy3jAPrNy6b/WFCB
X-Gm-Gg: AZFdTZcMm/zWkS9iQYM3RBxN+2aEtAPcjLcxktiuj6EZoa50YGmlzY+00nm8LVGEWgB
	8mh2QEILP0b9KQTX85Vhm6HcpzO+4QVSOfNy3yvNHeD/rSg3WbYHdT7wIC1E4DCxTeai7DgNBjW
	5QNAtX5/wwIeFZ+84ZmbVKqXhFb0+T83xqHJ3GzIffQeWQ8sWVRxhp/Svjnx/gRHBC8TcdyD9zW
	bBOeqr3Nstges+lj8cftOu829euwuHLiPyV13k0LHHrgdkZrWydWkBPijNCh6hDjyPKU9YKaBuW
	mvZO+qiYNAFxI2OvD+xNLeQdX5K4199jxa9vLRDGtuLgKcPRn6jaC2BzUxEQcyY4b8sqQ1N6rH1
	rRsBosH9GZgee9CdDll4RzD8N7Z+DqBE+SG8pE2d741HBzRYlqCUbCTJG0yuaJ/SJ9p/xeBthjN
	u+bVQxCk+B+5RXub2yasFTwaQMB6OfGbGNW4VUwNoq8A5aZR0xFOjbY5DyFIg8qUdCd6++nvEnw
	2CgMnd4mj47SAivPEmejtm/uQlG0ZEbUIPA6gubOZ1v4Lod6huKEQUhGzCowoUQa7TyEAUwFKpZ
	VTbFsxolHb8feIHdhr7Rsh6bIuD1ddrk3jcCKxI+4VYtCSsY61ydbBp0qcvG7/vBs41nCI12sm9
	uqyVrm2009g==
X-Received: by 2002:a17:907:1301:b0:c50:5005:8ed0 with SMTP id a640c23a62f3a-c513a9997acmr1850697066b.13.1795975664653;
        Sun, 29 Nov 2026 10:07:44 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:44 -0800 (PST)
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
Subject: [PATCH v2 03/15] media: tegra-video: vi: Expose all sub-devices in the pipeline
Date: Sun, 29 Nov 2026 20:07:10 +0200
Message-ID: <20261129180722.142186-4-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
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

