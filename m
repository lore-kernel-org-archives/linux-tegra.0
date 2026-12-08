Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756841;
	b=1ZigL9q/OxCmb8Yo8Y80YsD2xP3KPjOZQjG+/TmxX1oikKNLaEfSs1MNQSxqaxJx2mxd
	 rMzuWIXtOAdT5YdmyTS0Ev8q4k9LDj6himcLqOKkvrDLW2zPWpNrqOl233c2T0gnHqNk5
	 grvno0wKqMRL5Go2wdjQWcroXx8pvRVfKJQv7Xk0tVsOvqVaTHg1YKcNVNEV292B85TV4
	 slIqO9hgh9s/SyoRTCSVAGTuGTYahY8J71928oyXUn1Q9mAD8U6Um55o6UrvSgBZP9l5Z
	 SYqJnd1udSbX6y5CtvoKjlgu5ux7M9UeJ8noD7SaZZIlVHu4s52jEH+mBrZSP/IubGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hMlTygbPRnuY3c9YD7m1vWMMPZGu5oOBMMG49Yfwdsw=;
	b=w76rHrk0rXDM1hsUavLuSUdReb2L0ypxS6JoFb34tGmcoV7xrScS6nuyFtOs09GwAMQc
	 IK2l8HUdixL1oKHuXaVdU0+gD7RhfjDDnYzCR39CMJfdkoCnGzFWeKmE46/GCcdJ4mHN9
	 ItnEz9SrxurNytfX3LB7x6Yu1Il6XLzNpub32Hba/y2iNQafv4nob1cifOTSm/ECu33PK
	 UjU6GeRb0mTZzT3EdbzWN3ROrQ/u99cxqbFbC5XQ8YUClIwJxktNaWsXFoBjdR4NB3Y9M
	 wVXa7vBiXYFSYFYZ9pEJxTfUIrbU4OQyGvwgDtEO5X8XCeeLhqKuRQQKf4e353Ht0Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLRfewrA;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86C4606B4EB
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E86C4606B4EB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLRfewrA
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso127079a12.2
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756838; x=1797361638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hMlTygbPRnuY3c9YD7m1vWMMPZGu5oOBMMG49Yfwdsw=;
        b=LLRfewrAy5ha9m7Ql3O9/Lc92+/SWHvCWTJVNxY0BN0wUI9nmbMTMTnbnDKbsAkSbH
         rNYK2ygMnjoUofjpMRRlu2qFLTkvmy8uak5ISRVbug16CE/fjTumeXsTEJjw+QR0r4on
         tCfgmuzBK4VwOOHVj9QncgL7vApaxzxxYl1ozaRvSZBXCVxaD5jOE1ycd5HOX4eFr0tk
         rMMHiZWJRvnCQWvngZj2Qn9BZ++DWZVCLpbiJUj0QO0h+dFQCuEXdADsaHos4Q+QlXZH
         TZqRNik5BLf1RHfVK7fZGl7nzb7nh6zvjILO1kKNOKK0Z6rmDGNz8HYxeMgiHmFAjCpZ
         h/vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756838; x=1797361638;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMlTygbPRnuY3c9YD7m1vWMMPZGu5oOBMMG49Yfwdsw=;
        b=F8YFYaWO4rcOuCxwYmAIT3RQj8npOVlbfQh8PfFXbI4rHIHCzK+0geQNeoVh0IUmsR
         nhRpMrb/Onj84TQn+nhQeYXKWyYRnqv96/3p5JwU2HHSqyq3WTZr63/4mENOw3YaTEI9
         LUVt017eK5qVCpWDN/jtoU2zNICbBotpTIeND7idpG0UxEGBl5tkaNIF7/ZtIFNR+Ddm
         V7VJHYs/Gb/yY+M40sfl6p3/Ceso18Tpn2ystjzEWkZPIcRth3hDU0c+6vocaru7TdzZ
         xmsu2DYZyUw2FDEYoM2mXDGFb6Ugo+KlKsLvc9T8GF5GfOt4FhfC7gq28sC/CsRTQCDT
         Gplw==
X-Forwarded-Encrypted: i=1; AL+hErFYMsIa9Ep5889p1mh/vFLXfR7eaEBjisrx5RV8t5mstkGh5B7BSQzvwQu7JwnTvh0TJMkbGYCGM2M1aQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFiD42zVzcfKBBCRGdXgWiw6ZZVYZTmxsC9xMNqCE7RyIIoe/3T
	AfHAWT711Lj02sqzfTUQ5CZdHZ4+Pyu8qS+VaxCYS6uLVCjdQGih22Dt
X-Gm-Gg: AZFdTZf2/IgMZ+Xb+uJ+qlGYixdh6Zjh68b5HkNATC5nDiXK6a4howZeJ3vTCTKJG1a
	2HGamQ8pDyimu2eg4Mfz8fxotRV4UAJtSs/el9NoXyQ+AsAf832Y0VymsfXNZqEg7T1ARa8dWBa
	9wCOzCBB55q7UO2ef1fclP570o+V6MmyPuZxA48VPUB4bVP38A8xb4troDQKimd8BmS/sFfhW5C
	2trP0QvtOwJn6ABRY9UAC3ymYfiB5TnQo2i89DyzU/XM5QPO2KXi+YfzuI6bkilu57MEmhLALrL
	o6y5UDhSSmp68sxS4mDMOOQtWDsThJpG/0bmWNXFZ/ZuUwNvI8lz7JM6NPuXuqzSc5M4HJmES/G
	88LKGybvB3Cg6sU3CZUk8RcDj8uWwMqOZD8BhgwmKXwIOWeau6KP4RVHDTRLBbLHmB5rMvqcJrc
	ZE/g/1xCltz97kpWsfcOLXA5mSHGeZCugD8BojbfIo3O6oW63pXVvhHxvjcKqRjl+pYIBOjGQ6n
	12MUeCujdTWaRYlf23UcRQGKMkRQ+Gf8gnK/weSMZlV/zTCOcnh2TvHCSH7059K5v61VglL6upt
	cCrbMA/4ZW7BGUXf8mlJ9NYo4D+7zhp262iePQB7NWB9JK5i719F3Gfi4aeq9b3sSblsxPuWuLx
	vkv/9zrjMow==
X-Received: by 2002:a05:6402:4598:b0:6bd:817d:a840 with SMTP id 4fb4d7f45d1cf-6be65df1669mr60040a12.22.1796756838258;
        Tue, 08 Dec 2026 11:07:18 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:17 -0800 (PST)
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
Subject: [PATCH v3 07/16] media: tegra-video: vi: Match fourcc against channel format bitmap
Date: Tue,  8 Dec 2026 21:06:36 +0200
Message-ID: <20261208190645.69219-8-clamor95@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jonas Schwöbel <jonasschwoebel@yahoo.de>

Update tegra_get_format_by_fourcc() to accept a struct tegra_vi_channel
pointer and match fourcc values against the channel's TPG or subdevice
format bitmap, updating callers in vi.c accordingly.

This is required because VI supports different media bus formats with the
same pixel format, so only the first matching instance would be returned
without checking whether the index is among the supported formats.

Co-developed-by: Svyatoslav Ryhel <clamor95@gmail.com>
Signed-off-by: Jonas Schwöbel <jonasschwoebel@yahoo.de>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index 1abb05518c536..ec4729ff3159a 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -88,16 +88,24 @@ static u32 tegra_get_format_fourcc_by_idx(struct tegra_vi *vi,
 }
 
 static const struct tegra_video_format *
-tegra_get_format_by_fourcc(struct tegra_vi *vi, u32 fourcc)
+tegra_get_format_by_fourcc(struct tegra_vi_channel *chan, u32 fourcc)
 {
+	unsigned long *fmts_bitmap = chan->tpg_fmts_bitmap;
+	struct tegra_vi *vi = chan->vi;
 	unsigned int i;
 
-	for (i = 0; i < vi->soc->nformats; ++i) {
+	if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
+		fmts_bitmap = chan->fmts_bitmap;
+
+	for (i = 0; i < vi->soc->nformats; ++i)
 		if (vi->soc->video_formats[i].fourcc == fourcc)
-			return &vi->soc->video_formats[i];
-	}
+			if (test_bit(i, fmts_bitmap))
+				break;
 
-	return NULL;
+	if (i >= vi->soc->nformats)
+		return NULL;
+
+	return &vi->soc->video_formats[i];
 }
 
 /*
@@ -320,7 +328,7 @@ static int tegra_channel_enum_framesizes(struct file *file, void *fh,
 		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
 	};
 
-	fmtinfo = tegra_get_format_by_fourcc(chan->vi, sizes->pixel_format);
+	fmtinfo = tegra_get_format_by_fourcc(chan, sizes->pixel_format);
 	if (!fmtinfo)
 		return -EINVAL;
 
@@ -403,12 +411,11 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 	 * Retrieve the format information and if requested format isn't
 	 * supported, keep the current format.
 	 */
-	fmtinfo = tegra_get_format_by_fourcc(chan->vi, pix->pixelformat);
+	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	if (!fmtinfo) {
 		pix->pixelformat = chan->format.pixelformat;
 		pix->colorspace = chan->format.colorspace;
-		fmtinfo = tegra_get_format_by_fourcc(chan->vi,
-						     pix->pixelformat);
+		fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	}
 
 	pix->field = V4L2_FIELD_NONE;
@@ -485,7 +492,7 @@ static int tegra_channel_set_format(struct file *file, void *fh,
 	if (ret)
 		return ret;
 
-	fmtinfo = tegra_get_format_by_fourcc(chan->vi, pix->pixelformat);
+	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 
 	fmt.pad = 0;
 	v4l2_fill_mbus_format(&fmt.format, pix, fmtinfo->code);
-- 
2.53.0

