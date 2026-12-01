Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141963;
	b=keeWDz3o++whNMFNUdRz6fw2nnQIJmAAv+eb1CP16Smo0bHyvqWFYh2mORhgFEE4rUqY
	 5Tn+EZUOGA7Jnb7jl8Q4/jYcxLntw9EKNykOqXJMRmhqE6TKBrUk6Da418HbojTk6asua
	 RmQLQ6X7wz6pO+zq/xLGDwpfMR2NkcFOMnKOn3MzoNRANiePyv1U7EVBdVxHsxqtqS+t0
	 Fnw5ZeNdckHUYIj+Gtbq+xkv3tszsuFLD/DKl/Y3cTbqP23Czot4Qs+/Ss/Hs2pDxVant
	 AVmlp8PScsJ6bH2iRDI5hXU8MzG9Xmj3tXX+9iMEhZlHERmYaXY9DiATPRUlSC2CPrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=us+uNRDL5wCdOcy9/6FCTZLX9sQIF8tvWGlp7dkMHtI=;
	b=BTr/J9R2lvtArpmA9qViN25FbrxUQhHvDMze5Io8T4AQ8MyX43Clv2trBBnh2qtlkkkM
	 7pMy84iPsFY3vwrBC26f8YoTPrcTfnU3kOA3tts1SawoFtiTOVxBbaabEg6gixfjQftqY
	 DTFmJWBc33o3CW46issFDvgxRyCtmBNZ+59t1//glxEObs6MCVzH/XihAusjyHWUWFhpG
	 QfJnM5CaZKdQsE44H7ugD89pnKxb+9JEZg1SaLLgzIptO/Nt5EjLlPlLIprVQOvX/+KOz
	 ZZ8VFaGYidJjDnipJQ2KFiCgzMwFGwpGfL2dsHTjXVMwCjk6OFCkkpefSQ1QaGMuryA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b5KRv1LK;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9096960A262C
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 16:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9096960A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b5KRv1LK
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so70943905e9.1
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 08:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141961; x=1796746761; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=us+uNRDL5wCdOcy9/6FCTZLX9sQIF8tvWGlp7dkMHtI=;
        b=b5KRv1LKGiBJ91aeSJQanSknDpomJkTVESN3q2sICraoHHUzKXUng8Ga1unaJk75+S
         Nua7fiG1Sfp8LEnMz8R40dh4hBR5DBo3TPKEwVR+yDN3u9QnJVYDI8SXcwNE0AXCgn+N
         5Ae1w3Pvh733TM5qvd8X6UNNtFDfVqAkVg9Wv4H/viyQ6Q4BbOkY9qjDlV5F+O6tZObj
         cEbG58x19ps8k0Xozpmj/HjyLJJr+Z7AZ4CHZjFNS4ydp8yZBtrPoK0tBfBj31GBFQ//
         hg0dSdZj0sL/rx+SEJuI358NweMdFohv6aeBHvn2g4HDxh70ErOCJVzk8ryvGElgwVsc
         L5Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141961; x=1796746761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=us+uNRDL5wCdOcy9/6FCTZLX9sQIF8tvWGlp7dkMHtI=;
        b=0+rMTsdsm19XceU3vWWuj4qE/AljVG534iX29S56E5UTUIFWILQEnRrzyBdjtyvZXY
         Ei3bKZMGiIogD29J+fRJ6lUWvYPH9wC55KFg/bKHbDxiiUJV1nlO/TuZyZYr6OtUxeyD
         gJcScfqftuT0nJikfjLsRbvWfhC88mNxW90ie9iTXaLwGtZdXgXhMXgU/+K+ygLhMKfF
         YCIlNZTf2OAUHAak4uW8ojlMdtIQ8VmBFyHIeXJVXVHXI458SGp+RE5GRIC5q+0pgEq7
         s03ATwuh8uvF2G0ZpzfIJSp5E28VBPmIfwC9b/PROhqIMnNh4Ti8ForSVjZH0s/2raEe
         EaTw==
X-Forwarded-Encrypted: i=1; AL+hErGuFEYosXKuUrcR3UMIcPzSBd2OlRNdwiOZTVPU2SUl6msv5KUGyVL1j5kYaInVb5fF/kPdQjt5yyLQlg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9SHQ4hutdxF9zmS7P4W3Lp6CXW+sQx8pbiEpLRWDHNxA9LulFf
	TVOupVXhheZYC5gx/TzB53rOwjdzi2CqRoQD36EavaN+udpQM7yjccgE/DJvK++N2P0=
X-Gm-Gg: AZFdTZdvtkl9+fmsj1qOhQd+Jct6AUOkQS+Z5wSBMQM7akXwU9Mx2eCrJqaZpxIEQMs
	JZSyiYCfrLLjSkAeDZmwBE1lT9drfh5Vi0npkb4eQ6MkhxozOl6G/EmaDujw+Cz7XOaNrzfZaxD
	+bdguPxxSw90S8Rb2M1sI5L5rw1y8Yf/1lqvgNFzV2PY+p7W+PXtktnu5RW5E7uygSc961B1HCt
	h84/AZh+KCz4zm1XVOQi3R/q1Cloeza7DZBLTvkHrAJBftqMAggJOXZ7/mZUlQRldIl3xP3NKph
	hTxAe3WVLB6/9wpk7a7AptOE76l2HEgqIE20lMijqvMvnyrRDN0g9L7KwxzkD4TzrUOxcnZAX38
	zQnHbEg6WaLkQkivZu96Ez1fIvBZAIXzZIrJlkOpZnXo5tj07lVjGJIEHsTkLWilj3BD8U1Oc2d
	cnwxB1kPhKXnfMY50ywV+7XmyyQd1UOt4iVXWEMI+MURlWK2DyjKJRgemc4gc6B7INOqx6axKor
	Tky1L7915bzh+2QE4Q0FIsDzsX6iiPOvObBi95aW3sYrjBzdbT8IFXoxgb8CH5JYnLzIrWY2Gxd
	MctM87eDa0ak1KlRqhir0yoPa8hX18lcMzXNCwPtZt/yPxIFLUbaVFgaqOIJvL0Wfl0trx+R4f1
	7Fva4
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr717195955e9.16.1796141961157;
        Tue, 01 Dec 2026 08:19:21 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:20 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:53 +0000
Subject: [PATCH v2 07/10] mtd: hyperbus: Unify list terminator for
 *_device_id lists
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
Message-Id: <20261201-acpi-mtd-v2-7-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=1460;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=m4A052apEymxSis13clmDn7Jj1hGXrqMi4JHQouIyd8=;
 b=8tUlL5Al2zzbY57ip2S6ezF8mA+cPqYjRqIGlLS6JHpoaQsr5nvToaJMZMzMFEkguDU2FjN5x
 8V64vsqrRUQDZlvaznGfrfQK97Jfu7SeEi9IQIs27TgGB3t/T513NEs
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Unify the list terminator to have a single space between the brackets and
no trailing comma. This change doesn't introduce any diffs between
pre/post to the compiled binaries of the modified drivers and just aligns
these to the common style with other *_device_id arrays.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/hyperbus/hbmc-am654.c | 2 +-
 drivers/mtd/hyperbus/rpc-if.c     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/hyperbus/hbmc-am654.c b/drivers/mtd/hyperbus/hbmc-am654.c
index acbcc3b55d86..bac24d9ca02b 100644
--- a/drivers/mtd/hyperbus/hbmc-am654.c
+++ b/drivers/mtd/hyperbus/hbmc-am654.c
@@ -255,7 +255,7 @@ static const struct of_device_id am654_hbmc_dt_ids[] = {
 	{
 		.compatible = "ti,am654-hbmc",
 	},
-	{ /* end of table */ }
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, am654_hbmc_dt_ids);
diff --git a/drivers/mtd/hyperbus/rpc-if.c b/drivers/mtd/hyperbus/rpc-if.c
index 9eacc9ec7382..a0917f407d7a 100644
--- a/drivers/mtd/hyperbus/rpc-if.c
+++ b/drivers/mtd/hyperbus/rpc-if.c
@@ -165,7 +165,7 @@ static void rpcif_hb_remove(struct platform_device *pdev)
 
 static const struct platform_device_id rpc_if_hyperflash_id_table[] = {
 	{ .name = "rpc-if-hyperflash" },
-	{ /* sentinel */ }
+	{ }
 };
 MODULE_DEVICE_TABLE(platform, rpc_if_hyperflash_id_table);
 

-- 
2.53.0

