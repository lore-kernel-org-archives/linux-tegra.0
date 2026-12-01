Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141955;
	b=k0sSzPmcbNgUopLj82k7hOsMgt7PlOsakJIceaVnJt+a6/n+g/EyZcRTq9bSG58Y7xwk
	 xXOLdQfkd8umWIdDvVMUzuYiO1UGtRxsVuh522Q6hK/h1TsWHLTjlJ14APsgbn/m2n6ZW
	 k4CeMY4Oqi+8hz9ICBVLwBkwxvHZUuF0wDpwNLBbE55IV5303MtoUNITWFrgcwot98hMU
	 ESukMcAUZzNjFBg+UmLM+W765HisnCkOzum4XrMUSi1jBMxSlO2RHx9WfVB+W0VyHnQoe
	 P7RWfsqzMsVu3OHgmjO3u+xWXdgi09U1BY7vgmDbiBF8TulM5T0RPKl6OG8xk0CpShg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=v33g0jxM30jcc2UeLokiqfRdC+1QgY4RZ+WM71fNRO4=;
	b=5PPg5bUiBqq99Nye7PuqLyUW84OtYjAgqqtewx2ywryyzP4D+LkLHZaK4TLKmQXXbYqN
	 6tGU0kSw4qoeC+FcvIxDUb+gogPhc9XLYm2fuFfzOSuU63rMBaAiQz1OPm3sa19m0FYBK
	 pfzlPIA1ib6pW78ikPuVpt55tkzWwvBBo5hhB03N4SGgff3kRgI39oC545iE7cA8DhCa3
	 S3NJuN/sNpiFG+sgamNqy7IXppBuuzWBydJJDXFw1lAAqR4sAWAmUyj0lDZ9B6XiBJaPD
	 sqCGRq83hFz+49zcy7pEDSMhizbqG525uI+wOPw9vW6mGkqsqub27WlSQYDDUkF4vwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nT8unS8y;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B71060A5BE0
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 16:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B71060A5BE0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nT8unS8y
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso114694265e9.3
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 08:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141952; x=1796746752; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v33g0jxM30jcc2UeLokiqfRdC+1QgY4RZ+WM71fNRO4=;
        b=nT8unS8ytiUqC2SuL5EA4SJlBH6xrDTQFdemoJY15XrwgNLadNu5klq/yDvHL9wCbM
         LdhkJTMVB6/Bj0IQhSDmiLdiEdTSgIsn17UbR9w2/XxznQUnhaZKpVw+NlnHKorH0at0
         xMcVJGcwvlVoq4Wnt/6lV+F7frSOyVjv6KYCt5bdVSQSjrs+0LP4vdK4lwXFM5dQhWKq
         B8+yGFuRnEUcT50KPbs9eT7h0zNPHalkzW5AEMsR6QCEqJyRCZls0lqEFIvQkUkGTWV+
         8e5dII2uGFBi1QDE9+PTV1BY/BxtruwEFb8IK3s3ES08eio4SkGCOpGGNlbJ9LahuX7u
         Rryw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141952; x=1796746752;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v33g0jxM30jcc2UeLokiqfRdC+1QgY4RZ+WM71fNRO4=;
        b=ecZ10msIhorRahTZ7E9ojRJi/YxZGZge0VOZuq/Ia1a5Wd/MggUTL2sXn3rFFP+7dk
         3suNrSqopiztvEsn0XWWXsfj9LIrApQyPEfxIU2IcQ49Zyz4mI9OvMS1cQzdVyz7m2is
         aEI8k0c6yg64QINyVKenDucQuoWrxigwhqqArtbDM04jN74AGzFRqgN0Rmlx5rdkC9OJ
         rEJQ1V+xSWfO2sTsUPUo9nQjJa7NRwT0AYEDH6bQIbNdbDgPMe2sPah65e9HEYXzRDQd
         /kGuepeQy/b39RnNA6d69+kV55F0ZW46BAO8Jmx4gsgoVVvN7S9FMgD2AueTTsD0CGuB
         zA0Q==
X-Forwarded-Encrypted: i=1; AL+hErHK0HC6cNRCcESK2LjGDty+WWio8DyK15IZwgvGL3wRntAh2AmwyY0ZaseGvLekhv9qjjdOcUC8pWUcZQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/LdJPGjqgBG1/rKbakheYbJYEoS1mA5DEpF2fsgdHk9ttMEmP
	+ouhJgGStGlB0RliC8+16sJxN8r7xgB0AdhkXltzKul0KhRzIOTwbEJFnw+EAqxV8K8=
X-Gm-Gg: AZFdTZfC2ftJOQdXc8pxcBWayFt6TOaivX5Ezj/ccwynxAElxceD/XSM6iOKRfSOkKE
	FjEFL8J7kDyuuo3nY5FPyqgeWZGeauV8xhfQ6y6/xZt4FRKKicYBaM1f6NsftDpvnalGNr21uO6
	5iUnTEhXW+Jztbo26bQoMQ5y4esPAD/GUoHUc5/gWI5RtsgdnTf/R5QMgo3MZAv1H/zUvA+128Z
	o+dh7Plht20PLmfczz5Y8enkokWfK4oCBSoOZbqNj++RWqQpX3RFGsSZpv42XrmdcsBQW2ECz9y
	t5vY4+9kBLRPCo8FPBQMiLi83Djeyd10pYX6S/W89HXKCTlOaGrE0hcSyQ95Kml4YwtNBAUEJlA
	WJpiKgz1+jKBJ8RXWLdTDA4AQUY+Fvdy5FQ/i+A7RwA0CTQbYrhuMr96/uyJI8RhbHjvVihkVfX
	jR52MxP5vzZ2lD5R2Lrs8DT5klCBE6KW1rmTGU4hzVEciiPAICCpqImrXZXmxcY7pfvs8h/EBEc
	14wuyytBDOgbGl6QfU4iiuHaKTNKbVLysQTC7I0se6CamJBE6GOXJYzLgRBf+ldefSLJJpnnkXZ
	iIPh33vzPMmDoww5G8KaukJQAuaVwHXOifk58dFVl8QQL9/HR1AOSTumoH+N7gUPTIX0vuFRLQt
	EAn8z
X-Received: by 2002:a05:600d:8449:b0:4bb:8e95:8ce1 with SMTP id 5b1f17b1804b1-4bb8e958ce4mr555004685e9.23.1796141952404;
        Tue, 01 Dec 2026 08:19:12 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:11 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:50 +0000
Subject: [PATCH v2 04/10] mtd: spi-nor: Unify of_device_id list terminator
 and padding
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-acpi-mtd-v2-4-e3323514e85b@thegoodpenguin.co.uk>
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
In-Reply-To: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Vladimir Zapolskiy <vz@mleia.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Joern Engel <joern@lazybastard.org>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
 Han Xu <han.xu@nxp.com>, Paul Cercueil <paul@crapouillou.net>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Liang Yang <liang.yang@amlogic.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, 
 Lucas Stach <dev@lynxeye.de>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, 
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=1769;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=ss0+5uPSZizydN1ueNcDrzY/q+dV2ixRed4qdbzY+v0=;
 b=1a6b7MVJ8SZQdwJnvNhuYWAZdIjvxHD1Ctb5UGetytEvzPQXeyJxXCTmFaB19NFjh66mp1EI0
 KlyPuU/FMhxDgYgXiuNQ6jjA0jqrbmUlYssofNnLeQNFbENVq7eg5wL
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Unify the list terminator to have a single space between the brackets and
no trailing comma. This change doesn't introduce any diffs between
pre/post to the compiled binaries of the modified drivers and just aligns
these to the common style with other *_device_id arrays.

Pad list items to have a single space bar pre/post item.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/spi-nor/controllers/hisi-sfc.c  | 4 ++--
 drivers/mtd/spi-nor/controllers/nxp-spifi.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/spi-nor/controllers/hisi-sfc.c b/drivers/mtd/spi-nor/controllers/hisi-sfc.c
index 4f6631950a5b..a2a1a8f44b86 100644
--- a/drivers/mtd/spi-nor/controllers/hisi-sfc.c
+++ b/drivers/mtd/spi-nor/controllers/hisi-sfc.c
@@ -473,8 +473,8 @@ static void hisi_spi_nor_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id hisi_spi_nor_dt_ids[] = {
-	{ .compatible = "hisilicon,fmc-spi-nor"},
-	{ /* sentinel */ }
+	{ .compatible = "hisilicon,fmc-spi-nor" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, hisi_spi_nor_dt_ids);
 
diff --git a/drivers/mtd/spi-nor/controllers/nxp-spifi.c b/drivers/mtd/spi-nor/controllers/nxp-spifi.c
index 30fe2d414f07..d7ee409aae9b 100644
--- a/drivers/mtd/spi-nor/controllers/nxp-spifi.c
+++ b/drivers/mtd/spi-nor/controllers/nxp-spifi.c
@@ -439,8 +439,8 @@ static void nxp_spifi_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id nxp_spifi_match[] = {
-	{.compatible = "nxp,lpc1773-spifi"},
-	{ /* sentinel */ }
+	{ .compatible = "nxp,lpc1773-spifi" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, nxp_spifi_match);
 

-- 
2.53.0

