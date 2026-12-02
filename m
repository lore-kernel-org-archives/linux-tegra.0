Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219783;
	b=zSisTFz3jxR5fd5FVUxtjUK8gDrcozw0s9lHOJ0XuBHtX7CAfaisRaQjVYtWF9BlrkEr
	 MR1N+LgNCVzpG7qXQwxBv99Z0DbJNchrTHLJipJHc+kbMVPVBpqMrdtXk1W4QX+9pQftq
	 nMoHR1LiuxDA6Gbod3OWzKTmynKSEHKqmFeS2Js0aW8kmKEo2THYVlytwK/PieBKE3NqB
	 ir/VZ6iUTGdRJk6QnFgtVVNzbCrvjzXB2anL2OlIwJqjvjVS7vdtrlGOTDVuvls+VIOtB
	 HfgEDMPxXdrkAOOF/RJVfYgpPGMp55715uTEK5jiYixod67dFYmxpN5M+xclGuCpVCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=boXhKvKkVD3+TEs9OcTglkM8lZQ4ieNvOAEVNgt64y4=;
	b=W6Wan3EjW/5t/PdH0M4Mv0YY5sv9L9gOdTICDrJJBWQWtKGB+RngHfgP4wMvwA3eNbaJ
	 vbXyhP54Hofct6OMhKpVGM8W4iHIJY22J/spgobNZXaihqV8MgS//h0NngLlI4w20BKwh
	 wl+hjIfYj+GIIg0prIw87Tsv+WmbK1lRWaX+ONYVm+ZfKuI4iBPJ7iYUqnfQa3cQuEE+B
	 iRK3KIflLKf2RB8PLTgR+IUw1qww1njjZCLo2vSHAMhPtoSOtfKC51gcW5tzQuUwcW2G0
	 sSSxKPZC6el1EQ5iZve193KVbI8JvQB0vMDEQKvZlWZME6ovUTYFPHQrYGXjd4Vu+pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1m2GjkI;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E40606A323
	for <linux-tegra@vger.kernel.org>; Wed,  2 Dec 2026 13:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45E40606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1m2GjkI
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so8266235b3a.0
        for <linux-tegra@vger.kernel.org>; Wed, 02 Dec 2026 05:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796219781; x=1796824581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=boXhKvKkVD3+TEs9OcTglkM8lZQ4ieNvOAEVNgt64y4=;
        b=K1m2GjkIzdZCMoR0NZQS0wocAJZEMq4VJLpTG+uavpf6jCH+0BjFoq3j0InUYxoYv+
         XUj9veNvzjJy10wSExq0Hh35Xfw3SUTIlIWJ9e4Z8+6hc2IRYAvvjwAzjEwLXbVVMSQi
         jtIARDkFx+YbSSNHzNeDD6Aw9g2JK9iWXZz8cYCDGtusnKxpRW8qjbmbE/RJp6xGgEMJ
         IHn6JEVVxacCI+CbHRm95Qz4OtFP6gKo2y+OHqi3t+wsrtFTw1Ey3Y8mOyZC7kLIg1T/
         1BgDiYJHk0sLGkeIZAYbvZcX987NTzjT1zrogNSdI8F/UwY0VuBGVNeMdvpzmU+7sqfW
         OMmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219781; x=1796824581;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=boXhKvKkVD3+TEs9OcTglkM8lZQ4ieNvOAEVNgt64y4=;
        b=I2NWFsqqsEj/f2z0hRd1X+uDAGTRHLQfYPlAlEQOAysJBgjwxfxKJ+k8aV84kph3B5
         SQbQy5gdhVwbs6BMNX5cvfWyHKjKyWXJ1SreOenmRebBnJt6FurW8tjNrAHelXp97y3y
         ZG3sXKApZeSi5wk99JUmmYsj3dfmpbjXwW1BUZVMi5B2IC1K5eMUCjQomNFMTkS6+WR6
         me0dJnvWgwgWOGh8V8BXuvqDdiwA9SgmwuvC/vCQBNWw69O4x2zMkLb92dhZEgZJB7UF
         lOjPN9xTdwL2Na8LTjr9p1F/uN9nT64mik/v+eGzNjvEuL5vjkFuJch1wOrFCWAl+FZU
         gVGw==
X-Forwarded-Encrypted: i=1; AL+hErFvhMRsr2yk8tz8nOlfUwJy6Rl+bGE3GsTGevqc3/G1k+SUmKBnUtqYq67kAFq76k2Q2Sl7eGN7U7B78A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Qs3Ny5nino2yU0sX2c8VK5b3qDodajpZKevNtPslh1Z+QIoIa
	e+Y51Epj6gSdCGOW8b5gVPpexuk1hVfXbbFXiecd9eMHHSCd0YcmEHfUbPKO2A==
X-Gm-Gg: AZFdTZfmT68qXpXFpxo4TW/XV34Psv2CMhWuYpY3bG7qZmaEQMCXSp9ia6I5Bv3lV2I
	U781ZnEE+mGezfimFGjUkueVEjswBkVylwiBDVdnYoPmTKOccW0nZb3EMoTDyhSmfiL/lsSub1u
	TTHC5n9oun8byfz/2eTpgsSTXhO/n9U3vMmt2llJBtfPAuOoEaxhJIXYHQssjwL229IV08vV2G3
	nIBpYoNHs/LNLv+ODKMs6PM9N2XZl3HBn5tDKtmG5dVSMngZ4UP0qCkgEjnhfUYPgsJYLkyv3VO
	SeoD/Wf8qZyhpvtu4LcCDYRhkUU4LhqBbiOJvxnA5xv+gKPpFBWxZIfr39ghIJw1YTPRK+YRTU4
	UYZQNAhMACFAe4yoJmA9uFS1PDZxaIfKsEQBwTIKEaATjuhKjeUMH8PZkqzseSe3+fxehrnYbGZ
	i51rFQvLGy5LAkvFKMKwg4BvHPV2rGp3sEpi4fgM8y/Zv4UP599X9Q4p+uI9kDB3ZfYHEQV08kj
	z75JX5my1XErAvULHsH3t9l6OG6wzS+5/98m5BMWsGcbC51zMVAYam8vY3kL87sQ5ivRLazu7jr
	L7cLMTGieiv5/DyX1TJMh7PY8BHKCxEENWWXavtGzEcAlCR+DWt7
X-Received: by 2002:a05:6a00:124c:b0:8b1:e8dc:c894 with SMTP id d2e1a72fcca58-8c8792b61d8mr41493298b3a.5.1796219781501;
        Wed, 02 Dec 2026 05:56:21 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873442863sm22259516b3a.43.2026.12.02.05.56.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:56:21 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com
Cc: linux-sound@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: tegra: Fix shortname truncation warning
Date: Wed,  2 Dec 2026 13:55:12 +0000
Message-ID: <20261202135512.3768-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The shortname truncation check uses '>' instead of '>='.

When the source string length exactly matches the destination
buffer size, strscpy() truncates the string, but the warning
is not printed.

Use '>=' to correctly detect this truncation case.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/controllers/tegra.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/controllers/tegra.c b/sound/hda/controllers/tegra.c
index ae9c0d3d1afe..fb98b07725fd 100644
--- a/sound/hda/controllers/tegra.c
+++ b/sound/hda/controllers/tegra.c
@@ -390,7 +390,7 @@ static int hda_tegra_first_init(struct azx *chip, struct platform_device *pdev)
 	sname = of_get_property(np, "nvidia,model", NULL);
 	if (!sname)
 		sname = drv_name;
-	if (strlen(sname) > sizeof(card->shortname))
+	if (strlen(sname) >= sizeof(card->shortname))
 		dev_info(card->dev, "truncating shortname for card\n");
 	strscpy(card->shortname, sname);
 
-- 
2.55.0

