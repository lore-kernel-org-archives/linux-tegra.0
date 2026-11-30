Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043463;
	b=sthu3SGPAt04PoQLqyDheLkvZ4C2WjJPwHQtuDwNB8zNk94xnbGAfe5uslYWME0HGrXb
	 YqE3k6uQY2fRhIgIaEjOUFRBfS6eXjJgjmwLJPf+uMNUughPm0JP4Y9ptp3uO656MLXAt
	 gCFPGP0fdJ637Z+zcQouE/1ygChIDtXao6HP38ErYTOYbgrAIetJrVmtZxEEKvA4nrzNr
	 3yyYieX6S5Yn6SNp+UKQ8ynsj6gZCAqcHtZGrxt2hEEi5Obt3zejp+4K1Oiq7fspaiM1T
	 /1Ye1QiAjH2W+2XNBrZ1xFnefSHOrDGvcTRA7HdzgFXfpMPQTd1xD0PbPEBY2HzZktg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
	b=xd7RO0VF7YamClUmrWxv5sJURdCTuAjG+ynHckXRKqrArt6nBj1lE7YJozFAB9nkPOpi
	 G9l9xGF0qOIfZjmfd7Lp+Z71bRy9YbhAg8M6oiG3IbR4U0lHS3ytc56ICTUXL0v0LyTLP
	 Zqul9iPIwKi+NxOw2n4ERDGmikxpykbMARIxzmkThO1SC+Ph1ezun1N6GbU1W9RnyY/iu
	 sNgtjE/ArAVMnK7ob2cse4ayP2Gn3AFz2y3mXaBgmtRDlZV39ZluXPavZrJ1fzB+zEwdH
	 o/eGWe0c1D0dBv/TeOHnrmemZHAtgOm6ckJDY+n0p9AQ53mwtYAUp3nbAGLOZMaq3Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="JptebYl/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BDB606A32C
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 12:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7BDB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JptebYl/
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9212a5a66f8so85578696d6.2
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 04:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043462; cv=none;
        d=google.com; s=arc-20260327;
        b=CwcBV/RM45rXo/lWDR3jzXVUyZjOXbDMmDdcQAOEUdGS+8d0pJlPsrrCOawbFbHFBM
         ZHL0CjtBsNZhlyeoQ05f9AdH24EZevqRTsIFYH2xIrXI347KAPvAaZrSbp8nXgf9CtAn
         upuh/+YGssXjFp1Q5I5zGAMNKbyqtgShchBaiYByVhc1Z4Tpqn4GVM9zu5YGaNUMyF6K
         4uEsGIVHew76l94U/AE9anlWsed3+ASUzWt02UZbLzmCcsqfLRyFHbIhG0/v5LlpwHar
         1EIxWhz3fgt239xSjBpPfTMfry9RhIJ7Y7ai1MAs+Bq2ioWEqvKOiex0gN/JlYldw+0B
         LTzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        fh=EnasPT0XiYcyFcOiJLeWBPjCBLuakM2EKa/UhSF1yG4=;
        b=VfK3KdZmDextOdTN4nFRukwjFNqgoJOQPoiYtPBlpQcSqh1AUwLswspcYadOAl2eMT
         4Y1AZv/4i3qJ6N+I8VLORVyf7CMtSxdEu33gQXTm1KbX3ACiydioF72GfKlpalGqK1y2
         +rDW11Rc7cH9WAW/dXF7i9szR5q8iMd3LkmneV4BAvde5EH1gUumOP4bBGsZgV+zuT9O
         ymZlu7htM/JaNSbG8auigoY4YyljEGsA9qFejh+kqsu2yKga9Vt4Y0BluC/CQcdWHYpj
         liuKubWsG7yUwnnXgHBEN49so5iPH/3MAtBXi8KqFqLc7jSBE+XyqI5NOnp3hxAGrKM5
         7sJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796043462; x=1796648262; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=JptebYl/XTDhJjd3q2knRs+p8l5QCYb/JfwwpUwHM1sFxcgSkoxicWIJA2cMU8xh9P
         g4fsNKOyPsfFkQCUl4NRNd+0CQj8WZ3uIgyEtgYjT8xnbPJ2ATgF3XU02OKKVsocJG3d
         wi6SjrcEM0J/URpoYgtkl2yx6Rfg3DD6XyE9txPrOyb5VtXnqoSh8n5GqYSvODFIXbWX
         K/3jAre3czitjokbtrtMF297ADqifVI/RTJJK/1iB5FsWayHP6IMVC1wKN0Cb/nQ+TZ3
         acGYsWxrLF7CkwPqcOqtDAwlx5+oe5p8r4SEVSTgao7laSfMqDEh3SfFVnNi72UoqeY3
         qoxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043462; x=1796648262;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=P/w6hfOZFxkeYwlkgTo8mF2liRbjPBTy+e9YMC1qNvt3cD3Lu1RLUDP2HsXNgCtEoB
         a+e6UP7HS7uygl8yB/Gu5+I4tIDdYm8C9AYq1IVj0F2ECVP4YDfUbW3+iKIYhT70KOSt
         aHgqq4ojeXTpK1jMAVcUyYAr8CLWy+zF0JoBtEFXCZrbKwfLEHNB5NeJDvxRKkJ2N7po
         b+6VIKT2JMtN9jIRywTIOdl6CAH/tJgBd9HNqiVZAeRKbUe6K62aSSsS/xTd5YfTmd5f
         yY2ZxXcnRhUDdXoRujEYNzHkAtPMgvP0eJXHuD+h6W6LZuvIg79oMce+XX3uYsmTVprr
         Q3iQ==
X-Forwarded-Encrypted: i=1; AL+hErHHTQiQ0dhMmi3p8Jw4QuIGRT5Wwvrh7+DPWfwTTS/Qst0f9WrOEVrMbtA2IN37/3IKZoHMqQbPocb/Cw==@vger.kernel.org
X-Gm-Message-State: APuU4Z81pXZTve5t0b9W4eB0BSoUJ9kx8d9EsFaL9z6GL8LyEzMTuJGK
	s8NCLgnp0uq40nWu/ub4s15rvSHI4J8A5jBabmvQnt/39E0eZxlsIZ2RyRWw+o/k6K5nsprT6Gb
	7hp3I3GYumngo5muId4FbMhdmHmB+zLVyGq2mqlFIfg==
X-Gm-Gg: AZFdTZe7HETQTyd28oEjIzYGqKxGvjPSVXuqYipSI7KqEzc7LMKzrC0yRvU81YXw4r4
	5iX+x83XN74/sEoMl5hw/KI7HXLTGWuDSjpbt9a/vPcg6wWgiWRquDvAxz2ZvTphbwFhKraIHZ5
	D8eGmLeFPchex6x7wf7oqIoBta5HLGzudCP1Ml0g27lYH3TNxHtyuCNR0kk141zxPm06n7S6uEJ
	aJsppwmnvMu0wfiUx7wLGC1C8E+F26oLYdaXkqSOlDFJIK0ooEpUl4XvzJmcydRArmmDFDmQgIU
	S/r4x1ea+4zP2yl3qPfmygNwdKnEzVT4zUyeBbNwsL+JcUrAf2qCycZb2G1ZOrPtsOS/JkH9SwR
	5ZLfErokychWDMGi2v9nur/IJg/Y1ABNkDRVVRMcJDWfvh1RqvsXPIYcHs+AdaRpt1epVkpd5nE
	4gik6wqmE4CyHm1gGZliZKE7RRPf67Brg=
X-Received: by 2002:a05:6214:3a83:b0:921:30d0:14c1 with SMTP id
 6a1803df08f44-92134a5d8b5mr642493416d6.28.1796043461809; Mon, 30 Nov 2026
 04:57:41 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-acpi-mtd-v1-0-42ad2f645bee@thegoodpenguin.co.uk>
 <20261125-acpi-mtd-v1-2-42ad2f645bee@thegoodpenguin.co.uk> <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
In-Reply-To: <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 30 Nov 2026 12:57:30 +0000
X-Gm-Features: Aa3M54oukolaST3QxU3isSbw9kbduP0DGCi_etP6gp1oqynrtkV2EP5aXXJAc6M
Message-ID: <CAA6zWZL4eO4cyyi6M2eEyuqaae7EaOSiiw3RLv_rW4j-t5vJag@mail.gmail.com>
Subject: Re: [PATCH 02/10] mtd: spi-nor: Use named initializers for spi_device_id
To: Michael Walle <mwalle@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Alexander Usyskin <alexander.usyskin@intel.com>, 
	Joern Engel <joern@lazybastard.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Michal Simek <michal.simek@amd.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Brian Norris <computersforpeace@gmail.com>, Kamal Dasu <kamal.dasu@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, Han Xu <han.xu@nxp.com>, 
	Paul Cercueil <paul@crapouillou.net>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Keguang Zhang <keguang.zhang@gmail.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Liang Yang <liang.yang@amlogic.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, Lucas Stach <dev@lynxeye.de>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
	Kyungmin Park <kyungmin.park@samsung.com>, linux-mtd@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	imx@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset="UTF-8"

> Honestly, this is old legacy code and it's not expected that there
> will be any new entries. And I'm not sure this improves readability.
> Since they don't use the data pointers, this is not really needed
> for the conversion, correct?
Yes, that's correct. This patch is not crucial to complete the task
outlined in the cover letter; it's more for completeness to align with
other arrays and can be dropped. I do think it improved readability
but I do not really care if it goes in or not.
