Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383441;
	b=M5I0V9o7bHn/HXQktUjWxpspCuaW4jMHi482vcqvc8IlF4eIoAEdN9+Mmc4UH/wwdoF2
	 HsQJPl518sLUY6YfwdlxV9Cnb7/hfMRKTo5O2F70Qm+4hfl8qVMWALwSgHBXal8ei35Wo
	 Jnz1b5WPq99YT+5iRhO+dx2miU/pDZJgXZ/AUMzmMY3zkycGWINeoDVGXiTSNoJGBeYzF
	 ZxQ6C7qvlE5E9E51nwqoG/feP3RcN2Kiy4fBCQNsmIkXeOGSQyfoOgHuRy2fcuInrKLqd
	 6p9PSDD+NVXwBnFpaXotRw00VTS/gagGBW5q3E1g3lHBtvEdLK9cew/954HdQTC8AYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3sULT1BGDKawuR3p2tP00dsGna0XYxqBfQTn9VewC90=;
	b=IshWapeiXmrikJ/SXPcswlaqtqGxCYD5DhUjytqA0NuwBF2rdsaejDg2s0savBtGZGnF
	 MB+i+eI8YHPu08H21BW/cPJSJ5WfCPVpNIEqdMM+BoL+ODmPGDmRmLv7CSlyKGSUirw4s
	 RnmhAKWW/t3h6pQnb65RVrU1QFvX013oL9SNLjd1pJWreBlPs9D5OHqcz9Y2EGWEpLtF2
	 AVr897cYw22HoYc7/TQfd8/UBDMBpCKeYHA3fKkvKNRDcdDhP4BTAsnGdaaem6tVhX30i
	 bfNgixDfrJBY0Q2+VwYuptfe34jYeIsjy8xGhsMDgqVzZUU7XyXk/0jsg9WWS+Yq/Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZg3kqLq;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7435606A6BD
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 11:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7435606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZg3kqLq
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso578374a91.2
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 03:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383440; x=1796988240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3sULT1BGDKawuR3p2tP00dsGna0XYxqBfQTn9VewC90=;
        b=FZg3kqLqUn5Lc7ApPfPbLUK8LXN0INGXTjA6TqHpZMJ6PZJk8exOvw1MNkWMxCcSqC
         TTjC8+fMZMkcc/bQlLF8/UlOTTstv3YQ5Co62NO209GK8tgJM1G49zJpSR7a49q2+LgX
         Ba+eoPnExl0FroQPTmGr9XdH6dCkKe4wks5DrULzeLLPFm6hvS/C7fUN4tGvEryvkQUd
         y5Fw1hETqPu8mq39S1PXDcwJqaZxSW4g7jHoFprKftkvR0x1AOOkhf1mUZTrZNnGQ3VU
         YlgBQY2EzN2FY5uyqEEOgj7hCMOAdb977Z5UsRsY0WPU1EZUbrpWlTjGTsv5o+2W+L60
         MnfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383440; x=1796988240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3sULT1BGDKawuR3p2tP00dsGna0XYxqBfQTn9VewC90=;
        b=NIzowQ6sgttxQz2Ui03gBQy5cxcFZeQ94fetd4hp1ughBhrLgQ4YomUOoHqW4JeeBN
         ZPBsnr3wWqu8NAnD29ff563cFdddWQtQFCJkmorE8XKLPzToO6mw6WiWj1yvxSOnc7vR
         R7GVDMczR8XeHAcUTbLrgAeJNQUdcYUafaCeLP4xmXym1UzTA3OWXz2ODNtpI8GlDsaw
         CUc8W2bef63wUn6civUQw5WSgY5ClGV68mIVeFNwLbPzGaXdOzSbkWBOcEHw98ZP2Bl+
         /0sF8JNtbyQ7SJXX7ndIiAJzzLTNmB9cYKYeguBvJS2+gI9FknhkWkVuZRgXDm+VUVk2
         459Q==
X-Forwarded-Encrypted: i=1; AL+hErFahI2yPFDxO/a7Zx40n9c1ZHN7r2XCzhgrbB2oBY6Xzm9vUKAgtKAxj4XGl5z8juwINZJbUKjmTSelrA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkLWc9gpXoVBOd98alA+jgNOT8uohADUxCzguxCrLxIJ55XpBo
	mqa0NgIC4VkfR4k3vxaK7gF+Jo8LHmrOAh90z7qqrZWjLoOqEPUj0qMU
X-Gm-Gg: AZFdTZfz7NWhclZc1vvqXsOgg++imBR3oP9xoiMx944/gqkkPMoEnEeF2rrvEzPY6wD
	/tzC3UOcWsFrtCnFjYWxV2AUpEZfGSJ6UoSGRyvbt0TKiRJgcHhANhJGdCHGE4OGwZc4RyS4skd
	F8nyudlP4lXwWarPQgPhU/+QOCFMOHKC+c/NgR/y/K7gk6aLHZbquH3ogZgRHHShVBikI3oVSgI
	14DfX5JoqHJXtXOv9f+LW6dXmPZEIjZFAcr51codG+v0Qv45jblbtEBi28UZnshcWLSCJzBdJzN
	r2fiRYadjtRDNF3f7yiA5uP43HRciDwB9wNQ/gzpNbd+JBTJ65ynOFiW9XynOA+VAbqx6zYH+ah
	6iV1dBlxzcgjDw/PaFNw+wuR5zBFbibOwMOYF6FnG3l8ZH3iGFBuQNnexzWbmqtzE/Djo/XLT1a
	FEbqXxOY5oQPGAMB/WCD8wOiQZorBJt3hzow7fg+bJ8+0kHky0QH2r6A/Ft2AsmVW6/hIiESWD3
	TL4Z86uJLRi7VmVdoW6MQ226EVJXZgYpqnVJavZs1nq4LOWlYu6Y/qHH12JXkxLTvJ7ZWiBKKhf
	lzo9o291kTszD9ZYjJ8B5xs6RG+mhMFyYCfTk75EaCDHcBGRWDmg/xKGwd4dWS8cXvs2BBfMDJx
	cjXKXhAy2Ci6nzKrFN8Smj/Q/DZIB1WyH2FpzJXIxxym6
X-Received: by 2002:a17:90b:2b4d:b0:3b4:9d6:5be3 with SMTP id 98e67ed59e1d1-3b5e063ebb9mr1543583a91.11.1796383440216;
        Fri, 04 Dec 2026 03:24:00 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:59 -0800 (PST)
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
Subject: [PATCH 09/11] ASoC: tegra: tegra210_mvc: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:18 +0700
Message-ID: <20261204112220.63695-10-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_mvc.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_mvc.c b/sound/soc/tegra/tegra210_mvc.c
index a3f8aeb94cef..c39d29566209 100644
--- a/sound/soc/tegra/tegra210_mvc.c
+++ b/sound/soc/tegra/tegra210_mvc.c
@@ -739,6 +739,10 @@ static int tegra210_mvc_platform_probe(struct platform_device *pdev)
 
 	regcache_cache_only(mvc->regmap, true);
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_mvc_cmpnt,
 					      tegra210_mvc_dais,
 					      ARRAY_SIZE(tegra210_mvc_dais));
@@ -746,18 +750,11 @@ static int tegra210_mvc_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register MVC component\n");
 
-	pm_runtime_enable(dev);
-
 	tegra210_mvc_reset_vol_settings(mvc, &pdev->dev);
 
 	return 0;
 }
 
-static void tegra210_mvc_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_mvc_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_mvc_runtime_suspend,
 		       tegra210_mvc_runtime_resume, NULL)
@@ -771,7 +768,6 @@ static struct platform_driver tegra210_mvc_driver = {
 		.pm = pm_ptr(&tegra210_mvc_pm_ops),
 	},
 	.probe = tegra210_mvc_platform_probe,
-	.remove = tegra210_mvc_platform_remove,
 };
 module_platform_driver(tegra210_mvc_driver)
 
-- 
2.43.0

