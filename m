Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383417;
	b=nFtm1t+c0+BgWgboA6UmQtJHcEhaITCuraHO+AMn/eZxQJa971K9vVnkZ3z8cIjUp2Tw
	 F+wRLgfG6RL49LTBTPAJBg31+lS6MSt5wHS/30rQzQkSVfXtg/wxr8mckLH/IebbwEg3m
	 jlzjHu2+PczPxaL8MtM+QKwCh8EAhxGom3lVlVo1YHo27aVm78PQmABl55RkinOd2WExq
	 m5k2pMCMyaOGR7/AOYI5HMreJF/ebxaC7Lmb5CQADW6Gtgij3BQM2mmzzKcfJGnDr8rb5
	 WApDcPKSPMAI4wCU0jbdMaBl8RW1bLCq25INTWIEFqpWoeDaF9xXpxaMhgnUMJikuqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LSDh7CLcPN52GKCuSe8EllEJjC4/EOV3gYK988vQj5A=;
	b=mXRPWVT3B+9siuanh70WXVdjMb6mKtKLyWIwX8j61EKK5HfexU6pM8PmO1Nbo15vig/L
	 TxJv9+93zj/8RdC0Sk+sEEtNuuzc9r1S6Vt7Q7yCDVIBFzdLxILWwZRVDMXkdxh/GisWt
	 niQkXhW3mp7j8Z4p/uiVz8S6JLE58ulmTGjIDcBjgtxT4s0Y/m6H3xFnLX4hI23vXH01s
	 qemPtNGBM5IsKDTiQ4Fi0XSWYjWF7x8LPwKsamlx+ZrWgCv+6soPojIMxEdhPWSmoP/zo
	 hCyKgodqqCnvchF3TRy0+psY5AFHtJyezhxn0lEvWolyPXvxsqupzcrT8IYhbxV1DWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlEp78AR;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2BA606A32C
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 11:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF2BA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlEp78AR
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so550137a91.2
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 03:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383416; x=1796988216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LSDh7CLcPN52GKCuSe8EllEJjC4/EOV3gYK988vQj5A=;
        b=FlEp78AR7boeRHpnQko2ZxGsCWdGke8FoyUYkDQTa1bA3sAlK+1/fmwCdOoJl8+dfE
         4mgerFJsll85QFU9yzdhTti2QIOn5qIkuPdEviVBxMzTSBnlwH8fNZ9PtEARU4qwkzeU
         F8CyfwmjLaYIkD0r/Qz6SEGICjkRXZEf3WQH6ihuV/y9w4bA1IInVTPo7j6aMxj0LU2R
         oGJVtJzjy/R/paWAlSkO6hK8wpQSM9jn7m0lwtSflC8OMCf66kMJbTVJ/M2eCnrdbt4d
         JZCpGhhj7sSMj/hI1xhWSsgwPxcLqtI1EtLb+dYh9FYaEuV0zQiLYIbqPXcZ1ux0RJSC
         9vbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383416; x=1796988216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LSDh7CLcPN52GKCuSe8EllEJjC4/EOV3gYK988vQj5A=;
        b=gTpLO34fCs/YcCfEatcMz4nR5lowmX0nnKthQYKdMiuaqzglSFwewS+75caXxHIprO
         srK9/eZ/T+3pVQB3MB9ot34+p24zT9JaPS4dg5BtkAuo0Vov17VBrS1/5K61vO2Sx4+4
         4C16YY/E3gt3fvuMnYS42OglgQhF6fEY2/1w/He+/ovFfArYH6thISJ3zdg+Stx+CSRL
         jOCnlhIPpyN7U6UNPwnX8JQIoh+Uod0qDZ9VRss4DSw5oQSzDHVpIxhVOQcEAl7IcEb0
         Hs5EMTVphLoa5K92KgLXzwqSkCRPuYJsPC5ZxZ7gqtjMTTF7qJtZjJd6vyMKPmtfeY/P
         U1oQ==
X-Forwarded-Encrypted: i=1; AL+hErEQr1uelmU3I529rMJ/AAnaDCr0pwuDFyVChaKOAyeIvWbyE0pSXvEHVGS+RjVAnjPe+rSHbc/JWHhCNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjscVdl0mCjU17+c0eXOJDA4NfHddvZG1Vo1iM1/G0yWKG4ofe
	XJryAQeqVsLuyC+BwOnSfKeB80JYPemklf1twf43AfUvIe9ebkMIhyt7
X-Gm-Gg: AZFdTZcMfivWK4LMQ6Ry3zhsTuiPkUNTYA36U3rhlJqwBtnSCPxW0XsTBhSCTwBFmzq
	QdjRMGXOfH3m5CuIGDYYoWafOyFXrwnsmKQMGYEPJ5UNu+QQqpxGGZQrmClv4tvnkjt/XKyXyM/
	WB7iljeQOxJBNs6y/W/Ay77UAttgT+LYb/JDs7A01FDMbkqcDBvAWBFnWUkrn1SRIsP59NTQBZq
	ag6IwktYvWALVLl0xWpK2Cwdy4PJIZ5Cl2LlkmF6XOGrwXQRXmeALX7HvZF3DJiHcavIwJnmg9k
	l8tC+TSul39gtcjOtTpjJ4CL3F9KJZ9E3jrn2Kor/7bQqWI+NtXqOJGP7RlDTEnlteg5yJEyn0M
	hH0GfMQCbQjAHyoWOX2s2JcvjqCOS2cWNNmqSD/gAwX8pUW3gQ+4yfdW3gotCU4c3VRUWgiuox6
	imD9GdvhvbXS+WkJ3j5a6t5zCKBf15fuR8N88r14++RWpM9gOuHDJBAknBXJQeetG9BjXiYbHVr
	zwLlbCsOOio0Nrf3GdyTZsNeXoS3raHN6xhV2QPtj+Jy7UVK4Nc5nuUIiaGRnVEnP3MA5GLk8kF
	02WJydScWJEnH/HyGNxc7F4soYOIhYbgiS5nLG6WvMWDfyV225222dj6RoOvtxCH3yavth3z/Ir
	zObZNwptkmI9IzDdkVFNY0SOfpSVSgO5mkpHL1DKSGQro
X-Received: by 2002:a17:90b:4a46:b0:3ac:e6a:1b2b with SMTP id 98e67ed59e1d1-3b5e04855aamr1669963a91.0.1796383415932;
        Fri, 04 Dec 2026 03:23:35 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:35 -0800 (PST)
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
Subject: [PATCH 05/11] ASoC: tegra: tegra210_amx: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:14 +0700
Message-ID: <20261204112220.63695-6-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_amx.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_amx.c b/sound/soc/tegra/tegra210_amx.c
index 2288656a3278..a549995896ff 100644
--- a/sound/soc/tegra/tegra210_amx.c
+++ b/sound/soc/tegra/tegra210_amx.c
@@ -763,6 +763,10 @@ static int tegra210_amx_platform_probe(struct platform_device *pdev)
 	tegra210_amx_dais[TEGRA_AMX_OUT_DAI_ID].capture.channels_max =
 			amx->soc_data->max_ch;
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_amx_cmpnt,
 					      tegra210_amx_dais,
 					      ARRAY_SIZE(tegra210_amx_dais));
@@ -770,16 +774,9 @@ static int tegra210_amx_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register AMX component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_amx_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_amx_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_amx_runtime_suspend,
 		       tegra210_amx_runtime_resume, NULL)
@@ -793,7 +790,6 @@ static struct platform_driver tegra210_amx_driver = {
 		.pm = pm_ptr(&tegra210_amx_pm_ops),
 	},
 	.probe = tegra210_amx_platform_probe,
-	.remove = tegra210_amx_platform_remove,
 };
 module_platform_driver(tegra210_amx_driver);
 
-- 
2.43.0

