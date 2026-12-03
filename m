Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796328594;
	b=b++QTjLpd5Nv5J/i052uXeYC7geyQZC5+cCz3NlRjwvOLDSYCuK2juaVOilUUTMgg/TD
	 EI9rQaceoIaVypv8CRhcZVWHEwyT8JMaQmWy04RHLxU54Op6UdcVtwA+fVIz6RepY+8Tz
	 12VDlRkwztCmGmUQKo80/HiVOoGqUVR1f+9wOvbk1IVjnVYNIkaD+qsUfTjbWDrsQZkDt
	 lw4fio7csW/ZHAUecYTQ3qpeUrch9/00hUpoxI4go4JJ9WJ7K8KvNjbsQ3oriZ6c5VU1T
	 VCBHx1DsmaFNHCyAtE4wTf0DgcEgtiiFp4ZPoOfb35hT6kDHV4RZseWxyBxgRwLUsFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
	b=hhIFPAXXGuEMlW6mA0QMOEqHC4kD4VwpPP7sXYRzYJtjkzIIiheJniEuRTDwbHr1zJFo
	 W9eJoDoAsYw4S2L20XgUkDrVoNiOr9+sIjLLPlmzlaf6qtLfZD9ZkXs2tMVQwahU8cbKK
	 JJqhS71VuBOGQuNJAL8uWjdq6CK9rM/6fouZdUNWgJhvEstv2HYoXqwKXrsKK680UO+Oo
	 i9rtYKJixklwBltgGbqJoBW4qxIlAOFFREy9JNEzcqYViFBa25z5trUQMRTAHiczs1eru
	 M8ryYGTMSL0pVt8o2eWH76Wubp3ayspVwFRlqJqfJh9hBxeyULHPbNhw+Ydo24fyceA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MZP0+t8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3CF606A332
	for <linux-tegra@vger.kernel.org>; Thu,  3 Dec 2026 20:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3CF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MZP0+t8
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so54542241.0
        for <linux-tegra@vger.kernel.org>; Thu, 03 Dec 2026 12:09:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796328593; cv=none;
        d=google.com; s=arc-20260327;
        b=AdHm1/UgKKz3nOnhXTgpZOjjzqRLC/7rpaWnqlsCG/VWzX6uxOsl0RgOmg1bYmfR43
         Bw8DodzlfapPDL5cHrJZHzQU29REkWMtZE155rOB436TwzDeElmCL351fiBG7lttnOl+
         HX2FUiEDSGwyBuq0fteNQB8bXh9kw2ZQql32YSFcR/gfeNDzT57QEQZIcpRMTiYnJdTc
         FA9Mpxj2Kcvk85ObhcE15mqleNFLVffjJUc4jYRB0lTruynNFpLMG838ax4IQL9LXZ0a
         HnIaDmsNV1f3Lqn2gvRAwHq95ItjPqzJL95MF2r4xMIhh5ELBYwtOSYx5792i3W0uF1c
         cH/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        fh=zOqSGnSz5DhqQmsREXZcGW4bwTMTKDHey3aFfCPnE2k=;
        b=YDHOVtQKQrfjLJwJwq872VDMhLJMDfG7oLIko2PEEcn9tPeDuzHhF6mDAPollh51LD
         rMGDkqEInABj2Ux0xVoGtH5qrA4bqq6udx15Kp/cSDLplyIjoulDI5lYoBC4muF+yPvT
         pIBGRmbisuUxrtXNvncrpPKpnEx4IjclPR3kftjlzZzFYqeCr+NKbsIGi0Ur/1d+4v7f
         KGFdVyG3SBQrlLIXLYfOV+GFBnvQSvHq9J6gY5Sw5wbSrneIzHx98HaNXD9Rs1DiJ0eV
         a0dRYAYGuFs9jjSy6ZxjGjGatNr2gRnfAXLzTBJUg9oASmooWJkv6MYACxMjWDC6AvEU
         WALQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796328593; x=1796933393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=0MZP0+t8vakuvslv6jW3BgNfW85fFDKX4ZNkW+IDiUdO3c5A0zTc9a1I3PbcAa0a/V
         ljvX/SyRcQohqo5p43+NLK2SfkcYhrLScD+oi2z3Tr7EKEgmHxRQqeP5EesWmpKxZVkn
         ecRusWcvj8hzpn0/Dtw7u5UgD1u4ztzSsdXjH6PTP3uRd5pyFi+DCEIeadEkH83FwNNH
         69IGD8UilIGQxlEfZwpGIc39MYqQnHruo56QCQmh7DK8TSpdmU+/5fLyR48IfWV+yGDF
         rHJ/JDXHyIFjOmjrX+JCX7BA+suNt4dp2KDx+PUavZhA8QAuIRpjzWWjuvFN6sOXfVx5
         JPyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328593; x=1796933393;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=1DR+t+zhRBlU6+0PVhuLRALyunFr9DPQpKybPT4lQQca5/7hkH2gGGOlECDaDRMJIb
         55vOLtAeKriKZU1he1MNLtS8FrVIvuS+/OVqGJS45FWVFtvWsZIjng37awUBpVJRRk87
         lBal+SEaJy+Gx8hiMxU48k7FM8TPRVPjFQo8dAsOEjEs6xSqp1JUH1U/sAQN0Kyyrgl9
         lwcEEYwcdUJBQFI8kIIUorhaff38GOSGDzXhCZfPB1zV4AXqH5LZbD6VlpWde5DbCZdK
         34TiA3NPv7FLsWGnzSObp6Pw0m1D8MRlCF7IJv6NHiXRR3oZTowtL4yb0kDFpnuu69al
         TmmA==
X-Forwarded-Encrypted: i=1; AL+hErEyBinvijBwXBD5+DqkSU44BBoJa7/84JQku8Hap1iiZZQpqopfxO1KntIoF+6MYXhfRAQG+i7o7tr8/g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+AVbRmDxe4WeUUAmeeob6mRhJdQuSjsvmXN3zJvEm8loycorW5
	KywBJNiHi7yqFLb+lzEZRYr47490OFKG4a/7FkCG7ycf04U2I77x+bKeJZezJx8JfeJ3nEY9yx1
	/PeV66zQ13JCVfPJNHDuTRWd7ECaylVc=
X-Gm-Gg: AZFdTZcN2IyXXf6VMJKJkBXlH5V7+M2OXh0s+bRvqISVN7+2tovBMoLXHlZG27KRFEx
	Y7+YM6vnPgEczXtrboDFu8CzS/8f85xHqa8Bcbosk4b0KdE/N3PaDz+o0kUUTKTFTVyzXPOQJFr
	C9WM7Lh4KVWnFm3q31tlsEIVsuQyBShjeAmdNcWol9cEeJSibEwqbsMnERqpPMG9xBycQ9/jcfw
	k5gUHr+vetcvpDJwxhEokw7QkGgiH8Xx0Jy3F1gblmXwn4l2RKrkd0fn2e+v5zRuR0AVgGa8Zd2
	zKQTd0bykmTzjV15uiQ4Zq2QMdS0do96VF/XZkY7s3ZErcs6hNpYCOCFH3IZmchniSI58eyLZXf
	m+NKEW3TS5KDwFMzk4ih0lU2h0zfmdhtBSr1iVUv5/Z3Wvs2QGTv+47eNsXi3/4rR2+tUOLRb5a
	mIWqCjfLuqbJHld/Y0fjtgKZqc8Me06Gz28kmxKkI7gjZOyRc8nkuRZuFESTCnh9aWgr7nGDlDM
	qHTBwgus5wgQP4lF5SjcA3RxM9RmJ68YKRUuhhW59zW4VFlylyr
X-Received: by 2002:a05:6102:688c:b0:7cc:2086:34c9 with SMTP id
 ada2fe7eead31-7d72b362702mr33150218137.2.1796328592908; Thu, 03 Dec 2026
 12:09:52 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115-submit-rawnand-retained-handle-lifetime-v1-v5-0-cbc49c5c5e74@gmail.com>
 <87v75tc7i5.fsf@bootlin.com> <CADvTj4opS_oL0AZjL=eBArgpbqtyH-MQxxSC1KdTxDm88OXpKw@mail.gmail.com>
 <878q26k5g0.fsf@bootlin.com>
In-Reply-To: <878q26k5g0.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 3 Dec 2026 13:09:40 -0700
X-Gm-Features: Aa3M54qHvYpFHYQIjNc5ceWZrbPYnHT48Se0p15z3IHlqBKj54D8I5FNO--Xvro
Message-ID: <CADvTj4pTU2MKhv5Wzg98hQ73ksnXDTa7gOs+moOqdL-pfPci4Q@mail.gmail.com>
Subject: Re: [PATCH v5 00/58] mtd: rawnand: retain chip and controller state
 across removal
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Tze Yee Ng <tze.yee.ng@altera.com>, 
	Richard Cochran <richardcochran@gmail.com>, Jonathan Lemon <jonathan.lemon@gmail.com>, 
	Vadim Fedorenko <vadim.fedorenko@linux.dev>, Yuqiang Sun <izaiahsun@gmail.com>, 
	Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Bernhard Frauendienst <kernel@nospam.obeliks.de>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	Arseniy Krasnov <AVKrasnov@sberdevices.ru>, Boris Brezillon <bbrezillon@kernel.org>, 
	Brian Norris <computersforpeace@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>, 
	David Woodhouse <dwmw2@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vitaly Wool <vitalywool@gmail.com>, David Woodhouse <David.Woodhouse@intel.com>, 
	Russell King <rmk+kernel@arm.linux.org.uk>, Mike Rapoport <rppt@kernel.org>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Christophe Kerello <christophe.kerello@st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Jason Roberts <jason.e.roberts@intel.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Michal Simek <michal.simek@amd.com>, Mason Yang <masonccyang@mxic.com.tw>, 
	Ramuthevar Vadivel Murugan <vadivel.muruganx.ramuthevar@linux.intel.com>, Lucas Stach <dev@lynxeye.de>, 
	Dmitry Osipenko <digetx@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>, linux-tegra@vger.kernel.org, 
	Stefan Agner <stefan@agner.ch>, Thierry Reding <thierry.reding@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, linux-mediatek@lists.infradead.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-rockchip@lists.infradead.org, Yifeng Zhao <yifeng.zhao@rock-chips.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	linux-mips@vger.kernel.org, Shan-Chun Hung <schung@nuvoton.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	imx@lists.linux.dev, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Han Xu <han.xu@nxp.com>, 
	linux-renesas-soc@vger.kernel.org, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Kevin Hilman <khilman@baylibre.com>, Liang Yang <liang.yang@amlogic.com>, 
	linux-amlogic@lists.infradead.org, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-arm-msm@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Kamal Dasu <kamal.dasu@broadcom.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Vladimir Zapolskiy <vz@mleia.com>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Paul Cercueil <paul@crapouillou.net>, Maxim Levitsky <maximlevitsky@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:46=E2=80=AFAM Miquel Raynal <miquel.raynal@bootlin=
.com> wrote:
>
> Hi,
>
> >> Maybe the problem is MTD refcounting? Maybe the problem is the devm_
> >> orderging? I don't know, I haven't looked in depth at all the
> >> patches. But the current approach is clearly not acceptable.
> >
> > The issue is what the MTD reference owns. The change in [1] defers MTD
> > core cleanup until the last reference is dropped. In raw NAND, though,
> > the mtd_info is embedded in the nand_chip. An MTD reference doesn't
> > keep the driver's allocation containing that chip alive. Reordering
> > devres cleanup can't protect a close that happens after detach.
> >
> > One way to keep the fix in the core would be to give consumers an MTD
> > object whose storage is separate from the chip. At unregister, the core
> > could disconnect that object from the driver and drain operations that
> > already have access to it, much like NVMEM does for provider operations
> > [2]. The driver could then free its private state. Reads and writes on
> > the old file would return -ENODEV, and close would drop the reference
> > without calling the driver. The main change for raw NAND is that it
> > could no longer recover the chip from the consumer's mtd_info by
> > assuming one is embedded in the other.
>
> We already have helpers (nand_to_mtd, mtd_to_nand) doing that, so the
> transition could be rather smooth. But storing the framework device in
> the driver data is very common practice, so there must be another way to
> handle the problem.

Those helpers give us a place to change the layout if needed. Embedding
mtd_info is fine as long as an MTD reference keeps the enclosing
allocation alive. With a devm-allocated nand_chip, unbind can free the
chip while an open file still holds a reference to its mtd_info.

> > The other way to free the chip at removal is to keep the current layout
> > and have every consumer drop its MTD pointer at unregister.
>
> There is already an mtd_unregister* call, so that would be pretty self
> contained.

Unregister already notifies MTD users, but it doesn't disconnect the
pointer saved by mtdchar_open(). Even a writable fd that never issued a
write calls mtd_sync() on close. On raw NAND that takes the chip and
controller locks. Skipping the sync alone wouldn't fix it either:
put_mtd_device() still needs a valid MTD object.

> > That could
> > work for mtdchar, but it would also have to cover in-kernel consumers
> > such as UBI. Fixing the close path alone wouldn't be enough.
> >
> > A shared allocation helper or a per-provider reference, as proposed for
> > SPI NOR [3], would keep the allocation until the last put. That's not a
> > permanent leak, but an idle file could still pin driver-private memory
> > indefinitely.
>
> What's the problem? Isn't that normal behavior? If there is an user,
> there is an user. I don't get why that's a problem.

It is normal. By "indefinitely" I meant that userspace decides when to
close the fd, not that retaining the memory is a leak. For r852, it's
fine for an fd to keep some memory for an ejected card. What matters is
that it can be closed safely and can't read or write a replacement card.

> > Waiting for the last put during removal would instead let
> > the same file block removal indefinitely.
> >
> > Would it make sense to pursue the core-owned MTD object, so an open
> > file can survive removal without keeping any driver-private memory
> > alive?
>
> You can try, but I will definitely discard v1's idea.

The reason to try a core-owned MTD object is to keep the controller
drivers' existing devm_ cleanup. Unregister could stop new operations
from reaching the driver and drain those already in progress. The old
fd could then keep the disconnected object until close, without making
removal wait for that close.

>
> Thanks,
> Miqu=C3=A8l
