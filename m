Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383405;
	b=uwIki7YH1Smtk2LCF3aHqq+YTNLuQB28n3AKo1Tm3BTCDpZb0s7IruR4zrlfRTIU18d9
	 KV+GyQjz8L4Rq+CU4StQdr8HXiiasmvRce8BY8FV2TEHVUegj1eIb1Vlqt/xa6epcPNsc
	 yLBR1KZjX97Xyfn0bw5UkJ15gab7uYu2UxRtJ3s/C/52TDHI+6kcm5QfYmx5YGbsvGgqJ
	 Agd3uvcuhQ4VRKOq2xxc70Yj+uAhgHHAJPiPSXYWyoR5It8qZFZzN1SKlBFIKhsTLK1Qy
	 y2Zg/43ucTpf8uFhYGmTQCHejhU0Axoz+xczt3MBklfdV/SJJ/FFUb9dtgO685/43pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Uc/+gfN4iCafP0k/JG/IwJmPyn5IC7Z6kNaSYZCXd5I=;
	b=PlPDMm5GLGbIG7Ix6I6j2r7QF3HD6wn8LAuWcwTAdptEh1N+HMxpvk9C1ZS3bWjczWUq
	 wgVggMOg1wZ7u/9fFD4ZoqX+OGtIic3li1RF7Tz7u1BfdsInajMT7pTIx/EbpniZAu0Wf
	 lN8AfsXZZMfhx4aNIAiSWeEpKd+e+2IYBlCB8BfzIUrRqgNTUz0i9oTmYbv1rByezzyFu
	 R+AwM6EUU5G3vfc5GBHvLYESLPNCI66Bo5W2ILQmiGFI/tkAixKZe36iTf9na8gI2Zo68
	 tBrW82ztbI2pyjkP/44y5urVJqkUYWJwfRH+wNTbPPGplBlJ/1XrLStapb4k6ZFY/ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4wXqT1J;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C57606A333
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 11:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C57606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4wXqT1J
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413997581so575272a91.2
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 03:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383404; x=1796988204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uc/+gfN4iCafP0k/JG/IwJmPyn5IC7Z6kNaSYZCXd5I=;
        b=P4wXqT1JrL8Ihg54IpSeFaoWAIUAipxWUF31vFu8Ezm4ScfwZLK4GS0uGM0jTtvrCi
         XgoD8gQwwYplLa9vgAbF8TYc4dVrgqCxxp91mlVbtEzZWVNfTFQuY+Ib/Xp29Nf0MIuH
         LDXY4lFjE5e7ot2uh5rTPB8Vs32mtQy32obDltOVjZw24zCJIG+dVUM+PGv2tTXbqBWx
         NldMiV2yHWk2aiOQkWulZNxQq2wIaU6q9imyOIkXnUJ/VXqjOQJlAVCvP1q8shV/I2Ci
         pCK1ydxgoTwIF+eWYIlo6UV8mZbko7nV72nVH6kCxq+jnj7l1qn250AxK6kWSpnZAN6C
         4/gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383404; x=1796988204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uc/+gfN4iCafP0k/JG/IwJmPyn5IC7Z6kNaSYZCXd5I=;
        b=qpmrEmyuIij92MXYr9yqquq0X4LRuyaNQeiTxYTz83Wdvnr9mSDY6KbSoIbMPI3oHf
         u37O4F3ly61wCtNGeZg1tXsGpZLDwOKO1fIJGe7SmBdDPhXWO3+tkS68okBYP0y/uAZM
         1LIh5x9+NMVPxthkLj+3qsdCaeu1B5ZFSEyiAfvB+OAVJAyrj6LdZo33LRCwRafYGVHY
         XgMGvq3Htm5TGTBw4fOe64FbqF+ig1IZOF5Vynm+xtElqN1zbuqbWB8CQBmIqDN2+7Z4
         WPry76CPZfTefOn7G9WnrhesHQSmCFUd3AGhGhPApe+VlV3Rb+lBOoirhtlx7W/xGuDb
         ScVQ==
X-Forwarded-Encrypted: i=1; AL+hErESaxP3wPxPuXsC7+kd6lvwjGGP3JTm9pHgXONKFk+Vk6VFSQ8f/Ic2XgHmCT8sVSZdWXCI49yp4QfrEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uECA6JUU/FaWFK08dB61FHwEooUy6NOJrpoLSvQtMPzG8JKSGie
	LBgKn7UAYbc1sptqvtWf/cAzouQM8g+3Fgfc8+JhBs6FA3UbB3AtdGKG
X-Gm-Gg: AZFdTZcD0oKUVmpnbScN1/HZs9Wc1z9TToa+/DzDB3Hz8LIFmi6Upx5JzL0VuhNTfad
	8lquE4UFdiSLnaIKF+v9S65+U/+Tl/IhPScLvTKgXyQ9efzGwrOE+BhwRK1PgGiomYThI+0WLAe
	LDB3o82Cds28ad6Tp6GPJ5i9qKt56hj8P7XtUwnMTELespG0MS1GHd6tlJEzEHpNQQhorggdNin
	6jmmmCCQSPvA0AnAWMdUi0Nr4wmOk4rt17I82Fq3oK0HzssuwQW0YtemVa0hmDRPml7ROIIWn+k
	/FuCUlYFmj39b8vIW0oFImfYFj4q2Zt3v2bM6MOXeZCs+PtZ7C+49/Zxk0dPCamW/BJvFN++5jY
	Qhn1juY3nguaEbC9zDKTaCniSvlBUHwKVKB9bfLI0GD5mRj5h4z9BYV4RdwsQ0HQhca3RGhVpjr
	J68oAE9sA2M4rBInpKmFqglY1l3/xJkywE7rAFlkJWwT+EDaPt3D4+hLxo/McodCSSSGuZmMp8o
	iSjioEa8NgN/SEyDZSVyAMK0I/7iJUbqnSZLz5uW5FBwpoH+LrIwye3oRnrS6gCAaDp4G9FldK5
	CwSpIrjM3HfJUVrKd0inFd4D+1+Y0SqgBQo+VE+uOQHB7Ofzbian1t7z8frobe8xlZvrpqXEMJk
	WmN/H4VREFfcWl1f2tmpWsjpNqlLgC0STixtZmMqWx0bniM3blnOc18+eTTo5Bn7fWg==
X-Received: by 2002:a17:90b:514d:b0:3ad:4a8b:c6fd with SMTP id 98e67ed59e1d1-3b5e064cab3mr1320726a91.28.1796383404063;
        Fri, 04 Dec 2026 03:23:24 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:23 -0800 (PST)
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
Subject: [PATCH 03/11] ASoC: tegra: tegra210_adx: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:12 +0700
Message-ID: <20261204112220.63695-4-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_adx.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_adx.c b/sound/soc/tegra/tegra210_adx.c
index 9b2d9f1db511..238527382a11 100644
--- a/sound/soc/tegra/tegra210_adx.c
+++ b/sound/soc/tegra/tegra210_adx.c
@@ -710,6 +710,10 @@ static int tegra210_adx_platform_probe(struct platform_device *pdev)
 	tegra210_adx_dais[TEGRA_ADX_IN_DAI_ID].playback.channels_max =
 			adx->soc_data->max_ch;
 
+	err = devm_pm_runtime_enable(&pdev->dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_adx_cmpnt,
 					      tegra210_adx_dais,
 					      ARRAY_SIZE(tegra210_adx_dais));
@@ -717,16 +721,9 @@ static int tegra210_adx_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register ADX component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_adx_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_adx_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_adx_runtime_suspend,
 		       tegra210_adx_runtime_resume, NULL)
@@ -740,7 +737,6 @@ static struct platform_driver tegra210_adx_driver = {
 		.pm = pm_ptr(&tegra210_adx_pm_ops),
 	},
 	.probe = tegra210_adx_platform_probe,
-	.remove = tegra210_adx_platform_remove,
 };
 module_platform_driver(tegra210_adx_driver);
 
-- 
2.43.0

