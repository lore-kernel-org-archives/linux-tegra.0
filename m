Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980224;
	b=GZ4R5HX6LWWmBMAvovJT0DMqH8ZV2wwjl0fMXyb48bh6JyP+Rq5+YQMjjaTwN5Gmf531
	 TB9uC4hnN9U7FOJYC3n1QsOyYQMpTciwOUfwBh3TN6pmKc+dfa4Nrs1mb4Gs7T+Mns5lk
	 Cxnz9oL6oZRTG6JxD1XZji4oL4Qq1brC1nqmmAA0dLqT8C6MG/0X3s75ErUrg0PVjR+bI
	 tmsaoIBv62Cq7N7xltiJy6o4RjC+WRJ8S0QsgasYu9gbAPHhpWlijSWb0rWRSZma7JLKO
	 0WwDAG7z7WcLSKSul9oi811B8+tc4wn0ZAejj4s5jnXVvIckkhg6IV15iBlKFrDHxvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
	b=hcSZnGvCsdM8yl1C0FnniI7BB2OZ7L1m9OujAEnNIBI0fHc018HpJ8AqtU+l3w72HL2P
	 R+lrNE1jOI+SCgH+Bf0gTWqorkg6LOPE7C9TQJfbYMGhgKyUpzNOrAIzpzxG9O17n/i8C
	 9LSl2a/Xms/FvMZhy8dxIZ00v8JWKy0j8EquUe2hgRqhtzXEEOFHBD81c0j3tN4+J3MxJ
	 HkgIgwDwPSD9FGVyYneJKasLsAkmAj1evQ8xNHQmEJVyU9z+15G0dJ6WBKCO7wBxg1TzN
	 CDdGBa9R4QHJfrg0ng+dlr4NSlUtOnjd3aPkW9Hr9E3zvljrNhar05kRxHmy1SJc5Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NADDQJKI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCDD606A325
	for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 09:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCDD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=NADDQJKI
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55d67e5a29so65868066b.3
        for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 01:10:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980222; cv=none;
        d=google.com; s=arc-20260327;
        b=UCgNFj3aHanZkQA/ebuKKe8ubUKM4wLDySZzRaJIQBR5GjXjUccsb8IOJmHmGy3fT9
         2/1bOxhpy4T+euILr2HhRn+qI626pk91kvHRfYJumNuDJwIcGKptWBYhtAeoynCmX6PJ
         96uk6sec/ia6PFchj2mH3msfP1+Botz0trqieHW93kMdm+pss2C1d4AGmxZJ/BOVi79U
         WyqWXDfIorhwKZMPss+OmWVbk3+JW7b0xvvOMtjb009WmUgaBo/CJ4asJQciisJXSJAl
         iQIQYAv0jyf9LxAa0v9fA+Rxt2+wPnbU86n+PdzWzf0K6Hlk+ncwI/O2HwGMk03wFM6J
         /u5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        fh=C4pP5Y+lMAkH7rHi6LV1qclNMQDFkHfKHHocAnshGKc=;
        b=mG3mAIHhi5ZnhLWPl5151nVZZdd//ID5xgoyuuTmJf+bb8EJ8ipqH5VzZFf0w+S+Fn
         whCc5svzgqIvTDRNCRjAoS78/0+jmb1XRb/Ap1XHjzl04vbmgVGNc8ia+0RGVOD7p9ZY
         AD4CFtg7CatOvIEiYIi5sRJlPLqBQAJnMngoU+t6VsQkoCw7UdvpARR9u7QlRFUjaSnB
         BDq+M2D7Lx+VCisNylvsS4U88OQebSNFR8HdCMhXkZyDaak5I3qs9CXZq/m3h2bDHoYj
         VaEX6Q6ycBAnh86cw/aBvLt6bcgcTT3hXYcKbWo73lijq+Sm3dvuVyP+DbEfkNOew67O
         X/Gg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796980222; x=1797585022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=NADDQJKI637nSk0mD+1/7z60L5KcNf1g3Wkj+39aeZ2IQHtMz/sX1nCogabvIvelj4
         DNZNEZIxdDQLyOBjDyqvgjY4uajoU8Mu1TKOwsDyyGwo6LYy8VosrE6dYDTtx7j+DVZZ
         qyX4k9BgdPHt8scBwDfT6t0mZSM4x2fomW7hniiAI5qxOYoBbSGY3a1MKACWRcIM8aEc
         ODZpZqgMyW8eOkPKKUviwwmALD66jKlBY5zn6Hd923qOgvdtMxU9e3xeYlg0ICH5awaT
         BBdDY0I7g5P07QB4db87FbmetpWcb0FjkVGHUN4o22UA3SwSbJeejpJ2IcBsbSvvWo9G
         +5sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980222; x=1797585022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1KNvsz3+5vhbyEriJD1wW1nrN6Z/BAQgoNlxzbD1Xc=;
        b=pMppLTj2bWelWDmwA2fZX9syzQz2uD4dGgp2N7JJ1htUzUE7qq8xZ08H6oRnmdGSOU
         LPMc5dWOIxN1B/JLZQJ6Q77aKqEaTC9JeA/ffWH46ZsX+oYzIPyTXHtRqNV82bn1InkJ
         VUk1iCLhapKEmZjEkNyItuvNuAQKJPp1P8DKSTm9vUP8NTkTeoq3Q0OyRxhHv8Oy2uDi
         D+kjTob5UUiGg5W5p4wTry+RwD+UAcR2zqK/1Hf+rk7A6d5qDF7jVlCGQBFGFshpIs2A
         xxPCjV4tz3PscXnwdeETgtTiA4w+4DtGwyH+YknSMnxwmWctohg4nxCHN8/UL1m0OlX7
         1VmQ==
X-Forwarded-Encrypted: i=1; AL+hErHWToxVzm0Q6dVF8Atm79loZdQVcO2TghekGiwieOW6jmMgomrM9brueca6dPBSskljo0nPKZ+7aVgKmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+zmSbaJDNKNEZ98crb9hyPiwqpqCWHSJ7PI4V9nht1DBzSAO/
	wbau/2GeDfnVfFeEGpvgZww+v4p4l3fwZYsBvecUm7Jy0C0l+tyk+Cm6tBHS3Ea8RGfVnmwm+KF
	h1ZXTrQfX54HyjSRoeli31YQT+zOoliijsNwq4jcI5g==
X-Gm-Gg: AZFdTZdwL0WHWglAAlxfiHquUcym0c2e/k/J5Yb4OdXfLty9mWFxw9WVnogMbiCv6wm
	AItCvkfOuxG67y7Ldr5HZRymARPPoXfoH8hNVkeX78Ao/KKaYbSFrrl8Bz0EimeXuOgl41k6JMZ
	IqeZq9g9OFOZ+3y8s0KQZ+pIIZwYq6qvfD50yxSlvSG6BRsRtXC5e16zJXeLoqSdT6jtLkEbPRg
	6UCivCubeYZLpqbBuRFdEsPVeTzJDhBXj+FXj32dIDCwYiTjjnKhOBSiXzx9mqr3KgvFiQGnhyp
	Qvtmw0vtFYIbpnY1kh7t+liibnmPiz7FY7uQpgE8nGTR/JYPVvlF9waCBizNhticmQ3LYjGgdcO
	tIA395IWgGSvQ9DeuJzJ1AuqeK62ZkSIK0j293IWJsxV4QV363dw9BHHeLhnHAtq21+XNMDTNP6
	NllIfSzkO+AFrG53I=
X-Received: by 2002:a17:907:1ca6:b0:c55:48e6:d65e with SMTP id
 a640c23a62f3a-c55d11832d2mr117359066b.34.1796980222192; Fri, 11 Dec 2026
 01:10:22 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net> <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
In-Reply-To: <3261c7ae-9fd0-47ad-98f7-0acfd77f17ff@bootlin.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 13:10:14 +0400
X-Gm-Features: Aa3M54rvlOczYqxT9M0pokKvRL9DK_2gin0uIv-Gh1W5u17n_U9v6LQKilQPzkE
Message-ID: <CAKTNdwEZMaXtS+qdG7Z=XqERJvVWcaKaCX+inXMZ2gb2TfCNwQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: stmmac: Stop the DMA on shutdown of platform devices
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Roger Chen <roger.chen@rock-chips.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Jan Petrous <jan.petrous@oss.nxp.com>, s32@nxp.com, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Emil Renner Berthing <kernel@esmil.dk>, 
	Minda Chen <minda.chen@starfivetech.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei <wefu@redhat.com>, 
	Jia Wang <wangjia@ultrarisc.com>, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Giuseppe Cavallaro <peppe.cavallaro@st.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, imx@lists.linux.dev, 
	linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Maxime,

On Fri, Dec 11, 2026 at 12:49=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi Alexey,
>
> On 12/10/26 09:42, Alexey Charkov wrote:
> > Close a running interface on shutdown, so that the DMA stops before
> > kexec hands its memory to the next kernel. Do it in a helper shared by
> > the platform glue drivers, as none of them but dwmac-sun8i has a
> > .shutdown callback and nothing else on the platform bus stops the
> > controller: received frames otherwise keep landing in buffers the old
> > kernel had posted, until the next kernel probes the device and resets
> > it. Leave the PCI glue drivers alone, as the PCI core clears bus
> > mastering ahead of kexec.
> >
> > Don't rely on userspace taking the interface down first, as kexec-tools
> > does by default but not with --no-ifdown, nor an initramfs loader that
> > issues the kexec syscalls itself: on an RK3576 board with the link up
> > and LAN traffic flowing, the next kernel then fails to unpack its
> > initramfs ("ZSTD-compressed data is corrupt") or oopses later, with
> > frames sent after the handover found in its memory.
> >
> > Leave an interface armed for Wake-on-LAN alone on power-off, as closing
> > it detaches the PHY and asserts its reset, while a running DMA is
> > harmless once the power is cut.
> >
> > Hook the helper up in every platform glue driver, and call it from the
> > dwmac-sun8i shutdown callback ahead of the PHY power-down there, which
> > leaves the DMA running.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet =
controllers.")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
>
> That's better, thanks.
>
> However I think we should split that :
>
>  - Send to -net the new helper + rockchip using it, as it's the one
>    you've tested on.
>
>  - All the other glue conversions should go to net-next in a separate
>    patch (once this one is merged in net, then net merged into net-next).
>
>    We can't test on all these and having all of that in one
>    patch will make a potential revert break RK again.

Sounds good, will do. There are also some valid suggestions from
Sashiko, so I'll resend v3 for -net with those folded in, and then
follow up with non-RK platforms separately.

Best regards,
Alexey
