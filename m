Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383448;
	b=TGnazntKFCS451M6JILijV8b4XEI/46br0JU69l91YarTRxiXm4C8DSYu+quhWbQXRl8
	 6v8QHJjrZgZsU0Pa1h1K75Zfokq5M4SISdslWrQnRDCaybHzrAez0d+NfknHfw/20XLRI
	 pzmHC698fkWXOA1wbxYgoCKUzSxT85Kj8tVGaTU2+kb/2FUHYudqtSZ7JC2gfQEQKhwNx
	 BIOgEY8aFlJbm7NrKUsMnP7IgiQ94AlLeWmoEhg7p6fchDshhCkTYRjMqgTEpydaxTvbZ
	 F9PBPCkvddYy78Y0D81YASBq4v1TiebRubPfpy0HFENp8zfHXmB0/KZMJNFzlhV1CZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tIWuB4GuxYwsF9Jul31hfiRSBEb0GKdeTAAEyLXrDwI=;
	b=YjdGISddpcU31sTXKNqkS8IvR4vHmgRleIih3NZi13ZqUNGAmlHGhuDFSqc4BhqCE3K1
	 rOO02AbPIdqFrrmQV9Vua7a+ecQoEkpU+3fmROCBdwAhyH10L8I+LBbmfzSE9ucfw8IT0
	 kUzC1wmkCAK3kQoz+dz3P4sEQBASLM5TNc6prm5KN1VP5ZmA8i6ZaHO5rtM3F5xfYnzNh
	 cnOGqa/CVOojFVUfyHNI9f7R/nAMOP5sFinmqS6/30nLbAzOyyVjcovUB61Dk26hqRZw8
	 Y0L/coGOeLO9RCVE0Csb/djYxn09FIKStTD4Ho8gBZLgEQB2xbR0sFObZ4NFB5tCvJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4uvmPAO;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7133606A68F
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 11:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7133606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4uvmPAO
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso497787a91.0
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 03:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383447; x=1796988247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tIWuB4GuxYwsF9Jul31hfiRSBEb0GKdeTAAEyLXrDwI=;
        b=K4uvmPAOMUfjIW6DUN6QhqwFwrP7IbV1lBvoqNG+xXR6gOqK9FMpnu1i3uHJoquVFf
         p4JVAbi61CikSF6a8XLgdab/5OQYoBEqhOX0MzmTghdxhU0Gz7UMSO+LO7axU+5i/F0U
         w5DuqDWYwYUfh3hMNNosP6A/fwSZ0n05KFMr1EBRpZCpGH8MA3Ydsx2IbqdrtUrfOEG8
         qlhA5CFXWXLp8d67uHF+ms5nAM7mmHrnWHxgX1AS+XcPk8PC5CkB94uUlNhqtjTxBd6S
         qUZomGWTgZyqKIslbOE0umm5KEtNlH78y4O8MAsQN7/YpfHNJuTPgc7qr7G+QbWI+XLL
         1u7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383447; x=1796988247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tIWuB4GuxYwsF9Jul31hfiRSBEb0GKdeTAAEyLXrDwI=;
        b=T3gltiBh7sTeLcRizT/FsFFBbln9OoFi+eFlEsSeYAQa2HSj0w7ewT2tPnJvR5H9sT
         XdJs/I1WSi4FbwcgLo3o1mVeq67dVQ/sd7OBxmMXZjM+7bZpWDqis6pOQKF0gKXvGt7c
         R8pIGEqEOtaCyuwg0S7CHMqvY6GCTH88zXuvOjs89w2yPDEPbVnibrSLq4xYll/+MBtE
         q7s9Jex+FO1dQH38U6vGGhc1r/LgGAorQlAGFDWCtUg9JHTuhfJxxcXpXQVwN+KN4cS9
         4IkFpA3VCHG9L439fwlvD9RFiXPQ0aDtF8Pp+ziuNjrUQfwTMQCkOI0Y6yXuG8tiypqc
         PL+Q==
X-Forwarded-Encrypted: i=1; AL+hErE+wkKiIbqhzHny5+9mAmp42sbdFIEne0dpfoQ2fhhcdVQoJc+wek3NL14b97el1jvuR3LmARdv6/7eRg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0hby+VFPVmWMJ0YKTndtY77hw6zyCwdFwXdrONOmDK1A6s/1x
	ApL36NJrGkPfBRc/zMlkYHTQJEQ59j3uZHmfYh1Eziek7bqqvezZ38p9
X-Gm-Gg: AZFdTZc4/3VieWxmTR8GZ+pPZ9rrxiS7X16wA4xq6Aa94/Hb8orQ3HyAWajIi7eoWAs
	rNNqgoRmDhOPs8Z0Ut8XptvpiaYTpgGL8kowI5dr1hZbToZYxCBbwx4w0pwTZXJNaFzfHyubjPD
	t9ZPaZM4gAUuL8YNAf9pjHKLgW9BoqklGuNLDGdIPVxi3lhERgTqnubadibyKwtE+/EeoEr/yWR
	wJJZy9wDA8rm7w7DuNUt3lk0NcUqPKMQXDvKY7MHB7geQeZGG2XIeg0alLEJi/jYOeYyCjPa3L8
	7V2UjtCReZ8/kSWfF3pz1MLenzXkRQG7QohsPV1ce9u5WP7rfRDDitZPvmPkh43wOtgX/4CO5Xd
	tOO2eDDGeuh0hzk5Juq0OOkcMoBwx1hk5C2ChGo0S/DAz6JcmF3PkJ99EMVktMrLjbvudiGTwDQ
	pYAvzVpxJnw9z8U9vdw7MnP912ZMn4U3PGb++WFT3kaPO7tmevkzWpUi0/TBH0v+aywcyS17wnU
	UgGmA6iEAZFrUrgGMNpfffSN+0yQJ+aWERM+YJX9b54wDplM+upijMJnil3QTnNHCohqzs/AkV/
	t+y6OQGwtEPgz0wSwYNznfzfCYKmXUcZW5yahLrcXXUd9m4FJgQVDwa0Lzg+6Z6m2biYbOAsJjS
	lXMDoT8Xlzn955UVkzhwWxYFy3rs0RF2T6PUcEWSNXnbX
X-Received: by 2002:a17:90b:3ccf:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b5e0697cf5mr905343a91.39.1796383446940;
        Fri, 04 Dec 2026 03:24:06 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:24:06 -0800 (PST)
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
Subject: [PATCH 10/11] ASoC: tegra: tegra210_ope: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:19 +0700
Message-ID: <20261204112220.63695-11-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_ope.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_ope.c b/sound/soc/tegra/tegra210_ope.c
index fe7ce939aae0..e753664e388e 100644
--- a/sound/soc/tegra/tegra210_ope.c
+++ b/sound/soc/tegra/tegra210_ope.c
@@ -333,6 +333,10 @@ static int tegra210_ope_probe(struct platform_device *pdev)
 	if (err < 0)
 		return err;
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_ope_cmpnt,
 					      tegra210_ope_dais,
 					      ARRAY_SIZE(tegra210_ope_dais));
@@ -340,16 +344,9 @@ static int tegra210_ope_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register OPE component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_ope_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int tegra210_ope_runtime_suspend(struct device *dev)
 {
 	struct tegra210_ope *ope = dev_get_drvdata(dev);
@@ -405,7 +402,6 @@ static struct platform_driver tegra210_ope_driver = {
 		.pm = pm_ptr(&tegra210_ope_pm_ops),
 	},
 	.probe = tegra210_ope_probe,
-	.remove = tegra210_ope_remove,
 };
 module_platform_driver(tegra210_ope_driver)
 
-- 
2.43.0

