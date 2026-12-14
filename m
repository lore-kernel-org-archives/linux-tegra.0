Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276256;
	b=ttuBP9opXEA0krA8BIqUTDZ+c+/ZoGcq4f49zHvecxHjoTSUwdIwLWUno0gipwBiimer
	 mC+ljmeXvWsSfoeVbfsL5cWsFzk5jrM5b2PY+xVA/4AXKFHTLmnweV8B+ggjfuJy+abgf
	 zWyq9DU/p1tUwZF02NF8i2o4JIxmAGY5i1a3aXHb8PvnF4y+1dZmuTsqpJQLCyaC4Srxx
	 54SHXI97R4sayVhoCSeZ6YzCnVMhfgbadKYicBPpPyH+r3+/GRs+25SxE1mK2j1t8t4I6
	 nkUH7/TQ7c3ydlA8ubx2L2jyiQnlLdq7j3Q+hL6zLisLDqvp+00wPVMu9SkxzgHcnHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
	b=Q6YjWkAVZTWhQafEXnLmw8F1/rvl/ki0eW0D3dpYfa2dLGKe+0TDG6HGrrkYYxD2pF24
	 Pq99JCq5dytf8UYDY12yUhJtPmGQbVnGZIMwcHtocjsZHwInZ6VCGgVujCorxYPPQLvUt
	 Qp37XbSO2mfog5fCteq/DS4uhDFS5Whzf1b/IpKUWMpZn7Cq3vz3JnjHkDSK5V+YbMH82
	 icFPrn8UKEKGgweTZbR4s0r81VdSqkeCYk52PsH06PyzIW4owUZJepZlpwTK0sTdTca3h
	 O+UGIGy3NdpmqOclxsxh5PcmucdyD2jDxTzX8AMRK4oKCaHOoITck9k1yg+ZibCIwmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AS1WUmnx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45C3606A31D
	for <linux-tegra@vger.kernel.org>; Mon, 14 Dec 2026 19:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D45C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AS1WUmnx
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2776859f8f.2
        for <linux-tegra@vger.kernel.org>; Mon, 14 Dec 2026 11:24:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276254; cv=none;
        d=google.com; s=arc-20260327;
        b=bTG7m39MKH1lKuh/73cUHugwkkx5bJVV/XYgL+PORFHW5uJeSGJN0Sw4/JRlRHnXi2
         oNGmps/jfY2ss9vvcChl5D9nMuDmUiqixclj3kjVDvxjl7C2ZnVFlmxRHFTnRIfJtF0z
         iK1oVBAOfu9Yb6PgP/n5y4BipLvfdpUrImghzqBJz4J9Bt70xlX/k+xZWxFLfLNtqST/
         9RQXBexMgkxSoGcUUPwiLqatApb196B6FF3zaEryy7aNFI5HUNuqUFz2pmOqm413XtUH
         BnscOXkZpZQYUag5C/pmAZogzUx1PBjcT6laXdv+/75ueixJaxi1V5JJWKonhxlBWJVZ
         AyvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
        fh=ihneI/EuVQ62oU4pm4rU3FqXLxpjsBfQ4eYeWnzlfzw=;
        b=NC3hidsw9IVSlqqzY0/N5cpmoImS4I+tsQlozOcxZcDElRPS7i6h39hZHUmNpqULvz
         YZr2iTfYQqEsdMTDr6Efm2SeGGuN0gObuzyO802x7ripCs+gHER0XjyEgT/t4o41oIJJ
         sDRm+E+gLbRz7GRtbgKmG7dl/9n4qpwpaYJnSjzilTw544V7ZpMLcTxHhmVt6Wxozxyr
         Yl+bo+dH21sRMLGSxOCW1GEVC6QVTBN8ZB22BuZlqN8q325jk+AWrG/hp2uI0zMIRSqc
         zNQBQxUd1SI4pZXYPL+zmSnJAACUbP4fS83aQGvJmTGw0d0oFOdfOC+75KL8yDa1FXqY
         kLpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276254; x=1797881054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
        b=AS1WUmnx3mVdYuHlzW9Vz8u8r5kmGuq2DuaF5SAvtHc7fBr76TNKPTjsn3teDGB2o8
         nkSCoqn19l1NrY5mQCzGqSYLihffrRtEK9OhjXxZ5vNP/FMjHpR4K1KY85ZAXhRr82eo
         7HuGb8G/pVgTCX4sZtPRlQB1OUpWBrxlIQg0CiZd4ne9qa+nIb+1mUhxCgCG1r5Uz9wH
         UKUETdq8STdqFbSbzxwoQ3ZY3TmV1k500mL1HNSeJqW95VRA2SvPZCxup6gZdal9geog
         sgkABuEdn55sU58wsTpojNEg3m98wiq9AZd35IjZ2yFiqzc2kheNq8ZTaaPAmfum2opZ
         Kcrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276254; x=1797881054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=erxgSyKpSmY2FS165deWrvExkMaWDjK+wTY9/ZBaOjk=;
        b=ksHBfNumyDfbLgErNfazV8Eov2yT7G3bqUihKIdBJqSSSTm0gct4hsz0PgQrxmczKS
         UwXarUG33iaTjpXMqu5p/vtE5WWs4CyqBotDTVeBNEZa/y2Lm6fMWj8MwhKD/GlRd3Lf
         aC4LTcjs/A+96p8qWpyycj80eWErSp816CkCQhOwhTrJc+RXLBLeh30YRuouyZby8Gjr
         deoOkIgkHVP0NdQjo4NIb3nGncNcCAHJ7GMf3znzyliPktllPmVnKcbkK48CO52ZnFjy
         2h4ju8s3q3d5kikJBULfO78WnketrHEc3AV9o2lqINy0J5GhRvldXec88oTR0f189H8R
         q7Sw==
X-Forwarded-Encrypted: i=1; AL+hErGv11KaqGLbTeDnoWQB2Ly9yDh5ZYlp92kJ1SCvbfYJIMySJcnL+YQHerBjIbzORyrrsgBPIVYT701BQw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFw8ZA0uBYzy2nGrc5rAWk9CPGKj4AbYRUoYt+x4Fputm5xPosn
	uhm/cN3IDcNTd50tPAuD8ouMmID3i5Rq8RkE5MikOPPPRlChC2jkYzU7kceuX4Z0j2sJG/W31gc
	LGIgh+YdoLV0HNT8WeZW1sShci2n6mJ0=
X-Gm-Gg: AZFdTZfHUqGjhaZ08s2mOnSyKXVUiU0RcPzF2b9rA1dddV4sE+6xbaClpJW69JUI9iV
	8hJr9LfpVzh9HwYVFv2JOBzR9nijnK5jYcKKQbmjw0pj0DwEM4yThUZC67gJDd58rMi6FnlKuYf
	pT+Uk2Law0QOxQwcdMDThFUhtcQWRpHN/H54WHb/S+v+hMbV5M6010+OlbQ4+34G8kojTVx8sTb
	8Msm90LYC9HGuzgZzGLuOhLar2hOSJ2QwXzPiBvXMEEkrXUY4bZPKqTnY9GEhUlpH8wIYM83mCZ
	NDHxN69Cj/Ved1lSMX5s41IuTneQ9aTM5hQmy3fo+s7qGeXS8YgeXBDma/sycYCTmXeAGiq6fex
	PF1kU5krBZ/5Qn1hzQISBjiB3SSbRHBlhjoSoblMGDiLIB8S/U0M3YVxGfogd3Tv7Bo2XpJHyd7
	0GZ2Pm0Ox1X3f/Nag=
X-Received: by 2002:a05:6000:299c:20b0:4aa:f8a3:3cf6 with SMTP id
 ffacd0b85a97d-4e4e6010926mr10676377f8f.30.1797276253966; Mon, 14 Dec 2026
 11:24:13 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com> <179725897422.3136.14641696732595368036@kernel.org>
In-Reply-To: <179725897422.3136.14641696732595368036@kernel.org>
From: Wong Steve <shyckless@gmail.com>
Date: Tue, 15 Dec 2026 03:24:01 +0800
X-Gm-Features: Aa3M54pCBRuyRZZ0MNdV8lzUzNz82jN-YUH-EtatlXZzHbcS_lIHk2_lOaoJTIY
Message-ID: <CA+X8SdjBrYJECsOYyEyEu6xU09UYHyjNQTxjqbb=JCKZijxvKw@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: dwmac-tegra: Disable clocks if reset
 deassert fails in resume
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, edumazet@kernel.org, andrew+netdev@lunn.ch, 
	p.zabel@pengutronix.de, pabeni@redhat.com, mcoquelin.stm32@gmail.com, 
	kuba@kernel.org, jonathanh@nvidia.com, thierry.reding@kernel.org, 
	davem@davemloft.net, alexandre.torgue@foss.st.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	james.hilliard1@gmail.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi,

  Please do not apply this patch.

  Sashiko pointed out a problem on v1 that also applies to v2. When the
  system resume callback fails, the device is still treated as resumed,
  so the next tegra_mgbe_suspend() or tegra_mgbe_remove() disables the
  clocks again. Without this patch, the clock counts stay balanced on
  this path.

  Sorry for the noise.


  Best regards,
  Suyuan

<netdev-bot+sashiko@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8814=E6=97=
=A5=E5=91=A8=E4=B8=80 22:36=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch adds clk_bulk_disable_unprepare() to the
>   reset_control_deassert() failure path of tegra_mgbe_resume()=E2=80=A6
>
> --
>
> net: stmmac: dwmac-tegra: Disable clocks if reset deassert fails in resum=
e
>
> This patch adds a clk_bulk_disable_unprepare() call to the error path in
> tegra_mgbe_resume() that runs when reset_control_deassert() fails. It
> follows the cleanup already done on the TX lane timeout and
> stmmac_resume() failure paths.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> > index f786b6ce4480a..102faa960d0ca 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> > @@ -79,8 +79,10 @@ static int __maybe_unused tegra_mgbe_resume(struct d=
evice *dev)
> >               return err;
> >
> >       err =3D reset_control_deassert(mgbe->rst_mac);
> > -     if (err < 0)
> > +     if (err < 0) {
> > +             clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->c=
lks);
>
> [Severity: Medium]
> Can this cause the MGBE clocks to be disabled twice?
>
> If the resume callback fails, device_resume() in drivers/base/power/main.=
c
> has already cleared dev->power.is_suspended. It logs the error, and the
> device stays bound and is treated as resumed. Nothing in the driver
> records that the clocks are now off.
>
> On the next system suspend, tegra_mgbe_suspend() disables the clocks
> again without checking their state:
>
> tegra_mgbe_suspend() {
>         err =3D stmmac_suspend(dev);
>         if (err)
>                 return err;
>
>         clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
>         ...
> }
>
> tegra_mgbe_remove() does the same on unbind:
>
> tegra_mgbe_remove() {
>         clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
>
>         stmmac_pltfr_remove(pdev);
> }
>
> Before this patch, a failed deassert left the enable and prepare counts
> at 1. The next suspend or remove() brought them back to 0, so the counts
> stayed balanced.
>
> With this patch, the error path already drops the counts to 0. The later
> suspend or remove() would then hit these warnings in drivers/clk/clk.c
> for every entry in mgbe_clks:
>
> clk_core_disable():
>         if (WARN(core->enable_count =3D=3D 0, "%s already disabled\n", co=
re->name))
>                 return;
>
> clk_core_unprepare():
>         if (WARN(core->prepare_count =3D=3D 0, "%s already unprepared\n",=
 core->name))
>                 return;
>
> netif_running() is also still true at that point. So the next
> tegra_mgbe_suspend()->stmmac_suspend() would access MAC and DMA registers
> (stmmac_stop_all_dma(), stmmac_mac_set() or stmmac_pmt()) while the clock=
s
> are gated.
>
> The commit message says:
>
>     The later error paths in the same function (the TX lane timeout and a
>     failed stmmac_resume()) already call clk_bulk_disable_unprepare(), so
>     the clocks stay enabled only on this one path.
>
> Don't those two paths have the same problem with tegra_mgbe_suspend() and
> tegra_mgbe_remove()? If so, this patch copies that pattern and adds a
> third path into it.
>
> Would it make sense to track whether the clocks are enabled? Another
> option would be for suspend() and remove() to skip the disable after a
> failed resume.
>
> >               return err;
> > +     }
> >
> >       /* Enable common interrupt at wrapper level */
> >       writel(MAC_SBD_INTR, mgbe->regs + MGBE_WRAP_COMMON_INTR_ENABLE);
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261210-dwmac-tegra-v1-1-59cafddab58b%40gmail.com
