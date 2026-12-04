Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383435;
	b=k6xLomNsLlTK0UUNrFOefktDrYzrhbPOFJdzk2WMeRdBy9mt4rP6mbqvyUYuCWxp7Y7W
	 gveqOATW2xU+fucnxrkoN99If8V/8pEHiowoY83tsxoBHfUxbdWpmi/72c7IixmCcDb16
	 us1Kc+HcklJm5/z3oPMUyTrFJ5W8ZRcx680FoRn376tOIWG+ngmjm0sQdIu3JCr9MTCJ1
	 x+8Js+02nejEUMGKnHO7CtkhpfJRkXhOQaHPjC3CJjxe+5URm9BCLI9QY/759xS8iRMrK
	 j/v6MiRNfpjC+E0PGugvCqiV15ukmrLgISJyjzpuOeK2q/rfrKQ2fiF8RdrIIXBP32w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uqmD5bN3++vT3vjhgDoVI0UkjUqwsOGMlfRRqL1bZ2I=;
	b=QAajzKXWalWoHR4AQCvitHe9eCPINsrIsM9KGdzJCmr+9VCnVUEx4hYOaeIhqy4rYVUb
	 tjzRFd+qcuTdOSz+c82axh8cdCftj9PE37FVq92fuTPQdzBDGpcgzAm2+WjJEiJTkgTHA
	 /Y1pS+SwxMc7c1aONE2bHciEUmqRJm3bJ2X1oYpSY33679A6eH7KOTx9vtlciJLxWOlxq
	 ftKifNYBhmv+IXdlKUqx5guSptFG76C1KpZ6DxXxNOfoyQPN7mEjTD5SRVwpppGtqM91O
	 pktMfKSEuA00FCDRK+mXgekxuC/dET0eGmokc4a9ZyucxQOioh5Thsp3oau0kNbt2BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QJCp1YN;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE84606A6A2
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 11:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE84606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QJCp1YN
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso1173699b3a.0
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 03:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383434; x=1796988234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqmD5bN3++vT3vjhgDoVI0UkjUqwsOGMlfRRqL1bZ2I=;
        b=0QJCp1YNXq5IrtsdEHf9w6jnLVivjjEjsDRWuZcz4984b4Sts2B4b6dD7hLUM7aViy
         cqpCAKc2TRMcxz0ejzmTUZYLtxnr+HLasYUsCe/s1ioZ+5jVt5Z7A+rdfRDPt0jVKfiN
         NSgJczX80tGig/BYXnY6mbwR83SNSgOrUDC8yp9bLKT3VL9l5pDGX5+j608BlQuiAqBa
         vG1bW3vc0K7vttXCnzZPpBLV28zn1ra8BqIAaQPZe37sw8A9sokBw+N7Szbr9qV1vUHw
         g1pLLH6kkDfL26uMtdNdQpPUjAbsdESWvri9+dsF9QnVK9wnyhtmcSpju0aqhXcCLV/f
         9yeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383434; x=1796988234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqmD5bN3++vT3vjhgDoVI0UkjUqwsOGMlfRRqL1bZ2I=;
        b=rXp2aCTOt0FgIqgAjjVudNb3dDOkKK5i6xxiKdtzhePkeebuROGJOlG/bJ1RFzv5NL
         Np+J1A1nb4vi7jxrHGWtdj8U4CpEl0q2Y25iSIfdCP3sQGpk91ZKUp8WnNLZDb1tbUr2
         0dd86RzAaIho8Tsw02nU4Tasng6CgjJrD6uqeVs922S/2QlJuQapC3FpAVjUGXA3U2Kn
         KrmzUQPf0ujxnqxX7op9Lbeg+jlMOJrFIQqG8R0BiVix5ZxJ1Z8QzFXpcsxt2Iahnllr
         24lJ4xqM9AW/5LSBrV56w9szdFN+JFpDapEz/o2qmaa54HYpid20hyAGzNtkaLxFcilp
         iWIA==
X-Forwarded-Encrypted: i=1; AL+hErEjv3zTD6HlK1GeBjefRVLSBw0AAQvAPq5A5qnynLMqMpc2frJhicywhTQyhFDixvDp6cUXdqwVRckAxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGnMb82uEwS9ElK57v2fMEePJe5aqOhQ0mNO+PPRrcFGlD9PvXN
	s6drQP+ela1YtexOZC5d56KQrl8qxRGuRgD4vnRhnwif+IiEnQnXTUli
X-Gm-Gg: AZFdTZd3y5bs4gT0rzQWZ+83N4gnM0wGhD6kig6wmhbNDqzWuWMRmuAjwGPxbDSnt/A
	lGI+ZXsn0XzwPZ9i92ZuR1Yy5eJDrql03Yb5aASyMaDiauEKuS82pG5V3m/mukkoSROQ7HSLrWq
	p/Sso+HzhJd2hTvsUA0OlkdZaVnEy3Ns/7RHV0UjKYrTlzlKeHMdx/J8vyC2mw2DFyyZAWWQklm
	GPWU/+pIKZvaS6+lNp0gJLn8uZpT0PDEz0lxeLoESk+1grH0g1OSszDuBkDxyNmZCoMvW4/ISRX
	4qY5/aaB3rCxt8n5rj+qqbWrkq3SQAHTZCblk35JIiwntECzq0JyVx0t2nldeo/YXRu2lj+1BYh
	wOOjrqNJkaRIEQicyA/Kyb5IAsbwED6lsPv9DOb+aSVDVnU15uNe03DlBjV/vCtbx6g3in/7wM6
	JdcJs93q0MzQgsAwLwAudzrt5o9qlQDkTozlOObxtpJ2SMNG6fn3wDUDLF/r7pfGnWkw9nd9YP6
	KJpvtfXCVHiSNOxHCRQ81gY7wxQ4/ZBLo8LIvSt7bVBp7Wp5W16s0N4ImlwNEkbgzJTDxu3VjAu
	oPbK9eE8nET70qloIDyFt4Lnhx52aFE8jhNuADps1a586542hQ2ICFGy9q+c+zYDQKTuxIU7Pd8
	7kPwVueri2lviOAQJV2NgCXQFFGhFLcjkqHO89lYfsih1
X-Received: by 2002:a17:90b:5848:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b5e06194c4mr1005663a91.10.1796383434106;
        Fri, 04 Dec 2026 03:23:54 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:53 -0800 (PST)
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
Subject: [PATCH 08/11] ASoC: tegra: tegra210_mixer: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:17 +0700
Message-ID: <20261204112220.63695-9-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_mixer.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_mixer.c b/sound/soc/tegra/tegra210_mixer.c
index 1c19c8c35466..c97b8491f661 100644
--- a/sound/soc/tegra/tegra210_mixer.c
+++ b/sound/soc/tegra/tegra210_mixer.c
@@ -924,6 +924,10 @@ static int tegra210_mixer_platform_probe(struct platform_device *pdev)
 
 	regcache_cache_only(mixer->regmap, true);
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_mixer_cmpnt,
 					      tegra210_mixer_dais,
 					      ARRAY_SIZE(tegra210_mixer_dais));
@@ -931,16 +935,9 @@ static int tegra210_mixer_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register MIXER component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_mixer_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_mixer_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_mixer_runtime_suspend,
 		       tegra210_mixer_runtime_resume, NULL)
@@ -954,7 +951,6 @@ static struct platform_driver tegra210_mixer_driver = {
 		.pm = pm_ptr(&tegra210_mixer_pm_ops),
 	},
 	.probe = tegra210_mixer_platform_probe,
-	.remove = tegra210_mixer_platform_remove,
 };
 module_platform_driver(tegra210_mixer_driver);
 
-- 
2.43.0

