Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527671;
	b=a1gnMmoZtQZ7sYKdF1Tp047A9ozC5XVwvKFrlKczU0OY19A4UXoNCWY1P8WDQZeGcadf
	 7GVtC4BlFLwwUvzn+3D3n5UKOQyxVMvAKm3Vfwy8EnTj0N9NiOr3XjHq256zqBWAybzZI
	 jskUcPw/uoJhISL+EfHxIimoYDIsJrcvkFnPTU/6JrPzstR77XeGSBKx+MIvBJT5CgAE9
	 rXYeA63zatxvQ1ecL1lC9D++QK2h3mcUye61tgIusZnrQx/j35kTC+d41eJlhsMiToOaw
	 4kaS6nyNI/O4pOCFy0rnQK50Y4FCkqv5u2i/pOsOpBjkXU8dDRV0tAOgHpzGnFqGj5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527671;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=aEy8ET+PMUyEDYKdn5bi3sv2ae3ulZqByIHOCN7R3ZM=;
	b=Vyv83cPPZFZJW7CuI/9gpVVxNpWHVOGgXTdPniqXvtbE00/r29NE+F3RI0dDrzPamdhN
	 ahrxaTQ86izP/tm+lJCwUQemtJ07oSlo1tPf9ZwreIfrp+Nc5JkzJkLTBmgPNjyl1utjX
	 qZMiqlPajCCGys0uja/9bRMTO/OlGxneUXj6hA/UA6Jy6wtFwz7qVsODz+lQIu/B5DnQk
	 0QoulZynNTnM786e3Q9UI4Qnz1zf3qmGtymHxlNYWwuAV7O8H2SvnZzy9M3os6QBCHpcb
	 kfifZKmN/K/dv+3WezmEwKhG4IPIwJbl2hzl7tDztcMFXkrXeOgwrvYwJ99lkJOTn7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YmObbuv0;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04EFD606A31D;
	Thu, 17 Dec 2026 17:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04EFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YmObbuv0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1B0561A1B03;
	Thu, 17 Dec 2026 17:14:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CAB1860439;
	Thu, 17 Dec 2026 17:14:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6E617103C125F;
	Thu, 17 Dec 2026 18:14:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797527661; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aEy8ET+PMUyEDYKdn5bi3sv2ae3ulZqByIHOCN7R3ZM=;
	b=YmObbuv0THrU3FbvSp0XGQiFJfqSvbU6e/TCQZCUeyYpFyQ+z2ZB3sTeHj3umbQep1vsDz
	TlX7XPrzRHsbxwPXj8c07jOSazLnHDvZ4lAl44yCnxSmPm+HFn7mNu2WuBNlrQWqOkDLux
	vtsrxMzF2T6ChVr9kszA2/zRCm7fYcOeBNTwhO09+j2ktpApM3fj97Jj7D0WxYON973o+E
	ea3F0ATqRYzyah9KBdG4anj4v8B/sWjmmsGtbzq4dQdAaQbyHeTLxjr+eDTs5LBAlUX3O0
	3nXyY0Jb8SnZL0Ik0ehp8HOPjkt2RBzij+OcYbhKHex7OEluRhkPeCazB+kSOg==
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
Subject: Re: [PATCH v2 09/11] drm/panel: read the panel orientation in the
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
In-Reply-To: <20261216-drm-panel-orientation-v2-9-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-9-10f900a0d5c8@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:13:59 +0100
Message-Id: <179752763941.808129.17450117833742944322.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 16 Dec 2026 16:47:45 +0200, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> wrote:
> Panel orientation describes how the panel is mounted and comes from the
> common "rotation" DT property, yet each driver has to parse it and hand
> it back through get_orientation(). 24 drivers carry an identical copy of
> that code and the rest silently ignore the property.
> 
> Parse it once in devm_drm_panel_alloc(). The callback still takes
> precedence until the drivers are converted. An invalid value fails the
> allocation, just as it fails probe in those drivers today.
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Tested-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

