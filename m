Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975673;
	b=WItvJVJ0LHeSX4rAQB6EXF2g4tATVbyRiCMCHcnm5dmvWVGiH/NA3HtrmTn1twRbIonX
	 U/kodK6MREiLweLxRZO78e+dsb7Z0lWPuXuh3JASTPjR71lK9O3gzPXnC6i+UL6rsWg1q
	 oM9pyBuN1DrVtgsMs5Et54GQElxg6nsmHmlsRzESVlparUNy4TaM32gtcDrYTTy7Uo4AN
	 QE+hCWXC5dj9i4BO3eZYoO9WqUISdactHujnTiEZh44PKt5hO2y01ZZrrilcSUjRl+WMI
	 aVco+x4pD3fynv8+FUpN6vvkhByY3tVhnVYV7ivLCK6TkpdunzHTUM5fefqDSR3U/hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uxlbvC9L23kPGPsD1z816AUNTgyjyvt1Frf158JY+jI=;
	b=O7vig2NF9SxkaO0Eq2I6wV2QjHc4FrQWkitVE13wOUyCxuKGo4qFrn4t/n1rs36g/uJe
	 5xSyfK+bEfI311SuyM6fR5f+nb7dqO0lS2FRhSeiha/h3UHHi1jsFI27kQzkakOTptvda
	 jTXR+iMR0lPBNhUyjVSedEOWQcpB6Z+lDrtX4Dyewax08PBtkbmG5U1hOsKLiwtdiPloz
	 z0JbI5XVqbTi47cFvTTPETsIUMBoftl+sIQPQZjzYXWcyBianBXAfYmAp3EogFQ2f+a4C
	 FBHbBsQyya2L06GDHIhFgK+UMqdJrgi4Z/KQDjKvFHrxs7aPru/sx+TZ3h2ySulrWCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k67+gy6u;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C94606A6B8
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 18:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C94606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k67+gy6u
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1588055366b.0
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 10:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975671; x=1796580471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uxlbvC9L23kPGPsD1z816AUNTgyjyvt1Frf158JY+jI=;
        b=k67+gy6uZB660/JQz2rc6mpr93DZtvjrKpP6yni+HbGcj3h4uS5xhxWFkrkc2+sEyN
         KrCflY+RWloUBzXU2HS1OBzJ9yhqPOTLk1da/nosiGeQU3pmHceGr2tZ8pbTwrYwy2Mt
         NDR+vTJ5Jfn5JJNdcG1FtcD+SA7TY4o3LUFYf8mn6kni6a75JvqB7/naaVq9hDiPdTzd
         +Z1LgoMvwXUoIz3Cyq5CVoHsgwMYNUhwNO/Mu1bUskZOdSAi2td7GBtc2Rr64cPsnmzv
         29L0iFUYfBpQCHeePjMGeFrwqscHs/Nmss8Qqo5qtaBmEqN0Sz9n2G0AY80RfgHh+neb
         cEPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975671; x=1796580471;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uxlbvC9L23kPGPsD1z816AUNTgyjyvt1Frf158JY+jI=;
        b=0o5peYiKUhTgWikebjleeCRJNnOU1/YDPJ2XlrYq/FzSEHdTQ1tVqZFhgufNr4fySX
         0cTjU5KjU4VuOY96qEt+/xBu28MdbDchyTLR0iGHw1tQfTUk5ZNtsOwLdeO8fRbhUu9T
         ZEfTb1NsoxWRgEjf97WoVaHdviBZudSxE4mSNk+A/tPgJ665H5T4DLeixZnKnLFua+h3
         tpxNFaiHFQSGk2lnZ9yi+txp2+934Rh+KGMCBdNa4sX9S1LLaue4glGW/9n8sxJHRNJn
         aDX2YS92TDxDxZ5eubLaSi7bKZ7CWPdkuZUwG2/mpgLgBPIk/8uDaACV4S5zhvYoE9ME
         z00A==
X-Forwarded-Encrypted: i=1; AL+hErHw9oLbh0CPCv7qxklG+nFPIeq8nLCogMk228OnDmXKA50LUTaLcgzaObMshcgKQniNno/eaygr08KCrA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9UMp0RdZquG2admGoU+gFPN1i7YqgioUtj/JHyMC7fsoKuOPmt
	iNC/6dUPStfkezS+CiN/ZaOro88Kjo3G0uCjJfX5nswLzijQDvrZKFD0
X-Gm-Gg: AZFdTZdllK5EyRyfhL4PJIatwv6fPwATYI3pXquhjwW31lqX1R4j56XSHL3KFpD79XP
	aTXxcDDgryr2oA3/f3qdkwUOpHeEWl1JfxA4WP6Y4fMdjaXuI3jOFt7MTH/0SQSNEabHYlK6KcB
	8svT7pCo/YK/mF/G+7uwYVPeiKG3/LcgVKi2MINoYZ0W3fSbGwVAdT58qgirYzRSEakbK9zoYRh
	9hsFRszsk1d8PQL026KuL2jTEersYRIwyGVpaw0nh/dVZW2voLjWf4/W5Gj7KQiWUvYTZ3ndjl0
	HrYvgeKuntP9lCS+l07RCjuahAKCOeSVz3UWtNDkPruFvkrx9v6vZ8K3SuiqXuMBnFlqFoYz1uO
	voAVa6aAvWhAyZbVOdHrAuR7qvIDKoDnNwOjyqRDiFBSvGEkcRBCNcj4KUhqSOXL9ycqdiJK099
	mEf4mMtzRBxh/P98mjsaEqPw9LrwTVbidIe2M822ZqBpdHrqkGTJnvnJm+BQ8NPhDxDCw4iRGsM
	9gdDiTzv0LEY746uJKORO03LbjpJLnkXHEq/ycH4Hcm1i4fdte76l5GnSqWIMhBvm0Ai8E3F35G
	bB6Rt+Yl4TtE1ObK5NkIY1z2lNx8h84mcZ8tlKM4bKrtNkeGlFKlngimiMsLCcytDPIjNV+7iDy
	dv49qhW5pVQ==
X-Received: by 2002:a17:906:409a:b0:c46:9d50:8af0 with SMTP id a640c23a62f3a-c513ac9a35bmr1797235466b.36.1795975671009;
        Sun, 29 Nov 2026 10:07:51 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:50 -0800 (PST)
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
Subject: [PATCH v2 07/15] media: tegra-video: vi: Match fourcc against channel format bitmap
Date: Sun, 29 Nov 2026 20:07:14 +0200
Message-ID: <20261129180722.142186-8-clamor95@gmail.com>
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
index 2a0ffdd3896f6..15f05ca19c752 100644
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

