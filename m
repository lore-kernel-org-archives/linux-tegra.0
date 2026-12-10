Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909659;
	b=sbLXm+i6kenjPea/iW91E/j9YvFDwUWVF9HKqQLFXxOyXQluv7AeeT9okkM1lRuAdb4y
	 8i5yuh6sgNnIRHFwyOrK68jFV0qOy9FZP0u+JBZNcq+LoW8cCVj6U5MLoAEhGWicKtWsM
	 dEvB/xuO/EzZHjhT+ELKyOLDpUisMkmsi70N5s66I0VSZD6ftbkj3aVkneMFI1mS1K/vX
	 oYHPvUuur7oxmWsMzWEosWaTDEXavxff9zh2Ohfb59zUwZq3iScsq/UprwcCfL4z/DbDG
	 Rz9tvtXeaaip/UjijlLUrC8o+TV0VqtWsnzqM5cwhgdm3zTC6kNiV8cYt/AdjiZCoMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909659;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PeDpC0tqGeX6fY0bLBcju8zQdlrWKMlica+Q4M1CfrI=;
	b=XqWV3ADqeRee8merg/ACCJAoG+8tWrLN0LZIuUhuri5bV/CNOIMVweS+ANuA24gG5DXo
	 6EUvz7JlpNhoC0s93cASWJ8/ux6f5Uta0fVCkc7mjJq2hKdTJrJSyiEzIhHZ+Ezk3v6pN
	 Wlg1/M2xcDv+9AgX4dDtm2byV3icJF++/NxoJ52la6LDQmEljgeuj7tNWyw+ZhCodLY3a
	 i1UWVzyyxbUpIcw7ccWfFdVt8QN9awRgyXJNzOlJth+kiTQkJbbb+aYOOGSM/SSEyHz9c
	 h2ku1Pqr+cnYgd+rlcscGlQ6i64pPED5MFKIjF1+joFhoZSIpc7Gib2TuwoTkuUqUDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxkQzHay;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C325606A329
	for <linux-tegra@vger.kernel.org>; Thu, 10 Dec 2026 13:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxkQzHay
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78151F00A04
	for <linux-tegra@vger.kernel.org>; Thu, 10 Dec 2026 13:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909658;
	bh=PeDpC0tqGeX6fY0bLBcju8zQdlrWKMlica+Q4M1CfrI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QxkQzHaypnT4KzyaQw9oggX6CzmIJzcaZ5vpdM/Fkm+D53WL8Sh3IWdle3U1GIkCx
	 uxSc8l93lcKimNFA/fkPcLwZpwQKEYt3liukS6XUV4D7FInG5ww2S2iIoZukBV1myk
	 HOeY6PLf6sOHtcAyETFFGigBxCMSO+1hehF+IpuzQyDK90YMvTW8Y3Bn29vko+Tdzg
	 NbiMHBNM41Pguu1YDw0+p4N3DO7ty1PPtLHm9pfJ6wpK0sq89l19x9AA3JnBhyGZRS
	 SAhAGzbPuJ0fCxpaR99QCm0Ciae1t8BExAX1dWPqJsFn7Ko8qaOHcHHs5XiFsFHHqM
	 q7lGHjrPwnvPA==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so452757e87.3
        for <linux-tegra@vger.kernel.org>; Thu, 10 Dec 2026 05:34:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHkdS3r0RpM2pLesJqxaU4Gc1L8k5eiUxUHYOhGLfbo26VxbhXywpte1JebCDpobOxaL6osvRwIQFLCMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEcNeu/LfVVdkx8VOgAtEz1xpTqP3A9y+yGpfjMu8iajV42XqT4
	O9wqxDsasFTLL2ttSfENsaDLuPKJeZVHHBtyu8hasu2IACw7PT59KYq3OESnD2FDKIl38NWFh/y
	/C4/EdAHEVbXmZhOw8B+8iHN6ZPnS36U=
X-Received: by 2002:a05:6512:3a94:b0:5c3:a845:c336 with SMTP id
 2adb3069b0e04-5c3b4bb3df0mr1485100e87.32.1796909657666; Thu, 10 Dec 2026
 05:34:17 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796203691.git.lee@kernel.org>
In-Reply-To: <cover.1796203691.git.lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:34:04 +0100
X-Gmail-Original-Message-ID: <CAD++jLkxFA7JjXfQYpMgDLhrabzKW62Cws-Vw88CFODnzU6m=Q@mail.gmail.com>
X-Gm-Features: Aa3M54raA5WZgytcnn7Uidc41k22HoE4a_peoHObdL80pmS6Nl9tYp5V5ESBK2E
Message-ID: <CAD++jLkxFA7JjXfQYpMgDLhrabzKW62Cws-Vw88CFODnzU6m=Q@mail.gmail.com>
Subject: Re: [PATCH 00/12] pinctrl: Fix Critical and High issues reported by
 Sashiko (batch 3)
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Andre Przywara <andre.przywara@arm.com>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, Antonio Borneo <antonio.borneo@foss.st.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Bjorn Helgaas <bhelgaas@google.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Dmitry Osipenko <digetx@gmail.com>, 
	Dong Aisheng <aisheng.dong@nxp.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>, 
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Gary Bisson <gary.bisson@boundarydevices.com>, Gregory Bean <gbean@codeaurora.org>, 
	Haibo Chen <haibo.chen@nxp.com>, Haojian Zhuang <haojian.zhuang@linaro.org>, 
	Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>, imx@lists.linux.dev, 
	Jacky Bai <ping.bai@nxp.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Ju Nan <junan76@163.com>, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-omap@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, Lokesh Vutla <lokeshvutla@ti.com>, 
	Mark Gross <mgross@linux.intel.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Maxime Ripard <mripard@kernel.org>, Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Nishanth Menon <nm@ti.com>, NXP S32 Linux Team <s32@nxp.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Rob Herring <robh@kernel.org>, Rosen Penev <rosenp@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Shan-Chun Hung <schung@nuvoton.com>, Shawn Guo <shawn.guo@linaro.org>, 
	Sowjanya D <lakshmi.sowjanya.d@intel.com>, Sowjanya Komatineni <skomatineni@nvidia.com>, 
	Takashi Sakamoto <o-takashi@sakamocchi.jp>, Thierry Reding <thierry.reding@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
	Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>, 
	"Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

thanks for persisting with these patches, much appreciated!!

On Wed, Dec 2, 2026 at 10:31=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> Lee Jones (12):
>   pinctrl: stm32: Validate npins against STM32_GPIO_PINS_PER_BANK
>   pinctrl: imx: Validate pin_id in imx_pinctrl_parse_pin_mmio()
>   pinctrl: single: Protect group and function updates with
>     pctldev->mutex
>   pinctrl: imx: Propagate DT parsing errors in imx_pinctrl_probe_dt()
>   pinctrl: tegra: Require at least one register bank in
>     tegra_pinctrl_probe()
>   pinctrl: imx: Serialise MMIO register updates with a spinlock
>   pinctrl: nuvoton: ma35: Avoid double free of shared pin configs
>   pinctrl: keembay: Check src before calling keembay_find_free_slot()
>   pinctrl: ti: iodelay: Protect generic group addition with
>     pctldev->mutex

All of these applied. Some had trivial conflicts that resolved
with patch -p1 < patch so I think they are OK.

>   pinctrl: sunxi: Serialise per-bank regulator request and free

This one has nontrivial conflicts with my "devel" branch
probably due to other changes I applied.

>   pinctrl: stm32: Protect irqmux restore with hwspinlock during resume
>   pinctrl: sx150x: Register threaded IRQ after adding GPIO chip

Those two applied.

Keep these coming! (Less work for me, plus avoids the
buzz of inexperienced contributors sending the same but not
as nicely done...)

Yours,
Linus Walleij
