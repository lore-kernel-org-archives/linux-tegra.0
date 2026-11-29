Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975670;
	b=hDgiOLJyTJfh+Ej6mkzjKrAexeesi+9j37Yo9ykGKb3/eLFp9+XUVDbaQ1TBqJpIQb8A
	 p/UKH0SWuA01wWWPhirn9kOStll9hg0VO0F5zh4dWorBh3IkMmm9JN/XWXPBE83Xa+cq9
	 P1lKh2bb3S3ANitcCQpaIm4ngxSzN6qWneBEaFOEUUfUl8y29lpUHbj+xKbhr2VMmBFJi
	 yEPWK8y88Me+MzvtLd8hEmXkVaBAbaSnmHdidsiRZfUvtRvB7bIuPmSdKJuWJ/uju9Yqa
	 52Sz5w+ITRWJIS7ZHtOzt+xg6hZr6mNpzlKWPQqYkYD/SACf65HV+doB7wq39PXwbSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zzg2F3/m3lZDxwptPEvYRO1/FkyxV4f2F2aEsE/WXLo=;
	b=NG6ABiAOJ8MF0ccjoNvYIafknmzBHJbQrmkOZQNwk9ty0FQw1a4OGlUliFXY6vULvT23
	 2OkP74Rgt2dlxVScGMWA9lTsdpdengmHC/ZEcAoxPGXQDRPK1gwmwC7CWfX0D+LAbEE9c
	 kym+GetxcJi+iD4VXmqEtsNO+tH3Gt9RrcIkidZtlI6ZI30b8lOiybZGvYoMyh2UQAkSt
	 6bIuXV0BkRR9z8cM4dMjzRWkSxpdvZXbbKvFLOSNeoKdc4lPOazSfoAnBkY9+tM8Ebdc1
	 7BImza8fYoZI6XyiciEsqId1vD4Cwp7KHAZ1NCr7m8+NRFUMiIb1N1bnWUDdFdHkEzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKqz6cZV;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B57606A32E
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 18:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16B57606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKqz6cZV
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1476139066b.3
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 10:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975668; x=1796580468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zzg2F3/m3lZDxwptPEvYRO1/FkyxV4f2F2aEsE/WXLo=;
        b=AKqz6cZVyl2IYZe3cPEMUuwWLa8r9aAt1z4CNu+kpvO6V1Wg1dZSsNm/dKYfDQMKUK
         kNAEJmVCNgm6lZ5T5D/0VFVM9O/8NpFa9zrMRf/kYIfdIB/fD3ZU4DS8EAvG+eoqhdVN
         G1Ru2YxUWqoaZQK4OujoZZLY9Apwi61tzo0trE1FkswQWqgq6LcdhtMAN90mYekSRY7X
         3KQwEkgcs6+1jGnjrRHsOwfdnKJIt504gyXHYL1ba62qq2FofXtYoFQGWyNdbhQTSLrQ
         05yjSksExdT/YlA7vY+FUETYLXkje1XQILHe2gO7rl0alMR0Ywjaz8KpA0tdWbpLIXNG
         S5tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975668; x=1796580468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zzg2F3/m3lZDxwptPEvYRO1/FkyxV4f2F2aEsE/WXLo=;
        b=SYhf+1brGOLccj/YtO2nFylppQnMXZzaBRN0ZCfq8BkdiQqXjh5TpquBUxBUVi+lu1
         /l95Mzhy142sl0VmkrqcmVLgu4eKc4b64gtfJdyTYAImSFdqLGD7GU9DYPKNv4v/Ua1N
         eXsfJGgZnlmcM/ualqYygZOpCAMkon5wDKf1+KjHwDCCvcyRM/I1A6+CHPBEmD3S+Yhe
         CJYb2e0mR9mcBMuxGwKSmvfkJHBqi9FFhRqWzovhZfV8W9mAdr+BvBfOXH0tj4TFqzdP
         n5yWiC/xvJn5zRyPhTRdr6eSdFQReHM7fgSUPrt7zKxW/wn4hEO+F5pJdtUpadRXNWla
         0hMA==
X-Forwarded-Encrypted: i=1; AL+hErEgVUGPkJtjPHVYt2aIKZ1Nfv53dx4TtuJlWAL16tRoYeU0ERjpZptBNWL6ILMGTRJMOQCyFsmI8p8nKQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/drQg9JFZEhaHg10pp7wRKJ9I7Lf0tlGXXjGGT4SFSUCTsUYDJ
	IQCjRDkENe/9MXDqWjxdvi/etOO7qe3BpzNDoaQlc3HaZpEiy6srT7LU
X-Gm-Gg: AZFdTZcReW30P76AROMLxkv7VvgXoeBCEcendhvVNMak4BHy4g5gmZMxGC6FfheitoJ
	4MFxJvX0tP6o+a4K5c3PtkfLc9OyUJ5VT8F9Bpw1KFbY/jFHBpjEKUiMXaZ3nb8hs4Gse+yWyk6
	q53o0RP1m9wpEJdWlPtEi23I1aP4vk2ay3K/r0qWK9z0xJRWz3vLE54W0iWhBYTxVGk/0/uvfO3
	Leg8K+fThEF3GgwmFFHexYbX3c4PgzHnOHXFvpOtztAwWdWGowdUfSNG7t00f6078oXSOb4NWeS
	x9bkJNvn7jbY9py995iCzCDSo5rxp8nyFqsYNDvlBW1qJg066Xgll72azZAmYath8ewpzP/repd
	spCP8PjcL3JHFc5Wnk1Hs0FKVTrA8EZz4ub0pS68X9XmUqVXLcW5mgXAmNptnAitbvlM0hfAOJO
	Df0SZo4rokB/NKTLQdUzF1seEpOjR5giEn4p4Gc180nyFL6HgjLF9/Uh/nZnNv48C02iYfGa1K4
	6M7lk3WzqG8csnvKWTPNyFJ7joCNz5PD0sAzqjr0jQEbgbxFwXy/+VkuAXV2ifKeVgZYO3IRfY1
	nGPD5VKOZsQRrm1bgGMEF1Za9Jkgcr7AoKqQ73g67Jw+3c1OBBErWenh7rep1o4zA5JGt4N6pbj
	MUalTdkeqPAzI/EMybfJdwfhh96eV0kk=
X-Received: by 2002:a17:906:4ece:b0:c51:94f:f155 with SMTP id a640c23a62f3a-c513a811eccmr1903397466b.19.1795975668456;
        Sun, 29 Nov 2026 10:07:48 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:47 -0800 (PST)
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
Subject: [PATCH v2 05/15] media: tegra-video: vi: Build bitmap of formats compatible with CSI/VIP instead of source
Date: Sun, 29 Nov 2026 20:07:12 +0200
Message-ID: <20261129180722.142186-6-clamor95@gmail.com>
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

Tegra VI supports media bus formats that map to the same pixel format
entry (mostly YUV formats). This is required for supporting both CSI and
VIP. Since vidioc_enum_fmt_vid_cap() exposes pixel formats, it cannot
expose the same format for multiple media bus codes. Enumerate pixel
formats matching those supported by the attached CSI or VIP bridge.

Remove tegra_channel_set_subdev_active_fmt() so channel format
enumeration no longer depends on subdevice media bus enumeration during
graph completion.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 39 +------------------
 1 file changed, 2 insertions(+), 37 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index af66002541f0c..2a0ffdd3896f6 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -504,39 +504,6 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 	return 0;
 }
 
-static int tegra_channel_set_subdev_active_fmt(struct tegra_vi_channel *chan)
-{
-	int ret, index;
-	struct v4l2_subdev *subdev;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
-
-	/*
-	 * Initialize channel format to the sub-device active format if there
-	 * is corresponding match in the Tegra supported video formats.
-	 */
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, get_fmt, NULL, &fmt);
-	if (ret)
-		return ret;
-
-	index = tegra_get_format_idx_by_code(chan->vi, fmt.format.code, 0);
-	if (index < 0)
-		return -EINVAL;
-
-	chan->fmtinfo = &chan->vi->soc->video_formats[index];
-	v4l2_fill_pix_format(&chan->format, &fmt.format);
-	chan->format.pixelformat = chan->fmtinfo->fourcc;
-	chan->format.bytesperline = chan->format.width * chan->fmtinfo->bpp;
-	chan->format.sizeimage = chan->format.bytesperline *
-				 chan->format.height;
-	chan->vi->ops->vi_fmt_align(&chan->format, chan->fmtinfo->bpp);
-	tegra_channel_update_gangports(chan);
-
-	return 0;
-}
-
 static int
 tegra_channel_subscribe_event(struct v4l2_fh *fh,
 			      const struct v4l2_event_subscription *sub)
@@ -752,7 +719,7 @@ static int vi_fmts_bitmap_init(struct tegra_vi_channel *chan)
 	 * available media bus formats of sub-device and the pre-defined Tegra
 	 * supported video formats.
 	 */
-	subdev = tegra_channel_get_remote_source_subdev(chan);
+	subdev = tegra_channel_get_remote_bridge_subdev(chan);
 	while (1) {
 		ret = v4l2_subdev_call(subdev, pad, enum_mbus_code,
 				       NULL, &code);
@@ -786,9 +753,6 @@ static int vi_fmts_bitmap_init(struct tegra_vi_channel *chan)
 		bitmap_set(chan->fmts_bitmap, index, 1);
 	}
 
-	/* initialize channel format to the sub-device active format */
-	tegra_channel_set_subdev_active_fmt(chan);
-
 	return 0;
 }
 
@@ -838,6 +802,7 @@ static int tegra_channel_init(struct tegra_vi_channel *chan)
 	chan->format.bytesperline = TEGRA_DEF_WIDTH * chan->fmtinfo->bpp;
 	chan->format.sizeimage = chan->format.bytesperline * TEGRA_DEF_HEIGHT;
 	vi->ops->vi_fmt_align(&chan->format, chan->fmtinfo->bpp);
+	tegra_channel_update_gangports(chan);
 
 	ret = vi->ops->channel_host1x_syncpt_init(chan);
 	if (ret)
-- 
2.53.0

