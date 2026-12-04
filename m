Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383392;
	b=bBqFIJrqTNcja3OyQkFTx7QdrHEaSaAKwauhF1pl4xzLQmHYYvB+y2uMhF6NIlDDi8wv
	 S4w5VgAthbxwRVuMyfb/E4CFkbNEdedt5ZvOkbwiPf91031amyTBAWDk+LtocSW/aW1v+
	 odbxDxZ50ycNlzvesCjAyffPS+4eMgwd/rKAbXCpcWqZBrA7QfrBV0GGWkE33zBjePF7S
	 7THJaI2LV2s4h7458WWgHN6yIhzv4KGnOd/F1KRoXffmy5rot8k0axJh+9do+XzlP7rf+
	 fwz1qzPpDN8wEbPMYFAz0fJNFyTInpYz9RialmZr7E8vdpTnazYAwwJ8TdRBt+4B7VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gCkegJ7MRGS4a+N3TLYbljukuJGcpfT8+UWfG1JRJzw=;
	b=ynRJ0navT8YwffdoKcTAZC9ydczZbRzevHS5khCpr08rdw0iBDNk/8oUINrJ8q3/KYR2
	 j2a6Xy6lulMA3VkIPtfq2rQUfgfhNIp7RyrIOXvBubLTifqtlEaQaVu2IZbq2VjygNCMO
	 JkAUCDaZF8ZtN+Q8S7BQXs5x1MNXmJAqpqMQIQ/QUOUhN16crO3AmTmUHkYcWDzIaxlQq
	 IvRrh/nCLMlzo6ZJAS1znhNqc0GP1pHhkeELuXHHgUQHRxjuQM557VIcS25j9EOsjFtXS
	 bGEJQKmDqye8WOdxu2NhE+oFKW6Mqva/UM2aQSX5AnZFrr6PUMlCrTkJoblLNoiy3kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMwwrf1P;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6235E606A332
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 11:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6235E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMwwrf1P
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso445359a91.2
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 03:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383392; x=1796988192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gCkegJ7MRGS4a+N3TLYbljukuJGcpfT8+UWfG1JRJzw=;
        b=NMwwrf1PrML9N/mqzy4QGNcad4CnuX44bBf5yZkdINZgyx4SWrFSPLyzTJNiiFOQWK
         ucVtCRsfuGOJhskaYvTR3oIa/Xyx7w7k0nrhoau/C/wsswmjinNTlEcu9uMm1BnZ/Pu/
         o8K2wDG7KbE4UJdHY/k0kgmMspJcenHeMtBXpqJyZdiVDeY9hjgmRUhKVBVFzdUEDIKq
         Az9RwVAR4NVI/847IYOYzIjbj/V589SLvI88fVFJSaz6M6at01Im/gxkneqUNHlh4DV2
         rWpxk8utZ4gYp/0evambOew9Nzrv+1jhihEqyWgINfSxkQWLZDPy2INs45OAsKEQ8DUu
         shGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383392; x=1796988192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gCkegJ7MRGS4a+N3TLYbljukuJGcpfT8+UWfG1JRJzw=;
        b=wA9XEtaAfZhxYJpWN2QZtNoRmTAIVar7a4kEOTzSqsWM5fNAElzMSpQDY+OvteWPmb
         T4jwoFI/2rW1JTYAGnNyJ3L4h5+bhP8JxM7gu+BtsfNdmjC831eJIG3aKkDuRKVsm+Sa
         MrtUnj+ruBtHljFE+xFbmqDA9DkPvsrRikJqKBoTuLZTElbREFrFAkRRtX/G/MDOga8e
         Zu9qTqNwcrw8JtZchK9crdeV8mtj62Hhv1/dGVLJeefWgFaXzVnrtsfYp+3zxfoXqT8Q
         Hertfuz/kxwkw/7WBR69vtDxC4tBtm4LMePRLSxVM7fdkAzX9rfdYfQqbsIA7G8YARwc
         ioaQ==
X-Forwarded-Encrypted: i=1; AL+hErHs4F+n7ZgNBatBoNvF8PKEKXIaqbJmJiJ9bAjAoRfwMfYCTxFl8/bNzq3jOJARc9kJ6m3PB8Wd4IOqlQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE8em/p20+Da4iSgAKBtF4gmmKxVtARgAUcVXnMBxEEvNCZEWQR
	RF+j/EcH+GAtf2erjiIFabQlDZjHmTSZX0rckv0xX98h1Y/4SVXgbuZp
X-Gm-Gg: AZFdTZdKO7GfcFUG/P1LEK8YRM97WBp4f8d2qSp0hKL7p2K+VSIw+rTYH+M1DR6om9c
	GqS1vAP67JuN3/WkVFzV2LLFwJMZ/a/wqLXrbGbHsorXcCofPycp2wedDCwd4W2F9+hhWuO24Ma
	Zx5bR5+b+k9spezv96xK/mCL+qmoPDfV6Z/qVcCTiWqidHkDSfq35naJgYQ7A/T4ZHOcrii5xqP
	QgWhnSKAR4vsCE1up6XMUK9anwjlgSnr9Z2a4w7g0dE6psI75E8kyrh17MhegCry+SRPTqK8Exg
	l+mTvdTUsDuPfHon61ZvoN+fwxKZXE+dgq7EO4Gnh0SBDWr2dB7ZZJbNl6GDNW4PEHMm+TwJR/B
	liln/q0wKwxj4pYheW8Jar9qBxZKyvFTKKmWJfZDyS/Pnzi2eWW6n12jVxtohtAqh/ihYQC8N1g
	13zpc1ZOCHbCyxADahXNzsckqD/ULARvl3edOad/8jGP1DVWLbTgGIQMWqt2N+rsriCpZzjy7sG
	dmyKglf3p91DlmZLDMCxalzuk2x4RqIDNmKSmiZyXROyS3hTS1fXtnyzRj4wILOgs9vGJSHm8WZ
	WlJaH6bkDuvaL3OAc7h6844Cbs2Sg8RfnZr3NFgLzgpeRbHU7hOivpJDQygd7M2oKYLyFTl8XPW
	X3cHBpPsZCn3F++CVOX8Olnh0tqcZ2VlEZGzwCmdKLG8b
X-Received: by 2002:a17:90b:3852:b0:3ac:7e3a:1033 with SMTP id 98e67ed59e1d1-3b5e06ef384mr1484571a91.59.1796383391608;
        Fri, 04 Dec 2026 03:23:11 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:11 -0800 (PST)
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
Subject: [PATCH 01/11] ASoC: tegra: asrc: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:10 +0700
Message-ID: <20261204112220.63695-2-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra186_asrc.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra186_asrc.c b/sound/soc/tegra/tegra186_asrc.c
index 07ad7b3b8604..a86db35cf920 100644
--- a/sound/soc/tegra/tegra186_asrc.c
+++ b/sound/soc/tegra/tegra186_asrc.c
@@ -1182,6 +1182,10 @@ static int tegra186_asrc_platform_probe(struct platform_device *pdev)
 
 	mutex_init(&asrc->ratio_lock);
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra186_asrc_cmpnt,
 					      tegra186_asrc_dais,
 					      ARRAY_SIZE(tegra186_asrc_dais));
@@ -1189,16 +1193,9 @@ static int tegra186_asrc_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register ASRC component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra186_asrc_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra186_asrc_pm_ops = {
 	RUNTIME_PM_OPS(tegra186_asrc_runtime_suspend,
 		       tegra186_asrc_runtime_resume, NULL)
@@ -1212,7 +1209,6 @@ static struct platform_driver tegra186_asrc_driver = {
 		.pm = pm_ptr(&tegra186_asrc_pm_ops),
 	},
 	.probe = tegra186_asrc_platform_probe,
-	.remove = tegra186_asrc_platform_remove,
 };
 module_platform_driver(tegra186_asrc_driver)
 
-- 
2.43.0

