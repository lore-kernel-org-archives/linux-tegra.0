Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756837;
	b=JX0SdIGCX5Tp27qZxlTumiNyTJ7qWrv/lkO/HCdbF88oO81s5pkZTvPuHZFr22Gh9cn7
	 n9/UNSUY42K8foX02/fWPKF/geIV1QHN0Q6d7Uh8HB13EptPqQqCaRgCBRasOF10BfZgb
	 o1IC5hKwU4ibJu7GhFAVQTHSfzOPaoqQQTr75m0/tpVnilp80ykDoD8MU0gOpRuU598Q3
	 sbpYnQSaBpcObOdcA1WF8slL/FyzSibBthd2SxjxgDwenilT/0SfDOsOmiiSU4K5MpGGS
	 TiOnorlWguOoPVi+dlDMixpi6ZcrRcBWy6wKCoJUahB6yXL9ryriheZXS+Bc2ND/60w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g5F7mgexSPHuC0I/XeRpjNuk0+r7nIrCEdi44RV6W5s=;
	b=Vv6egHLn3FZvdD4x1eIOCpifz9F8tcx4UZLA54Um8tWRxk8SYEy9bLqyLQ/zDSnYU6Cw
	 6E+0E9qYZOoRo3xHYN/4XBuY0l4G0q3jNW9KKDXh9U6ST4SOaMXSLQqTEEvtWwhG1CIIo
	 +bsmdbcoWFyxBLUHy0rChoyUjY3n1dFlbRa0/OhtVE/cb802QLT8wpALgzYeRi/Zg1+4g
	 tsYLnVdzuqijxL7OZLZV/3jQjJgBgi0qgkKf8E1uFNQ8RY1TxsldtJXJZNWhd/0SucRtE
	 Pct+R65UynYzKcqPyrIC0YvuKWgFbdHOVCogjBMQvC9shE7e/ozinfpjZwnf6eRyRvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsxP95FE;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C45D606B4DB
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C45D606B4DB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsxP95FE
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5545be03b2so6744566b.3
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756836; x=1797361636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g5F7mgexSPHuC0I/XeRpjNuk0+r7nIrCEdi44RV6W5s=;
        b=OsxP95FEZ+AtbPBEqIubdu0OSmNIe5ley09pnNONfLeXWM/IQ/xkrGlJsx6qc1VJhZ
         Ake0/ALOQLSB1zA6stI3Sx0lTlcJt6p2vf56cp138Z+UC+BP/bXCeNnMqc147CUWZGet
         RwJ32LT+bTYIEvwjZVEycexpP5rCcaBsS8cxrPauPjWf6DSBDy8jZwTaeZ7cz/WlEfo8
         Emr9ber0QhShMYWYwImukh/EQaaBJOTQitdPWlvqbrjeJ1m11+PR3RJU061yu/tSKUGj
         5Cbtu2aZlcS0a+FyIqsa49XmcBL6eMZD/PGhmOdEwZZnbC7RldoJn+atMRCOzEqBFBmO
         H8Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756836; x=1797361636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g5F7mgexSPHuC0I/XeRpjNuk0+r7nIrCEdi44RV6W5s=;
        b=KSi4QXMOoz2xwRW3h6yui62N72AJ62Hts0pPzawD6P4KDxw65NT4ejd9u4iCM5CBBZ
         b2qGc2JGRxfVMcw3APg+YPZGmAxD+I27dHYFKQmKmZ3hCB6yTx1IjEiHy+hvK1//mRgp
         VnFVD8e4ZwYXOIhM5iKEGbBSSHr1ui4twOCBl+3h8GoLiaqmKgsYutAmiBOnhrRnodWt
         LSGL4IaHkmBrd4iVY0UPV7sp7Kty4HdvvV7SsEeHgz8xtppUbrpIOemCS9/q3aoNJ/tQ
         /9K1lj8a1NSL9KhvBrs9zut5yOVE0rP71ADr+HwdlmkOBnv9GTUBup2klb14uT3SY0yk
         9ajA==
X-Forwarded-Encrypted: i=1; AL+hErFMDx/w4NVmMnwZv7/3gAgiM9TfFTRaYdtXSMim/QX5SZVwB77QmBqenZPPAMbbWSEnx+En72qDzkgsqg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/W9nV51FKkg0acuejw4mpHu/cNQOZBYfSVTheui8RTiL4SXJqf
	WfQSI2bxxB7YujEqyElDU7iUz9I6bXvXPR6tOFr1T0x3ejdhJ5vY5gia
X-Gm-Gg: AZFdTZcaxnrbdPZbB/vi3NcDgPISb5znfOWCEQlIdp/SdC6DdqQpTSQ8rC3afbDc4xN
	BTgOGCYi8RlJP4D3bvtwaP4fw5d7hYs8gu10tP1qAHyUOKer+/DPXMMzYrBuVo5RpxOWclmw5hq
	+sr2WU8VQUfOH6ElCxso2qlIT1xYYMSrOYp9tOsDVd8FeJW2+NojnuVADrUXIStHr3MY5PmLgmd
	GUfhywejfKlwFiqNjic0B+OtrboKu3BnmTqum5awfZ4ILR4aptT4mwXzrknRiVFNzWOBjGQ2PnB
	YaohMp0C+sum48voMx200paCx7sAs3xNVsW0zTXvQafXAoH8ICjaZJQF/cEhGfAMahc4getizZo
	iOZdDUpf1E1/FXijH+lycuiyE+wREH7UbfEyh+XlZ5l3vcUFnpWnHIQXq3K11+zg1laVd0s7ALR
	yxkffnSLiIzJBSoSwhPG5gG2+14zNHSSCyKoKe17d8oS9VXNRdikOwLhrh1smQf+HRko7Tx5dsr
	gsHYVdgCzLg9+NHqGc8wfUtVkDAuzPkBM0JA7VZATGUaxh7a5BW7XedP5EgXpzpqciJLvqGlr6U
	L11LwQDF//f+/B56oewS8jotAwt2Hlepeb75JIGwrl2GaXxH9zXXlzig4ft2uDCcocdofXKuwfy
	e0ZskRDcuqQ==
X-Received: by 2002:a17:907:7b87:b0:c52:7640:3e69 with SMTP id a640c23a62f3a-c55961fde97mr43002566b.33.1796756835566;
        Tue, 08 Dec 2026 11:07:15 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:15 -0800 (PST)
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
Subject: [PATCH v3 05/16] media: tegra-video: vi: Build bitmap of formats compatible with CSI/VIP instead of source
Date: Tue,  8 Dec 2026 21:06:34 +0200
Message-ID: <20261208190645.69219-6-clamor95@gmail.com>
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
 .../media/platform/nvidia/tegra-video/vi.c    | 40 ++-----------------
 1 file changed, 3 insertions(+), 37 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index af66002541f0c..1abb05518c536 100644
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
 
@@ -843,6 +807,8 @@ static int tegra_channel_init(struct tegra_vi_channel *chan)
 	if (ret)
 		return ret;
 
+	tegra_channel_update_gangports(chan);
+
 	/* initialize the media entity */
 	chan->pad.flags = MEDIA_PAD_FL_SINK;
 	ret = media_entity_pads_init(&chan->video.entity, 1, &chan->pad);
-- 
2.53.0

