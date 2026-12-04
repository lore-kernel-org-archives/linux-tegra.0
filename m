Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383454;
	b=AwR+qcGOvNy6ug0G/cr89U/Fk5eYjblqXvpBJG9W6xJIHh5mEfo5b/tlNQH3ambHoQsN
	 zWkjX2herK8SGNsk5aNBqkKNJRoQ0Jvuyw0YP5ImifjPjV4rDXjVk0G/v1xDHkyIShRqn
	 i9bzokZzLAxTVR41KI2po+20tn8HOzriRygCUhrFASqMtBbc1JsawinnrYm2GFvBa546m
	 QRt+dfjbJkv2yyWwuhjX0fpoVN0Mu9TWQywcygQqq21CU+AskHJEoJlehZ3sziLqUuHz7
	 DCbOv1bfZOSpQTw5VStAj/igRvuyJa4UUfv67zD5NOHEGhCUHyOiNf1ZbtkmCxHg/LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GztamTfXUGA2uHaH3s7iH+eHiVa7ALQB4dwbGeTKWlw=;
	b=s7uIbV8dmPuIsaXBxwPzLkMcgU6XnEyEU4vc9I1c30ZV6QWyYi+paQyIXJZKWyRFFRkH
	 wNrLgU6YFl82i+kUSQ4Xud1h/o5qGQbHQ1J9dIZ80A86hug+F+BMicw6ftyb0auLySZMv
	 uQ1uCgcHd7lu/TwJOF0BNus3kIYtstLN2ehNpdDUOyw0reHF5+LNGrfXMz5POxBNwU4Az
	 Gb/20G8p6296t7FoJnoQiZrBHxEjWKkV2KzloSJ1ANl03GNj3HpyZX3V9XaJGa4Mzpyqq
	 HzRdf1yQQTHYdZjZUS6cx25o4+fnpn1aRFpcfJRu/EFd7PrtS6RoPRTgOMZnfJo+r8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCJyyPcZ;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40B3606A69B
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 11:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B40B3606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCJyyPcZ
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so420685a91.0
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 03:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383453; x=1796988253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GztamTfXUGA2uHaH3s7iH+eHiVa7ALQB4dwbGeTKWlw=;
        b=UCJyyPcZg1ZubdQzBn/trFZmslVbd6PtDi7H5hswjEjAxZBVRQQIr5rEX95g9V6g+R
         BJx5odjRb+m7Ect4MfIAb7CcZyc8Jo1woOf/zjJYQZAtUg3p2UKZ9VauRcxzYYQKoK7E
         AV+2xp69HYD+5FIwfkqdEWJ3UGRGNjCL23hX1Vs+C7N5LKE9yneS63mxEdei8gsyMytg
         gblOB5DGnufBwi2mhkfdf2VKW4dFS5EoFOgoj6FGRgw58lTnqBshyefWnrtERbRf6N17
         dnR+QRFpZOzwiMNI1cc+3dSRNTfNgghdBbzf7gsVJryh1HAKrGJKTiPFszLHvGK3u6Sx
         RgKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383453; x=1796988253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GztamTfXUGA2uHaH3s7iH+eHiVa7ALQB4dwbGeTKWlw=;
        b=tT1MQys6IBrcEc0WPdSjecFP40fcoUpvBQhnNqT7e9k+yobKBPUmOHWGRprRLjnpU1
         4EHYA06u4X4tyMjh9Sk+4op+vMUHlG3k30ZfPpmobkCT0dpxyI7b4cFjq7S925kCIZwL
         xtLZpKWE4K7WIZ3ZbkIqMT3qjCt8GKvDEnBrIwL7h0+uQn7hLIpOxsq2PrZEJD04+zvF
         o3sbzQiI4M8vW7CR66V3qozwEieAmmkZSh52ssY/Kl/jovXd0JkGEMhJAIYKOZw7LCbY
         HNdB2gT04kJ3ZCz7aXIJTMga9d5SCkEe60t+a9BcDMgj5XrceSCwVq8S/YpY/y9RQz6m
         Aamg==
X-Forwarded-Encrypted: i=1; AL+hErEig8rlXk9QsRP4NVJlZHx1ikAMGm5TMxgl8cK7kY//JOuJBssdhRHlwLRddyYi0Uheaocpq/X5+GwyJw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEWr0mqTIjUb0XnF6NQxrc8FUzH9oxbWuylh4ttm5E4Lmp/UBl6
	y5hsAOJdhHyyF22y3MiaUQWkbp+59bRxUWd0zK6Y9BEIPbHW27CzD3SK2Bnzng==
X-Gm-Gg: AZFdTZeuZwpwxugOZTSFM7YTI8njF1VRCNHB4pqsCxOzMixaGF9YwiZV7ATE+zj/xmZ
	RgITiLK+WdT4YTXsd+YnsxDctAWHQ5G40ADsMLfagFJXjHAndL0oiS471QN5ewatwrmB2jvf+Wr
	GqgcYddVlCH7LkKqSjOegdqK/Aztrbq0CYOrKr35OeXJvr+4bd5E/RXhF2SamJDQbCWrTAd7pPf
	KCouFFvGhFlRs3ooKJutqlcVKTCl6VU61HUwTNXq9m+0a4UYink0AarzClxWQBuLh/U1TOoG9gO
	9szIgn+SHf7NWAeqHc8n4TAi4R8UBeeS7ptn0kJyqKgu42opKPtCX9rIuPOevC9+ZcryNqUYPtU
	4N2kd8pzaaeXuLXKDbNlr0A8+9yPNSxnSCdT+xpiiNfjG00akgS2/B3Kv3pkOC85tiQWZWb2cF8
	FSGAuFAn0Slad0Lfn5T/BErM5ixdqM73dpT6+ht0V/zaT9okORaQ5/IIZzA8TZdboyxHq55oIWA
	+MiGZRgyoHNsxRYcIkpsOUVLh9rdqmPSBT2LUw/aocUyqRL8LKOIxHxDustmdBX4FSKEvENTG6w
	wPJlRMUeJeHeQDnYQ4NRAd/rO5lMzBTi6QzGHsxU+oxriwkxuqVHTowN14Tqv66Qe5WprQn4rt0
	9RhAvTehJZoXXOhZ9ND0iYbYN6qC/rt9AW9jhW+g2JUfk6u20uWXY6Qs066DhY9WtOw==
X-Received: by 2002:a17:90b:3c09:b0:3b4:1bf1:988a with SMTP id 98e67ed59e1d1-3b5e063e237mr1386288a91.55.1796383452920;
        Fri, 04 Dec 2026 03:24:12 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:24:12 -0800 (PST)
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
Subject: [PATCH 11/11] ASoC: tegra: tegra210_sfc: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:20 +0700
Message-ID: <20261204112220.63695-12-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_sfc.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_sfc.c b/sound/soc/tegra/tegra210_sfc.c
index d86cb2276630..d9e5b5a6fb47 100644
--- a/sound/soc/tegra/tegra210_sfc.c
+++ b/sound/soc/tegra/tegra210_sfc.c
@@ -3604,6 +3604,10 @@ static int tegra210_sfc_platform_probe(struct platform_device *pdev)
 
 	regcache_cache_only(sfc->regmap, true);
 
+	err = devm_pm_runtime_enable(&pdev->dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_sfc_cmpnt,
 					      tegra210_sfc_dais,
 					      ARRAY_SIZE(tegra210_sfc_dais));
@@ -3611,16 +3615,9 @@ static int tegra210_sfc_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register SFC component\n");
 
-	pm_runtime_enable(&pdev->dev);
-
 	return 0;
 }
 
-static void tegra210_sfc_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_sfc_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_sfc_runtime_suspend,
 		       tegra210_sfc_runtime_resume, NULL)
@@ -3634,7 +3631,6 @@ static struct platform_driver tegra210_sfc_driver = {
 		.pm = pm_ptr(&tegra210_sfc_pm_ops),
 	},
 	.probe = tegra210_sfc_platform_probe,
-	.remove = tegra210_sfc_platform_remove,
 };
 module_platform_driver(tegra210_sfc_driver)
 
-- 
2.43.0

