Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975674;
	b=B4wUOPv5F0PrxP8fA91Z3OImQths5nGnT0+yl7MF6csBb9Tyfy6yQ039468ALjJ8N6kq
	 NixDHmW63F8M4qZP/72MsbcrR2x3D318tcm8MzjWtWYFnm+gGDp1fFTB25IWo4CGBzRlH
	 WQCIgsT64W9LnGj/Ze3y8N1XvvVZYmkbnoJ30NyPVb9m+6vI3Vg4sqg/0nKhjbt5dYHiR
	 XcqL36+eQZN8a866gF3Vc214IzKyKKALL7RZUtjh+87zXmz+QenlklRR1G3hUgrZjDErG
	 4SlWFZ8x8bWFFlhHM7coUtmpdxmKtfmtE0McJGEPl9el58HpZq+2qaNP3MOzXRVeiAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zr7xz6iUgSl/w2Q3mCurhOC2Mr2ORzXVeB0Fe67FUvU=;
	b=VQAM0RHjWNoLpqsTCgugeQmk2JnkbWydlXO3vl8MSq78ZGaD5cAfnupLGrBawiFsXkU1
	 at71b5pVCcvrACokk5ShXCRSu1FKyYYNeGaU1yBeguLe47NMEnZUEI2mJM+sIkZ1ZyCPd
	 aDOlBItSM0WXm22G2XMRIcJq/qEPMc462tlpGiQhkW3zeEgtNejWM8H9BOjjOPHvSg/qx
	 JUGoCGDB16wmBpziWRbOMgPFdGMtI5mKvgrvhX4ru5QGCCrjbnl5kI5P1GeAXpUhG9/i+
	 EKOlBxwk8Mmf4da/X8aURA3Nyj8HyPCvV+b3JujZWusB6t+swoajSUthoXpOKLkgXpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GB7X7LYV;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4E6606A6A8
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 18:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B4E6606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GB7X7LYV
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c511c0e2826so1112277966b.0
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 10:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975672; x=1796580472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zr7xz6iUgSl/w2Q3mCurhOC2Mr2ORzXVeB0Fe67FUvU=;
        b=GB7X7LYVf5jfcligf1iO2AGpmOn9Wy+8Yf8mQX+TnwI+t4c/c/0+JzKveUWifJTgmA
         2ozxdKuLNWqboifROvZy9VcQFeck6tMmK/1Axtzxve4bQSyE3xssaV6m6DICa5oMVEoP
         t+p31snw5DSDgVnsxSbPzBsoMlnVghrvOB1Xc4pqcackj1GyWDkSVHPKvtvU564MGclZ
         NgmP317QWwXXoACUyXRhN9y52j4gqswblLUIodayUSLFvpGmaAejO7iOOzfCVya5d0y/
         zXSP8Jm4mOktXuVMBlFbVbvubsuPkSt0lBV6rQimi0yLmIg2oU37yBPzmlOyRnRnmCag
         XgUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975672; x=1796580472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zr7xz6iUgSl/w2Q3mCurhOC2Mr2ORzXVeB0Fe67FUvU=;
        b=N/wTx+G0BP8b3eoyirag5cG2EozVBLrXNXVV2HbiWLez1r+yt88EgWWsOsvdnC3CDU
         e7ks6ZdZlpgDfFYcmIw3wHAqFywQqQcIsFXJASO/wxnpByXpxL9vXGPUqDwCQ22Qhpyc
         iMZeHikTaIYcoshEIYnK2ZVRCxQwEGn2rg/8dlg4kDLwDmI351afAA5QtFaudsDOygBI
         5vJ6I7KrymGXz4T+cdd73n36sEx+LZLodXXft1Ld4+3W4TxxD8NDCKzVJMa8cY3XjRtW
         nBTtYaHEsXiPbo7aMWReYqpUnKq59/oRgtb/+KzDXUB6MvH+58gqSZbTS93CkgrktOfr
         5XFA==
X-Forwarded-Encrypted: i=1; AL+hErHmBDkbsHb+W1MLN9jWpMq44k3feB+EhV1ekFnOWW5GEX3Yj05I4UJflB48veb7yLSXjhsQpcbe3CWHqg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8+HDMSciEKvBRYlLpv9dgikj2eE+aS+y+mfaQfQkr20JwNWG4b
	Ot/hsd1cV3/c/nsK8jlr34NcVmMuFzaRJgNVBmU8mu5r+0WQ1U4RKs5N
X-Gm-Gg: AZFdTZd4bCt5iBriFfdh9Fs1FK3GSTYMmSr5bq1/HoakQ3nKmrSFc1Fl5+uptlqzWX9
	hZGvvQoejSKvbquaBorjONnaCZ21eCS0wHDhib4nEgzVUiHmp3jFX9jc0y/pnaE/enMuKiIKHhR
	XE64jfi+eY2j/8qXNN+cI7F/G4pLW56cUPdJT6UQSy37CfIMwpxaXwWqOExhddNCm6+/uy/EgQj
	VsDPgtavnGKqT5/8xThRyg+TXUoyEA8oQV9+hQf7qLkF4TYJ8YVihej0+ody4Xrm8oViCP7Ej6L
	eQ7gfwenbNMxWkoIEqXGHPSpJYhaWwXamJr5dgB0aYa3Utaq6XORsgXPlQbWpIWWKNPJ8LjjVK+
	Wi3/Pv4vRCV+jgk85iNqsOVIGUpAiVo4dHn5T49d94QE87TeWYWd6JNLtuAyyVQ7bZUszASqJHX
	8fpF30+rvf99XGKzvYRAjOfDdQNbxSBIa88MUUhiAF9Pk4BhJEGdW+n5NqvJ6W9ovYEvlngmZ81
	HdWdvqq4jL/ihJzm6Uyx8iW/rsQ3FJHUyP/spqLD4vI1+Hh8D2/uWZGWn+lpQJHPV4oJLnYZt8z
	h9VcevoSc2Ye05mcVf0OExlfe468po/yOzqeUNHw6IH+JIXbUTUm1eTb8HbHeOalBe669Lc5L43
	ERZo52f70ag==
X-Received: by 2002:a17:906:38c4:b0:c49:a571:c4f9 with SMTP id a640c23a62f3a-c513a88af1fmr1764980766b.13.1795975672443;
        Sun, 29 Nov 2026 10:07:52 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:51 -0800 (PST)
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
Subject: [PATCH v2 08/15] media: tegra-video: vi: Report stepwise frame sizes instead of querying subdev
Date: Sun, 29 Nov 2026 20:07:15 +0200
Message-ID: <20261129180722.142186-9-clamor95@gmail.com>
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

Update tegra_channel_enum_framesizes() to return frame sizes supported by
VI instead of forwarding enum_frame_size to the remote source subdevice.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index 15f05ca19c752..b41158760f007 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -319,29 +319,19 @@ static int tegra_channel_querycap(struct file *file, void *fh,
 static int tegra_channel_enum_framesizes(struct file *file, void *fh,
 					 struct v4l2_frmsizeenum *sizes)
 {
-	int ret;
 	struct tegra_vi_channel *chan = video_drvdata(file);
-	struct v4l2_subdev *subdev;
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_frame_size_enum fse = {
-		.index = sizes->index,
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
+	struct tegra_vi *vi = chan->vi;
+
+	if (sizes->index != 0)
+		return -EINVAL;
 
 	fmtinfo = tegra_get_format_by_fourcc(chan, sizes->pixel_format);
 	if (!fmtinfo)
 		return -EINVAL;
 
-	fse.code = fmtinfo->code;
-
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, enum_frame_size, NULL, &fse);
-	if (ret)
-		return ret;
-
-	sizes->type = V4L2_FRMSIZE_TYPE_DISCRETE;
-	sizes->discrete.width = fse.max_width;
-	sizes->discrete.height = fse.max_height;
+	sizes->type = V4L2_FRMSIZE_TYPE_STEPWISE;
+	memcpy(&sizes->stepwise, vi->soc->framesize, sizeof(sizes->stepwise));
 
 	return 0;
 }
-- 
2.53.0

