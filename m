Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343301;
	b=MIydi8m+QnuZ8C3DMEFYT7w/rjT22XizQVztPfDjCi6BKfN0R02/xmhClO53KVE5d1Mx
	 v8zkMHNfIywZzeyX852T4nvWMf0F1bgrDqWi0Cn+rC/Za+TBGKkmspfl3VIHDZqHS8u9K
	 MTZU4sHoHmvFSlfRplIlSSTPm58uqZtvSDoCEc8cTSNwwliXiN+hwV1mN1GlE13MkZjW6
	 B5vC4p66XmIjH9++Ihcla3jlQNLmYB/Q8E+rDbcIws4lWCGmaeKHMF7WTkTno6vHTbuJs
	 SkL6PANoLBqGCfuOYd7cItA9VoTDAvpvMs3kqKbrEaR2OmKAPJ3n2rw/S/p5UzmdQ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343301;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QTYxGTfci94eTk7Nzfmqn1Ab0zpD6kYZDH2xJPY6exI=;
	b=oJq0jDFv16D0ds66v9vX/+eIckc6FY8v1OO25OLIfXQfDvlMLohevj/jl/iKuC+cLDuh
	 IhIzkHdenw5fjNOPkC7WnGx6pKWEQk7d5XppV5urIXN0F7WPdNR4AdY6T9/g0slx+73ma
	 EPYhF7vtep1SnfkNCWeYqSUSmK1+rl1IBQ9IMExoKlbJOdzqUslK7JA0VSyLKQ/70OKV5
	 UWy553FqLKR2rRp/T4tJQbWz+zff62bkC/uYOooKJ5MVg801HVVKpmROcXRdNoBj2oHuM
	 Derno21+tL/x2KRFggS+J8arIUzbw8N2eYeAdPCNtSx8gsJHhQJOQ0e79vZfYo2jH3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwsG497m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBEB606A324;
	Tue, 15 Dec 2026 14:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwsG497m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABB2E1F00936;
	Tue, 15 Dec 2026 14:01:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343300;
	bh=QTYxGTfci94eTk7Nzfmqn1Ab0zpD6kYZDH2xJPY6exI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OwsG497m/SW0mdTvuyCLw7M9s7tFRVyEGYbEDXkxNtgYeSih8zao0inYu57CzcAPC
	 uAhLONRqybAoU0fZVkuQbs+c/VpdvV491RS1xQJ09qlCiYIrZe2WV3RgaKg0neZFJu
	 kTZcizvXohs2b4ntlGfhOfSZ+3K264RacEfJ9FVioVdKHj7c12VtBaF3Piz5GZvzj9
	 RxmU5b9EgKuv/xWx2vjQSoSJFtF+FXh5GtPbDYOl2dVEUUgOdVuziUxZzMR91kp/8f
	 1sCZzWoUT3aYROVQ38RNObF3CPUNaTIg2fyLf3uMobePXCfkASegYiee5u49iSdzM1
	 bbCQTZ/p/N+FQ==
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-tegra: Disable clocks if
 reset deassert fails in resume
From: netdev-bot+sashiko@kernel.org
To: shyckless@gmail.com
Cc: jonathanh@nvidia.com, davem@davemloft.net, kuba@kernel.org,
 p.zabel@pengutronix.de, maxime.chevallier@bootlin.com, pabeni@redhat.com,
 edumazet@kernel.org, mcoquelin.stm32@gmail.com, thierry.reding@kernel.org,
 alexandre.torgue@foss.st.com, andrew+netdev@lunn.ch,
 linux-arm-kernel@lists.infradead.org, james.hilliard1@gmail.com,
 linux-stm32@st-md-mailman.stormreply.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Date: Tue, 15 Dec 2026 14:01:39 +0000
Message-ID: <179734329921.3136.12880463428402238800@kernel.org>
In-Reply-To: <20261211-dwmac-tegra-v2-1-ae1957265cf6@gmail.com>
References: <20261211-dwmac-tegra-v2-1-ae1957265cf6@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new error path in tegra_mgbe_resume()
  (drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c, lines 81-85) leads…

--

net: stmmac: dwmac-tegra: Disable clocks if reset deassert fails in resume

This patch adds a clk_bulk_disable_unprepare() call to tegra_mgbe_resume()
for the case where reset_control_deassert() fails. That path now matches
the TX lane timeout and stmmac_resume() failure paths, which already
disable the MGBE clocks before returning.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> index f786b6ce4480a..102faa960d0ca 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-tegra.c
> @@ -79,8 +79,10 @@ static int __maybe_unused tegra_mgbe_resume(struct device *dev)
>  		return err;
>  
>  	err = reset_control_deassert(mgbe->rst_mac);
> -	if (err < 0)
> +	if (err < 0) {
> +		clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
>  		return err;
> +	}

[Severity: Medium]
Can this lead to the MGBE clocks being disabled twice later on?

When a resume callback fails, device_resume() in drivers/base/power/main.c
only records and logs the error:

    if (error) {
        WRITE_ONCE(async_error, error);
        dpm_save_failed_dev(dev_name(dev));
        pm_dev_err(dev, state, async ? " async" : "", error);
    }

dev->power.is_suspended has already been cleared at that point. Nothing
retries the resume and nothing unbinds the driver, so the device stays
bound and the PM core treats it as resumed. The driver doesn't record
anywhere that its clocks are now off.

On the next system suspend, freeze or poweroff, tegra_mgbe_suspend() runs:

    err = stmmac_suspend(dev);
    if (err)
        return err;

    clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);

If the interface is running, stmmac_suspend() accesses MAC and DMA
registers through stmmac_stop_all_dma() and related calls while the clocks
are gated. The clocks are then disabled a second time.

On unbind, tegra_mgbe_remove() also disables the clocks without any check:

    clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);

In both cases, would clk_core_disable() hit this check for each MGBE clock?

    if (WARN(core->enable_count == 0, "%s already disabled\n", core->name))
        return;

clk_core_unprepare() would hit the matching "already unprepared" warning.
If another consumer also holds an enable or prepare count on one of these
clocks, the extra disable would drop that consumer's reference.

Before this patch, this path was balanced. The clocks left enabled after
the failed deassert were turned off by the next suspend or by remove. The
TX lane timeout and stmmac_resume() failure paths already have this
imbalance, and this patch extends the same pattern to one more path. The
commit message doesn't mention this.

Would it be better to track whether the clocks are enabled, or to make the
clock disable in tegra_mgbe_suspend() and tegra_mgbe_remove() conditional,
so that all three resume error paths stay balanced?

>  
>  	/* Enable common interrupt at wrapper level */
>  	writel(MAC_SBD_INTR, mgbe->regs + MGBE_WRAP_COMMON_INTR_ENABLE);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-dwmac-tegra-v2-1-ae1957265cf6%40gmail.com
