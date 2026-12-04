Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383398;
	b=geGd+c+LTLqOjbhH5HZXVliIC5FqyV+K5Rs2yglqcLdSBJ8wh4eJhe4QzHQFovmLscKO
	 myheD4kZp7vjjo1FAY5UzlLZ6bPBU+BdzWJtzU03rQuvYsfn/PB/dEHZvmZBvEJhy8of3
	 wLsGRwQYW2uXFJOBCt259GbEH5TCX5f2ZVjtG4Kl3gbp5/P/THgciGbie7GL87siAZ0xz
	 VFZ0jfll32cAneOpBwwi7By/4Cf9FCyM6ysAj9NOFE2mZPM2WXsfCXFtp6fdBLoMFPyYp
	 xXWUAxkAgZtHHDYm7tCb9U9Wey3JKbMfLGkplWxl6lkDy3iTjs7rM3PyUiEiFIBve0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HlkkIQhH/g8X+a657BUKkfQfSxWERxKE7SxNI9mxCAM=;
	b=cklbCqZLT0t2cxILGn9Q7MhfQdrNKc/D2D5KmQVKUDjYwZhju/wi43Z/pBJQq1AyImqn
	 6zVf4JLfnQXrcDc20RRkPK2opqtQb16JCpy13WMDMq9Le1byzMTfsk1j/mPhKJfGtzofE
	 rfZarchAD0yvmaMXHorBkMbhiUBXaVJt8CxPfbXbRvjuKrpyz3WVHIxgTYl0pCWd4Qk65
	 2W6nYI+HGOFn1Yrnr1I9zoSDk2lLCEMJ41jKlA7X1Jy0XIy081Zisxh6eWU13uERkIvfG
	 rQTy8w/65gqHL3dtkSwIZxst/jB2RnO8j5rhQsc2xPeUjtAwVEkBJ5Q/6JINdIi+C1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbH9rIKT;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9694C606A334
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 11:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9694C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbH9rIKT
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so420270a91.0
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 03:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383398; x=1796988198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HlkkIQhH/g8X+a657BUKkfQfSxWERxKE7SxNI9mxCAM=;
        b=rbH9rIKTqziaR/axMg96tXW2Dx2n+3CEu1275JoaI4pmMc2Ynp/gREWSzKAjC2ecVY
         87qmNPOQif24zr/WENWsxaBHDczeg9+BdYRjjlVvqldyNv8JJKpv9qiW6C1Y6x+ONn/T
         LgdIMgCXjSlRWeomUO4aglXTrhMTiM5m6hjLSlcidQNGfCtn7fpa5bNKjmjE5lJO5tld
         LgFfqksul1JV/FCITZIH51W2vvlJ05egHWWM4Ynsju3k+atAMfaMIQjwD2fKibF0vlf8
         HS27pwkzlMVEmlRpCsn+vk1eGdLS+onQrpgM8OHmm4H9od8KU+Fcw6R+krBjRw7dj8LU
         Mawg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383398; x=1796988198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HlkkIQhH/g8X+a657BUKkfQfSxWERxKE7SxNI9mxCAM=;
        b=bSnHTiIvLzf1PyxYIMN04PHptyF2wdZQ4mUM61X6vHozPQQQAfdxZ+hymZx6Rj+XpX
         UP400VbhpQYQhqbUW6G0htylSuTxKhDH3lU3ayvZlppydy1ElSNNflrxSM9HrKcNwk2M
         nFx0G5bTRje/pn4ur9NNGy51NdTwVqe2TzxHW9p/UsU9EHWecQf7n/W7Od/mB9PX33CS
         VoC26SYzfQYEYYRDh36v9AQ6nUM2i363o/08MDqCVbTUnfw48GnRIMV+uiOshkL75PpS
         DkaGik327RgpjXgW1+paikWA7ILD756ht2Zwyw4aPZwSaqiZI9wmSHJ8NE5Z4l9290po
         yMMw==
X-Forwarded-Encrypted: i=1; AL+hErG8/+AoWWEgRP7cEkfrRaNEw/x163pnXCe/AAZiyS+AGX8R4Xcgvf+1rUB2muUUoUlFokt6lhYtEHHaXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFjHH8LhltnwCGZT7HeNDQwWPtT5ElmLu2gdR4NdmVi3ZDr70P
	8/ZBSBqHgn+CBXRf9K2UVcCNiStEdiSC1LYBt5BRIwyFatvcl5XJ5JLC
X-Gm-Gg: AZFdTZfvkI6yDv+mdkZ7ydqspjrIYm5N5iESudjQ1muciGD2D4UJpBPeQGdoLrzA4t3
	gmPYx/3uuTuEuGOoRp1GwoK+wJKlMcGoSxfiOgEUqKfcw8rCyabRI7IkNtraC0lN/VsgkxwkCkq
	a/HUZiWM1HQs7SyCIQXYEpqlGplVt+FYrmBA5z4ayGikj1GvV9ybcXrB8Z1RYSKaG2BjhwflECG
	Dv6LnD5Cd4cXQEsx9b+xvV8D6gKoP0Gnn23iGkrr04EyjDbOZn+HIISAEkKBuz2HJXVQ+0RL/57
	z6tvcB/zUMkMNd+jnbZ+ZEHQEKUAPRzRwyCPlTUg7j0dC6hKpYV5WgL2jgcMN/x75AsAQuBCgZ7
	8TlcamrNOX0NjsSheuv5DgCYed2tNId55cz7oBFLRu5AomoN57JuX4zThK2WuRPNOw2syy3fzMe
	Fn6hc8FP0n2CaGQaZ7WDEp1364LlTVrvzEM2oKaV69dAw/cAiSxtIWqAKbVCPaR7zw6PuF6U11E
	YjMvIiTA+j075Gp+9y9vk3OfcK38OzK93WoslcpDzsy498wGDR6YcEBCDRzRArPl54UcoS/9uw/
	8vwz7ylj4BdSsJaQxh2CpAx2mMbb1XaIZKwMsM9KauFpa6OlJuRIYF3EFWCVxZNtooipmbeEIaS
	SXS0kJK8EaozQQ3ZjkxLOCi1i4NpQ7tJd/IJxhW27Lcxq
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b5e064b515mr1316871a91.59.1796383397820;
        Fri, 04 Dec 2026 03:23:17 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:17 -0800 (PST)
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
Subject: [PATCH 02/11] ASoC: tegra: tegra186_dspk: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:11 +0700
Message-ID: <20261204112220.63695-3-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra186_dspk.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra186_dspk.c b/sound/soc/tegra/tegra186_dspk.c
index 8896f4f937f6..98c6afdf8a66 100644
--- a/sound/soc/tegra/tegra186_dspk.c
+++ b/sound/soc/tegra/tegra186_dspk.c
@@ -510,6 +510,10 @@ static int tegra186_dspk_platform_probe(struct platform_device *pdev)
 
 	regcache_cache_only(dspk->regmap, true);
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra186_dspk_cmpnt,
 					      tegra186_dspk_dais,
 					      ARRAY_SIZE(tegra186_dspk_dais));
@@ -517,16 +521,9 @@ static int tegra186_dspk_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register DSPK component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra186_dspk_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra186_dspk_pm_ops = {
 	RUNTIME_PM_OPS(tegra186_dspk_runtime_suspend,
 		       tegra186_dspk_runtime_resume, NULL)
@@ -540,7 +537,6 @@ static struct platform_driver tegra186_dspk_driver = {
 		.pm = pm_ptr(&tegra186_dspk_pm_ops),
 	},
 	.probe = tegra186_dspk_platform_probe,
-	.remove = tegra186_dspk_platform_remove,
 };
 module_platform_driver(tegra186_dspk_driver);
 
-- 
2.43.0

