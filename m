Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669233;
	b=KBMgJAsgO32LUT/JVYw/MjTeXniD9l/dqdhbfNDmgD86p4Fkunhkql62fl1ity4vfWqs
	 lQn8YOsrreBCNEtAe7ozz7+EnHaz4/zuI/9cGpt/oCMKVGLbsc3Cx89+l33PcN/g5uYyP
	 4p7lS9h5xGIM9vNx49DlJgz86UUFMRfQPoE+LuNAT8POyQdiOmq0b89sQV3fbc7tVU9mW
	 JfU74FIKQiPp9t0IOHzg3ogDhyqTX/H/bONwEhcsOxIjjUsgOkwS282hDdYiMoH31gE5W
	 EnG5u6lLFTrR5yKWn2srvCfMLEmbeEd2gmFa7U7bt85k+y8HnyQdgU//Wl/N3rpWsWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669233;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UN45o0xyDy34gK10nFO2IwIbJWUF/dN4PxC49v48WD0=;
	b=ghPEleOt4AUBl5B2MBd+g3XmHloZUDLNP1QL7qs8IaKSDs3y0qmU0XvfVOAyZ2/jQBy9
	 GwD6a4qGpWcu9Xkq/TVT977enImx6VKbEWWFRfK8FB6CmgGxuqRTjr0Yax+9r2yUeDA02
	 4OcZ+GxyohBHr47LkBfut+aUha9FFhMbpSm+UqrVcWoOEaW/oqbwt23J1lQQdIzvK+1Ad
	 9hY5H93lEJNlFL34ztc3uHJzTq4pPjAseLJjqu9ubuzy5hvKGA/wb/ZTf1ayHpa9mIrfk
	 xhgazM9fGeBIhvFkkQ8MgL/4TMgKNqeq8xha23p3DSvhLmUAqqfTmxLbTq5jpw4mCjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eF24+KkX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FB7606A680
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 18:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eF24+KkX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34D7A1F00A1F
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 18:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669233;
	bh=UN45o0xyDy34gK10nFO2IwIbJWUF/dN4PxC49v48WD0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eF24+KkXY+mlab/uJcpvlZnBnlZaucbNFBt6DyCfsmJEenaSEC24n5uuLNgXwV6YZ
	 sodQDYXGS0cJ5TGm3Xo1/NmXI0x9TYPwwBew8UgIVY8VJZ6EDbQjSiSJXDUZwHqmDQ
	 e8oQEG2M4M28YZ3cZVqRtyKlEQfQ2i5C7bWn7+PUxgCwbdAC4ts1m5BOlGOf88iTOZ
	 W2ahsrfSz2t5FfnhowGpNVAIv8ewBqBbjkpd4cK21IizrCKx1AdvcuXdNTQJFOq5Jv
	 mHfgcBSBH7pvqWrnDEGMR5049jH3mBg0FntGWeH7Y7VmYs/4FC9bs7bb5TSWynaIIW
	 56+2J4R5w86MQ==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a20a4fe5so939140e87.2
        for <linux-tegra@vger.kernel.org>; Mon, 07 Dec 2026 10:47:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFNuGlT6LPyiU9tTL8wVY+2uRZChEIWQBiDJ+yknx4pC2Nuau7ZZ6zLdyWsfkAUKUqFttNlkcfCYZetog==@vger.kernel.org
X-Gm-Message-State: AB4q+uFvr8RahGENpDlUzkRg/VVc5JjhTEMkSKvP4xdGQ+KEnPFj9e+7
	Wbkz/lvb6f4sPRdxhRmDZoRDkKhRGbUbcAWdLWmRLap6VdYmlB9pQ0BQePtC59EHir++jflysLw
	w/T5QEh+QMnUSIanlq5CvPotTnIIGH3Q=
X-Received: by 2002:a05:6512:15a7:b0:5c1:ace3:1313 with SMTP id
 2adb3069b0e04-5c386178643mr3023903e87.29.1796669230819; Mon, 07 Dec 2026
 10:47:10 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
 <axbjbUXrdCii_0qs@ashevche-desk.local> <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
In-Reply-To: <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 7 Dec 2026 19:46:56 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iuT49rHcgb_CqJD2tDJXQMFhJ62gkkWKfcBO-pz9af3Q@mail.gmail.com>
X-Gm-Features: Aa3M54o4LMx7ZrJuf-ZsiKW5PvZHGJDSprci4vb_mOzfdRkc1TnXZ-Qwzfvw7Jc
Message-ID: <CAJZ5v0iuT49rHcgb_CqJD2tDJXQMFhJ62gkkWKfcBO-pz9af3Q@mail.gmail.com>
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock registration
To: johannes.goede@oss.qualcomm.com, Konrad Dybcio <konradybcio@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Taichi Sugaya <sugaya.taichi@socionext.com>, 
	Takao Orito <orito.takao@socionext.com>, =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>, 
	Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Abel Vesa <abelvesa@kernel.org>, 
	Peng Fan <peng.fan@nxp.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
	Martin Tuma <martin.tuma@digiteqautomotive.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>, 
	Mengyuan Lou <mengyuanlou@net-swift.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Chanwoo Choi <cw00.choi@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>, linux-acpi@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
	linux-media@vger.kernel.org, mfd@lists.linux.dev, netdev@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 7:44=E2=80=AFPM <johannes.goede@oss.qualcomm.com> wr=
ote:
>
> Hi,
>
> On 7-Dec-26 17:48, Andy Shevchenko wrote:
> > On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
> >>
> >> Clock registration functions allow the clocks to be associated with
> >> their provider, e.g. to track their runtime PM state. Pass the nearby
> >> struct device ptr to enable that.
> >
> > ...
> >
> >> static int register_device_clock(struct acpi_device *adev,
> >
> >>      prv_base =3D pdata->mmio_base + dev_desc->prv_offset;
> >>
> >>      if (pdata->fixed_clk_rate) {
> >> -            clk =3D clk_register_fixed_rate(NULL, devname, parent, 0,
> >> +            clk =3D clk_register_fixed_rate(&adev->dev, devname, pare=
nt, 0,
> >>                                            pdata->fixed_clk_rate);
> >>              goto out;
> >
> > I'm not sure about this. I think for pure ACPI device we must have a pl=
atform
> > device as physical representation. ACPI device per se nowadays has to b=
e
> > considered only as a virtual companion. Rafael will correct me, if I'm =
wrong.
>
> I believe you are correct. acpi_device-s really are firmware nodes which =
are
> also a device for mostly historical reasons, but acpi_device-s should not
> be used as parent-devices since they are really firmware nodes only.

Right, thanks!
