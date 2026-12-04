Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383385;
	b=nl5OgcfP+oPauAe1HTQdZi8jhvUgCsHf6cnE+NJxYCnMiLUNtEvObeKcJMsGKBabpsmS
	 yR8EsjJrW+LKB/B+wppLohPF4w8l0EJ6wJDBiffg+aJlEGUKWAUrqnfnQz3YL9izijRAA
	 PYTGrJ6agnjwjANL1p0Tt2wS5y71owzzCssEdyujBhnrdo21n3Gy+Z+He8j1N9bt3c2kV
	 xh6uL1YIpiWeluK5gAu3Y9HWVxKNLyskXQTSKAWwc5Pc4vGiyuPJfpmKdJACsVgNxgd2h
	 WUSUbnvERbS7/osEli1Fngbtr8APNsTnZ/NKRVgLwC9LUvuZ2FBsP5DMo8ZUPmGE+rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LlD630t3se3ZtNIBjTqYbEDpI1U6+ngFlfg6M+AyUpY=;
	b=ysF1k0u4P7TpYsOyAjrLkpx9QGleRZqACLt7Fp51f6bcpOID/5zbXS+rNUNES1yhxQhU
	 PSSHQcg4Mugy3ocMRv7wUBKeEVFMveduMnzYPDjli/WfoIlG8HKzegwCqJkOyvr12B1A3
	 goEMPPe9glPux6JfmX4bK1Hw2nC/ACFgoR7ehlAL3xndPsOZ0PCO7B/Wz5OaSCA8q2ZuE
	 gGxMsaZ6LNtJ9+qQdp1cP+fggWuvErg59vMmC5rho08IZNMIns8XsRNyqTLxXLUcTbBAa
	 KGBqrVCkJgR5lDIkFphOqgtaU/BO6FN2tqNjfZzz5/xSQZ34g59v0m2bOXjMUm4PprA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqvbKycH;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918C7606A32D
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 11:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 918C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqvbKycH
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso459147a91.1
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 03:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383385; x=1796988185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LlD630t3se3ZtNIBjTqYbEDpI1U6+ngFlfg6M+AyUpY=;
        b=eqvbKycHQbzlxUU5YcI/febuxNNV44AsPbkKBmK5EVJBHte13PESjsEQmxW31Sba6I
         Ios8m4ReeflnHqaCkQZD1B9Xce+EMAxYIJbxmWQWF3N3A6xgA5JqnT7e6l7gmwnTawPD
         ZGyCgF7e+I+8ko+zYOjBLIcMxAY4LcKCtHZjXRvoC0Vg6svJYLkh7nBIVqlUJ2VJDV/D
         wsMQvLHlebVhiFarYXXMsT2OiohgIQh76NAUPeUG9frki99pjOgyTXqmwooHNvmNk0xn
         6D7lGzBz0DcXANNV08wsTbtN0YfVijG8xg+gNw22Sl/8kKYaK/XDazXakdKfNv2XdsE8
         UGTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383385; x=1796988185;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlD630t3se3ZtNIBjTqYbEDpI1U6+ngFlfg6M+AyUpY=;
        b=mSZomS5cQSOd+m6bZ9BNoX9PI4IdFhLrTDmtVl1Yqn72t3mJ3XpYatXLMO9VgzOFCK
         whHOfiDwjjnh/7iQ346df+N2mGjTP5uCOl8t0DuwO8sux5blIkPI41V59YNVcL6tP7cA
         oee2iyLIr13oDtfcN52vWp1SkT6XmLDZvGGzcq6eGWPLxWTde1r1pN8Ep5LyCghaubpD
         p6eigtuWyRDMqmt4oaPBA0wgnW7CDDGpmXMHONTbQnc7+z6Vi9ILBQ7kD5X2nAA4hEMs
         A//PnmvOKI4MZZeKzaAlrkGG6shDG4OS18TFrNW4iK8dXD3C3fh+2k07RxJFl9KNPXqe
         6omw==
X-Forwarded-Encrypted: i=1; AL+hErHmlbZY0jwY/YhX8pZpzZ8j5S1srA2I4c7HCZk2C56JniR1F5AdaJnl74qY2UIP22aV4wocq5BULnLaHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHjKAccZhsfS6Xi1Bk7tCGRp+J/B1bSiaGDPypsZPzEmpSlOZQX
	R0cTGXXmqW4hAPx9lemw4fjkVWc5jPCqDW5ahYNpaqFWfCuWZ+nJAH99
X-Gm-Gg: AZFdTZdnR0cmVqpQv//fMEYq0Fye04Hz4cZyErIs+hlokJyiIdarnWb9yfgW+YgzNJ+
	M5VlGpOD+h9ybLPZalmMwsMmIX81hE2Q8zUK/gRSryscMbkBODstp95BDlGvO6TbrIZ07jF6sq5
	8RYAfFPuZG0rexlKXGU7HqgKUaLyUcBl+6hi/SrcrzfftzvGK3LEqJYn3Pz9hF/tBq9A4v1L6NM
	Ihx+uV1QtiQWuWq3oDKclJ5NTpE6AFFGhz3lUqgCdn8MHyHOAXPTGv6fdYBIlGH0MVw5xZZely7
	6tRs0bV2ildhZ4vcH0AnnrW8S3lacxaz7LCttd17h7ztrOFBYGmJMlI3YN55QinE0KCwvhXahGA
	el8k7RRyvHqxp+S5IY5sbN2ZiymsDxAVISoFT/K113azlF3eajsBCZ2dbMDv/tQ2V2lSDo8DqqV
	5f51OJdD2Db6mmjaPxPe37IQCEvkzjKpH0MXiyWheJRjtEv5vyrlq+IONlnM0ar71deM4bEpTxV
	VR0Vy7+p0Fxhuwoz8gw7EpxZL6tm/sKwLVYhQZ+QmKuJaWxGaEeW7EnAnyr7AzHlaRe5lv3Vo7x
	uYD06Hu3x2CaOSOGhew7ahv3if/htRnQWCxCncLQs1owFJIlULx1gbjQI+uMtKOt0A4ObvttgXo
	nphVibzNvM0CSs0OCqOegAITMyJA22LEpTAF4LvssGBqbLV5t5RPBiJucqyAit7stNg==
X-Received: by 2002:a17:90b:5346:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b5e065799dmr1611726a91.49.1796383384731;
        Fri, 04 Dec 2026 03:23:04 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:04 -0800 (PST)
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
Subject: [PATCH 00/11] ASoC: tegra: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:09 +0700
Message-ID: <20261204112220.63695-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi all,

Use devm_pm_runtime_enable() in the Tegra drivers and drop
the corresponding remove callbacks.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (11):
  ASoC: tegra: asrc: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra186_dspk: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_adx: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_ahub: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_amx: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_dmic: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_i2s: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_mixer: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_mvc: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_ope: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_sfc: Use devm_pm_runtime_enable()

 sound/soc/tegra/tegra186_asrc.c  | 12 ++++--------
 sound/soc/tegra/tegra186_dspk.c  | 12 ++++--------
 sound/soc/tegra/tegra210_adx.c   | 12 ++++--------
 sound/soc/tegra/tegra210_ahub.c  | 16 +++++-----------
 sound/soc/tegra/tegra210_amx.c   | 12 ++++--------
 sound/soc/tegra/tegra210_dmic.c  | 12 ++++--------
 sound/soc/tegra/tegra210_i2s.c   | 12 ++++--------
 sound/soc/tegra/tegra210_mixer.c | 12 ++++--------
 sound/soc/tegra/tegra210_mvc.c   | 12 ++++--------
 sound/soc/tegra/tegra210_ope.c   | 12 ++++--------
 sound/soc/tegra/tegra210_sfc.c   | 12 ++++--------
 11 files changed, 45 insertions(+), 91 deletions(-)

-- 
2.43.0

