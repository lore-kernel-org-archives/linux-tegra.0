Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756844;
	b=jsD84p/LSU49JBZ8/MFXGu0l9tHPs5HEbUMNHzo+wJQDiqjQAglLCrgbMcpy2D+JE6+t
	 1RCPVSCuhHF5eZMhu5FlflBSxF60lFHFrdKZq+d+OMTrVFMaZdNH2Qrn5isxx984iLeWQ
	 aHbfbxl5i/+R73qClIx8lNt5Cbp/Fox1FHbBNx3T7wmTtF2WjvwpBp5rEJpxIixO+q/OA
	 vwWt7FKXOA3+f3fZQlL/m0L2cyH0/UOeJ569iZNwfJuKs/gc0AcGZ4SNzDwQY9GgQ4N+1
	 vRcoNc4IcNEXC+Wpp2sv84T3hrB214o2gQgBQLtgf/273JzMTI5yodGesvUtBtgGOCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bm5s2Qh0azZOduwkclsgDpRsuANA9PNBm7jI0Yrh7/E=;
	b=0P6RXpCLUqdrZStkfDZuVvhqFGB73mHLFBM7+EjDqTduxcb4e3odX5imAwRVtwzlhfYt
	 NLbkjwffFma/n2JBL5ewQxMcX2Y79JHteTBwCnIsDxuPExcNnXlIxusP+/vMOujhhjx4k
	 u/YOoXk1pvmtljGK086Ssk0ERZfvLm7Ixshkspc1jNCM53OgAozzfazvbrk6JBliOdwcp
	 MBIQMu6xhjgFGnKGf0+CyxUNSS41NV7HMR29R9nwMwkWrw3vOlNHELMyhc4TE927vfumL
	 AssmiVLC0pRHqNZ7Ye6B/OOYgtKWolGXdCFypp+KIM/AmrjoWmtD1I2Hvl0fRRFvzAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHHX1BT9;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAF560A262B
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CAF560A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHHX1BT9
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c554de631e7so7357266b.2
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756842; x=1797361642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bm5s2Qh0azZOduwkclsgDpRsuANA9PNBm7jI0Yrh7/E=;
        b=ZHHX1BT93jOCfdMstTrTuQo4KZEt0uhTDQ3jhaWjlY8oerCTVuBCkU2po/H+S4ZspP
         OvP7bgvQmWHBIwCLrMNqmRv2hO5WP5JFLfHyNFf9xOVuE6zrQ3VEW0kIsGTV8R5IwWie
         CyM3/nUzo61HIM7iyfK1MptWSlKwDes5QwaX9/B6+OA3RulQJk9oFEBaqd5jf4y7yF/U
         fmj4qBYr95lQV0o8ZV2vkbbo9zgJVDRir7hPoeazmC9yCsDsNOd0yCYeggrNakpMxRtl
         3sK8aSI9HwFnzmFnfWz9DFrRnQnAVrlHTXyqD2+WoyIUba82eqfnGIu7cEMLC4ClZ7k/
         JD9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756842; x=1797361642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bm5s2Qh0azZOduwkclsgDpRsuANA9PNBm7jI0Yrh7/E=;
        b=1Rj0Ag5p6d1533OiuN/KIHJVqgprnMRTtt6e6YFgbdfaewpB3eLQ0rHplr24d5TSRi
         kSiYgQw2co0T39rjKGM47kkaJ5UbV6XJQDqVS8Vq1QBUXnaeVwTN7im4rmv0HRwnUaT5
         DTtiS3VNupjmhUiKnhBK48YvgE0495Vhj/vlpcctLacD7Zy+ZKG+r5eKi8TyLxzj6j+a
         +9tNi88kPvDehg5cEgmp5Y1kAg/fHpcCoecN0CpyuxQkz2KPYOC5Xcl90eLifK/rCFNF
         nOVtiJeO1eLZQ3RuEXbPsdm0vj0yytbcB8q1bjdWq/WIzYaHOhlTK+81rGZtDsCLsS4f
         SZ7w==
X-Forwarded-Encrypted: i=1; AL+hErFiTmScMKHeHMddSU7cWHXE4aTfIs3uLEfQz9Hv9LPI5Eesdl+IT0h8o6MgxRDw5EDhJM2JiaAthcSUwg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9oTnavBYxUKZ1k2uZ8kJ8yB0hD+dFwzMWSFvbu2Zp91rcJIyGO
	Nl7tDoRhM0wq2PhdrKl9B6DfdAuSwzu7y840jFg/pgaWjZxUwrjFmjXUR6rzJw==
X-Gm-Gg: AZFdTZfpClHZup6b/2hiVF/yyTrmuJWgmZbQdrKhcs6NLe6BwWESb4LQygjVFPamP63
	UoQXaS+zg+C1Bazgo7OaeATeveV9s9Y+DsYf+3yhNi6G1JkjTb0pqzWOX2XvKz2OgH/y9u3sX8g
	K5Z4YSpoWHyvnTrkNuit4/QEU34CvL/TyTIDJXx8UWPD4W7aeCSml3a3YEdTkELaZFS4szIzctM
	2d6wJ+T6wy3xlR8Oi9QLK+IfQO/1jUgvxwMm+lUfx2kJoSnFtjMppLFenq9WA3kz1VDsIZE1pS2
	0xR9Vrf1pkBBYz/y324JIUVlN/5Yi7V9Ec3K6P1Oc1aXc9a+FUeEcCSRLu1hbeQ2xOfYD7NcfTZ
	75w3Ge45SOnF7hF1EKhG3kqRcW+YN5YwvupuEP1ZvctuohNCG6wygMYJPoYnqAWncvZP25lg3k9
	bCYhXV69Pbu8CMOJ8j/Cw/pTSQMsqKfvV2i7k1lrbAnhebuP27loQ2xDbR3nMOjDITbqqLvFN/t
	jtAxnoLTu+WcS+nHmDVHS04+VYQxYGvAdTZ/Td0+XYkmLQyf+wBaKayXRl+7Fn7UgO99WtJLiod
	Uzeu5+aAn67W8oAqZyAyEcThUOBsOWpuwwFMSC8kwJ52tZduYmIhdCcBx8vuqmVPWmAv7U3ouU6
	msku4Ztpfbw==
X-Received: by 2002:a17:906:9d0e:b0:c51:2064:1958 with SMTP id a640c23a62f3a-c5595cf1597mr38903066b.2.1796756842279;
        Tue, 08 Dec 2026 11:07:22 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:21 -0800 (PST)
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
Subject: [PATCH v3 10/16] media: tegra-video: vi: Configure capture format locally without subdev calls
Date: Tue,  8 Dec 2026 21:06:39 +0200
Message-ID: <20261208190645.69219-11-clamor95@gmail.com>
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

Simplify __tegra_channel_try_format() and tegra_channel_set_format() to
validate, align, and store the capture pixel format locally on the video
channel instead of querying or setting formats on the remote subdevice
and allocating temporary subdev state.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 90 +++----------------
 1 file changed, 12 insertions(+), 78 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index cc5904a577caa..f9bc328ff79ac 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -366,37 +366,11 @@ static int tegra_channel_get_format(struct file *file, void *fh,
 }
 
 static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
-				      struct v4l2_pix_format *pix)
+				      struct v4l2_pix_format *pix,
+				      const struct tegra_video_format **tfmtinfo)
 {
 	const struct tegra_video_format *fmtinfo;
-	static struct lock_class_key key;
-	struct v4l2_subdev *subdev;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_TRY,
-	};
-	struct v4l2_subdev_state *sd_state;
-	struct v4l2_subdev_frame_size_enum fse = {
-		.which = V4L2_SUBDEV_FORMAT_TRY,
-	};
-	struct v4l2_subdev_selection sdsel = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-		.target = V4L2_SEL_TGT_CROP_BOUNDS,
-	};
-	struct v4l2_rect *try_crop;
-	int ret = 0;
-
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	if (!subdev)
-		return -ENODEV;
 
-	/*
-	 * FIXME: Drop this call, drivers are not supposed to use
-	 * __v4l2_subdev_state_alloc().
-	 */
-	sd_state = __v4l2_subdev_state_alloc(subdev, "tegra:state->lock",
-					     &key);
-	if (IS_ERR(sd_state))
-		return PTR_ERR(sd_state);
 	/*
 	 * Retrieve the format information and if requested format isn't
 	 * supported, keep the current format. If current format is not
@@ -423,42 +397,18 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 		}
 	}
 
-	pix->field = V4L2_FIELD_NONE;
-	fmt.pad = 0;
-	v4l2_fill_mbus_format(&fmt.format, pix, fmtinfo->code);
+	if (tfmtinfo)
+		*tfmtinfo = fmtinfo;
 
-	/*
-	 * Attempt to obtain the format size from subdev.
-	 * If not available, try to get crop boundary from subdev.
-	 */
-	try_crop = v4l2_subdev_state_get_crop(sd_state, 0);
-	fse.code = fmtinfo->code;
-	ret = v4l2_subdev_call(subdev, pad, enum_frame_size, sd_state, &fse);
-	if (ret) {
-		if (!v4l2_subdev_has_op(subdev, pad, get_selection) ||
-		    v4l2_subdev_call(subdev, pad, get_selection, NULL, NULL, &sdsel)) {
-			try_crop->width = 0;
-			try_crop->height = 0;
-		} else {
-			try_crop->width = sdsel.r.width;
-			try_crop->height = sdsel.r.height;
-		}
-	} else {
-		try_crop->width = fse.max_width;
-		try_crop->height = fse.max_height;
-	}
-
-	ret = v4l2_subdev_call(subdev, pad, set_fmt, NULL, sd_state, &fmt);
-	if (ret < 0)
-		goto out_free;
+	pix->field = V4L2_FIELD_NONE;
+	pix->colorspace = chan->format.colorspace;
+	pix->xfer_func = V4L2_XFER_FUNC_DEFAULT;
+	pix->ycbcr_enc = V4L2_YCBCR_ENC_DEFAULT;
+	pix->quantization = V4L2_QUANTIZATION_DEFAULT;
 
-	v4l2_fill_pix_format(pix, &fmt.format);
 	chan->vi->ops->vi_fmt_align(pix, fmtinfo->bpp);
 
-out_free:
-	__v4l2_subdev_state_free(sd_state);
-
-	return ret;
+	return 0;
 }
 
 static int tegra_channel_try_format(struct file *file, void *fh,
@@ -466,7 +416,7 @@ static int tegra_channel_try_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 
-	return __tegra_channel_try_format(chan, &format->fmt.pix);
+	return __tegra_channel_try_format(chan, &format->fmt.pix, NULL);
 }
 
 static void tegra_channel_update_gangports(struct tegra_vi_channel *chan)
@@ -482,10 +432,6 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
-	struct v4l2_subdev *subdev;
 	struct v4l2_pix_format *pix = &format->fmt.pix;
 	int ret;
 
@@ -493,22 +439,10 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 		return -EBUSY;
 
 	/* get supported format by try_fmt */
-	ret = __tegra_channel_try_format(chan, pix);
+	ret = __tegra_channel_try_format(chan, pix, &fmtinfo);
 	if (ret)
 		return ret;
 
-	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
-
-	fmt.pad = 0;
-	v4l2_fill_mbus_format(&fmt.format, pix, fmtinfo->code);
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, set_fmt, NULL, NULL, &fmt);
-	if (ret < 0)
-		return ret;
-
-	v4l2_fill_pix_format(pix, &fmt.format);
-	chan->vi->ops->vi_fmt_align(pix, fmtinfo->bpp);
-
 	chan->format = *pix;
 	chan->fmtinfo = fmtinfo;
 	tegra_channel_update_gangports(chan);
-- 
2.53.0

