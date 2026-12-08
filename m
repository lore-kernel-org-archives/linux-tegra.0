Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756845;
	b=IH/Zl/oLcRJPJ7CaArWKevPbTBMGmuWXQ7DGWWyo1X/6dfzexUbxeJr6KyCWd5eyD8Rh
	 SbrUcTu+uY+3m34I2RJt8d5EI0Cu2M2TrhzTjIWtruRUkFLM6aJu/FuWqTtAAhGp0v8dN
	 RXu1Uor9JoHw3bVscihjxmhDR3wv7GyeQNjSgJ5Xkwsa84qN/O5lIX+TaRbL5sjyuTrGC
	 jZb5mQZhzD22wulvsbWWeDSP76Anj8VCc7wxTYjlniRllGPItR8CCipzNPCV8szh8CZ+l
	 MloM9DUrHGVrUymQocQyxgVH/F5hCgidlrFfIihXoZ2K77OA81bCAc+sTi/aRXNnNFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lwumhSqp1qYTL5iNdoK1KD1cKe7y14oH9sALCo+Tv+I=;
	b=p03o+41TKrIvZ9V+Mc++oaKKr1kimh3O5z9EwQpkyg2nuejWZbYwGR9bKpm5ZlH/Ojz/
	 Hr3YOdZW6iAlOmjJqQtxa8j7lMhGro0Wtmx4eLijH4od0A7LflH4H5HP+mb86SDkr1bou
	 N/UDkIo2lOETP7Q3NQmYG58S5elKgN4epGJuuncYbtwDZjqeS//SrmnQz10QMWp+HPk0V
	 abqfrWt+7nNGyzzLbR9qeejBNTNAq4s0viCiT/r0phbhDiblF7imD1yjWIlELroxUEM0z
	 jE68Jynm4gtReke3Y1WJjjPK3KY/TgDfzdkZHtH4wLjL8LzMjzzc8yjsvnNwKP6IHIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SutcX2ri;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEA960A3806
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CEA960A3806
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SutcX2ri
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d28f75d62so8156866b.0
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756844; x=1797361644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lwumhSqp1qYTL5iNdoK1KD1cKe7y14oH9sALCo+Tv+I=;
        b=SutcX2rik9/XlHIk0WSQtjpt1t6okgRFJeWrEx7EaK2hCSiEUc6C1ktj7gV18eKKmP
         5RDGRImUTYdc0/ouL4zhbyAQnFKe3YfBjtaBOdqHIkWTRCLv7sMlfD2YFmuc6HukOg4R
         UzH2RyVT0C4Ui9GmgLRyfXCmiCHVxJZbYKEL8nQNqwzS1oOOdL6ucpkltsOAmYu36rb6
         rQSIJEH2pKYlTIPcGATIjb7X1NaOBdFPpONNIwf32KEmxZES3ANI7HSBdwiq7dLx/m/O
         4l5SwfdyM8HkAdtyTqrm0yy2awoCmEtCYZWh0f6UpmtgekmopNWTDaboSEU8IZq4TRgD
         o6Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756844; x=1797361644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lwumhSqp1qYTL5iNdoK1KD1cKe7y14oH9sALCo+Tv+I=;
        b=Qx1+RelQPcpIQfLg3d+KL9CWTLBhxMdxlKznRDF56nUXf/sY6Os40oTNcSHzXwyjbV
         s0yRraMKb/obQ3JeMidFoaIfflMpIod9uh4l8epTgBTaBTz3hHhDzPASngzY3uZlnUS3
         xGLxNksJojhEAbYBgmewcFecP+373hZg+wcvJy/NGfIZTIh9j9qC2CRKpTlK3InOFXrf
         x+8lU1iKnJ4A7f+jqaNoSCcxwzDr1LMSgBkHv0xGUir9JX3Dg5soVwVP3b8yuHRIQmBJ
         yW51/FwAQMCGW++nu9h68DjikvOChHQmMh89z5TXTG/yBC6TrM+d/0qVTmeZiLjcReDe
         LHCQ==
X-Forwarded-Encrypted: i=1; AL+hErGRtb7dqP2tcNhkoNvdciORNzOe/Kj/3UWMsgz+Bvp1es1tArzcl8pB+feVAUNDNXifLy+w1mn2Cx4zeg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8QJ9i5dmhW/nyWgKY9MOGv0x4tCg6Rfk5t5OGPOb9JUdu0nFbH
	zy+oJBKSYHyMAQkHVrbRz6wGNikEgh/atxTduLmr+Qh7soy1wqfifK83
X-Gm-Gg: AZFdTZcbqAQCh82oj/LraIFNc1RsX5NGVXf2m4JV6ABhSK+Y+cOt+oe/KXZOciW328K
	Nq9ii/wLFfT3wn7mVFRTiJI1I6A+rhnArgP4WbjZj1ytEhJDl0wA9TN3klmEq08RgDRp2O9cksZ
	khC0bFcLjP31T8TEG2MnrK4F6Ef9/YYL1ptf0UZNgN2i8eQYQaeZK1Wo1Kc5m4yTTxHDUsSE8nb
	kczjWmLBrmZ6ccZkF9GCVEc8N0xFQtebwbmWRVhlPqVklhXF6FReC47fJZFTya9Fwm7Rl2syuDK
	0kkgkqfUuD4xAYpzKmFPFThDyni/d5RkWaWF19Uxrk4wY6C3t7MQ8LyUw4qrqazxDGjBcMOJOaV
	o/WUtNNUYIhOayC8bdcXd5RSy5122fFLudvaWL7j+vdeLGQ0VLx2HBqgUHbnODepnwZgOiTXOkg
	2YWkRAEr296xkS15ezZ7TGnSPzXTSYXwAcwRf4SoyZfQiP7anDHrrmYXqS2+pfgSUT8vxtc+CiR
	NtBeKzoAzY4DVKpZatfXIrsiaop2G7suho59L9IHHULo3/Y5wv1AyLN1bwLI6JsGf5lcMxr6cWi
	2whApLinGjgtWbWecfNGOvO6S1xCpgPiE3qOMFwGvfxc2dFGZeEsXdLpQWnPwMyTWKPfDxYYCX8
	IIsUhHJ8w0g==
X-Received: by 2002:a17:907:60cc:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c55965d256cmr34405866b.42.1796756843614;
        Tue, 08 Dec 2026 11:07:23 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:23 -0800 (PST)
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
Subject: [PATCH v3 11/16] media: tegra-video: vi: Implement link_validate for video entity
Date: Tue,  8 Dec 2026 21:06:40 +0200
Message-ID: <20261208190645.69219-12-clamor95@gmail.com>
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

Add tegra_channel_link_validate() and attach it via
tegra_channel_media_ops to chan->video.entity.ops to verify that the
remote subdevice pad's active format (dimensions and media bus code)
matches the channel's configured format during media pipeline validation.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index f9bc328ff79ac..b8be1d1c4c47d 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -500,6 +500,46 @@ static int tegra_channel_s_input(struct file *file, void *priv,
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
@@ -780,6 +820,7 @@ static int tegra_channel_init(struct tegra_vi_channel *chan)
 		 dev_name(vi->dev), "output", chan->portnos[0]);
 	chan->video.vfl_type = VFL_TYPE_VIDEO;
 	chan->video.vfl_dir = VFL_DIR_RX;
+	chan->video.entity.ops = &tegra_channel_media_ops;
 	chan->video.ioctl_ops = &tegra_channel_ioctl_ops;
 	chan->video.ctrl_handler = &chan->ctrl_handler;
 	chan->video.lock = &chan->video_lock;
-- 
2.53.0

