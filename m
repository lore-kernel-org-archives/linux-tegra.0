Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141965;
	b=GRzILfLZU7ucuL6byvYbrLaJ5M1J22FVDKPSmAFHa/Oh7HI0RSjAHiT1y1FReXheoLxo
	 uh4pE5ebXo8VnxNc+OR31HK0adaV1VczbjM7wPAce5lDXOz8IAhidw7aBfiGBwXSXkcg8
	 BxjNj0Lf1q9VJE+GSsOWGAy4GQKYlPFNQ4g1oNS8ifgr0Vxaj3puY3W+A3ZvwflNCNKOK
	 VntiBysdkjSPUnhzVJV7usM55FhcLwKO0Ts4B3zFW5YlHNPc4m1RES6PhOWUJx+1AWJ2e
	 VzB3n8SKpEAyHi46WUa6NZj1yfdCRqO6mj1bafwWeRwNaGl5LbOP66263DgLOGk+Q8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
	b=f1bFs3kUXfDxx9yUFa33Cjb/tvb0QY+jn0NBJv8L4fVbCkQYPjag9wxiMuea0HLKaM0y
	 Q7GJTnoKADKm4Tv/PL3fG0RmpJAQYU+CYG1Ajba+JmRNYrCIG/5dJlAThJR+CcO9gitLW
	 6+xwAgx41lwxmCkRzdqPxKtNp709E7UvDd61Fx0DuRM0nJ4d9Vh+fduabHLtYYiJH/Js4
	 +PQ6Z2QR8AcgDEOcT2nnV1flt8hqeOXqLi0ZYzDjtSujM05RMUxMKadDGrKBP0JH+Bwjr
	 3suebhnmRN9O2zwkTR3DZUaLHCLYvcjV6i85iN0ZB7jPsm8JoYAYh3Beprv6GpoVPZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BfJvFfnm;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934C3606B95F
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 16:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 934C3606B95F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BfJvFfnm
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso59937025e9.1
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 08:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141964; x=1796746764; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
        b=BfJvFfnmRvFXvDRW56cs2EtIqusGDWk8NDiSU8Op+HFPFxSSyQPBJGm791PkHQeM5W
         G27ir6tr/0psT/Q+9RgXtxubfJkQ5+ZNeoykxs8aKQQutPUM3GYmRkwwQLtnWmVc49pW
         51eS8bM0i7jRKV17AmgUHGiZt6k+UrWUxSi5C18Ay8PqwR/+NuGUjITKu/vGOb4tNxKk
         beb6CRlF/S2USdFADu53LzpvB9r78awiB+dFJj9+vXuTO8NGLOz08/UHlmuP5N/MXvtD
         SjI+71XmyPpc5AN3ORutVmX4ECpr3wdWtlft8HY52BCKczKMDwPWWlsX/jwEHK3etoyB
         LMXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141964; x=1796746764;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UqyECq+T9LBl/2FWiejHW4t62qAzL8wymJTznxKxtM=;
        b=SqPe5AVNAzDQ2tagzNLOcCI/kB/EMyk0M8ecX/6lpnn34CmO+ZuquB9rCa4St5sho/
         KX0brPhgSQaTmvQjg4pzpkLhbxXS4LQ1Z/JM9D4MYYQdfNE335S+PTmOk69IPoUWCfNY
         vQssmduTAadbDJXDfHOwp/zJbbgaCTOTViRZk2+RR2uzE2K0Pz2XaEosZaSKVJAf2eze
         aa2IgBtL9Wpw0XZlUGZAguHobcOoh0oh3+oBA9wmg39ImpTRVbbTCmZjdSy0umXdHGKi
         XNLS97Ye6uw91MygG+pSg20XvdqBIzNazUIJQBHlVB3shJgxpAYgpf484j1lOi9VHJRQ
         ToNA==
X-Forwarded-Encrypted: i=1; AL+hErFd7+pXjixoW1Yw32XbGiw9vYnnw2DhnuRnxTD6+SyH+D2hWGrAQY/dEAYfsAJqAKUIODcCca0lVo7l8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+jrQaOQxmukSs8t0RLhuJ0dSqtzGzbjDSmGns1wEY0EZnGOYhf
	zr3XtX982nPL/+gFZKmCtiWVQna6S2h3TJre7Xbf6XKaZhQHJf4CngxecH9KFIFY8hM=
X-Gm-Gg: AZFdTZfqySOR8o3lUdbc6U4QMzNCH0lPVldU/1Z+XgnFReO/jRFTm8c9nVJEJZLREQ7
	MvynKpkzot82X1KIFw5DFT7VYY4EGCuuuUig4xBVDK3mkruIuCvzcFJqWiIiH4G7zoQsjChQpxc
	wEE4dB7se4a8KQFo3TQvtP2uL+qFcFH7ebFEgyZRMOYROwvyd523u4KYmUZQMOWPJSS/TX12FYD
	yOi0u8Mm86xqpw6saDrCx/gQ/Lb4lH2JgBuWpC5puMKtlEZeoeu5jgRGkb+79/A1tI1hWgY2YyU
	/ptRfV8XjNeeHY6CV+7o3cjcjpqOSCDoaidFIf5nUwVjhP8FcTwGoRA6sENt4AaCSsLYmPs1NUM
	xXSKooPNXJpbleYo4wfZ8tUNiPpElP8VPAyMqiOPYmRmDYeZInnMuHA5JOcA1qdZx4+jn0DoSR+
	oAKNoiQAPew1Xw0XfyYVlJVcVKNPc7AmceZNBo2JMbikuH+G3SPqpFBW8M8lbHy5S69yMu3nnFI
	9Ckq6cqNX0xRYK/EXZ9gW2YkKdGcKmDSKj+D8+Gh05Z7qGqrHtl9EsWxo99AxRH4Zxc7Qt63CuG
	s3yyxlvkD4DjWaOaENYozzJxh9nNQBmgdQ/OCOd3er9rGMU/mt0iWBSQduwYecBqX1BfXlR5ue7
	M2Z2G
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr716199015e9.9.1796141964006;
        Tue, 01 Dec 2026 08:19:24 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:23 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:54 +0000
Subject: [PATCH v2 08/10] mtd: maps: Unify list terminator for of_device_id
 lists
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
Message-Id: <20261201-acpi-mtd-v2-8-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=2078;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=S4PruIDgOCDO87SqFCkzO+DoK6KLGMDPT5AWOnOfdqc=;
 b=YXk4wEAU4TKN44xsQi4oWfKttOSO/SHiC54lStPgCJ5Y19ZL/aRgwDFirC+X8O7rNsfWwOa78
 1JVs/J0IqHtAnjSezCsU2TOuP/ANuKgy503/wQvVnuuy2zE1a49IJEo
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Unify the list terminator to have a single space between the brackets and
no trailing comma. This change doesn't introduce any diffs between
pre/post to the compiled binaries of the modified drivers and just aligns
these to the common style with other *_device_id arrays.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/maps/lantiq-flash.c      | 2 +-
 drivers/mtd/maps/physmap-versatile.c | 4 ++--
 drivers/mtd/maps/sun_uflash.c        | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/maps/lantiq-flash.c b/drivers/mtd/maps/lantiq-flash.c
index 519126abb9a5..1ee15d50bd7f 100644
--- a/drivers/mtd/maps/lantiq-flash.c
+++ b/drivers/mtd/maps/lantiq-flash.c
@@ -177,7 +177,7 @@ static void ltq_mtd_remove(struct platform_device *pdev)
 
 static const struct of_device_id ltq_mtd_match[] = {
 	{ .compatible = "lantiq,nor" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ltq_mtd_match);
 
diff --git a/drivers/mtd/maps/physmap-versatile.c b/drivers/mtd/maps/physmap-versatile.c
index 2e779111bf79..9d308c4f21e5 100644
--- a/drivers/mtd/maps/physmap-versatile.c
+++ b/drivers/mtd/maps/physmap-versatile.c
@@ -58,7 +58,7 @@ static const struct of_device_id syscon_match[] = {
 		.compatible = "arm,realview-pbx-syscon",
 		.data = (void *)REALVIEW_FLASHPROT,
 	},
-	{},
+	{ }
 };
 
 /*
@@ -77,7 +77,7 @@ static const struct of_device_id syscon_match[] = {
 
 static const struct of_device_id ebi_match[] = {
 	{ .compatible = "arm,external-bus-interface"},
-	{ },
+	{ }
 };
 
 static int ap_flash_init(struct platform_device *pdev)
diff --git a/drivers/mtd/maps/sun_uflash.c b/drivers/mtd/maps/sun_uflash.c
index cac780cd23f9..2960cebdb0dd 100644
--- a/drivers/mtd/maps/sun_uflash.c
+++ b/drivers/mtd/maps/sun_uflash.c
@@ -138,7 +138,7 @@ static const struct of_device_id uflash_match[] = {
 	{
 		.name = UFLASH_OBPNAME,
 	},
-	{},
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, uflash_match);

-- 
2.53.0

