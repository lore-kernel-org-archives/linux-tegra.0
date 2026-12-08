Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756852;
	b=rqxn1dYGAIU4LB1/IepiT1OiYZ6R6LrWhENKuvoRcFQnLQUfMap3znR5o7VxQLD+eeLE
	 nbK+DbNepZW9HaPLE5185hEMFSOHSJMExRamabGd0zmn1lHt20r81X9JiaL4koVHXOykZ
	 7hmfTvfl2vEHifthn9kb2UddoIA3md/DOXn2u40k4C/eR62EMBZjJdsjQVk1pS46TVrZg
	 bCb6OMDOPJy+QWchYfhtfTOY43MAiwAO5uWJmgjle/kKRhJOBpaOhung5fmrm8AAu/PC0
	 k797Rp1jq/CnpyCfP0+Y75EI4vHVZB+XF93bWyVLF8exB5hDT7FIzbx2KGzf+oZSrZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TD0E6fUOZZ13OjMPNgtpOnqeVrYSrptZUPxVVkZzKFc=;
	b=mVXVvEcSMP3Ss7gCsRWKlWlL7rdgPabNjSN/pAZ93kG6oNzVJLlEh7t7zm1PM1r9dsBI
	 Q2jUyzlhVbwvnNNoW/u2GItArxLpLRzx9UAw2dmpLSZVeD0qODQ48pifxy2cic3rFn0jR
	 anxd/gh9hExPPpU2jv6+JwOtIY6aSkXE4scjw00SQAT2TDS8YF54s1VEYCOANWz2a5fPu
	 chLk5+Ifj+JzHeW75IQTIhY1g5nTxwOI3N/z/uEt9kuZxaPvs2HRk7aB8PmeZhjHaiYFJ
	 IMHXhxhzFV1iPQrHBFnFHZZkmmTGOMWRwZY1CNfFsOqSHrrnYnBViIgjG2xZ7KLm34w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DZz/M8Ry";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66E960A5BEA
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D66E960A5BEA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZz/M8Ry
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5552e47aa3so7070666b.3
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756850; x=1797361650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TD0E6fUOZZ13OjMPNgtpOnqeVrYSrptZUPxVVkZzKFc=;
        b=DZz/M8RykY+6vVVm0A9kAsKsMRA2qBp74NGBE2M4Lir32wj7uU47DjUC8CMNd3Lbj3
         +3Tr/FFfEDbaxFx18cGLVE8Fnz8xf+5zepP4gu6ELtuc9gzsx1aTKesX05hb0t958WvV
         s4bcuhPM0hXKCBbXaJzVRpM3rgSdcQIm7m4Xh0MUOPyifMZI3+2lTKvygruRHwkyn7sj
         R+81qVnbbsf5BrtnwKuFNsjd6BEv1ebqhLxqMyy83jY26KoypT/zgT1v/TXAvbCYe3LX
         TnBIGqf0M7nHYUAvJTS28vImZ4kzjt/K5zrPYIeP89Riix/RI0DM+xbIaORmup/D+tii
         Ob3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756850; x=1797361650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TD0E6fUOZZ13OjMPNgtpOnqeVrYSrptZUPxVVkZzKFc=;
        b=uIUlegzNwULqwjzgwtTc4Fg/WbcDRKZS5ityl6LcFeCiHCRKEoxRFuCnPkm6pdhSl8
         WqFf4MrNV1festfjpomBnCpUMpY4cQSjiKxBM5/UkAjDdGDrSDI9WOs3lGQoTHSDYkld
         oSBm08+f7gQsC6HF7x4azD3/NT+ShGn1ui+3QKSNiZR0HWIgiiwi8tZLriADSzEeKF7U
         r8FVIkIFu8iGAdy8O6cea7p15wPHvE5JKg0mJwzvs1P8A+AheNGy/ZcaK4jqfCA/ehJ3
         Oso952AUCqwsfjFaBIUwZ4OAoeASeRrcS/56Ni9ADXBs+rebbNa8vZfzJ6Vp7TL47afB
         dypA==
X-Forwarded-Encrypted: i=1; AL+hErF6Nl0fPIBgRWw44gPMapc/Ky7DqKIJJYJu+444hU2v5Ysr2PGH05ktVnLW4RAAMyuLS8rSg4AKt5WxKg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+9TwwA5Kmg5c79G3hC+TeUb/lupZgIcs0iW1ZoT+iYqQIhq+sM
	q9nN9E+U/Q1+iAxAPmLVtkAEdUJp1R6Js3NJyztYTiS7juhZMbqrY/Tp
X-Gm-Gg: AZFdTZd0nO3DV5Vo5puQ635kq/mhCqES/hqueayn91k7AaiJ0CFJ7PGv0v8iCD5ad2O
	elxY1pwV3uUUwA8UN6KybH+YXXUVVpxWpVVAPnzGE709g68Ozfe3RVENe62Qq7/4LfpJjLDyYaK
	kpJqGyGvhxFBcmSTqhMOwUI+rwDX6Tw114qIiy+s8tS6blQtHNGeWVBOPRaw0KzD5QTpihEwgjx
	+M4UuoZm/V5m+YJlbgTZZd+/B+whPsxsz4c0Nw1rozWb5iOBEaFp/AWuh03Lpoeh5kV0Uo4AMcL
	L1CBq4BVxHNH5Vd3Bq8AAmIK+AusmnC6SeZhes+Njl2eA3RTApAfNlK6+KX6JKwLHN+bCWhJh3c
	MpkKXqXbjwwG3pVl0SNJuFhkMYYkGstB9OZnlOq7p4XB0e/pau1wV2My91CxsDFLErOqFSbyidp
	aV3ZPEfwKamCkenKywhARc3Wo//8Md8Cfcbm2Skh/qzdvA2VFhM0bbnjmc8gk0FI1ixDCa/SSU5
	UIBUKeozokqRrQSF79a4RuFhufYVDq8IUyMt9R8lvbH29dHceNoHkx/NNisRxsTyLGFh3yIKLRC
	la6lySGm8tWGSWiZl51ZvfPIAxvCz16xTzfRbjCSgb/zC4U0qHpZRVdKiftCVRzK5TCDr9Swgqk
	iI1f7qIUdLH6decSn2RoH1SSlOqZGRmQ=
X-Received: by 2002:a17:907:3d44:b0:c44:9a32:b27 with SMTP id a640c23a62f3a-c55962ce017mr31621466b.25.1796756850418;
        Tue, 08 Dec 2026 11:07:30 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:29 -0800 (PST)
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
Subject: [PATCH v3 16/16] media: tegra-video: vip: Add pad and media operations for VIP
Date: Tue,  8 Dec 2026 21:06:45 +0200
Message-ID: <20261208190645.69219-17-clamor95@gmail.com>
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

Implement pad format enumeration, format negotiation clamped to SoC
limits via vi_fmt_align(), and v4l2_subdev_link_validate() for VIP bridge
channels.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vip.c   | 105 +++++++++++++++++-
 1 file changed, 104 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vip.c b/drivers/media/platform/nvidia/tegra-video/vip.c
index 040776775aacc..27001a8e01ded 100644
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
@@ -36,6 +44,80 @@ static inline struct tegra_vip *vip_channel_to_vip(struct tegra_vip_channel *cha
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
+	const struct v4l2_frmsize_stepwise *stepwise;
+
+	if (!chan)
+		return -EINVAL;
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
+	stepwise = chan->vi->soc->framesize;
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
@@ -104,8 +186,19 @@ static const struct v4l2_subdev_video_ops tegra_vip_video_ops = {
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
@@ -165,12 +258,21 @@ static int tegra_vip_channel_init(struct tegra_vip *vip)
 	v4l2_set_subdevdata(subdev, &vip->chan);
 	subdev->fwnode = of_fwnode_handle(vip->chan.of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->entity.ops = &tegra_vip_media_ops;
 	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	err = media_entity_pads_init(&subdev->entity, TEGRA_VIP_PADS_NUM, vip->chan.pads);
 	if (err)
 		return dev_err_probe(vip->dev, err, "failed to initialize media entity\n");
 
+	err = v4l2_subdev_init_finalize(subdev);
+	if (err < 0) {
+		subdev->dev = NULL;
+		media_entity_cleanup(&subdev->entity);
+		return dev_err_probe(vip->dev, err,
+				     "failed to initialize subdev state\n");
+	}
+
 	err = v4l2_async_register_subdev(subdev);
 	if (err) {
 		dev_err_probe(vip->dev, err, "failed to register subdev\n");
@@ -210,6 +312,7 @@ static int tegra_vip_exit(struct host1x_client *client)
 	struct v4l2_subdev *subdev = &vip->chan.subdev;
 
 	v4l2_async_unregister_subdev(subdev);
+	v4l2_subdev_cleanup(subdev);
 	media_entity_cleanup(&subdev->entity);
 	of_node_put(vip->chan.of_node);
 
-- 
2.53.0

