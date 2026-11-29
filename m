Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975678;
	b=DkYcmSSMWo1sHLGRJ51N9A2vIIWbiq2u8wruFv8WcFRStlUcchf7iJ+RBhnDJtyqJiZs
	 0Ed/M8O2jsBafgW0otrOChZb9V8XDMjldhWvoCKouEmMUC/cpluS6tlgBqdGYetEYpZ1a
	 IHeHvMruu6DJodBrSVhryeRV6cXMG5lvNhXL4y0jZ7hRbnoT7qELWXd9QHnEhDavSnHCW
	 HyOv3S1hFcpCfGew4SXK1LRv+ptBtaPPERH0LWcbwsbXiE7WDCgd9HJGBPII3v0Cg0IW3
	 N2+jgZXoicsKuZplzwsGZF1DRI4RwhUdQiIaMoXoTX7RxBBOx1eW/6c2NinC+Stsr9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VafIBdiECvt9TG+MZRw3cX9Z/eRezMFY64B5/+3v94k=;
	b=TQAiS2OyAFQKPeqiCim6xQboe1gzAfmgcdtvCX6XAO/NQ+WKV1BWV0E5e0pznH+phjO2
	 ilIZUDSLAuJsSlXWVQ/eU1x8XfCZ+yJUGwTG0b+m8UNx6zYtB5Xqx3D8StjrvaSg8E9Oy
	 IxSjJCNOJaCPxcKRFbi+K94qLbD7r/rGoGimOG0BzVB2lPmW0qiL4D/WQ2IN2+4pRxKVF
	 ClZoEphy58XFuHgKRXh2afxI87AD3lVKGad2cQ5xuMTWt61yC8mFEC76iwDxjJqqnH9/D
	 jl/tLPIWIQE91822xreyk+tJ+eM/V/GcD9i8AJJQyQt92nIA5F6UBMfOij3BDo4PEmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GajSbS2p;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2B8606A68B
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 18:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2B8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GajSbS2p
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so10618238a12.2
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 10:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975676; x=1796580476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VafIBdiECvt9TG+MZRw3cX9Z/eRezMFY64B5/+3v94k=;
        b=GajSbS2p87GrsS7hKzMH3IXlKyHKPuzPb6tNBQX7eHwjk0mtbXEHYvi4gWuipdK93b
         aK8k6JjHX//PS99Wk2Sa49VWiP7mfAMnfdCi8HZA8EFW3MNOQiYmkC9nl6T78YURcM5Q
         OmATUQGp3s6zVb+REUjALvf084Sx80FUJOhmGtrWC8xTPpi04K5yGEB+x6d5okiZ3Wof
         zupSYbGJ4etynbz5ZWuovdJ4sM0pdjio9l0nzy3euD8xWLTG1SZkcP5yE+ex9/2ygONc
         x88jdEuw74AdANW9IZYp3oP8AcjcvzCl+TpsCAaQuwSK3WdgV68WkIdaIbfuTO5LaXqw
         hOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975676; x=1796580476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VafIBdiECvt9TG+MZRw3cX9Z/eRezMFY64B5/+3v94k=;
        b=Ti1Af7kdjTsvkrwyqGZXbhjGcoOOgKHKzup0k6/An9jb1fmywfWkp0Cv1WCXwj+JBq
         0oG+WoAojAnU5W4sJzIvw8aWrkVuu0pUYWz+hWnuGrYs7rv8R4BlihSmE7Ms2gllQPHV
         RfaO0PHsNMuNuSKYsSJwGPeJEb9vIP4cfAK1Q54faogm0EZ698kiKPzsTOEnSl5UGPqP
         uN+uy2nGXRCbiRe7VtwVtDFZRNyOwZpm0ySE4Vzv7BUB74ifoWXsrVupdDddzy6ADSnI
         d7rabqkSPiHrRh5ad8x6lx4u8NgbHJLMGRNMpMjSwB5I/+RVTSZvWB6W8U8Q40YlXOl/
         SYsA==
X-Forwarded-Encrypted: i=1; AL+hErFrNukHggALxcIWst+3CKxxGN9NGBdK9xbF6svSrumjgi+29x/ZkE9kCUsp6l5AwUtjti+0cyGevIoEPA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9cR3SLGeH2JtRezYHP7OKtF+u+pD+xdsJ8oqSqoqQBzC2hbueo
	pFBv7TvR2N6197KkHrUF+QM0UyFAheIqi3L9hChBJcfF8/YrGp6iQUl9
X-Gm-Gg: AZFdTZfMj55Sqw42YZFibhKyo4xYJOB2Lv/TFaoLDP4G7HRp49P1K1QsL/PvXPHq3Fz
	Sowz8vPXeL88OvGd8XtdFZP6brslyUlQ5u0um7pVRBiw6lkha4JX8Fy+qbPP/NUVq8pFM8+hH39
	Kffp8AfeDeAoHj3/pqm89SuYefcmBdrkYLiEYJ6p6AMZxaeSbbF6YyHeiB67iAg4adPLRf/m9Dw
	ur0owQUKFLbsKqIc+KfObSdJOMe0s9g6N4nHTTyP/IKt7OL5vX7gzXPkLykjTKrS0xdKyDA9Cs5
	Eptu19ZThh2lMYNxCsizv5XB77IwsjgpFwbSAvt0SgdVqjWL7Kz7pfdsUe0/yWywjFh2C5irov3
	UcUPfe65kX8QCWPa7spKvZ+B7rCh6pRmheW3RFKd+w3+0aBGDcmnOt4801C/v6QZ31UEYNT6d8g
	ztCX1g1eoyM7dXitLivl/L5+j4TxBbXjRJftS9gYbt2XnCwdoCikhKMt5LTOUzVTvOyF1BoTcJf
	Ik6AA38JMQdlvAxPb5EGZAmvvhDanRx3hEMIZLluJ6zKaeFpShMYzXssDPUbzdsg3OBCv9RR3xI
	8V+CStnCXJsx6GujlE9D2K7MfpRYE8bcoJfYjCNebyf7PDQ1ASY0fji9n4eQIUMZ1RcAoULYcyH
	/1hN5hrAA8A==
X-Received: by 2002:a17:907:c07:b0:c50:c04d:cbb3 with SMTP id a640c23a62f3a-c516adc890cmr1889930466b.0.1795975676308;
        Sun, 29 Nov 2026 10:07:56 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:55 -0800 (PST)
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
Subject: [PATCH v2 10/15] media: tegra-video: vi: Implement link_validate for video entity
Date: Sun, 29 Nov 2026 20:07:17 +0200
Message-ID: <20261129180722.142186-11-clamor95@gmail.com>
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

Add tegra_channel_link_validate() and attach it via
tegra_channel_media_ops to chan->video.entity.ops to verify that the
remote subdevice pad's active format (dimensions and media bus code)
matches the channel's configured format during media pipeline validation.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index c292443783b14..f9d50d7571e10 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -485,6 +485,46 @@ static int tegra_channel_s_input(struct file *file, void *priv,
 	return 0;
 }
 
+static int tegra_channel_link_validate(struct media_link *link)
+{
+	struct video_device *video =
+		media_entity_to_video_device(link->sink->entity);
+	struct v4l2_subdev *subdev =
+		media_entity_to_v4l2_subdev(link->source->entity);
+	struct tegra_vi_channel *chan = video_get_drvdata(video);
+	struct v4l2_subdev_format fmt = {
+		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
+		.pad = link->source->index,
+	};
+	int ret;
+
+	if (!chan->fmtinfo)
+		return -EPIPE;
+
+	ret = v4l2_subdev_call(subdev, pad, get_fmt, NULL, &fmt);
+	if (ret)
+		return ret;
+
+	if (fmt.format.height != chan->format.height ||
+	    fmt.format.width != chan->format.width ||
+	    fmt.format.code != chan->fmtinfo->code) {
+		dev_dbg(chan->vi->dev,
+			"link '%s':%u -> '%s':%u not valid: 0x%04x/%ux%u != 0x%04x/%ux%u\n",
+			link->source->entity->name, link->source->index,
+			link->sink->entity->name, link->sink->index,
+			fmt.format.code, fmt.format.width, fmt.format.height,
+			chan->fmtinfo->code, chan->format.width,
+			chan->format.height);
+		return -EPIPE;
+	}
+
+	return 0;
+}
+
+static const struct media_entity_operations tegra_channel_media_ops = {
+	.link_validate = tegra_channel_link_validate,
+};
+
 static const struct v4l2_ioctl_ops tegra_channel_ioctl_ops = {
 	.vidioc_querycap		= tegra_channel_querycap,
 	.vidioc_enum_framesizes		= tegra_channel_enum_framesizes,
@@ -764,6 +804,7 @@ static int tegra_channel_init(struct tegra_vi_channel *chan)
 		 dev_name(vi->dev), "output", chan->portnos[0]);
 	chan->video.vfl_type = VFL_TYPE_VIDEO;
 	chan->video.vfl_dir = VFL_DIR_RX;
+	chan->video.entity.ops = &tegra_channel_media_ops;
 	chan->video.ioctl_ops = &tegra_channel_ioctl_ops;
 	chan->video.ctrl_handler = &chan->ctrl_handler;
 	chan->video.lock = &chan->video_lock;
-- 
2.53.0

