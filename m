Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141951;
	b=h5Bton3oMPYnRl/xsEv0mdSYS0Bs/+JrHQee0/vJ95QOsCb2/8Mw3jwKpTXrK9pQK+Ft
	 5aIX20RC7UOpNckrMYSrlAk3RMLdJMg8F7n7LB5VVbJ50o8cVTMUudssOyn2o2YYUs+bU
	 uT8DWpcKUYJDNc/UBf8KnRgKC6c8P/Xzdej5HaFsKWe0T7KBS4Yey/uVMapewun20sgqv
	 Elpu6Rihjv7RlHl9YDD6C2BW2Xr7WJUxpXrmS43mTeQaIGFz7tobiRw0bTvj9lmN0weXX
	 4YMycNpHgVZiaN/dZ+ayYIIUs9hXOJ7tNdG++H54fgw2Tfyrcx4+tuPlXBzT5Fb/Xrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
	b=Tqad/lFG6SkNF7NBsHqhdRg3MtPn3TRyRU/2HuzJgQyh6fRQrfuCaixabVeXgghdTYqr
	 xrjiuSHp1npLz5jltHZEaEPlXYGoAA5ufVXMKRpaVAD/KRHgaIRPEyCAGZuDqJWzH9NLC
	 yYW6T8JLJ4aTeRavMSeEG8Z7LxVq6ExcUUNvj0BL4UP/S/EFkWRVg2J6aqNmRjOnMdlq9
	 krrhSsVvMEJJDuhaVp0q4MWKxSFtkzsDPRdJ4m8HhBZ/RWK7rNlM0pbvbFVkBtsgop+z/
	 3LYxUBPU9wbjI8uU5hvMf1CR/dUV7U8mBAsnTF257acdhgbN68xkupgvmDyV+/PBd1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QL6yWWwG;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB2860A383B
	for <linux-tegra@vger.kernel.org>; Tue,  1 Dec 2026 16:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB2860A383B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QL6yWWwG
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso7712343f8f.2
        for <linux-tegra@vger.kernel.org>; Tue, 01 Dec 2026 08:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141949; x=1796746749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
        b=QL6yWWwGkny+mbiTGufNfVmw2As/QJL/Uqh6/u2yifjec6lKFJs51L3x6ov9KquAbQ
         zKL9MmDw/ZgPLDxYLVPa67RvbmZM7EsqP4EguW0D7tKNACS/Ev48SkRF0b81Cb20R73V
         blxziM0A+vjRjWN6WcvwY4njxY9xYhz2nWCpaiwu1JaUlagLe+T0YjpY8GVyTmyyxZ93
         mpQ2tmZW0vLemnYfZaoaL3hKsNCuGzDC6F+yXWnswsZROjGoS4K4XknxxdpFWZsRwSbU
         JZ/3qCBw38V3W2ARfWdjo+BoYtFSJ1PPgGOVnozbyEwgUWAXYspWzWNcXt65W+B36AV4
         oHng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141949; x=1796746749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
        b=sBs2MLd9sznP6NBCVJwA1/c0WJ7DeqkQM4eGRpDHwhvo9If/vpvt77cm40wevNkMP5
         sTtsfnuBOnPuOZBP9lXmVtHcxpfiYq/2+W74aHibZeFQnrjrWyjVxaSr8c+DqN7pyTGK
         udFISWJH6Jd7HIePeGh2exvFdgCGg7R1xBYXCIYPjIrqCR+Knh9mqe67+6EHWUsoEvut
         z0zxYScq55HdGMKy0J3jCZDZzJ8Kj5FSLdbuZ3A1RvQ1EUGu9zG3PIG/3ouezdzp1fk4
         fgqvkeXk/4C2uEY67+j6ao3pm8yTB+RRMbRmcAdntwv7tQ8AZZcKvJrxrypPPWGmfqu4
         gKkA==
X-Forwarded-Encrypted: i=1; AL+hErHGeGnQWT0obhaXfarqUz1QVF/YIwn2haXYoVTpindjKkcmqmTgYJkbKCMCIpvinKrwuz3fefxXCSwl8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+JFy/i149uRCR5ACG/EnA8bb8cuxaMLXrbAx6kGOFayKFyGq1X
	Ksu3p7VQRXET+4TotZwfZ+as0htCPW++hON/KA7jJYBCnp9Az4zga6QeF6CcuuwaeHc=
X-Gm-Gg: AZFdTZcaDNqOadep5BpzyE0fl/003j5Ir8/tRy3EVZSGnmtMhs5AFOyudxL9dbbLWMD
	WL2STocS2h1GsvUf3iMpY3BDUyy6+Q82KnbFOY1McJGMGciVsyKY7cA54WGgBbld7H436h2qYJ0
	EdO+SxbM/wJYMQW/2lEBcmO95hbMmPdTRZfpgBOVX9tz93hkK7Ab7B4+FVmgWwR2shSuvjEmf74
	CZgOw0nWFZOHuzunz8Scnwmvh0Dg+F22Iot3MWmsQRrfPC4ZOSpyTNW1Vb2nx+6WlpAXAKI8n5u
	IOvkDjexHV+18BkeGD+BS6JKej5xEsn+5Gsv690Lenw85pc4OzRURuuucmc7sATF6d1AhwXAoy2
	8t3MmbD5UL5XRjQgbg6qffka/XKhbqoA85ry2IJIHeMMr3lcwBo5Tsnxz7Q+w6xAJdbN8j6v6pe
	YNAEtAtH6JEZFtywxRKTZRK1cqC5ONM49iTNi7JomDlhurVgq8bBpwwTnOFXzhIjGA3rAjNIp9V
	9WvsEwDqIJhOyhJhNBVeRxgBKFCGeXmkr7N9ekubd04lRKvARj1NLAFrk3CrlcLPKhr1k5BoDVR
	6mr9wwfX+ujbJVYaljz+9em8Y18df+rVgbWDfRjoN6qNGFry+Dndy2x7Z5gv9Qj8InEg12e0I6M
	HcTa61PDwEquWncxd3MEImMAMXQ==
X-Received: by 2002:a05:600c:e549:10b0:4bb:a60a:fc8 with SMTP id 5b1f17b1804b1-4bba60a11d2mr277150995e9.35.1796141949614;
        Tue, 01 Dec 2026 08:19:09 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:09 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:49 +0000
Subject: [PATCH v2 03/10] mtd: maps: int0800: Use named initializers for
 acpi_device_id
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
Message-Id: <20261201-acpi-mtd-v2-3-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=893;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=SnrFT6fD2Xg3tKM06mppQmWbU2PiGfhEY9tVgnX0H0k=;
 b=0ECBswAzyVv4//1wthOwX0bD38qhIrqyhCP+l74QoX8DG94eUI+2jMwJ6Ysm7e8I9wK7XsmoM
 0OTLV82oGqaAcU0eQUuV+Q1UEs717IqATkONvAs1YH+qRzWnmb4F4p8
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Use a designated initializer for the acpi_device_id fields which makes the
code more readable and consistent with how lists are initialized in the
rest of the kernel code base. Also drop explicitly setting fields to 0
where it is redundant.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/maps/int0800.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/maps/int0800.c b/drivers/mtd/maps/int0800.c
index 1f5a7c4936dd..feb721908989 100644
--- a/drivers/mtd/maps/int0800.c
+++ b/drivers/mtd/maps/int0800.c
@@ -88,7 +88,7 @@ static void int0800_remove(struct platform_device *pdev)
 }
 
 static const struct acpi_device_id int0800_ids[] = {
-	{ "INT0800", 0 },
+	{ .id = "INT0800" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, int0800_ids);

-- 
2.53.0

