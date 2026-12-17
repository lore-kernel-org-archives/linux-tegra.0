Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527687;
	b=tq2l0+b7lcLFsZmJ9NI7PvX9zPgkM8bpZgvJrXL6A6hWrsfxOjDdDPEoV8g/4HujtlFf
	 bQFmi2xM/U6KgQJffGWMFvAQ8Kz7mr+LbMUXCWxcgK05DcuH4PHQl3SQqPc0csAe6Vo/a
	 4KbqGt3d7UhuwkzJmGZ44weZyvNPDaVz8y2vSbzHnQTuHU9/5qlFq3JAx1YQ+Xy0cdxBz
	 jyCcb1E0sAXLKmh1yl7vWZ4zE0iZ3wXEqCdNohR/7tCOPqRbCJ3ZfuU9bjpPRXwe4maLI
	 GyDri79+Boc7g0FMyhgcufgnvoxCGt9w41w9BbhSA0Ff0UfdBLBI4O4tACeAquSJBPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527687;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=Bu+s1/tqQ4VLOgk7qvSF3f7caHNoxXsJuJeyIGUI+qE=;
	b=y2iYTUK+0fQAuYJphcM6NhNvkkwhOZwZu4UI5xTQU0j1JlMwbFWtS4zx604j54GU3PBk
	 7F+sLu0pm4HRmqWg+dWbgwBBM9gE3t0lUDxz1d2OpVYUvf5UM4nyuVcB9FsYgV7jUf6rh
	 FFjjN8mykFUBe8CsA/8NmYRJJjXFONPRCMsxwbcJletPB+Q81MhgmTL8X8CjEdmdYBjHG
	 qHgzSiGDUr9OoetGmSgswoFc2I40BrjkvynUs3QAhzY8Xudp6u5SpH7XiYpGe4OdbWobp
	 f/zA01vMLYPew3cWLTENISeCokFv9umBrCDVpN9o9N5TpZIefgLSxYEdPb9zOfhSs3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="U/DO3C3n";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC5D606A323;
	Thu, 17 Dec 2026 17:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC5D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U/DO3C3n
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A16551A1B03;
	Thu, 17 Dec 2026 17:14:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 72A0560439;
	Thu, 17 Dec 2026 17:14:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E9EBC103C1FB3;
	Thu, 17 Dec 2026 18:14:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797527677; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Bu+s1/tqQ4VLOgk7qvSF3f7caHNoxXsJuJeyIGUI+qE=;
	b=U/DO3C3nzJ6PwSzeQVAQqBsBRKQLoDplkVZoL6Up68l27bV9NNbmFKXc/y4b98icopzrWS
	z7A8tmvZbq+Nlah1SmpD2Mh8d6QxbNyJkZnavOYMen/X2gjiiiDXpGBn+E+BP8/ws6x5Ky
	cEOsnIEmODtbetCqFpN+a1rGGous9MyB/xw0wAWHBDMHmZFS4Jqz7xCHfryOCYH5s4sIRP
	oCDiMHFgvzDna+6WBaIMLS5xKFHFMSCtYB6/MhrPfgRISamcPQpJkod/0cpevUHs32eLC4
	/hLsfOTTO4kSsMamfxRAPhuXa9+6yTS7Wj6Ii9l/uD3UB0s17v6Yo5padlDjdw==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 10/11] drm/panel: use the orientation from the panel
 core
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>, 
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>, 
 Yannick Fertre <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, 
 Romain TISSERAND <romain.tisserand@gmail.com>
In-Reply-To: <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:13:59 +0100
Message-Id: <179752763941.808129.14590250865894432428.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

> The panel core handles the "rotation" property now, so the drivers' own
> copies are redundant.
>
> ili9881c keeps overriding the value for the 180 degree rotation, the
> panel performs that one in the hardware. The -ENODEV exemption in
> renesas-r63419 was dead code, drm_of_get_panel_orientation() never
> returns that.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

As sashiko reported, there's an include file left to be removed. With that
done:

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Tested-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

