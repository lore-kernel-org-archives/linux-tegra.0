Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975677;
	b=G0NiZFlaxHmmoOrs8t6M3zUPZAFxZP8iXjDLM79ErHzct4osQE7KY3T1HQbBHVVNevuc
	 ki3ELUcYBPkn+3nk96jZmUfzAArrsdcs9gapALi+amwW3BLKGfW7mMNggnxwvtJ0HGynv
	 sdScrS7FOdYhCQsoFp1SJiO+nsaaJC/dxsW81Bzkzj7lh+trTkzimdqhTALmxY/fuh1EB
	 je6h84S9+cT1ndgSlN2f6Qc7pkb/9kGVTeRpWHyztnQZSrTYWB/cAfSef+CEjc4M5As4d
	 3dDbKeMxTvHF4hFNmTo6YMymVNK03fo6oZ4ojyuZbTdoa6zfxpjHpQBl0LQB8iT9IeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=txCjmf6KPTrzybEyhKjLG9n7MGDXW9R0q2MKKveDzqU=;
	b=HXkhF+BALaOqoB3fzRa13ghXEh+4CS5QppsLIxK6rLBLqcRlxgqE5ibPRSE26VyA4Okh
	 xlQqMTS7EGropjr4COMz7C7mkvzq5i3+BIkfeFf6mEOrKO3yCSKpJnHlW1ltC9sRoYk1i
	 Yj14yQkEJK1XDahzmMeOrbKZnTXXD8FZvDICZcSRTzYcAasPBIdlRpRYwqZ7CSKN5jp2m
	 Kb2qFgCCs5aKBcIoACZ544tWMhSlXTBOKyiUxeiNQKNQXcTn2e4YIjy9cD+JX71rBgPVO
	 SZF7cyYL0lHOJfdw3miM6x2P2TYxuvMzapEIq+gOi8O1RGVzcawJgkoPimXVZ65Nbbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TneUYTjO;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A7F606A6A6
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 18:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A7F606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TneUYTjO
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1551036166b.2
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 10:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975675; x=1796580475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=txCjmf6KPTrzybEyhKjLG9n7MGDXW9R0q2MKKveDzqU=;
        b=TneUYTjOTzcbYKC4lDQCXijP5dUlxf3qOj+XuF+jVIlt6GQdh6nDOSujxrgMk7nE/c
         P/bUPRzrhb4O76RHNdQSUVHRLCLokySO2KsIsnhYA3QK30REjqwiuS2ICZ19gLZWYz0G
         2SsV+PQ4eb2eNGhw+9l/YhY9nDokeUIAPRfbkHEctj8o3rRno7GZFU+vAujNCYWUHq5A
         TKrA16KR/cstqcvFefm1IM5QrvNXTGIH6XBbsDw/XNmMQFWXAfXMpy1NptiQm1NZOmHC
         etbw0o/ud4d7vCPVO1MLy3Oy7GJx/nBUvebb34qGq7lshX+57snstISheF+vvFtjM+kV
         h6Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975675; x=1796580475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=txCjmf6KPTrzybEyhKjLG9n7MGDXW9R0q2MKKveDzqU=;
        b=zuj1VaNHze3ZKuJAK0Q72I6tahBC5Izfsm/OakFmXinhEelrybPe2f1kFiNu7bdIMb
         yJuxtPJuK/qbGxgKPu2gX8ygMtK9lFOp9VtljAmXQM9BdjvFJtSVwQABmlcRQYKvKoZG
         HLFTom+yO2xFgulc71smNWt/JzyN5NKNCXU1oZj9j4eguAvqd2vvlSsJwEDHlXARO3pV
         B12e2rdy3nkEWg23WxEVSMRlDF6OexJr36a5IgghgJGnS625IaA7vgWf7NoEIEi3glr0
         f+H21n+03XKGbegNY0aK7NrvdwFhpuzJ60PuWK3QzLsdig3Jnut3bTZ8h+6fC4Uf1WRq
         UjAQ==
X-Forwarded-Encrypted: i=1; AL+hErGTdaEYja1kEnKWeMcFSWh2dPRzJQ5KDfrXrbnR8iQUpio29CM3rW+2rRiKQiLqJeUEiqBDyibPGns7zQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ow6lwJp1MgzXxg6uTyuJwscG1eUFxpZmlHIAl0n29mXL5IfVO
	eLGLd+Ptf3sxC06a4BDTbiM3ib+DIyQhtLZZaPkkuLaFlDCkzxREJjkQ
X-Gm-Gg: AZFdTZdW3YZP/l56YTwvNcLWhsGe8QrN/ekK5dLfMiSS/ktqW6xvaQKZQrF15ViIUL0
	Bq6pu2DvAYJZukO71THUbZmxy7JqmITHHcjGV7U94pDTUpTkRSgptaDXJZdmKKusN5+JkHnspms
	rJzqMOqViyAht1I+Z2IfT2lMNMzJ7wAJLnuVavezP+xL03+ADr5ZGpOmb8rqjekrFEpU+rfcWLw
	+/R0WAhVZjXHDpGXn09YMTtcvOfBgiwNq7PF/TjT4gey85Y+HlZi7eR/N8ZJuyitP+EPo/Kea0c
	imRssTHvI872GHR2HHudz+f0UdGm+GHvgJ2Xnamz+VRXeVzkikEB11D81oHd8Oz2wwhDKgapURt
	lxl+y9A6Zw27IQGgV0fLKl2yIEEYGUV5BofTmAbxVvsOHpovwy2Dta5YF1UU3PR8j2r9rvgSlrD
	Nexi/aTCl+TruzOv94GjHxlXG/KPwp0IOCdnugCgxkaz792gSEnrDZimGepmMOsU8en9lrp7aJs
	LpqOkvHcLJqeT1U95i0Mbo8H7gig1//Wr1YPnpOAvRXsUCsfAApFeCckztq5Mj3dv8DpnAZnG08
	B/V1zr5VwDgW149peZ7Buy/sjjbYIhy8EUZA+p/AwSRMe2G5wH5f89nJ3yDf2Cg0TMnBlN6DiBq
	tucKuem/NMA==
X-Received: by 2002:a17:907:ea94:b0:c29:f5d8:9c73 with SMTP id a640c23a62f3a-c513a9aa815mr2549125366b.34.1795975675026;
        Sun, 29 Nov 2026 10:07:55 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:54 -0800 (PST)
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
Subject: [PATCH v2 09/15] media: tegra-video: vi: Configure capture format locally without subdev calls
Date: Sun, 29 Nov 2026 20:07:16 +0200
Message-ID: <20261129180722.142186-10-clamor95@gmail.com>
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

Simplify __tegra_channel_try_format() and tegra_channel_set_format() to
validate, align, and store the capture pixel format locally on the video
channel instead of querying or setting formats on the remote subdevice
and allocating temporary subdev state.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 90 +++----------------
 1 file changed, 12 insertions(+), 78 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index b41158760f007..c292443783b14 100644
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
 	 * supported, keep the current format.
@@ -408,42 +382,18 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 		fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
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
@@ -451,7 +401,7 @@ static int tegra_channel_try_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 
-	return __tegra_channel_try_format(chan, &format->fmt.pix);
+	return __tegra_channel_try_format(chan, &format->fmt.pix, NULL);
 }
 
 static void tegra_channel_update_gangports(struct tegra_vi_channel *chan)
@@ -467,10 +417,6 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 {
 	struct tegra_vi_channel *chan = video_drvdata(file);
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_format fmt = {
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
-	struct v4l2_subdev *subdev;
 	struct v4l2_pix_format *pix = &format->fmt.pix;
 	int ret;
 
@@ -478,22 +424,10 @@ static int tegra_channel_set_format(struct file *file, void *fh,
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

