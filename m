Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181462;
	b=tsbkdMIYpHYbT/+BSoZpxHF57ED20thBVAk6pqeaLcqsTS1wEutGlOIGO5xssR3Y0OOa
	 iQBe2xD9+genYPZop4ZqHrXtPw2H2GLnAWzBPlnV8vMs7+09cIqN77xlv9ItfZssF74cR
	 btNSW+2lN7kIbD3LLY6vjk3Zdrsi8w6POnpjDH+sR8DoNGoPFDfeGzL1PK90sD6OlKRmT
	 DHxX0V2T9zah49GXxQmhshrTWgRvJRbmxawgufXEMOWo2IEiUEoQZsswSOm4Z1+W1Uw6H
	 H6B/tEnrSghKhy13bToCdrMimHftYHILcUJahQO0G4mwzVdqobjjblEPWRvGDHmV7yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MbPV6HWG8LJNXx6T0GXfBIHZ0bk/uFDrRxxnzp/Zwy0=;
	b=sAATw4MqsS5tmQ8WsjzYukbgVVB+InB3D9BqgFTZuAI8Sr5qKkn3/+hbL70+f92s4BGH
	 LeQ9KwVdVATCQajp72GIKuj/Mb/zVtwY49EO7JiexWu2JazjctD+N7YwqMvuSryMhua7V
	 CsWsNNNpQtjUtOkJngMbCs/emEQkD79vLnkOOCrK3Ni5ICXu9YsKYTWYm6ynzmjSfQwAu
	 X12jU0ozrHRoI6S0s8QMVYuI8NYAkebqdW6LIt5sxjM6ILcVx4FFUal5Ko+bPIG2Sbo0m
	 QDwF+4SUf//jaJugjUHeP4RhTzFL+PTy3ZqkjGgmDo3dnz7XPvy8AKTRkiLQc1r6xhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QoPr1+n+;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148DC60A2620
	for <linux-tegra@vger.kernel.org>; Wed,  2 Dec 2026 03:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148DC60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QoPr1+n+
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so130988355e9.0
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 19:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181459; x=1796786259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MbPV6HWG8LJNXx6T0GXfBIHZ0bk/uFDrRxxnzp/Zwy0=;
        b=QoPr1+n+coV1qKdN63JCOZysbsI2lSN4Rwt7ONZ4B0TM1lSONFeeavg41b6jmJRtDV
         FuwawRJya0XVWOhsrrJMshMmBghwz6r51lPp2AJN1DSTd9pk32dE985/MeVp3Z8+KAL7
         bJCW0gp39NdxEWRJ1S3vUINLaNcAhsuR0TngIGBSTGv9IAAd9KZi/zzy5+WCjzzjcpRF
         J5GxqwvBRpQF9kVubjfCdijxkjI1951gqkbzB+wjFn6Q3z/w03WT2GKTfFXCiN2nLFh6
         YnCkZCsvsKEV+0m9OJ5cumV0qh5J9szSa3xx1UGhXHsP7miR1QbmNxuik67bvcXBbLNh
         G+lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181459; x=1796786259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MbPV6HWG8LJNXx6T0GXfBIHZ0bk/uFDrRxxnzp/Zwy0=;
        b=tRabyQ+86ZSudUomJheOJAD70um3qfWhey5lX2MUxCfVNfrwo1n9BmWTRBaPTRLxdf
         HFXPLtnommnwzzYCZ5/3LF+ISdH+l5alF2p6FQwi3wTuXYZ4yCJNLmPNaYutmKDYlxsA
         ygn+Ygiw+/eXDPNuEeEEQEKaqk01La625R1ZAdnFtBw+jUFupddDoCMINkHQ1/PSSDWI
         cye4t72Pw9PpMVm+SfWsM9KjijJAwycPtR4AuuG7RcGzuW1mPLV8yzpTyWNrzQP8qtxk
         1IU0LKNwjelnL1Yh0EwT16Zxk0mJwmPECP6jbCtFDTL5DIySq9bgjhS4jdE61tm7Qx3P
         8XzQ==
X-Forwarded-Encrypted: i=1; AL+hErHrQgQGMVMIWXVfk78hhnPDTsfrbWvZ4Cz1uvvd6uVf8oOrwiC3d7rosVe7+Nz4rODAg841R5+j+kMfLQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/vmuZTT+c9ZTUJwZHSSKqijgZUh3H+Hd/IO3tp95pdtgiMNY2
	zj1jNZBXOdF5u27sARvlAf13Eh3NY7cXo7L+fOns5dqoqBlI7z0/FF8g
X-Gm-Gg: AZFdTZfIFemmEBZiwh1CGLQYild6mFH2kt2ygtSzfZ/Go0RJvWPT5eOqxy4qIenHFx4
	HCdrrf8zYoesTCZzgDQ2zlFFK+nblbekh3Rq91a4U4vn5OLYS3iOIU+FnBIO3kOFz43cKHdo0wS
	qEt4obi0g0cWvaVo8fcqiiajpKNXCAWfGkoNzzuMdppAHE6G1QtnlyMSVJ48r99LKiRssVc7mVR
	7vhUnfYS7ihDzIQm3xL3vSKiD5z+07jhiBA4pBySSGYjI1sBHv4JVPOsgAxJFTugjLcSSLKHx6/
	Yaz5brQ7Ex/qCBmsc5xIjJFaZlpySGBE3o8AwmxvIxjGyLqlGnOFvFzPN/1zTOMyH+3Y/UBH84C
	dpZP75gv4B9EzHu2HbV24sNbCQqDiuWeMZFrMzXeSiUawjkki+f2vy/MTh59CiAjDCmNTW9oZIk
	MhXADlTDu9xKaY2L7MgLWr75llzlpiZDP5E7eox6M0Wxy1Nx0IWiUn5RUb3iHbStl0Bzvie0Sef
	FMsV8twnGlU8KOroovApLXC0gtKCKzCSx9iCL+MZAUqhSl8snx5djjcPttOt3J1rB5cQTvif85L
	CoPlAduSF1honZKA1Npef+qQQ4kAOmC1JL8Beg==
X-Received: by 2002:a05:600c:4e87:b0:4a3:59c9:a758 with SMTP id 5b1f17b1804b1-4bb88922c81mr761159535e9.32.1796181459528;
        Tue, 01 Dec 2026 19:17:39 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1050648415e9.10.2026.12.01.19.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:39 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-sound@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: [RFC PATCH v2 2/3] ASoC: tegra: Initialise PCM hardware limits at boot for page size
Date: Wed,  2 Dec 2026 03:17:28 +0000
Message-ID: <20261202031733.1704898-3-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031733.1704898-1-ericcurtin17@gmail.com>
References: <20261202031733.1704898-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

tegra_pcm_hardware and tegra_dmaengine_pcm_config use PAGE_SIZE in their
initialisers, which is not a constant expression with arm64 boot-time
page size selection.

Define both with DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(), which keeps a
normal const initialiser for a fixed page size and otherwise fills them
in once the page size is known at boot.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 sound/soc/tegra/tegra_pcm.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/sound/soc/tegra/tegra_pcm.c b/sound/soc/tegra/tegra_pcm.c
index c490a9e66858..4fe019433f9a 100644
--- a/sound/soc/tegra/tegra_pcm.c
+++ b/sound/soc/tegra/tegra_pcm.c
@@ -24,7 +24,8 @@
 #include <sound/dmaengine_pcm.h>
 #include "tegra_pcm.h"
 
-static const struct snd_pcm_hardware tegra_pcm_hardware = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+						tegra_pcm_hardware, {
 	.info			= SNDRV_PCM_INFO_MMAP |
 				  SNDRV_PCM_INFO_MMAP_VALID |
 				  SNDRV_PCM_INFO_INTERLEAVED,
@@ -34,13 +35,14 @@ static const struct snd_pcm_hardware tegra_pcm_hardware = {
 	.periods_max		= 8,
 	.buffer_bytes_max	= PAGE_SIZE * 8,
 	.fifo_size		= 4,
-};
+});
 
-static const struct snd_dmaengine_pcm_config tegra_dmaengine_pcm_config = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_dmaengine_pcm_config,
+						tegra_dmaengine_pcm_config, {
 	.pcm_hardware = &tegra_pcm_hardware,
 	.prepare_slave_config = snd_dmaengine_pcm_prepare_slave_config,
 	.prealloc_buffer_size = PAGE_SIZE * 8,
-};
+});
 
 int tegra_pcm_platform_register(struct device *dev)
 {
