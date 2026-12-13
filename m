Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190165;
	b=MeMi6Efy0Bz74UWTcXWqQBGgouL/Yd5d9qOZ/3RaSXdhZTOq6HexHkAZkPBu7DwS1r1k
	 q9JePY1wly2ImsCVVDKCCU7O2gevHvayUzfhc4xyTE/v+B1yyrlXyl+3DtZay2P+NJvzb
	 UGRpHaooxJCkgH78nbemPDjsPKJu33r2m7DUz9NXu+hpZ9/JPp6TA82nOg4idc8JltmPo
	 zFZFin9Ea8xDUiR3I6IIgrw7g4DJ3nuXO7kTxasTezp2EiDXZ9pj8N+ww/vyYRJzIZE/A
	 tZjHZFjmUmCIw3xsqDD+UKEJr3Y2fQDcf7gGHaW0eTEclFgMKGYjlu2NTBAwuwrngVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9gWJkEvrKop9zgEA4lqOAoLfE/tpK50w/9ANgi4n0jE=;
	b=rG1uOJBf5IxbgQ5lBBtiGzjNTLtAL/kGcsQJtizyhA9RMLInMaKNvfECoYBRz4uD2AIZ
	 WZmtrcU3P7BhyajGWsySGmGGdP683XDxkksy1tpA2jSfX0NouUnfFceK1ybCPbsvMqh5z
	 7zwoqvqWKINeWLNH+McJL8eZ8g1c5LNUCZCFVusDGUfB4wq3oS+aIy+LzNgN6npfJ5yMx
	 9LCCNM0C/hnd9YM5iVlAbjW0K/quB3HkeLmDwmEb04ZC00DjHUMW9HXLED4Jv/+/E11fy
	 V5kg/4i5M1vm1xO+ODW9IFiZAcT4JrkFeSW4lrqr8OnpSeRpv9fxsW4t+ffjGsGcd/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQQx24rV;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FCA606A32C
	for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 19:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42FCA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQQx24rV
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so31202655e9.1
        for <linux-tegra@vger.kernel.org>; Sun, 13 Dec 2026 11:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190164; x=1797794964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9gWJkEvrKop9zgEA4lqOAoLfE/tpK50w/9ANgi4n0jE=;
        b=GQQx24rVBjU5PaEKnDAD0v8mzeWEx+PeRHkWdGvbOVquLxNaxYuuyk20e2X3tWuYZC
         3d7OCEc1V5pwSr++BMfixGahbWvRcqS60s7tXUEUw1f3O/sUmFfBUZ+qKWF7bZTzUDEw
         iJUk/jKZp83NwDfNi8PJ+lX6UG/FlSllh0GBfbePly4+guajUuoWXB033wQIpOyjoQqd
         wCAM7EWdGkAaDThlRDnJck+0VVdcTLx2dOW7Zau1k59HhEWk0lg1ZJCgF1bLtXVyhEC1
         QwmsoPfJ4GKR5N6ezE7kf0+73IehpIZC/U+c7o3rbPF1tnVgLhqT8isWG7/CclbGMr08
         mxeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190164; x=1797794964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9gWJkEvrKop9zgEA4lqOAoLfE/tpK50w/9ANgi4n0jE=;
        b=xwdihkBWS/NvCbIcvGLE/8747FEIK2xhAvvnyYeeHcm5LiQ/CUgTwgGaHGOXyxRQGo
         XAld8Ec3kbxcSrm4Kwe5fzaQWysZIJqqSfmQGr4yLlmf6sAZQ/7mqjeYRDS/WbZqbnlm
         T3x/uZOZ3DAxCgZh/kEGNDSCf2k12JzEtnkJhIn1EC4zfhtwJ1glV+YzADr83eTbVa8Z
         a3TlqdFpFgyuLsHOkK6W8F58xC8dnC/OQNVRURsSVtw5fJC+Pw/GYdsqjjnqFqLLGxM9
         ufM9hz3Eyfw/ZbXdEalbOwSWQRE44EtgdWP53iZAQIOvnnRTHLsKjbe9NVqWoQu5dn4e
         79qw==
X-Forwarded-Encrypted: i=1; AL+hErGDajEhKHICRGWTST5MlORBxPKz4OOQdvQALO0yTTaBXSmaXk6KlYqaExuZBiAwlFWwsCeWvOn7hXNCbg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/nODxNNT1k7l0e8muLy8Yk6ibeKKQIgDH+1OHLfqAzTNdx9R7p
	n7QjvqWa/Z5c8Sbf7YKlt8QkmGPdC25EEsuBLz2klIZZTejXi0SVnhdU
X-Gm-Gg: AZFdTZeIAifathrQKG15NzGd2XeNqcWdRJwq8EMTEa0XwdouD2rZGJnz0yxNYsji3bD
	FBPSj2QTbRlDYYIruj9MGpNFuQGqDBdBfm8IflVXQLPJ0W7nCPzYirkNMDq+gwrjQDolGDncrVm
	RVe01vqzHh95T66+YT0/uH1HNYEqYCi/9Ca31V1JEDs3gJVNd6b7b9jrfuc9YaB5xEtN7agnis5
	QDEsp7bDN5gY7mVuXJ+oYJDvtlZv9bp7oLy5VT3NSDJMP4UbV1KndH0aBviKvQ42vxoaENb2+Lj
	EXtW6SdgjIjt6vQSxihZcIV2qjkIMnXLF3bb/MlN98csDahKCZQ2WRAt8cidhEb8T6z+MD8v6s1
	wG0GQqqJ2AqUV9beFMCvTwZXJoGRpJBDWWgaVDQ8SilsnNm8/gljNsgqvl2SpUUuh5xJ6V81cpG
	aApDvLCjO6/ZzQO61skyWhMDCnOBPdK5DJkYaz3c+eOVPc+q8H2LT+Pfzvdun8BcqmYpEX2oxxR
	+j0KvET+uqLWZYp7PheopCXrosF8B/PP+XUpghQt0wrPEICHi7K9nbVr7kCF5xeJYbRBrYeRR7V
	C7Q5eExzAIvNVZQigQToDhLW+0NKpHsE9hRjQ0OGjLLIlepkwZxMoxUciVC1mFXD9nOLS8oTTL7
	dFRih
X-Received: by 2002:a05:600c:8283:b0:4bc:8888:bef2 with SMTP id 5b1f17b1804b1-4bc88d50b0dmr44512575e9.30.1797190163670;
        Sun, 13 Dec 2026 11:29:23 -0800 (PST)
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm4998180f8f.59.2026.12.13.11.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:29:23 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kent Gibson <warthog618@gmail.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Josh Lafleur <josh.lafleur@outlook.com>,
	Alon Bar-Lev <alon.barlev@gmail.com>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Eli Gavril <eli.gavril@gmail.com>
Subject: [PATCH 6/6] hte: tegra194: stop GTE capture before disabling GPIO timestamping
Date: Sun, 13 Dec 2026 21:29:10 +0200
Message-ID: <20261213192910.2934104-7-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213192910.2934104-1-eli.gavril@gmail.com>
References: <20261213192910.2934104-1-eli.gavril@gmail.com>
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

tegra_hte_release() disables the GPIO's timestamping first and returns
early if that fails, as it does once the GPIO controller has been
unbound. The line then stays enabled in the GTE, which keeps
interrupting for its edges.

Stop the capture in the GTE first, then disable the GPIO's
timestamping. Forget the line and return 0 even if the GPIO step fails:
the GTE no longer captures it, and hte_ts_put() treats an error as the
line still being held, so it could never be requested again.

Fixes: 09574cca6ad6 ("hte: Add Tegra194 HTE kernel provider")
Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 drivers/hte/hte-tegra194.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/hte/hte-tegra194.c b/drivers/hte/hte-tegra194.c
index d77588851cba..8d5a803075f9 100644
--- a/drivers/hte/hte-tegra194.c
+++ b/drivers/hte/hte-tegra194.c
@@ -695,22 +695,22 @@ static int tegra_hte_release(struct hte_chip *chip, struct hte_ts_desc *desc,
 	gs = chip->data;
 	attr = &desc->attr;
 
-	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
-		ret = gpiod_disable_hw_timestamp_ns(attr->line_data,
-						    gs->line_data[line_id].flags);
-		if (ret)
-			return ret;
+	ret = tegra_hte_en_dis_common(chip, line_id, false);
+	if (ret)
+		return ret;
 
+	/* wait for a handler that accepted a timestamp before the disable */
+	synchronize_irq(gs->hte_irq);
+
+	if (gs->prov_data->type == HTE_TEGRA_TYPE_GPIO) {
+		/* capture has stopped: forget the line even if this fails */
+		gpiod_disable_hw_timestamp_ns(attr->line_data,
+					      gs->line_data[line_id].flags);
 		gs->line_data[line_id].data = NULL;
 		gs->line_data[line_id].flags = 0;
 	}
 
-	ret = tegra_hte_en_dis_common(chip, line_id, false);
-	/* wait for a handler that accepted a timestamp before the disable */
-	if (!ret)
-		synchronize_irq(gs->hte_irq);
-
-	return ret;
+	return 0;
 }
 
 static int tegra_hte_clk_src_info(struct hte_chip *chip,
-- 
2.43.0

