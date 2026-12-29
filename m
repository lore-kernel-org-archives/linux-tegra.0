Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557808;
	b=e0O5Z06E1Y4P5cvyltyObOowAQIcTg2OYX0ZBTRXK0dXwJy6ky/dCaut5L9mcGclhEtY
	 f81a6j+iXKvTKpZD/PXQ+LJaZgrJ4xJdaVpptYXW2JtOqHo+JZn0iVTeOLH81X+Wgynhz
	 ZFtzWQ4T5IBrb3nhE0iaS/bJFN6SeBC22tznyBZXtKLUCD1FMwk+rVbq+8iqy7+cZ8UK8
	 iNsYbulKYMPyABD/aZMdXEXHVp5rjIV8zOcJI0G2Bupp5zgKhjUUHWU57F6RI8LRW8vjR
	 oIjLF7Wvaw8c8NCZP6WoE3F+p/P9jWJUEiduG4sk5JGtvcziqWHYssOKVf4XmjD2gQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557808;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XQzKLjGCNrQ0WuuS2X8/n/ihnsclk9KIvRT7XD61f6M=;
	b=Zu15cdmnimtTgPfeJou6Q5yAglvePvCdu7B+kEI1aOPRAgwcHgSzIKggMs2KCUEQU0wO
	 ACwAJL6b9NOsL7BcM9WB4OoCdHXjiGv+jaNqH/rw5WGIpjC3NigpUQKTKhqrICUa2PEy7
	 u86l9mZcVALMerNwKG1e1UewR3CgrsG24b45oXmTW8rg9cHvbbdf6q4HIuAOXbUyX62d7
	 8GCN6GELYm6JtUiqEgb7Ul6umm4QhgQNYZqxdn6xxLaEobdN96/ic/Ule/KVmfbGakHwd
	 dILLGRkF9vp6wVPCmWcBGCBIXQqZS+gbk6nVjmpRRdQJ9CKVJRdtTpu3H9Hfzy6hwbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IymOgo1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0D0606A31F;
	Tue, 29 Dec 2026 15:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IymOgo1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA0E1F000D9;
	Tue, 29 Dec 2026 15:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557807;
	bh=XQzKLjGCNrQ0WuuS2X8/n/ihnsclk9KIvRT7XD61f6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IymOgo1h2f+aW0KGKZee+lr2nPrn6zHCR/LGNtWDdYkvziAb1E858dKHkFUj7dc3W
	 jQNMl82VtrHHSjDyCLByi6+GIlM7xh+4vT575P8MuKlghkeHEWX2UN9st7uKKiywdR
	 R3VoUTn2GqbuKmIhR3ONhrQDHeUHiPf1vE5UiozAwVaisruOStMzRLxSP0G1JyOVFo
	 MmZqncd+qJ231Q0xUnhdzQc6JqiyJuytB7y7SGQV9VrT+R3Um9RXbdeGKqUDfoG/Hh
	 z239quHEKVReyV3Lo2zP5gVIwBAJgboob1CZbBICqNJNu1pi2XTO4nBv0oBRt/KbM/
	 Y1A1MT/ETO56w==
Message-ID: <sashiko-outbox-291719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 01/29] dmaengine: add tasklet-backed channel BH
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-amlogic@lists.infradead.org, imx@lists.linux.dev, linux-arm-msm@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <597cef7c85ab46983cafdf311b9684727d5de66c.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
 <597cef7c85ab46983cafdf311b9684727d5de66c.1798555165.git.allen.lkml@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 15:23:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: k3-udma: udma_probe() mutates internal dma_chan
  bh_work_fn
--

commit 74c0c61dfe531124b75b98992873c8e6785dc7ed
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: add tasklet-backed channel BH helpers

This commit introduces tasklet-backed channel bottom-half helpers
(dmaengine_init_bh(), dmaengine_schedule_bh(), and dmaengine_kill_bh())
and converts virt-dma and its direct callers from the private virt-dma
tasklet to the new API.

> diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
> index 78a67cb9d6e00..14cf34dbe279c 100644
> --- a/drivers/dma/ti/k3-udma.c
> +++ b/drivers/dma/ti/k3-udma.c

[ ... ]

> @@ -5627,8 +5627,8 @@ static int udma_probe(struct platform_device *pdev)
>  		if (!uc->name)
>  			return -ENOMEM;
>  		vchan_init(&uc->vc, &ud->ddev);
> -		/* Use custom vchan completion handling */
> -		tasklet_setup(&uc->vc.task, udma_vchan_complete);
> +		/* Override the default vchan completion handler */
> +		uc->vc.chan.bh_work_fn =3D udma_vchan_complete;
>  		init_completion(&uc->teardown_completed);
>  		INIT_DELAYED_WORK(&uc->tx_drain.work, udma_check_tx_completion);
>  	}

[Severity: Low]
Should udma_probe() avoid writing directly to the internal
struct dma_chan bh_work_fn field?

vchan_init() hardcodes vchan_complete via dmaengine_init_bh(), which
rejects a second call with WARN_ON(chan->bh_work_initialized). Directly
assigning bh_work_fn bypasses that API, skips WRITE_ONCE() pairing with
READ_ONCE(chan->bh_work_fn), and couples k3-udma to the internal BH layout.

A vchan_init() variant accepting a custom callback, or a dmaengine helper
to override it, would keep callers on the public API.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798555165.gi=
t.allen.lkml@gmail.com?part=3D1
