Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383411;
	b=UvITFl2BRYN8rMRXQF3r3rokLvyDBxevH9sb6DYLKksiAZbxuUS07c57eMZLjYx5ctUr
	 mB/9s7NA61Z6Rc2bha9e+WJCsAM/hR01oNoz+IIjLexNnJn4LL08fKidk+Ia2al1X/3Tr
	 GouQgpLGZoJdJ1si6Hp6A02RJSs0DUpkhmsl8Pbilyz27JdVdG0An2eq06SxQn+8ylJK5
	 VbyY0PHsmDYLOsw8EZNd/qQyADW/v/SlVosJrXQIk1vRZDg0/na4Y9VrBObEY30VgUgnz
	 IKIMgDlDkpoAp9rRfR5BqdapwzIcVRoUhuGo514ViIk+viYk0s1vSkSLQM3XvFyRfPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wfMv2hs2kHbwnKnSacT9FxCKtK0HVzAqpIu5OuOYZpw=;
	b=VCa+r5wTwxZ4GD623zXH3fGb/8KKE1HrEpZJhmBLAtKxNoKQDsuvB0uo1adNBqblRoAx
	 z2oioOfi2i/s+mnLOh9HCZ7wHSCEpPrJQsEu7yOGnhtGXlIdMlYlqZFZiERYdstcR6X4I
	 GSKr/fQyshHzEhnv+/9g2y6DmUKk+V0ZZcMe5DXukBTv/SohMCg9psbCvMI0C09rZZCLv
	 EP/yxSVRBIAA7InF57UvmCZmdzemuOPmEeCCR+9nDvyDb3iaoxB0P5hAeLohO3WoiT0b/
	 cffCCV8yQLpQYx9nQweq/nMjiFi+3nGrHEknvLkt5BJ30UkDt7QKdcMmWrNVtmjD4uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjLCMci3;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B391D606A32C
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 11:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B391D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjLCMci3
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso371434a12.2
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 03:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383410; x=1796988210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wfMv2hs2kHbwnKnSacT9FxCKtK0HVzAqpIu5OuOYZpw=;
        b=cjLCMci33o41zC+fzi/nKGDs2XPl+i0bAma46z5J3GwsKtGb6Wa33kFjzcC1Z25Z20
         rCm6Lx+dCS5cB6Gatw0P93uqgtavzzu2o3tRYMl+sR32tdTGJF1hq9HDm+3J4xpAVvF3
         v+yab2vQcYlDMFlcOEw8E9YiKuv+74mSw/LEC1KNzs4VQYIwY/gV8tRzLpMc5zMqXzC5
         9WTMBV50lo64d/qNzmCekmYC9ANtiD7xIsHlKnfLus0b/VGSNF57MfP9mrkwzLOHVIih
         /O0xvX9SzIU81rm44XD4VO3Iux1FQvJzwPK3qNzvOJNCOKntyXBSWob7ORrUCSEc+q3M
         mfeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383410; x=1796988210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wfMv2hs2kHbwnKnSacT9FxCKtK0HVzAqpIu5OuOYZpw=;
        b=rGzUgm6U2QL7VRcJC2SkmQ7ZLDtyedFFX4YRY5Cyu8ZCzw0FQBQ8B1SPUeM0xkkNGJ
         BZl6j30vAMMHyLRT98jN0qgGFovuO6AB28OUnGiPnfVuNT/DFunkG/pXQxgn5AjkhFjA
         H9nuU6zfIEbL3P+YxKhAnToUyHWQYmx3c4X/D336U44BC7+NAc5ju8cRKi+Nod8WsnXW
         YQCnFOQqR1cfX6UBy47dXoR1Xg89KVOB0SLFnBSaj8R9eJJSreaJBVVvRQoDD/FCwenR
         MADQisbGULHv6TYt+joV6RadjzLwetSydzsjTQpk1TUTxE7MSNWn1Hx+Zm7oxxUYZb8m
         3uIA==
X-Forwarded-Encrypted: i=1; AL+hErFp9/vt/5KhMCEXwuTRBSoMDv/0kqQsikx1caMMTIYCV4vEF6usTbnotqwOQXQ3E/11JRiu7W8GtWrW8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4A64aVZn+1yohdIS+JwQ4gWn+v2RaqpighG/OUnRAhMoHqHia
	y5MmKRdxEzLwKnNrqnQa3vA5SOnexfXIbL98Ji1GEiXD/eNiw6uHyHo2
X-Gm-Gg: AZFdTZe0ZUjJQRh6kxpPJBilSl+4qn3uppryTF1XVKZtbfTdBOBqom0vxI4yXbTOyEs
	lobHvYhwq3n+KGsrsIT2WPod5T9/j0megIZh43kwtsyKRG+eBR+EFgZod2ogjwsOYqG804jaeYd
	X3nGKoTyjb/sHBD9sR5T5cgTcZcVDEn4fePaNwD7HUUnWTjc+65X8ZWXuilnVLVJ76LuAauFzVx
	+1PbW2g9DPn+aN5HMatXQWVhdQ+cjFVsXQprj/94lOq9q6PrDx6TpGFSqoW5rbwOP54QIJ0jIil
	Jm9BMXYJP7f2gkdDA8jxv2PiHRcuV6Qg6y2hMcKe5k4nflUfRzwLHy/Rumwt+g43iw/DMO1KLHb
	6STr0PmUIQkrWDniJ89ETOd0b0FGiunPDmO+09NnqTXF04T8VKl8lnfL/4dgEZO+LlVIsIkNXJ8
	C5nDoXBoAXHNQxGXVWUGygxMXjp3JKjrWvher1wIVbQanVQLV0hZAqPNZexONJzfN6vjcXL3+cp
	Ldyzp2WbCHcNk6GyLjvHFzVwlmAMRmK80uaWG1XHkRIXtmqN68uexIdeWcAAR4+9OMZ1ZP6TEHO
	UNZgJsKbmbHNLipXDv7pnaMwtUVL8NVBTJVDlemop0vHhfeyhqFzBwydZyVe1O+IhthOCMNg2Jw
	ZPUM9mQH5FGuTvjS9uo7FJXPvkuZ9II5zPCddXIOuJPii
X-Received: by 2002:a17:90b:274d:b0:3ae:898e:a123 with SMTP id 98e67ed59e1d1-3b5e0658b82mr1274010a91.14.1796383409991;
        Fri, 04 Dec 2026 03:23:29 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:29 -0800 (PST)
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
Subject: [PATCH 04/11] ASoC: tegra: tegra210_ahub: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:13 +0700
Message-ID: <20261204112220.63695-5-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_ahub.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/sound/soc/tegra/tegra210_ahub.c b/sound/soc/tegra/tegra210_ahub.c
index 3deaa599f53a..943bd335eadc 100644
--- a/sound/soc/tegra/tegra210_ahub.c
+++ b/sound/soc/tegra/tegra210_ahub.c
@@ -2632,6 +2632,10 @@ static int tegra_ahub_probe(struct platform_device *pdev)
 
 	regcache_cache_only(ahub->regmap, true);
 
+	err = devm_pm_runtime_enable(&pdev->dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(&pdev->dev,
 					      ahub->soc_data->cmpnt_drv,
 					      ahub->soc_data->dai_drv,
@@ -2640,23 +2644,14 @@ static int tegra_ahub_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, err,
 				     "can't register AHUB component\n");
 
-	pm_runtime_enable(&pdev->dev);
-
 	err = of_platform_populate(pdev->dev.of_node, NULL, NULL, &pdev->dev);
-	if (err) {
-		pm_runtime_disable(&pdev->dev);
+	if (err)
 		return dev_err_probe(&pdev->dev, err,
 				     "failed to populate child nodes\n");
-	}
 
 	return 0;
 }
 
-static void tegra_ahub_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra_ahub_pm_ops = {
 	RUNTIME_PM_OPS(tegra_ahub_runtime_suspend,
 		       tegra_ahub_runtime_resume, NULL)
@@ -2665,7 +2660,6 @@ static const struct dev_pm_ops tegra_ahub_pm_ops = {
 
 static struct platform_driver tegra_ahub_driver = {
 	.probe = tegra_ahub_probe,
-	.remove = tegra_ahub_remove,
 	.driver = {
 		.name = "tegra210-ahub",
 		.of_match_table = tegra_ahub_of_match,
-- 
2.43.0

