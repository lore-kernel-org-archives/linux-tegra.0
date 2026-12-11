Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990782;
	b=jofEPsXQ4ge8AQKuowpDEAQG1fSs/CJKoesBloYBubdMfgdudJA7plqDSF5GmWbdmBM9
	 NV0psl9QztnbRxREVSBdjBXghiIV5Uy1ENd12ouMumsqXLO5FLavD/KjVbJx77lz63J8r
	 e4l8X94LtgsL9ssRrKceZAjNoVKgHgGNlB8ZA8BeL3gLQ79mf9qkpwYromM3G5LzCY9dt
	 JrJsWF81/cynycd5UskMT08qn7SG2iMDFT4kzH6vTF+iUJqbbOK8ov33vUowv9xNVI3VT
	 BTul+jeHuH/ENJ0PGEvYwlu2TINmpbZN+2sfdf0b4CutZzaGlaXZstGG8VWWNSw6FBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bw6HP1OgsTGvHJj91OyxS/6bWtO4DNkCLVqmhsh0izI=;
	b=2fA4lH/ujOjQvMnhoUM30LrOkulId7g6X1bWs0MUSwEegAU55ET/j8Qav8PAZW5d6bVO
	 I9ugTs7OIWVmebFMUYN6OtaQJvYj0GH16hmsmScWh+tXp+HL4Boi/ezZRfMiLawwxzNTF
	 ifg+b/cVWPYwxCApUtzgO/vXo6MHYXsgpXcN8wC1LquvA2wQoSGaXPjP3ycNRdy3I2WQ6
	 2Zz4p7SG517g3+NI+RAHAo5URmPaBo9h+j6Cr1F3KJG1+4Fb74pycO8h5NLPfnN+IFAJR
	 RLU80r+3gQZ0lvzxVD0KcssbLPRidmsg9TB2YT03rutMUi8eRr9S7HIBH5Pj5lshF9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bw6xjp74;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB7E606A32E
	for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 12:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB7E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bw6xjp74
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so934913a12.0
        for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 04:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990780; x=1797595580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bw6HP1OgsTGvHJj91OyxS/6bWtO4DNkCLVqmhsh0izI=;
        b=Bw6xjp744bQkyTMJwmAC3gxbLtcAeT1jPFrWgElvLx5NBdVfDvzVc7wvv80ddmyZ5H
         +sW/WbOAUaO+mwgyO7zdUwOg3ZAoQkOAKJGbhfmuixf8WrwgZJQe1JczJ+W3HlCVIdqO
         OFMRvRng345HKA0+JUpeD5LI84Uu3294QJknpdWeJ2f0MjlpMuJYEEDEY2kniZEw8G0z
         pxJ0C+D2SBx4rkw/KHIvpSr+Tkm57R+ux6ThPHbAjG86mKC2kk7nx5lvoGp4fEr1ZASL
         MLtoKwafpASNVBVPKdIDB2So4mbcCY6EHo8Ip6d1XUmEU85vpvBXeiC+dG7A1xtuc1+u
         mvIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990780; x=1797595580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bw6HP1OgsTGvHJj91OyxS/6bWtO4DNkCLVqmhsh0izI=;
        b=w7jR6HgwjdMUdHUd+FD0W6wGOeARXyq2SeVOJzQZ/bTKN2bS1DRelc2ni2h57lmrPr
         JOrDfz7AaAdks3epiYYciw1GSYp9QNd4eJEH8R/bPW0I7R4Dur4zLCPHVN+XrIIP6Rqc
         5RqwQRy8MNOYYI2zeyylGWnbNYKrP71XenoHwWfe5YXi7pjHiOZDewGua9Qd5qbRuXVZ
         cRZ8aNDLtqR8lvGfaAIywXHnVKMp+6w/bZ84sQd/som4FnQmw7Graqdf2oIYvx/jH0O/
         85AInLHZ/S9GuGFLvbaCTjJW3uWr6bsT1KkqrcyNb9nGRFwi4ffCfmu2tL1rr1eXizJd
         5jbw==
X-Forwarded-Encrypted: i=1; AL+hErGlye/ULAp8+KcxmAw62BoHq46RCCUKHxW8KxI6trVYurTzANJ1oCa6IWtiYqTFhgpXcuPFhtpcOCDA0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF54Hyahsb/lCw9hVwPHRLFVQSrCz6o6uTofAWvY7MD+QeWhkXC
	WHmZwazruZ5Bd+8NDglMhckDi5xSQG3J1ope41/BX4fb2ZU6KvnWBKj/
X-Gm-Gg: AZFdTZdi6nXNjh8AonxrCUUg6aBhAvrhQCGUfB76eEoMVlFqKFP5b2rUZTjwtQKCEsI
	jzhi+If2Z/u8A8pyWkBAu0j+ULGAKkptw5IJZvUP8tF++4OonEG37pwNJK7j6vreYTIFafeEM10
	JLL2bLVWImZ2iQUiXWnUZJPV+jNaIlSj2zKgu4pqgkPgT1Pu4q/v7+ppIBlh+mY75rspaYv8KmI
	G9py5OSAMTxXfVO58qXWMBJt8moTX27QFBs54HIamXUEW+RR5r1nGS2gUBL9AiLtD7ABZwb6m0p
	gNlc4jtPs0E9LcipWrSgKIjpYDHMp4i+Su+k/otKT8NupTRX1leWg/M7ogeLMA+GwW3lcEijKkm
	U/qGp0d7MpvPvXnt8uPxCFrrZIyE8rFAT7Eh7nNCE1XSqepcun6Sjrt5TRIcPugZpl11zmxykiP
	3qjcseWilM98Btom2i1RZcSokS82XySMX9Fqtq9Nl15Nh7UDfX0lcvgWhh2DqHSseT5hYWGiaWe
	XHstxH/vuVF6GW2XzN2mlUEk346cwwSfkTTSbHE71Waw6FNmZ61MCZW9aueYI4RjLRkRbIpbt0U
	jo+fV8okebnCkBS+momiv2dafVY4aa45Rdsn8zp8L7wbg+fx1dFDaQpoBUBjjL8PeCkjI9LEGBf
	+7rnUdM73Hw==
X-Received: by 2002:a05:6402:849:b0:6bb:6df:1fc1 with SMTP id 4fb4d7f45d1cf-6c16d74d41fmr1418016a12.24.1796990779799;
        Fri, 11 Dec 2026 04:06:19 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm634140a12.15.2026.12.11.04.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:06:19 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Hao-Qun Huang <alvinhuang0603@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-tegra@vger.kernel.org
Subject: [PATCH v1 1/2] staging: media: tegra-video: vi: Run channel_queue_setup() when *nplanes is non-zero
Date: Fri, 11 Dec 2026 14:05:47 +0200
Message-ID: <20261211120548.152463-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211120548.152463-1-clamor95@gmail.com>
References: <20261211120548.152463-1-clamor95@gmail.com>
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

In tegra_channel_queue_setup(), when *nplanes is non-zero (such as during
VIDIOC_CREATE_BUFS), the function validates sizes[0] against
chan->format.sizeimage and returns early before invoking
chan->vi->ops->channel_queue_setup(chan).

Skipping channel_queue_setup() leaves SoC-specific queue state such as
start_offset and chroma plane offsets uninitialized or stale for newly
added buffers.

Call chan->vi->ops->channel_queue_setup(chan) on the *nplanes != 0 path
once buffer size validation succeeds.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index fa6114f4b9c8b..12b61ef5b071c 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -112,8 +112,15 @@ static int tegra_channel_queue_setup(struct vb2_queue *vq,
 {
 	struct tegra_vi_channel *chan = vb2_get_drv_priv(vq);
 
-	if (*nplanes)
-		return sizes[0] < chan->format.sizeimage ? -EINVAL : 0;
+	if (*nplanes) {
+		if (sizes[0] < chan->format.sizeimage)
+			return -EINVAL;
+
+		if (chan->vi->ops->channel_queue_setup)
+			chan->vi->ops->channel_queue_setup(chan);
+
+		return 0;
+	}
 
 	*nplanes = 1;
 	sizes[0] = chan->format.sizeimage;
-- 
2.53.0

