Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141946;
	b=GaS5mAY9gDpy9s06utRcx2rC67erHFez83XoBvzYxFKAXDR84gRkFgbrEs/vC/fBRAVq
	 caBPVjPnmlKn9eVldHR1/8W2qFvRUnziX+nY6jyjxUm+0Fc8Tov22zlb6OoQptfRSi8M4
	 4sJ9GS2s6pAN9oxltdxAYgrrHGOPyZSG4vhkRF3L0dXudXAbLLB6vI7d/EkMAE88vPI54
	 FNdKFUHJgpim1BxGGihwOP/8s1L3aeUXpAnsBGwiZ0Cwuljidlov3CDedgEOt5qgHCGWU
	 owWr7v8tF2JTp5dNgRtkeQpfRCVEj8vyftZ3QC7GQU8ydklk0QxlYxWk7ENTFSyDx1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
	b=w/gK3W6g+e5hs+XTcLI0tSnZDOqCKdY1Oxa/I1yDHkEkmqYWx7/ZrllrC53cRg4gKrak
	 ev9gAmqNbb60cmg+y19usDlZiWCMcCMuplc/U1Nwm1JAvC9UmdcYsxB7O9Rs49EkEkVso
	 rWVaO7jFYoUFHCXU78Ma5umeD66D+9UHd4GRd0+MSL0aIFZL+/LWusasLuK0Ixlww7hTW
	 3orwRUsFL8cFpohnnrUyAlWO1jpM26SiXk9R+pSj3qb2IIu3SfBdRTMauAFEhMSGp/rAc
	 /YAZ4GsXFpCFs0gOkhpA1Q4vO3Qxbha5OdrwvhtpJAmQp0vStPgd7zl+k+UXUUvJ4LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a4mT7Kcu;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A62606A336
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 16:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A62606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a4mT7Kcu
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so97145915e9.3
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 08:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141944; x=1796746744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
        b=a4mT7KcuX+K2i9TvtGu15nbXTvTKOOvdfPMM0G2KtP8mGFHFlS8y4Ayj2dxyZVM8sl
         AO6J5u4C1Ae1f0ns6pGMOE4WaRrgZfV2vOV6D1OWnFgY6cwVU6RcaIlvquO2TZ06OYKF
         xHYctmAEUcn40M7d+lcX7FliPf08HKZW3FAjE8aFiWWVe8sCUnA/ewhdqaUub3djdhRN
         z14y5g4bJgcV9MBebYVyWz9C7TUTwo3lRvDgXOgSV0eIX3O2zj3ecsu8Sc/OtdysT4Xp
         5XPyhfyg2/CHsFLNrgnbP8rkd4sXWGdWWJIWwggfQbF53pqiIywarf6z2p6RkX5f0bIY
         IAGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141944; x=1796746744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
        b=i+xHJ3vdasZt8Mjdi1SbFonUb92yB2pXCiEAKpDztys/az5N4uTAVb6L2hGPZakkxG
         wEF5gWcIyKRzJChoF5XGFOdsJFcjNtjeOrwdIbTGYbtciMWBAJaitrDVJv3T08s6TtPI
         JfMjGcNRv0ypgfJP4Rt62tOMHvIR4Kmten7xP+211X9wxYRFV2LJzkys2ALjgYDe1PE/
         2dragGNLSCqk8Oh6u2qwgtMUEKGj4R0f+TXgtWR6BffxWW7sIDmLcws9VvjqHL6E9w/9
         mAeP/uec1//zGZ0GeRV54jPszMYeluJ3nycQk4RQyYcoGFK0abg4D3Svl2GeBB8Ksrz1
         Lxcw==
X-Forwarded-Encrypted: i=1; AL+hErF9Tq5zEX9TZVz0JVnmOuQxNTw06MGCJiLyaXd3LHGEFBWLg/YBfpZxDDUegCyiyg7bKxkmq57HCvidcA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZJ63sSUKJKMPnQbLjEK25334z+IFQcX4ts2XAhqiAK3aEPXfZ
	OxTAJx0ST1fkK9P5TJuq9dFgQ2mAjM7bLX+BTwfM+SxQyMNGXBt4MHwq/zdmR7pvXwk=
X-Gm-Gg: AZFdTZfZoK56kSzmUde5Lzk7ZimZRskt6ggrWQ5bYbFBTUcmMVSJkzKsRr+NEK3FH94
	9GyupGvbP24RqCFgEYrCTR6WRFP1nR9nZKKc0uDYMgB+n8/H/+j4oieJZVzZJHQz23ANUiiBpan
	QETrj3EBjtHvMxVx3sWWjpSWQG4SvtI3/8Eo7iGOZAXThJVMINmiSK1RsOuelMfE+TyI6GGBCON
	L1pcNugI81jVX2PwowH5bBbRTG1qK1z9cDDPC8+VumQiQ8jpe2xMBbmuIdM7giwK7Fuq7ObmELq
	XxCmV7bjdJGxOBz9niY7v4dkbk/DtG4LPKAgMMp596AlXYxcRgA0roz3rcUkWpMJ2QyX4ZtU3tO
	LtoyJ9va4EuhqrIzAuJib+ktbs+mTRb0USl0IeHG+xvufDr708FErRBWop7cdHEOENHaO+3BwM4
	f1tmAhdfYu1uzVki1rxaKkinuvxo2NLTU6ddYYNEs+zxvAY9WmqzfEilQKngb6JVYeKdzurDJUw
	BsURagVywTHVwyf7UCtg2vNxsSuROTTj0QoE77ggqWVai4KyosiYhfzKSUakC3TCOZLvKtq0uEe
	sarWQ8GEl0FsS8a8Sdh3uJudIgx+22FpywIAf9uIpjGpzXY/ZQ3FO2cK3eQUqi9OSb3vMhk984B
	bEgAY
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr723788415e9.24.1796141943794;
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:47 +0000
Subject: [PATCH v2 01/10] mtd: maps: pismo: Use named initializers for
 i2c_device_id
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
Message-Id: <20261201-acpi-mtd-v2-1-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=911;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=P/I4FyG5cDodw96HqiXIt4Vu15aZo6QqwmTjAPbMRjI=;
 b=ckbuKzD9lcf4Fddd4NZXN3hWLrNx2v0NEAugrIyKiStmYj/H938LpBpQQ0DQuG1zFpn1pNryW
 cfGSHfBrP8OCo6uo8YWBY498pN0xyDVudo/mnLTy6nQBHGDb+bjIDpC
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Use a designated initializer for the i2c_device_id fields which makes the
code more readable and consistent with how lists are initialized in the
rest of the kernel code base.

Unify the list terminator to have a single space between the brackets and
no trailing comma.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/maps/pismo.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/maps/pismo.c b/drivers/mtd/maps/pismo.c
index b0310fddcaa3..babb6d367623 100644
--- a/drivers/mtd/maps/pismo.c
+++ b/drivers/mtd/maps/pismo.c
@@ -250,8 +250,8 @@ static int pismo_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id pismo_id[] = {
-	{ "pismo" },
-	{ },
+	{ .name = "pismo" },
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, pismo_id);
 

-- 
2.53.0

