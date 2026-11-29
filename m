Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975665;
	b=EDVGw1cskg4Ovt2A4ZOXBdyE8hrBXYTuvoPyQMpZ/eZD85G8Vc2gGseTWM6tETuKLzHP
	 LOK4iEmzkAMB83JWPBlLAyB0N0v+T7xAv8HZ5XlaDudaJIBN/uTGqLa8KQO63E/P5N1Iq
	 rGdNkriN70zChXLxgEWftXuW8iQSmPLOW9uMRXycr9xE65di5dVvv8kcTB+9vPYUino+i
	 +h/+e37aPLPz0KFXptg7vW/dAdtX4acmyUDH7mUz4DeDVTTecDnRGJWGHtdj5/5gweJ/V
	 sRWuu5SOw2AoCTn5CaMzc11BLxZYGY8Q2eSvraRVMRgZdjqIeJwo2mo5Y0eG+nX9tXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
	b=KyqCAslq6rphYGHW/9O015wEa5H8BPZj6DhbG0AXvlV78UIzgzaTNs6WHb6Vx/O9+Zm2
	 gB9mh5brj1PB0jHj06FklG96dTZZdcaxW05Ckahx3sUHnuc+qLm9JoiOyf7WCMBUVT0Tt
	 jJj8KsMIJKmmHD5kHVwlAeXz2wsILQ/xMsRVPu7EMgTXGNz6+tKh8mrPjBTmVjxSg6Twv
	 5yb0BqCjp+vMQdL+HKSWMbi5VT9LVZ2Jlf2ffrwANjj0bVsXIZQE2GSsAi5H34Azg3cIv
	 NW/B9lUBtxZfPa+m7bP5uWJ0mKC92x6SnxVb/mqNDHnfT83ivGB/dSmBrKfsFR6O9GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fu8IRn9r;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20804606A688
	for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 18:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20804606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fu8IRn9r
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4395d31228so1656718566b.1
        for <linux-tegra@vger.kernel.org>; Sun, 29 Nov 2026 10:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975663; x=1796580463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=fu8IRn9r2reaDjGM2VHfVoDbWJxqeudysYQ0tdZm6N/tMRldHkW3xkTpxiVA3K1qMH
         t5rijFednyhxv+VsupI9g2cRH4aFFZdk+pI246xmhkJ2fesZ+81NkNCLF1tCVsbTViyo
         in+Ow9vWEh5Evo2bsQAvS2B+PKWgDhsSg33bSf1o0Xn1Wm6sVKcGOZ4719YhXjGHP3tv
         /zJMgmTECHVsKzYyl2gLMlT8xjNSi3CX9XPO732buxg3YZWtVkPANG4IM2NZQDAdxDWm
         Cw02z59jvlJyVk5IL6kLM4QohgZ8XEbT3/hsNbye3g74w6AdewWL1za6TGffJdzuUScc
         P5EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975663; x=1796580463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXRJcpTU9QjIzfFe4B7wSxdmLX/xKKkJafzMNhCePhM=;
        b=A0rbkiPWN8qmNMhB8RKBUbUDpy9QLnxnrpzlkgNB/tOw70Y3KISKpEd5PGLRePvkP6
         pr3AuM2K2twHgKibuNxKV3IsDRliQdtb8jALQ4MtoLo/s0rTthxb+UQMM6xSXuu7++hu
         9b2sgnJkGQoQE8xjqVcCyzjkY+OwCKQH57OTNCGKOMM4zzs7rU9JiJDC6/IzTQYU+Gvl
         3fp8fWouZ/0nxKlyxmawYXpRHMJ/vg3tQQplSm416zBYJQBnr2Y7ht8db68Zzh4/bjV9
         LSj1+lc1zX5vMKuVxknJCKsFw0DBsAPR3tiMNciAvxuU3BxInZxcfzIqfi6hNRJ1iyod
         KskA==
X-Forwarded-Encrypted: i=1; AL+hErHM1p3slz8rm4zl4eN0fYMq7aTFF5dl40AgkvnZex87Y0shKP/NBgVBvW0XmOFUmU29gbu6kisAWAf45A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/W5hnA36ZWa6DX8rSF9e7pZOuJ6suGTOyjqLL7epp3dMJlPcST
	XD9wRLjs0LgseNUSFS9hrc/rIOIqn2TmImjkVi4QnE2bV06B+OuVJZyllNnwrw==
X-Gm-Gg: AZFdTZfEF4khTdJ2bZi98Nwqnkj+fWJyUhHS4LCGRjjorgA4bVV5ENJ9EtgD3wYh59y
	fK+W28KCvA4uYI/3nNwlG5XngvFfzfZzkYMJYXhhgYO9nyFEaF/PnVmPf1XM+5hIw51JpeluZgY
	2+O6su857gTrNPrfdrA+bngagTqepY0vfINHvyRtCulKLp1xHzIieIgy+LxG7rY2xHmC/ZXpsN7
	vphagKtUaUD8gvh+qAYa8CXByup4JPGemfhsgOVM/jLyabedAA2WWto60d7wUq2G/rev5gGJ22P
	KuyJjyShYwXRt9sGQ1l/hMt+aDAoiun6/nAXv9g1FPy8OGI2cN+u3JG1YcokLs9kH7RxHwo4vvl
	/SzAnufGRx5Ze927aG+sz3FMzNcjv6le3MXkJEGoisKYIriqYDeCM4eIRK6Z7JHpzyKtuy7Ovpp
	pOaCq4i2yNMIWii5a5PobKgYSAoCXvOR3iVvbJFYOGEyuB65TMjuJFnD7h61K/nLOrrLGfkiBEC
	6HiXCrkZaGtoKjqB4IxMmia8PHmESdZc1vMOjxK7Eegd7HnFIQlGmcPT03AbF/l+C+o3neME9lt
	bgF45ffFXFoLz3dU37kV1Q/i5JjyuVqE8zRTeARQ4a+2dc0uPtGWlnrTRbse1WkLBkeyvx8torU
	ql0Oow3gHQEJFIxPXZsJuVaaLTS2laIw=
X-Received: by 2002:a17:907:a892:b0:c51:5589:355f with SMTP id a640c23a62f3a-c515589b2e2mr2546388266b.5.1795975663411;
        Sun, 29 Nov 2026 10:07:43 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:42 -0800 (PST)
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
Subject: [PATCH v2 02/15] media: tegra-video: vi: Drop controls consolidation into VI device
Date: Sun, 29 Nov 2026 20:07:09 +0200
Message-ID: <20261129180722.142186-3-clamor95@gmail.com>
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

Like any video-centric video input pipeline, Tegra VI combines all
controls from linked devices into a /dev/video*. This behavior is no
longer desired, since it causes conflicts when controls are duplicated and
does not allow including controls from auxiliary devices such as a VCM or
flash LEDs. Remove consolidation of all devices in the pipe into the VI
device.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 24 ++-----------------
 1 file changed, 2 insertions(+), 22 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index fa6114f4b9c8b..71921931457be 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -960,9 +960,6 @@ static int tegra_channel_setup_ctrl_handler(struct tegra_vi_channel *chan)
 		return chan->ctrl_handler.error;
 	}
 #else
-	struct v4l2_subdev *subdev;
-	struct v4l2_ctrl *hflip, *vflip;
-
 	/* custom control */
 	v4l2_ctrl_new_custom(&chan->ctrl_handler, &syncpt_timeout_ctrl, NULL);
 	if (chan->ctrl_handler.error) {
@@ -973,27 +970,10 @@ static int tegra_channel_setup_ctrl_handler(struct tegra_vi_channel *chan)
 		return chan->ctrl_handler.error;
 	}
 
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	if (!subdev)
-		return -ENODEV;
-
-	ret = v4l2_ctrl_add_handler(&chan->ctrl_handler, subdev->ctrl_handler,
-				    NULL, true);
-	if (ret < 0) {
-		dev_err(chan->vi->dev,
-			"failed to add subdev %s ctrl handler: %d\n",
-			subdev->name, ret);
-		v4l2_ctrl_handler_free(&chan->ctrl_handler);
-		return ret;
-	}
-
-	hflip = v4l2_ctrl_find(subdev->ctrl_handler, V4L2_CID_HFLIP);
-	if (chan->vi->soc->has_h_v_flip && !hflip)
+	if (chan->vi->soc->has_h_v_flip) {
 		v4l2_ctrl_new_std(&chan->ctrl_handler, &vi_ctrl_ops, V4L2_CID_HFLIP, 0, 1, 1, 0);
-
-	vflip = v4l2_ctrl_find(subdev->ctrl_handler, V4L2_CID_VFLIP);
-	if (chan->vi->soc->has_h_v_flip && !vflip)
 		v4l2_ctrl_new_std(&chan->ctrl_handler, &vi_ctrl_ops, V4L2_CID_VFLIP, 0, 1, 1, 0);
+	}
 #endif
 
 	/* setup the controls */
-- 
2.53.0

