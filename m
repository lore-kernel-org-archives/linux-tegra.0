Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383429;
	b=O7nDCEWJFfzdk2Ppi1Apo9I6vZLle5upXMgww/fAx4AiKbJLo9a0NDhaHtDjo0u8JDLg
	 3OFv68XWb6p1itwS9ETIt3xDRD8KbEMkjlMmxaO3LT3GEU9yQDuuvXCz5uwk4/QBy0Wev
	 65VRXYJt9o26T1uh+aIqBJsjJ3xZAWL8y5WmDDg9B6HGZa9PctBauiRdlfzrijF1n70a+
	 1u4xfNvfMSMEY5Uvi64axG8/SFPrSwQee1V3mTju+k7sTRETE+I0rFd4f6XM1A4dWNN96
	 VdQ/SdX1+p1Lh9STb0D1t9W2q1I/zg5Bv8VMMKwR1BhwNDNEhFlLhMgGIAUkYag0moA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HGA0zHRqsNvcg4slrIBRoIAmsmgVd2P/DLV+plZ+Au8=;
	b=2XW4cAROunSWh8MFzVKN6Bp/Y33XVnZWslJDVGk97JuRib1vqWBifvsspbdYlUosAyIp
	 I6q3U0aDuxoEYnoH4tkmnFx0tu//HgLXFBqSaHeCG0WlUnmJCaduMcDZElW2aMD/8QJ1t
	 Dw22M+j9Ltzszoc6mIw76asu9FYJMV7T5AiEalbtr92SzlUWOq0opQVjiaQkz7DNTwPCA
	 ncC77xg3ZzmorjSZ1a8XS5moIBZLT82aDstRkUhFavSRAEu8088r4IY330wTLaFHUdF9Z
	 fV2OJB0zskvA1qNjH8Suk0qK4z9VjcFq/RJtfNsfItx9dB1KhEgzda8WYPJxaNo/1QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azPjM6Nf;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E422660A260A
	for <linux-tegra@vger.kernel.org>; Fri,  4 Dec 2026 11:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E422660A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azPjM6Nf
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso445658a91.2
        for <linux-tegra@vger.kernel.org>; Fri, 04 Dec 2026 03:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383428; x=1796988228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGA0zHRqsNvcg4slrIBRoIAmsmgVd2P/DLV+plZ+Au8=;
        b=azPjM6NfR1UuPJLdRkQo6eJn/V+gYY1da5rJIuZ8Xq/fTwlFbWcvaSkH0E2PzPpCMT
         VVlg0A04j1DZYACNDzftv2Iye8s6UJ6M+eiNF4M3afZ29J0oZoM66z1v2R09lb9Bw8RI
         uV9EqqXCSwyUDsCkrfW39JTk8mXzqi8FFiumnMKrY9I7luJI4eqmLUjNPFfnGCvvbxV/
         paGJcao77oEaKks8eNcGfjchp9a8lUG9mKDuYq+56fi3x9NM5ccYU4ENn3DxejoItBX7
         6gIhgOyM3uYitleAkiYP5Sa6BeYtM6z0FyO74rXmPupQwDbQ2SCb24FBesTkLlsuCq/Y
         qyiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383428; x=1796988228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HGA0zHRqsNvcg4slrIBRoIAmsmgVd2P/DLV+plZ+Au8=;
        b=myRstnVAh4lu31ox1ew2GV+LkReYRxpl+UomIl/N+YHs2LFONumKcp+J0VjXyQvQbA
         6sm6vSa+CMl8M9872D1LL+VL78l5jsjCJmu6HVKgguUqsD3x0XBQq3Xc7P8uny4jYS7J
         /ScdxPR8RHK+11XQ8Uzb1tBEYp9tKfitaxlhDXvOWWVIf9kDNtieOXn0pIpzM0ONKelK
         gwl/qikKlBYZGnPsonsifZyvs1i6SOlQnvZdSwgV1aliRjYaTtdK7NEx6sw4osWhbQQS
         SGP7yJjYfJ1k6WWW3FNuJrO5mdLxK3nQHvTRgZFYxKXmE8k+F+tD737ayqZFolNWdpvB
         CVng==
X-Forwarded-Encrypted: i=1; AL+hErET/vuEZqjxw+hMTyahhjARlXixmSwjB268QIb246m5qIgJXAcPLceSoWm72Iq1naV9fHy6Go3YCrXZgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHN8rOkT/NK9MiZ+QLpwxyB1MDS5qiuiELi3UtuPOhNVKR2Scp/
	w4pOJCa6GhdnI1UoKwQteD/6YhQvcaDh0gdksoJxSswtoyZtwntMy1Dd
X-Gm-Gg: AZFdTZe48s2pPztBD/Ii1pDb+9i6CPvlv4a0V/QYdTQ8KMp6qLZdeIUsJD8X+CwS7Ht
	6QCVZfZ8/mejhX6vrC4/UTpL7kuBSkKB8kik42PeEHET6sA8oiQkcOrrWzL1fU1Hcy8I+CvLgXs
	2ukN2i/sKgseje2RZuBI/foTi0+pSzYodpKqOuXeuhDKLyDeaVWTtWwEqgV4ho6tF8YEedXXlKI
	qDcA+9dmv1GE1ochT72ATARtTProOEcylSptiEluVmWMy70hORSz7cFxkZj+oPJ1XJgit5raVTb
	0OjPFhHXWeXW4hyyhzCP4c4jWVKqLxGq4rH89fYVjk+IBY+DBjv5QrbsiEYYE1tghxqDVzCipDc
	wwjv5xV272/p7b4R8xOS8mOfAYGuPnogeW73Dc9GmuOY3bBKba1WCDik50IBA7JJN0gUBY6PQbd
	1oay/3Gub0r/V1rLua4xOOrPlzEHSTJyS4hHOQD+Pdb1QZekmurOLNCQb/1JkBjPZdFBFGrrUjk
	uM5qNT8QhSycwdeuivsPtpI3pFHr4gEWPTx7hS/PKBb3pQWNKYSzCKCc05EC4alDPspbCjoy8Ei
	fo1qYZ4EBoJsw7rn8ABwYPU57tIIvNwl2Kgw0e5H5qOGCNxCeEQFfa7ftDpNHlAQuAAUVoAqQQ0
	b0FGhBLIyMCKorFeqjtuesUL+m4VcpWPm6KQnZfV8Gkw6
X-Received: by 2002:a17:90b:5483:b0:3b3:c2bf:de33 with SMTP id 98e67ed59e1d1-3b5e06bb84amr1326152a91.40.1796383428124;
        Fri, 04 Dec 2026 03:23:48 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:47 -0800 (PST)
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
Subject: [PATCH 07/11] ASoC: tegra: tegra210_i2s: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:16 +0700
Message-ID: <20261204112220.63695-8-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_i2s.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_i2s.c b/sound/soc/tegra/tegra210_i2s.c
index 72e3cb0ab3c0..d585d6474a36 100644
--- a/sound/soc/tegra/tegra210_i2s.c
+++ b/sound/soc/tegra/tegra210_i2s.c
@@ -1131,6 +1131,10 @@ static int tegra210_i2s_probe(struct platform_device *pdev)
 		tegra210_i2s_dais[id].capture.channels_max = i2s->soc_data->max_ch;
 	}
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, i2s->soc_data->i2s_cmpnt,
 					      tegra210_i2s_dais,
 					      ARRAY_SIZE(tegra210_i2s_dais));
@@ -1138,16 +1142,9 @@ static int tegra210_i2s_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register I2S component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_i2s_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_i2s_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_i2s_runtime_suspend,
 		       tegra210_i2s_runtime_resume, NULL)
@@ -1192,7 +1189,6 @@ static struct platform_driver tegra210_i2s_driver = {
 		.pm = pm_ptr(&tegra210_i2s_pm_ops),
 	},
 	.probe = tegra210_i2s_probe,
-	.remove = tegra210_i2s_remove,
 };
 module_platform_driver(tegra210_i2s_driver)
 
-- 
2.43.0

