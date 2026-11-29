Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975687;
	b=X5GMl+bGgy8fshb3Ap3Op1aDuPGfjZI+CVHablbOa/heMj0Cvdh8dCjwWZs5TOHDZQR7
	 H4J3Za2snd1WO0FmgvbUFU3xUF1IsQU5w30BhxZiFIxjeIH8nd9TJ5of8wiASkgK12hZq
	 mHHrDkbLD9iBdfV1P1i6AeVrEOjk/m+OpTPFt6qcEWVnYBS0kSJn7N9bAKspsjv8tkTOg
	 QhwjpcYj755KTa2ogsACrtmuNnzWrYKtva9XYywvJVhJnuQODhCc9TxncB9mTX14jiGKG
	 16szOqTqc9PpCa2NIiEJUslYvcleJGaBFVjlxO39e/Ii+LMM/N1ziUDpXWE34h7m24Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nfSTV7Qg6+YKNRSA7wp5ORSmxwIgTJtrGYFqpQ+OR1w=;
	b=j2npRUS19REblavQ47yHoLWUapRiKHdUA2m8f8Ki04kbP2h3FRV1a7xf/uHV9LHGBd13
	 U+rEcxZQbJ/GDBW0QvPJMSoj/6fh7SjX4msGJ8d9mUJlfDvhqou3w6rJCNS1FUWzMNY3Z
	 XWkF00kkEefgmur9spTS5rxfeQ5VHWiv2pvSf7vk6w/+3vkU1Amrvl6vehC0jFkYUUW9m
	 R9Yh7KUEN86+VM6XM9+ci0I+qXj+5oyYa8n9wQBq3ekNe8Sq8ra8Z98iKrfR8fVIVynNf
	 VF7UnJYekxal9uBeXHYpaxyoDDLItowpBj0MK4INfD/IhlqQsPVxymBW+cqHTVy5hFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ir1NEkAq;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E705C60A260F
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 18:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E705C60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ir1NEkAq
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4395d31228so1656744466b.1
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 10:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975685; x=1796580485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfSTV7Qg6+YKNRSA7wp5ORSmxwIgTJtrGYFqpQ+OR1w=;
        b=ir1NEkAq8YV1fghsP/89ToiYQ+jg3Fxs0US7xjw+sAAj+DiOnqTJb7WBQnmcbMfltf
         V3Gzo//uTmDrdfdtXYNP9yeyZXs23mpUdX/zl8DY3i9EGe5+ClPHxVw7fOGOV9+9sVg3
         94JzC6jJlchtFY/D2dYP0anoPDv0XOabQ9dwCwIyGLCUQwjGCSZwh8hd6mXEYohP8TXi
         /bwOJQBvLQ0Enp9w5I85oOJociM5IBW566V+8R4ONIdfUN0mUqCmzkYoxCtUW+Qj1l1n
         BTWwtqAAJusUQ9MHQH9GkSIbpRFkqiaeUgNvhNzoRa3s8WKqGhKUo+Y8yTwChUrowSV3
         ylNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975685; x=1796580485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nfSTV7Qg6+YKNRSA7wp5ORSmxwIgTJtrGYFqpQ+OR1w=;
        b=QvzG+MedZKXPLsdXH8mY8aD1D57O3vaxs9bnASPZbWOxyUDYB01BiXheOzz1dCxm11
         KQmIxV5mi+0CgALKqB0ffljmtOK89npnBLn8TSPqgHZ6aBh2a1l2QUb7tAoYEphDUViT
         9P1nHTCEBVFypRIVFRcyLlYmQbo80t6QixNdlLW04ZYYoCff1rsnLjM/HL2AaI/LcQGV
         HzbDChtq5tz+S/jN4VXVgBq5qKG6PPVWObWCoJC4Wvi5NHkE3lGqN+OP9khhzkpvy9H+
         OHs7Mq3w/Enxko7BJ8JlsI0scWM7Ew4mSWuBlEf1CxHTBsl/hNIsx6b1MkM9pfwkQKhB
         kKjQ==
X-Forwarded-Encrypted: i=1; AL+hErGchke+9XkAzPQlDF4HgqTYbhWBr+NpuRt711cK7aUu4hSn7XXmfHdnS6jiTavxhMhUmVqdcXL/Rvy8Yw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+hibncVz+QZof9dsstorMs9gU/ZW3sQaUKphda/XglcqawhUan
	UwqIKwuS6qH2IhWCH2mfEg7rzY8qP9idTnJ/0uYrbYUWjnzEjhcikXaf
X-Gm-Gg: AZFdTZcwdSx9Up5xJR8lf9+Yf9K9gWU12kkDL0vDsdL4o42nGFnx5ZS7RHkDKa5oPmA
	I4Rhd6alxmWZ4/UOiqtLG3GyNLl11+WbMPBxR7awn4f/Wah+U3pT8UQqAPiR2BoZ3OLfGX6yKki
	1MLDCWaNkBBQRVOO/Ihuhl/alSnLjKp+n5VCqTEhJv5cRZWnHByjUtcdsGc2KohUGm23n+m/bYg
	RvA81YayRzZumv8zaSU+QDezJyt9WCfVZoSwzpKZEeWVaLo84T0YtdbWywoXfkv1YjvgmzjZVvA
	8l+4h+g+nqplBzvGAAri/jF5MBpXxh4jQV9t+g0QU/OvG/NvqtmSx/6hYBxLEnLe1ZkG99uhdi8
	ke54kMXC9qcOWjYpQTloJISKeJ72X2FryOQYxaz1gI0xN3iOl7UuuFAsx7W+7f7ejIq6Cr9e7IR
	h2ukgDHYGai9FCJT9xdoDjzeFOv9nw2RtZXpCTa2XLqiR1hE38DJSq4CzQ9KZm9pxWbTdigDPpP
	9ECl2hFmzA5NpIBxLrV4XlSPYw00jmVZNfbVQOPN2xMc2IDtAqA3h4dxACCSEJDwuse0hB91J0a
	SCq6aSWahokkiDz38Lxwkl2SUgJ0hH+D6utStjalUX8qvCB0/yaEl3Oivn9VhwJItEfIFbzdsCW
	D5oiYXiNv7g==
X-Received: by 2002:a17:906:9555:b0:c50:52b5:e17 with SMTP id a640c23a62f3a-c513a5e1d53mr2090792966b.13.1795975685227;
        Sun, 29 Nov 2026 10:08:05 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.08.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:08:04 -0800 (PST)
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
Subject: [PATCH v2 15/15] media: tegra-video: vip: Add pad and media operations for VIP
Date: Sun, 29 Nov 2026 20:07:22 +0200
Message-ID: <20261129180722.142186-16-clamor95@gmail.com>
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

Implement pad format enumeration, format negotiation clamped to SoC
limits via vi_fmt_align(), and v4l2_subdev_link_validate() for VIP bridge
channels.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vip.c   | 93 ++++++++++++++++++-
 1 file changed, 92 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vip.c b/drivers/media/platform/nvidia/tegra-video/vip.c
index 040776775aacc..bc925633b5890 100644
--- a/drivers/media/platform/nvidia/tegra-video/vip.c
+++ b/drivers/media/platform/nvidia/tegra-video/vip.c
@@ -21,6 +21,14 @@
 #include "vip.h"
 #include "video.h"
 
+static const u32 tegra_vip_mbus_formats[] = {
+	/* YUV422 */
+	MEDIA_BUS_FMT_UYVY8_2X8,
+	MEDIA_BUS_FMT_VYUY8_2X8,
+	MEDIA_BUS_FMT_YUYV8_2X8,
+	MEDIA_BUS_FMT_YVYU8_2X8,
+};
+
 static inline struct tegra_vip *host1x_client_to_vip(struct host1x_client *client)
 {
 	return container_of(client, struct tegra_vip, client);
@@ -36,6 +44,77 @@ static inline struct tegra_vip *vip_channel_to_vip(struct tegra_vip_channel *cha
 	return container_of(chan, struct tegra_vip, chan);
 }
 
+static u32 tegra_vip_get_format_code(u32 code)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(tegra_vip_mbus_formats); i++)
+		if (tegra_vip_mbus_formats[i] == code)
+			break;
+
+	if (i >= ARRAY_SIZE(tegra_vip_mbus_formats))
+		i = 0;
+
+	return tegra_vip_mbus_formats[i];
+}
+
+static int tegra_vip_enum_bus_code(struct v4l2_subdev *subdev,
+				   struct v4l2_subdev_state *state,
+				   struct v4l2_subdev_mbus_code_enum *code)
+{
+	const struct v4l2_mbus_framefmt *sink_fmt;
+
+	if (code->pad == TEGRA_VIP_PAD_SINK) {
+		if (code->index >= ARRAY_SIZE(tegra_vip_mbus_formats))
+			return -EINVAL;
+
+		code->code = tegra_vip_mbus_formats[code->index];
+	} else {
+		if (code->index > 0)
+			return -EINVAL;
+
+		sink_fmt = v4l2_subdev_state_get_format(state,
+							TEGRA_VIP_PAD_SINK);
+		code->code = sink_fmt->code;
+	}
+
+	return 0;
+}
+
+static int tegra_vip_set_format(struct v4l2_subdev *subdev,
+				const struct v4l2_subdev_client_info *ci,
+				struct v4l2_subdev_state *state,
+				struct v4l2_subdev_format *format)
+{
+	struct tegra_vi_channel *chan = v4l2_get_subdev_hostdata(subdev);
+	struct v4l2_mbus_framefmt *mbus_fmt = &format->format;
+	struct v4l2_mbus_framefmt *sink_fmt, *src_fmt;
+	struct tegra_vi *vi = chan->vi;
+	const struct v4l2_frmsize_stepwise *stepwise = vi->soc->framesize;
+
+	/* The format on the source pad always matches the sink pad */
+	if (format->pad == TEGRA_VIP_PAD_SOURCE)
+		return v4l2_subdev_get_fmt(subdev, state, format);
+
+	sink_fmt = v4l2_subdev_state_get_format(state, TEGRA_VIP_PAD_SINK);
+	src_fmt = v4l2_subdev_state_get_format(state, TEGRA_VIP_PAD_SOURCE);
+	if (!sink_fmt || !src_fmt)
+		return -EINVAL;
+
+	mbus_fmt->code = tegra_vip_get_format_code(mbus_fmt->code);
+	mbus_fmt->field = V4L2_FIELD_NONE;
+
+	mbus_fmt->width = clamp_t(u32, mbus_fmt->width, stepwise->min_width,
+				  stepwise->max_width);
+	mbus_fmt->height = clamp_t(u32, mbus_fmt->height, stepwise->min_height,
+				   stepwise->max_height);
+
+	*sink_fmt = *mbus_fmt;
+	*src_fmt = *mbus_fmt;
+
+	return 0;
+}
+
 /* Find the previous subdev in the pipeline (i.e. the one connected to our sink pad) */
 static struct v4l2_subdev *tegra_vip_channel_get_prev_subdev(struct tegra_vip_channel *chan)
 {
@@ -104,8 +183,19 @@ static const struct v4l2_subdev_video_ops tegra_vip_video_ops = {
 	.s_stream = tegra_vip_s_stream,
 };
 
+static const struct v4l2_subdev_pad_ops tegra_vip_pad_ops = {
+	.enum_mbus_code = tegra_vip_enum_bus_code,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = tegra_vip_set_format,
+};
+
 static const struct v4l2_subdev_ops tegra_vip_ops = {
-	.video  = &tegra_vip_video_ops,
+	.video = &tegra_vip_video_ops,
+	.pad = &tegra_vip_pad_ops,
+};
+
+static const struct media_entity_operations tegra_vip_media_ops = {
+	.link_validate = v4l2_subdev_link_validate,
 };
 
 static int tegra_vip_channel_of_parse(struct tegra_vip *vip)
@@ -165,6 +255,7 @@ static int tegra_vip_channel_init(struct tegra_vip *vip)
 	v4l2_set_subdevdata(subdev, &vip->chan);
 	subdev->fwnode = of_fwnode_handle(vip->chan.of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->entity.ops = &tegra_vip_media_ops;
 	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	err = media_entity_pads_init(&subdev->entity, TEGRA_VIP_PADS_NUM, vip->chan.pads);
-- 
2.53.0

