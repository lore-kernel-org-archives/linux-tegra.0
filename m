Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756841;
	b=TLLSZ049q7lOwho2mPXV45qRJEEHDBKMrmhrd0IC68B/hYKMipOHnLS8F0cLrFPoMSxo
	 lqXX1iGa338wkEeM6beA0tpiF3m00uOLo7/sZ8GQEpH7W7uzGPbrZajSdIv30pEH2fmav
	 WXrkQB4fiyGQZ/Vq86HuJtFgTOAW0WvCOvmxRZ21pnzOb3/J4uHS7vZG5FZo7VXE6TIfL
	 UDPh2i45xPD1gA/hrTA2tDiJ/wcalvmXglnPLN0ggftW87GYTaIt2YGtIcvCm6Cqtywln
	 2wb5r0NNc0/TaOfJidZoXWu/KVgCuY4Ab53aBKQki+H5Fl631VGmkTsBUWaEp7zUkFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XmM3zxZRdkKk3Y9hn7wZ5D/I/i1ox4pySuyj3dcq/l8=;
	b=wnwtnG6325ul93zQZqyQ5BS4ffMZhys3js+4QwUqBmLSrCYqVgTcka9zJKZtMqApPA65
	 6ja6zes/lv6SxTagUYDQYMfdxtCk4gc/eYNjtMbpTWNjQeXQW7f0DiJZtnfnWPqejzs0p
	 M22wf8Yqwg+aFBmg3kRcXY3NFZlVaCTcf/vCur+8fISwk5dzJI2kLVH/VRAHu4n63zc2c
	 YM+kSRSxLGXCGygdetBhNPQHF8UnMWwvVsksQl3id1oqyZZvTW/YcAxHg4Mpegl13vYy+
	 +V66fB+3NWzYW9KirnUNKtPm47K2GZCrgXoDk4EBxvjQtrgx9kG8Vuka2Sxo+LHdQgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7cp6nIg;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3605260A260F
	for <linux-tegra@vger.kernel.org>; Tue,  8 Dec 2026 19:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3605260A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7cp6nIg
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so7486166b.2
        for <linux-tegra@vger.kernel.org>; Tue, 08 Dec 2026 11:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756840; x=1797361640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmM3zxZRdkKk3Y9hn7wZ5D/I/i1ox4pySuyj3dcq/l8=;
        b=w7cp6nIg3wi5GYu/kXww2AjM99c65a4Mhv9LDmZ5YnO+YFoexTCx28nAd9eSaujN3y
         h0jb4xuw+FgT9i7TeELpEp9cVqJH7z9U8esA+rmXmuMQbbuMVrKwnqkOj5Pfccv8FWMa
         pU0PfKtkfBW94P4x1Fxv4ocPS7u+zSOldE1NpT7/qgPMbQPczeiXvv8gJpja/BJ799cY
         zUFWR8K2vI3F4Kpey58cYB73SwlcmAnN+UfFHYL6VVcHtfJcbXYwXGp+8csQ9CYj+Pef
         5mBYfC5gMLSPq0952eng+jziOaLEI6CCCXJxUsJCAPlq3kXy8mc+zvx3TdnENBeR9/4K
         nKlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756840; x=1797361640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmM3zxZRdkKk3Y9hn7wZ5D/I/i1ox4pySuyj3dcq/l8=;
        b=w8TwR3AqCY6aE8fWKbCMQHmvUTMNhgrvy0cvWQKyMrd/bbxGAsgVNOz0QhtguQ06A5
         XOTIxl2Mt7+eDMyHpMI8OaHwyIM6LJNv1vuuZRG5hY5DfsLfOW+/FKFnR/HvJt1yRUo6
         m7MopWJQkKeRWn2vMVGU5pfGk8FGqQ61r6UrlYiQZFYsU0vAjpw5oYrwo1CUfo0g8hdA
         ykgRlMiD2mAAUKTjFgCubJYsjADvqIMHdF5VF9Dnf9l6VC/TU5tuQO7PseuIEtMk0fYp
         RDnvMdltOYVtxlZ/nJRqOkMJtcWD73DphRBfhEoIEiwlcRJ326ljbNGA3kvXYDS56NPV
         v4Tw==
X-Forwarded-Encrypted: i=1; AL+hErHmwKUPtLopY+M5uoBUgJNxewYMhkvdCw1Bscb+dYRpHALAOHRmZCEJpFXMj6M8VVPQe7JmS3AUl42ZMQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8NcbJxg/AEf4vOrJw03wjCix+IxqQhvUjoQj4jpOex7A+thzwc
	lWXN40HjSQ1iUHwwq8/8M5icKaRJhqulwKsGwjrB+t1WOJ4qf8n4yDWk
X-Gm-Gg: AZFdTZepDGFtksbnm2e0UfoU8V+FIsYfUd8os7hR9xc7uEfImNlbCDlk2ZqDykj1vQD
	KJW67vvdJh70edbTUhy1cJioC1MmAwaMBvpnEJ8ePAp9+8jToahATyTkt+4PdwfmIJFl3cLQpdN
	zZLAFA0Yu+elinCS1wnv5hsflC24Rzhw24fDsOaryBGGY3xftF5eWwmw7b5ch8QTJfiZv2OlabA
	ZlxZLktq0vSSNTv7LQB4j1BdEF+MYVkNnNcEm9KFidggO8mXQXbPKE+8ydQNVXA9tZpAdS7CrJ4
	SLlnd20y+iD5PjIyod8EnW5KLeznQqCtyruLeGMf0lo4Vgw8tli+GmRtHl+cJ8vogzlDk3fofY/
	V3e2xmOAiQ5+q2EV5m6AHCGPNjjpqDcwxoWQzHKUMckYKv1f3/hktmDmKwGfPLDxXSqLAluCpyM
	tDS1ATUolY3/OhpAPXQBtMcfxLnDl8iUTeT47uJf3gc466iWVlp5+ovKl7vjjAZMBv5Jxf+sRje
	/NmdNu5t/HQyaSJlR8uB7QVnDdMUKw8ol0/hs5aZd6RfPn+tO3WDelkDbwzPHq/yDwvhR2/YKgu
	WIlYy1cgg5gimygd/I5xpG5jAiSbOmS9RPW85BnTKbruKBqwkaepr7zI8h48LLXQBv0rI47Z6aZ
	lSk8VDTWaYg==
X-Received: by 2002:a17:906:d1c1:b0:c50:475d:980e with SMTP id a640c23a62f3a-c55965a3758mr25154766b.38.1796756839608;
        Tue, 08 Dec 2026 11:07:19 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:19 -0800 (PST)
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
Subject: [PATCH v3 08/16] media: tegra-video: vi: Fallback to first supported format in try_format
Date: Tue,  8 Dec 2026 21:06:37 +0200
Message-ID: <20261208190645.69219-9-clamor95@gmail.com>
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

When __tegra_channel_try_format() does not find a matching format for the
requested pixelformat, it falls back to chan->format.pixelformat. If that
channel format is also unsupported, fmtinfo remains NULL and later
dereferences in the function can fail.

Check whether chan->format.pixelformat resolves to a valid format first.
If it does, keep it and its colorspace; otherwise, pick the first set bit
from tpg_fmts_bitmap (or fmts_bitmap when CONFIG_VIDEO_TEGRA_TPG is
disabled), set V4L2_COLORSPACE_SRGB, and resolve fmtinfo from that format
index, returning -EINVAL if no supported format bit is set.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index ec4729ff3159a..b8fd5e3633c41 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -409,13 +409,28 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 		return PTR_ERR(sd_state);
 	/*
 	 * Retrieve the format information and if requested format isn't
-	 * supported, keep the current format.
+	 * supported, keep the current format. If current format is not
+	 * supported either, fallback to the first supported format.
 	 */
 	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	if (!fmtinfo) {
 		pix->pixelformat = chan->format.pixelformat;
 		pix->colorspace = chan->format.colorspace;
-		fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
+		fmtinfo = tegra_get_format_by_fourcc(chan, chan->format.pixelformat);
+		if (!fmtinfo) {
+			unsigned long *fmts_bitmap = chan->tpg_fmts_bitmap;
+			unsigned int index;
+
+			if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
+				fmts_bitmap = chan->fmts_bitmap;
+
+			index = find_first_bit(fmts_bitmap, MAX_FORMAT_NUM);
+			if (index >= MAX_FORMAT_NUM)
+				return -EINVAL;
+
+			pix->pixelformat = tegra_get_format_fourcc_by_idx(chan->vi, index);
+			fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
+		}
 	}
 
 	pix->field = V4L2_FIELD_NONE;
-- 
2.53.0

