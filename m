Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383423;
	b=250DxbcIzt11RZjPgf1iAiRMtoWgjONIfoWIBFn9Nald8IEkDVNtQYYOEl5qPVoVA8PD
	 dsm1xMimK9p3nV1yPvH0+SEzZU6k8SwXYs7j+DAFMTmktwaiw1SUEp4MQJEclU5DN5oHQ
	 WiZlVbwIYQTCZj2Wa6vJ5eQZ0AuElpx7cZIxqKjgcA6bTR/tfGK6rANwfLph6VPcfvybs
	 ZLWMLQkwRs6RKD3c1Q4MBPid+A7VXa/LezE6HzJfrO44oLVAoRK5lEr38tWUYiGBlLjIZ
	 6ASjqjknxPT+Jgk6J/+UC2Iq7j1XV12W7Ar2DS3eMsE4d2TsROhbSrV8IvrRElV/fJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=btma0jrgGsMLItWcZo+1uhu5X87BQy1vd6UkxWy7OfY=;
	b=MpIT1C24Y5qetAkiiNs6RHT4wZC49YIxtgJVAdEX1zjYD8WcfMcpaJakrRMrlqvK3yyt
	 dNwy7BbF2PSLg2qBSHm7yJBp/gzqRq/LVgUJ+bRm70cKQE7WhmtK1DHqRLwjc3ak0wId9
	 7U/aESVUId8PGTPJoi3EC/8p6u7nUCzlSPAUM07PQZ08TNjd7cyIcK46YGixjOVRqGeEg
	 nBpiWH00cw34Hd3/Hu2qqQx9i7klV8hi64WXgSmzjhC2O3GPP3VZFeFBc5iWfCsQ9Wffx
	 OYGX9rDbeaBhsjqw5QvwU5ZM4pVxQjs/ylaOApqBlwCnr7BipGeRjaXxe3QEwKDlXSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jX6Qi55d;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0907C606A680
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 11:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0907C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jX6Qi55d
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so576320a91.0
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 03:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383422; x=1796988222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btma0jrgGsMLItWcZo+1uhu5X87BQy1vd6UkxWy7OfY=;
        b=jX6Qi55dJCLWVi4C+53c50JzAgi9aGB3vCYQlMiuVfqqS1rw0cXzZECGiz20+W8PjD
         0x69wQ33oLBYbG1RpB3LQLagHaq9lSa4+SnlsxIxi7Lplnwuj59CO0fbhyohFX5FZ2JU
         5ASqq+mG1vtxOXvZ5A2Eov0gcG2KGDhi5s4dEs18b6mgZptAOOQgSa3MZKzcomJYqUmD
         gCHe6JYnoIq6Ce7oHIbVX6XFRwjpGc9TjMiVTjqwh/cHjAq4tQRhpbSn8Ll/EIsSGxNT
         J8URWnOKb1LPVJDxyGCPUxVllA+tAdeHPtDOj35BTvjuR2b7zs4axPxlt9AijALwho7Y
         HZrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383422; x=1796988222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=btma0jrgGsMLItWcZo+1uhu5X87BQy1vd6UkxWy7OfY=;
        b=1K2/1woGR1LQTV3Op6UNanv8PUSUSckEU6JCexdw4f/FtKutvOl2MOGAKkblmwUROP
         PYx239s35TuYB44RM7DhOVvV1xJPj7GVbmYsVlOs2xt9pZNNVBdMhIMxTBbTr/Bf+cHR
         EQs2kDmw7NHPGuJUYBx7JdGPTJxJw7ZK7k8FJm96CcZgwkPH7DepvS2Reso79kVGtf6v
         UCEQ4tRWVR2ofHwI4fS4z9WB1k4C+5i36U0supdfZx187A28INEv4fF7/USDvqFhZUuO
         PXjcLvNQmnIDeyigc1ji3o+m12uvZ/nv5tAHlmiVbbziIaEuUddDApcfEwStLNSSUFkk
         eNzg==
X-Forwarded-Encrypted: i=1; AL+hErET2OCRJHNemMrnmc/noJ89SgQAB6tFXWBlPlFDOg1b3JXFKMCfNePsNjCfu2FtjLS5rFoZaI4zZGLnng==@vger.kernel.org
X-Gm-Message-State: AB4q+uEt3F1HDWDk7NzxEzq9j7VWU3iuveafFBogDsjlf4K/g8ATySXJ
	Dm62EfqinEAuRbggaITqajibPsPtRUI/vo+Od3Nds3Is21IlQEXqkp8o
X-Gm-Gg: AZFdTZeO0YNFyY0cxo/Apy7MFjB/wqMQsjbCm2peVj0u8YlqR+BqXlZm5PLCmQntt/B
	WUbqJaQa5IZ2Vr1WGMfxvEtZaHy+tWijsjLZFX4daC2AXd6qthjPO4p/MKbh19YmTrnziOpTOa0
	aDOgGu7tqytFFyT5+8pZXnyEmNSCYupZFC80MHdpPZd1p+IIwRSboU4QfXHwVMUf7Mniu4bpRFQ
	dAiYPbeo2FucuAU1ewFYwxlGGOuPplOrYNFVcCfu2zgm6LPYsMDVE/fWkow5o77GPPfkT/u9i2Y
	q6wikJrdps+PPyPCQJlwTHR4BIQZTUE6EVAautbMV1ek8TnK1AjCnay/07qO15AUjFnm7mkQ+hL
	/6rd7uarkSOpDYBZZEgiE7n/2qSleMDPOSMlxRkt/ba/qS7Slk8gXUsc60i90pLURHvgcb12inb
	WqCH2sjVuvNd63ysl8PHreYMBN437EPJQlgs4b4fkadahOO4juToD+zdeFQEQrUl7uEC05JODjD
	vMH4j3f6ZDZPWN4YkovMBlwngmNKPLqRsuRQDW3T6tRyV2BW9wKVp6RwhI1u87/AdC+fLP0VZSN
	h/Riy2zaQ7I7sBwW9ARWMQSgfTt5mH3sIo1g0UEy3Rn4lKahDTTXVo/jquascPhpCq3uUSb0/3v
	Oepov9d3Wif2Leh6U511pokWJeSUS6Q==
X-Received: by 2002:a17:90b:4d8c:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b5e0653970mr1614072a91.14.1796383422031;
        Fri, 04 Dec 2026 03:23:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:41 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sheetal <sheetal@nvidia.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	u.kleine-koenig@baylibre.com,
	Danilo Krummrich <dakr@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Piyush Patle <piyushpatle228@gmail.com>,
	Chen Ni <nichen@iscas.ac.cn>,
	HyeongJun An <sammiee5311@gmail.com>,
	Anupama Kunkulagunta <akunkulagunt@nvidia.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-tegra@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 06/11] ASoC: tegra: tegra210_dmic: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:15 +0700
Message-ID: <20261204112220.63695-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204112220.63695-1-phucduc.bui@gmail.com>
References: <20261204112220.63695-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/tegra/tegra210_dmic.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_dmic.c b/sound/soc/tegra/tegra210_dmic.c
index 3123057abfe8..4a9e7d0f1c57 100644
--- a/sound/soc/tegra/tegra210_dmic.c
+++ b/sound/soc/tegra/tegra210_dmic.c
@@ -522,6 +522,10 @@ static int tegra210_dmic_probe(struct platform_device *pdev)
 
 	regcache_cache_only(dmic->regmap, true);
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_dmic_compnt,
 					      tegra210_dmic_dais,
 					      ARRAY_SIZE(tegra210_dmic_dais));
@@ -529,16 +533,9 @@ static int tegra210_dmic_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register DMIC component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_dmic_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_dmic_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_dmic_runtime_suspend,
 		       tegra210_dmic_runtime_resume, NULL)
@@ -558,7 +555,6 @@ static struct platform_driver tegra210_dmic_driver = {
 		.pm = pm_ptr(&tegra210_dmic_pm_ops),
 	},
 	.probe = tegra210_dmic_probe,
-	.remove = tegra210_dmic_remove,
 };
 module_platform_driver(tegra210_dmic_driver)
 
-- 
2.43.0

