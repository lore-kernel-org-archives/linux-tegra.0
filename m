Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941376;
	b=HsnZZXeqKIdz8Zj8dxiwDzgVbOJfAMirJsWa8MBqweDB5Px7EJcQkGQlagZt/WldmZkU
	 Nwcma1XmOLzLtnUfgBFVo1UOsd9d7GFLUn2/9QqN+qthwplExvUTDgSyd5oP752GPEfU1
	 hMlRSXPWP+kn9v4/Mc99CIr4XYXFxIY4y627d9md1z5WVjXn9HkBLzFJT13U3tNbkdFe7
	 64FzB1xLF+HUv5VMdjEC5G5jsd99gJdxpWYJuNyLx+klUr9L8OiCT9O2s8RnPpExRtf7w
	 NlY3Y6/YNwY60Hk0opKUtTpOvJKhjfh4KeEATajgWgka7FRYasyZDFtfJHadv5yhGIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941376;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4kYvqkwTOGjurm1WgAIZOzJ/AVHvNzSTwS/kt5S7TG0=;
	b=sIe8EAWh83Knt7vle9Q1cDqhzX0Hs0xBLGc8/iYy0EQCio0HhP74hwbTyG8IiI1Iljx9
	 aJrnY877gXP79200hAUySjFILeFyeaG8A9EWpuYa7uinhkiwsR3KgG0zzk8D3+vUE+qbb
	 FntcGiWTwiYS1gXdl5U4l5q5c6w5jJlAUQLASxd0XB7mYV623D+gllpY3Fhlgyu/W862V
	 6v+jmQ1CgED+H6+CJ/Ub6RP97OWwqekQxNndE8MupbgrOJ+U2ejivEZm0i4oE1EUB67HR
	 cEHA+NvoSkco8t3ilSlaKzzHVZHXxN3W1vgtEPqvzXR/Thzzu+7sdq+uqotsN2dVisQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZ8jfFvi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C87C606A32D
	for <linux-tegra@vger.kernel.org>; Thu, 10 Dec 2026 22:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZ8jfFvi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB3391F00A22
	for <linux-tegra@vger.kernel.org>; Thu, 10 Dec 2026 22:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941375;
	bh=4kYvqkwTOGjurm1WgAIZOzJ/AVHvNzSTwS/kt5S7TG0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gZ8jfFviejJkC0kWnjZbVBd55DseC9oj/VKJV9Saia9qImH+SUpfP2j+lqfX9oY3K
	 FSKIwTLxb1DPjnBxTniBRESPxrIuljoI4V3/zu1iKVwNkrV92Hfnslj5o0ogLeDZv4
	 1CpEsqpTXQ6t8uN1aG6x7a2iMemzNVAUW0Snhou3bNE4zU/8ZBmXd1ht5DkDKZz5+6
	 jOGDo+rB8wulM19+YY/6Uxeajcgc5NwIspFR3UV3QScjHWJU+nkbvmTLzWSjYCJpjs
	 9RAX3FvspH4lvJpqhkDtuWtj62EUPS4BOBoA9OMiY+2suC/DTkOgNzWYpuPKI7hNhq
	 VnN42sb9/xdKg==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a4128725so144619e87.3
        for <linux-tegra@vger.kernel.org>; Thu, 10 Dec 2026 14:22:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFyBkgWHo/rJchr41YbG7BemiS853V6frMFYIGjY5C2NkaOG3ssmRYukD8/of18SBkNBaPMKI7fGvte9A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHLugmAeaZrUPrRTjzMsBd+j4+Vt9mizFRorwM5MEjEBM16UZCr
	v2qA7mibMf3o3zDpPU6a4hL7lJigLerw9X9lnvCIgPYz2D3dz0K78Yzvu7KLbYo62p2kfFWUJfl
	IR7IPGgWLFQUjdppr2nWUdOQPdOi2AMo=
X-Received: by 2002:a05:6512:2512:b0:5c3:35f6:bc44 with SMTP id
 2adb3069b0e04-5c50553647amr151123e87.42.1796941374618; Thu, 10 Dec 2026
 14:22:54 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208153145.1241156-1-lee@kernel.org>
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:22:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLm0_aNdu=V8o+zaTAb2MBP4ZgDb-Qbgs7Sza=bieG_xPw@mail.gmail.com>
X-Gm-Features: Aa3M54pSxIRLL3uMlwKsH9Yz1A-D6k867RPBJ4lZnpHRTPxIn3vEzXFPHjMF6A4
Message-ID: <CAD++jLm0_aNdu=V8o+zaTAb2MBP4ZgDb-Qbgs7Sza=bieG_xPw@mail.gmail.com>
Subject: Re: [PATCH v2 00/11] pinctrl: Fix 11 critical and high bugs across
 pinctrl drivers (batch 3)
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
	"Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>, Alexander Sverdlin <alex@sverdlin.org>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Andy Shevchenko <andy.shevchenko@gmail.com>, 
	Antonio Borneo <antonio.borneo@foss.st.com>, Dmitry Osipenko <digetx@gmail.com>, 
	Dong Aisheng <aisheng.dong@nxp.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>, 
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Gary Bisson <gary.bisson@boundarydevices.com>, Gregory Bean <gbean@codeaurora.org>, 
	Haojian Zhuang <haojian.zhuang@linaro.org>, 
	Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>, imx@lists.linux.dev, 
	Jacky Bai <ping.bai@nxp.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Kees Cook <kees+treewide@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-tegra@vger.kernel.org, Lokesh Vutla <lokeshvutla@ti.com>, 
	Mark Gross <mgross@linux.intel.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Nishanth Menon <nm@ti.com>, NXP S32 Linux Team <s32@nxp.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shan-Chun Hung <schung@nuvoton.com>, 
	Shawn Guo <shawn.guo@linaro.org>, Sowjanya D <lakshmi.sowjanya.d@intel.com>, 
	Sowjanya Komatineni <skomatineni@nvidia.com>, Thierry Reding <thierry.reding@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, 
	Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 4:31=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> v1 =3D> v2:
>  - Rebase onto next-20261207
>  - Drop pinctrl: sunxi patch to avoid conflicting with Yang Siyuan's earl=
ier in-flight submission
>  - Rework pinctrl: imx group parse error handling to preserve non-fatal m=
alformed DT behaviour while preventing uninitialised group_desc insertion
>  - Clarify why pinctrl: stm32 must retain pctl->irqmux_lock with hwspin_l=
ock_timeout_in_atomic()
>  - Collect Reviewed-by tags from Antonio Borneo, Bartosz Golaszewski, Fra=
nk Li, Ju Nan, and Neil Armstrong

Ripped out v1 and applied this v2 instead.
Much more successful!

Only two patches needed a bit of fuzzing now.

Yours,
Linus Walleij
