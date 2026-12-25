Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798172525;
	b=5PJ4QTuqw9wEKeNcrrmmNDZRryqj23gg7tXNv7iIsIM7+bMBXTgj3Ca9ugh8zeKSBPCj
	 eTEFeHyc0WH1o3VlYGgSaxMRW5zZ+gmhHH547U7LIGjEX/o0pXIJ2RaGKhHltItbCA7kh
	 4wCFn2MdHOHK7yEr8QYwfc1kTlXj6cpayblGzgd405Vwhn3JGysxea2j0seUAOqwvAYL0
	 YGjAF7rV9SX7Xt7d9p3C7HmsPI/pLIcQF8eB+5WqgnIfbadzfRJfORrCuK18NHhIkwY9s
	 +MdTicf3DZ2oroGyO86ZcCpcdPmVcYM+7n7vWCXAvhLVSRZ8KORfZLeCogmFVLuwwew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798172525;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=yhMk1YvpT1W4YYQelKf0CpYR6manGwhtNkVFlhRTp8s=;
	b=nRCH/ArcueuJwENWarfWPuuxRxOfeF2WyDah06ryhroOtskTT+s6bplgrHJWV9LZXS15
	 BAzaOrbrZzxEY+kPbRjaUnQGlhhVw9iwKrDPmb7MSLdILgoXKXsPgHD2DCIhenXM2ciqh
	 PX0vfLtZmW72ifT7dMzvKJPcx9B76zHtKyaJGIRZZdUaYvIJ4XSm7ojcHzHbKocnbREc/
	 MlZlpf5ubctTR2HTt7GRgN66YPBI5W2WT1F1q7uYYEl4NnYboN05qm+1GEPu3Y1ZNafJQ
	 lGkfvIJSekCxD3J6GNs2gMGouTVaIzWUyT6SppA1RZmqmDTXoUuDw3wpCAhfrsF+RpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eA2iq2KD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D087606A322
	for <linux-tegra@vger.kernel.org>; Fri, 25 Dec 2026 04:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eA2iq2KD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798172525;
	b=fXADOE8qWc56tLr+6Vm3t1z6HQwOmNDUNkdGgFTFAWhUX4gp7bokKFfjsv7T8fKhDpp8
	 6+kdtlvj7JI7fan8P72scSCmqrRtMrQC0jglzvd5c3oWDoP1mstGaJkvxK+gIlzWDi0ys
	 kMg2LE8r/Pfe9YTU9Ofnb3bFlUXL6Gr6/w4F8yqJiqp2mM9DxHIp5jc1m6NgQECus/h+J
	 3nye7Hp3IMoj7XCzuG7PorDSSbtzQ+HDHjt2nsgdr/vR6hS6ye4VRyMFei0+JAvV02QBm
	 NoeWRqAfNigvfA4gekaFc9dCcP9i9Zn7IWvqnndqfqU5d/+oxeynq/wLk3Xp4KrdhLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798172525;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=yhMk1YvpT1W4YYQelKf0CpYR6manGwhtNkVFlhRTp8s=;
	b=pXvACBFF9NkE3XE0nn4w0xsLlaUZv1yNxkcOurF7lmrrTfcPJ1gpkqlux8kD7djXlsUm
	 AKHIMMo4DSC87HkSO3nf/Ihz46XO9ANw2Qlmd9ro7Q1TWsBBM+cvBu5gISDCX7vi44prZ
	 DIZesMOnQuwkTY39dT3c3MewXXqEfrx+uaZiRej1cNXaxyuKYWC23MwJf00dCWu4tlhBF
	 apdu3ANO9wohWsLd9+tfiAvIfq5//7RqN/1/YQaE9M8ueNIW0llSWkWhF5WOHtpsdS82h
	 xWkH5PxGxxAQvfsSLmOjDAD8uYkOXM2wHJjswtcvh0sC7nWP7NIMJkNZb9SmCVNhoJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 86F521F000D9;
	Fri, 25 Dec 2026 04:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798172525;
	bh=yhMk1YvpT1W4YYQelKf0CpYR6manGwhtNkVFlhRTp8s=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eA2iq2KDTVgKk+3wvotK5SnLzCGVZVMoLhKCYtq3DfD1/KfyFoTMKPxAw990IMZGD
	 7AuFVF9BWzV/WMcUrAVyscreyyIQLrYhnX8qVN6qA+5rEcgc8w+MoTM6x2bDB7kabO
	 Ex94e31NTsw5OH9XJ9x4ccIOR40nkV5pHVVykSO04koLWeYjZVTJxdow235cXUVvxD
	 oa0vpEoRQtvUmeMp4bP495ToZbYns7uqruRvHlltacnDIhXDx7wqWRRZKwSa5lZgTC
	 kNk5p9ldc9hRzY7dquSoUsXasv/7GmMBH7BjaGQUFbc8F62enpDgZt7BhGvDHKbNbd
	 i4agjsoX6JfHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D220B577E7;
	Fri, 25 Dec 2026 04:22:02 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Subject: [PATCH v3 00/16] drm/panel: rework orientation handling
Date: Fri, 25 Dec 2026 06:21:37 +0200
Message-Id: <20261225-drm-panel-orientation-v3-0-48775405e7c5@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFHvLWsC/3WQzW7DIBCEX8XiXCJYDCY55T2qHvhZN1QxTgBbi
 aK8eyE+tIf2sCuNNPPNwoNkTAEzOXQPknANOcyxCvHWEXcy8RNp8FUTYKA4cEV9mujFRDzTuQZ
 jMaUmqJceDMfBaNyTmr0kHMPtxX3/2HRe7Be60mDNcQq5zOn+Kl55820ddX51jEt0ma6cMipRs
 IEZ0Q96PM45766LObt5mnZ1kVaywg/m/1NXqDDOxj1jhnnp9B+w53ZywutSf6Rs7yDWZKTNFMq
 hk2iF4sIppwc72r732slBas+AG0TQApgCsBX2/AZIAE4nZgEAAA==
X-Change-ID: 20261216-drm-panel-orientation-d5d2a1e7a8e9
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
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
 Purism Kernel Team <kernel@puri.sm>, 
 Jagan Teki <jagan@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>, 
 Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9475;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=A25vHHgO/EmYLfbDD5HAMXRXGuGTJsO8N/ssoyZzWvU=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bu+4j3u/T2Vt5QvfmjR8Y/o27e2cUC7cu2ChrWm1xvt
 xTeGbamk9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATUY1i/6d0rbKgNe2WTFJm
 H8/3Zrkk5SUfD/9n0I8IX/31mYHg5JTlryzV901eZtS3RuFh88baX6lfWTgf3HS7n2HIJWXbNNN
 e3N7BaRtzXY+D+7QlGoJ20vwxPoea387RSbpnd3tjCodO55VNp/veJCSqiHScvNbNaWPKoaq7x9
 yquM+h9MN2eS2Bqpf3FUITLnzonDnFpbb8qUvRbrEevr+3p4pu558ot5950tJsp/Pqa3i7F37s8
 uyTWce5itvv7RK/GZ4+U6qmxZ1p4RPR1byjXLLtUdHtLPNdr1IUvkSunnf8nuB1Dckz/gv3xFx+
 nJaicaxofi3jwfxuPtWQF9E7fwYEzXx/rfdF2JO+olppAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com

The panel orientation comes from the common "rotation" DT property, but
the panel core leaves it to the drivers: 24 of them parse it with
identical code and return it from get_orientation(), the rest ignore it.
Some also set it on the connector from get_modes(), as a stopgap for the
display drivers which use the panel directly and never set it. That is
too late: by then the connector is registered and the property can no
longer be attached properly.

Make the display drivers which use a panel directly set the orientation
when they create the connector, drop the get_modes() workaround, parse
the property once in the panel core and remove the get_orientation()
callback. Converting those display drivers to the bridge API would be
the proper fix, but it is a separate and much bigger project.

Connectors created for a bridge chain, by drm_bridge_connector, by the
panel bridge itself or by a bridge which still creates its own
connector, get the orientation through a new connector_init bridge
callback, implemented by the panel bridge. drm_bridge_connector no longer
has to look for the panel in the chain.

These are patches 15-29 of the series letting the panels use the atomic
state; patches 1-14 of it have been applied.

Behaviour changes worth knowing about:

- All panels honour "rotation" now. Among the in-tree DTs this only
  changes the Motorola Mapphone panel (panel-dsi-cm, rotation = <90>).

- An invalid "rotation" value fails devm_drm_panel_alloc() for every
  panel, not only for the drivers which parsed the property.

- A failure to set the panel orientation on the connector fails the
  connector creation instead of being ignored.

- sun6i_mipi_dsi, sti_dvo and the Tegra DSI get their panel only after
  the DRM device has been registered. That is a problem of these host
  drivers, not of the panels: at that point it is too late to attach
  the orientation property to the connector, whoever does it. The
  get_modes() workaround in some panel drivers only papered over it,
  with a warning, and it is gone now. None of the in-tree boards using
  these hosts has a rotated panel. Boards with rotated DSI panels on
  sun6i_mipi_dsi are on their way, and Romain Tisserand is reworking the
  sun6i_mipi_dsi driver to handle the panel orientation [1].

[1] https://lore.kernel.org/r/20261101203406.1360656-1-romain.tisserand@gmail.com

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Rebased on drm-misc-next
- Clean up the connector when setting the orientation fails in exynos,
  logicvc, stm and sun4i (Sashiko bot)
- Moved the connector_init() patches (26-29 of v1) here from the panel
  funcs series, together with their user (Maxime)
- New patch setting the panel orientation for the tc358767 connector
  (Sashiko bot)
- Dropped the unused drm_of.h include from nt36850 (Sashiko bot, Luca)
- Link to v2: https://patch.msgid.link/20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com

Changes in v2:
- Split out patches 15-25 of v1, patches 1-14 were applied
- Made the error handling consistent in the driver patches (Luca)
- Link to v1: https://patch.msgid.link/20261026-drm-panel-funcs-v1-0-5e3070a3478f@oss.qualcomm.com

To: Andrzej Hajda <andrzej.hajda@intel.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Robert Foss <rfoss@kernel.org>
To: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>
To: Jonas Karlman <jonas@kwiboo.se>
To: Jernej Skrabec <jernej.skrabec@gmail.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Inki Dae <inki.dae@samsung.com>
To: Seung-Woo Kim <sw0312.kim@samsung.com>
To: Kyungmin Park <kyungmin.park@samsung.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
To: Peter Griffin <peter.griffin@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>
To: Stefan Agner <stefan@agner.ch>
To: Alison Wang <alison.wang@nxp.com>
To: Paul Kocialkowski <paulk@sys-base.io>
To: Yannick Fertre <yannick.fertre@foss.st.com>
To: Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>
To: Philippe Cornu <philippe.cornu@foss.st.com>
To: Maxime Coquelin <mcoquelin.stm32@gmail.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>
To: Chen-Yu Tsai <wens@kernel.org>
To: Samuel Holland <samuel@sholland.org>
To: Thierry Reding <thierry.reding@kernel.org>
To: Mikko Perttunen <mperttunen@nvidia.com>
To: Jonathan Hunter <jonathanh@nvidia.com>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Douglas Anderson <dianders@chromium.org>
To: Ondrej Jirman <megi@xff.cz>
To: Javier Martinez Canillas <javierm@redhat.com>
To: Igor Reznichenko <igor@reznichenko.net>
To: Michael Walle <mwalle@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Jagan Teki <jagan@edgeble.ai>
To: Jianhua Lu <lujianhua000@gmail.com>
To: Guido Günther <agx@sigxcpu.org>
To: Purism Kernel Team <kernel@puri.sm>
To: Jagan Teki <jagan@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-samsung-soc@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-sunxi@lists.linux.dev
Cc: linux-tegra@vger.kernel.org
Cc: Romain TISSERAND <romain.tisserand@gmail.com>

---
Dmitry Baryshkov (16):
      drm/bridge: anx6345: set the panel orientation on the connector
      drm/exynos: dpi: set the panel orientation on the connector
      drm/fsl-dcu: set the panel orientation on the connector
      drm/logicvc: set the panel orientation on the connector
      drm/stm: lvds: set the panel orientation on the connector
      drm/sun4i: set the panel orientation on the connector
      drm/tegra: sor: set the panel orientation on the connector
      drm/bridge: add the connector_init callback
      drm/bridge-connector: let the bridges set up the connector
      drm/panel: let the bridges set up the panel connector
      drm/bridge: tc358767: let the bridges set up the connector
      drm/panel: set the orientation from the connector_init callback
      drm/panel: drop the orientation workaround from get_modes()
      drm/panel: read the panel orientation in the core
      drm/panel: use the orientation from the panel core
      drm/panel: remove the get_orientation() callback

 drivers/gpu/drm/bridge/analogix/analogix-anx6345.c |  7 ++++
 drivers/gpu/drm/bridge/tc358767.c                  |  7 ++++
 drivers/gpu/drm/display/drm_bridge_connector.c     | 12 ++-----
 drivers/gpu/drm/drm_bridge.c                       | 31 ++++++++++++++++
 drivers/gpu/drm/drm_connector.c                    |  8 ++---
 drivers/gpu/drm/drm_panel.c                        | 42 ++++++++++++----------
 drivers/gpu/drm/exynos/exynos_drm_dpi.c            |  8 +++++
 drivers/gpu/drm/fsl-dcu/fsl_dcu_drm_rgb.c          |  7 ++++
 drivers/gpu/drm/logicvc/logicvc_interface.c        |  8 +++++
 drivers/gpu/drm/panel/panel-anbernic-td4310.c      | 14 --------
 .../gpu/drm/panel/panel-boe-th101mb31ig002-28a.c   | 25 -------------
 drivers/gpu/drm/panel/panel-boe-tv101wum-nl6.c     | 22 ------------
 drivers/gpu/drm/panel/panel-chipone-icna35xx.c     | 16 ---------
 drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c  | 16 ---------
 drivers/gpu/drm/panel/panel-edp.c                  | 22 ------------
 drivers/gpu/drm/panel/panel-elida-kd35t133.c       | 16 ---------
 drivers/gpu/drm/panel/panel-focaltech-ota7290b.c   | 17 ---------
 drivers/gpu/drm/panel/panel-himax-hx83102.c        | 14 --------
 drivers/gpu/drm/panel/panel-himax-hx8394.c         | 16 ---------
 drivers/gpu/drm/panel/panel-ilitek-ili7836a.c      | 16 ---------
 drivers/gpu/drm/panel/panel-ilitek-ili9488.c       | 14 --------
 drivers/gpu/drm/panel/panel-ilitek-ili9806e-dsi.c  | 14 --------
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c      | 27 ++------------
 drivers/gpu/drm/panel/panel-ilitek-ili9882t.c      | 16 ---------
 drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c   | 13 -------
 drivers/gpu/drm/panel/panel-lvds.c                 | 21 -----------
 drivers/gpu/drm/panel/panel-novatek-nt36523.c      | 16 ---------
 drivers/gpu/drm/panel/panel-novatek-nt36850.c      | 16 ---------
 drivers/gpu/drm/panel/panel-renesas-r63419.c       | 17 ---------
 drivers/gpu/drm/panel/panel-simple.c               | 21 -----------
 drivers/gpu/drm/panel/panel-sitronix-st7701.c      | 20 -----------
 drivers/gpu/drm/panel/panel-sitronix-st7703.c      | 14 --------
 drivers/gpu/drm/panel/panel-sitronix-st7789v.c     | 20 -----------
 drivers/gpu/drm/panel/panel-visionox-vtdr6130.c    | 16 ---------
 drivers/gpu/drm/stm/lvds.c                         |  7 ++++
 drivers/gpu/drm/sun4i/sun4i_lvds.c                 |  8 +++++
 drivers/gpu/drm/sun4i/sun4i_rgb.c                  |  8 +++++
 drivers/gpu/drm/tegra/sor.c                        |  7 ++++
 include/drm/drm_bridge.h                           | 23 ++++++++++++
 include/drm/drm_panel.h                            | 26 ++++++--------
 40 files changed, 163 insertions(+), 485 deletions(-)
---
base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
change-id: 20261216-drm-panel-orientation-d5d2a1e7a8e9

Best regards,
--  
With best wishes
Dmitry


