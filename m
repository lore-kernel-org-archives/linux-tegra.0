Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421058;
	b=ghhKIRf1T0e4JFJSV1dy0H3jdyxQfTO1sWxHMOmeQDPR4b6MT1ZRWnQhy2FL2PcggPH0
	 nd+eDmnFyHy1vFY9iSCSI9l/H2OruPwqqZ5IqvOkPnE6t5PqYW+BhdJCmh/umyhGthaMX
	 PtRTnPQfUg9f6HBd4ismtdwHtJVkIm/41oBsyPn4QeRbD60XMz9BxCQVtlPclOzVrOqTa
	 2aHP8X9tTVUMNw9TnPPpWOpIbGACYiDIhfgPX4a3R38nONK+LqrrKxEkAg0Qn4pH/021s
	 GHHoUPP4GWdyDpE2F+JxGbUjtb0VIZxyR6V3K4xM6lIQxvD6xw8/gZ0MWi9HJVInf7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421058;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=+K813S4tBsCSsmEIiJl2rnnvGfQHeQjzjopntvpNRAc=;
	b=jGRCQ6ywTYVoVQzdrYS8dgRIw5X69eA2Yuh+rnFSZGK3SMVpfeDozC/8zHw2HWCln6i9
	 57dzUsCWdOfALPKjuoJuto5I+r95QC3YUu3+1dtPVmkn/klMVkKarGJeYVH4b+s9RqPQS
	 Fk5U8y+aDjAtvLsPuWbAV3K/XlX7kzlNczULI6Upc4LWbpyPUgnJoRplipXDd+Iz2Fb0W
	 6OI8nEXvCRiz+zbLpSJ5/GiX8q7NTeTsIezVY6ymGNP1pDe87LkBsiqKiB4xXWbpyn8Sm
	 DxaPQpl7K1PNrSEMtTotpVz4XWnMuQ512UGhiDAqmYmZYzQf8H4cFco6AlHmuWkKQ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=S4okzAcH;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDADF606A32C;
	Fri,  4 Dec 2026 21:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDADF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=S4okzAcH
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 572A1C026E0;
	Fri,  4 Dec 2026 21:51:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 518DD603C4;
	Fri,  4 Dec 2026 21:50:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 38CA511EA17C9;
	Fri, 04 Dec 2026 22:50:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421052; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+K813S4tBsCSsmEIiJl2rnnvGfQHeQjzjopntvpNRAc=;
	b=S4okzAcHT2kgZ7xl49UZwpxeYBMaQhiZYwQ2777cgCjS+V5Mj4G9RncYgYJPRVSsDgbTFB
	vRlVnCRmJgAGqAbMWHdLKb3DF2oDTP4yAIX6zA0KWSIwDU62U7YMIjjB3MZm6IRz8R5nbU
	Tu/ZozscMyjXqdfoWZDEGg5y0QzkdQoTVYxox9bT8wtbjedYBJCVsdDUhgAjcJQhbaOR7A
	DeItdRmenJgiMCW+WARaAbgxjNoeZJB3507I7Pd9hIlKX3/3biOdR8UuJ9f0UbFdv/8DGB
	HYwpY4VGQqPjxRGv9xZiUx9oOzU4oMTglDQGB7hMHHZ+MFp+XGfiD9Uwm7oK8Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Michael Walle <mwalle@kernel.org>, 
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
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Cc: linux-mtd@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
In-Reply-To: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
Subject: Re: [PATCH v2 00/10] mtd: use desginated initializers in
 *_device_id arrays
Message-Id: <179642103092.1389060.13262569812862664505.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:30 +0100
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
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 01 Dec 2026 16:18:46 +0000, Pawel Zalewski wrote:
> This series is converting lists that contain the *_device_id structs,
> to make use of named initializers (which they do not use currently).
> This work is part of the on going effort in the kernel associated with
> device-ids [1]
> 
> The plan is to convert *_device_id::driver_data to have an anonymous
> union, like it is currently introduced for PCI and I2C device ID tables
> and already converted in ieee1394 and zorro tables. The goal is to
> increase type-safety (most of the existing casts are gone),
> to improve readability and to make use intent a bit more clear:
> 
> [...]

Applied to mtd/next, thanks!

[01/10] mtd: maps: pismo: Use named initializers for i2c_device_id
        commit: 749734102285f2a974c3ab9b2ff053f05643d0a2
[02/10] mtd: spi-nor: Use named initializers for spi_device_id
        commit: 18422f2d11f9061aa7c9c7ecd0f9c2df41ba9a33
[03/10] mtd: maps: int0800: Use named initializers for acpi_device_id
        commit: f74b5c5ad88e6c69909b143e444a544ac497dee8
[04/10] mtd: spi-nor: Unify of_device_id list terminator and padding
        commit: c6cac3eb1433d8689d295016d0631ca528ae8763
[05/10] mtd: devices: Unify list terminator for *_device_id lists
        commit: 848bff8ba71a94f86d9c34cd7607bab92e2684e4
[06/10] mtd: nand: raw: Unify list terminator for *_device_id lists
        commit: 7cea719d10fd6f9000b05515ab65f7bce1abdb94
[07/10] mtd: hyperbus: Unify list terminator for *_device_id lists
        commit: c27bb0a65dea246f39ee44476dae7d15a10c3ce3
[08/10] mtd: maps: Unify list terminator for of_device_id lists
        commit: 26a05d669a55e6b42e5efb0494840ba3e2fac1a7
[09/10] mtd: nand: Unify list terminator for *_device_id lists
        commit: 0e339e7eb6ee15bb0a9a070432d2535068f2b0e9
[10/10] mtd: parsers: Unify list terminator for of_device_id lists
        commit: f74ef178391e7f3847202b2394a25d335d2073cf

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

