Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258975;
	b=3+9e1o0N7eKH5ofmeqvRn/PkONxQy7YTsaKRYxZcZOpJ0LRSxizgscAoFIAar2+TSTOQ
	 xHmCIupYRzDr0MTNnJtMXDOCRxVgEApgZhYOJaAozktsf8sm2l4qDOdP2yrgRSATaQo6X
	 pB14DLKc3NAtXZ4VF/9ayrgCXoypv3BiVINxVoX4zqGtCDuc0DEaM1yxHruPxD26T45TS
	 xR59RtElN5Jxex1GBAzRuREY6RcCPWVvhU9MwiNjGOpFvSNmQLTKnNiv+fdp36LFYsOrK
	 Bs4O6oKtSv3opsK2yQkXHQExKJ52RLhkwKjj3937/Qst4XNkv8kzajalP9OtXzlSsTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258975;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yU7RMYdTkxdj6vxQC6md1ZZrV7FJjmNC5jXM5sWkcAU=;
	b=ldgCruLZrjLjha4JXC5YU5ULGLAcRhLTMkSfjitx5urqkJjVZBc3aAriIBbqUGvfauSC
	 uBdV+/UcsFNrbsfYwkwfSMungl9b8h5ZWzsbV5nNVa6tem2MZLhigkY0EIT+wL3SAQ7WX
	 ifycxWGS6P1RzAMFIbSGi6N1KdQ5VhmSt20ITP3bJpGYI7WSeSsr3CpL5yIKz1RfcHfcF
	 HR2Uvfw6ySrlrhg7MvyKLFQSWBeOrqJ3dnqH3sp15DRRjTQBzQwmyW/pFiVW8R80HfCKJ
	 BoB5yi6np+pwQqkd/+b5ZjTfia8noqOXIBHh8oSU8vvC9nr1WF8Blgb00HeKcOnZDAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwb2r2zJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB16C606A327;
	Mon, 14 Dec 2026 14:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwb2r2zJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4FA31F00936;
	Mon, 14 Dec 2026 14:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258975;
	bh=yU7RMYdTkxdj6vxQC6md1ZZrV7FJjmNC5jXM5sWkcAU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dwb2r2zJ5U5anvF4YXjOGuzYEm90DxC4t8GKNZpOlZ3p0U4JUo6bgg4P/+Eipblm6
	 SAaHhMYkLKbhxOyVNp4JdDG5m0gLTyeC1U6IAJX8CW2xksQjeo+B8gxyI7Azxw1IqI
	 4B7YKx4FBo1cFY4dAkAG4JZiR68uQtsuI1DIFY/tPdY5vI7ayAOtNxapaS/WJzw2FK
	 chqyG8rIq116OZAHnS0rEMZskGstavyH98XhO4LtCUysRtCF8pLOpPCcKRXVf6+PxW
	 XbO92qwDtcS8Q4aEkhq/j0pWrWecz0sQa+SVtXPKqAUv+oCZrN5U+qln8jRlGePie5
	 FSmeh1QxEaOWQ==
Subject: Re: [PATCH net] net: stmmac: dwmac-tegra: Disable clocks if reset
 deassert fails in resume
From: netdev-bot+sashiko@kernel.org
To: shyckless@gmail.com
Cc: maxime.chevallier@bootlin.com, edumazet@kernel.org, andrew+netdev@lunn.ch,
 p.zabel@pengutronix.de, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 kuba@kernel.org, jonathanh@nvidia.com, thierry.reding@kernel.org,
 davem@davemloft.net, alexandre.torgue@foss.st.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 james.hilliard1@gmail.com, netdev@vger.kernel.org
Date: Mon, 14 Dec 2026 14:36:14 +0000
Message-ID: <179725897422.3136.14641696732595368036@kernel.org>
In-Reply-To: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com>
References: <20261210-dwmac-tegra-v1-1-59cafddab58b@gmail.com>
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

- [Medium] The patch adds clk_bulk_disable_unprepare() to the
  reset_control_deassert() failure path of tegra_mgbe_resume()…

--

net: stmmac: dwmac-tegra: Disable clocks if reset deassert fails in resume

This patch adds a clk_bulk_disable_unprepare() call to the error path in
tegra_mgbe_resume() that runs when reset_control_deassert() fails. It
follows the cleanup already done on the TX lane timeout and
stmmac_resume() failure paths.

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

[Severity: Medium]
Can this cause the MGBE clocks to be disabled twice?

If the resume callback fails, device_resume() in drivers/base/power/main.c
has already cleared dev->power.is_suspended. It logs the error, and the
device stays bound and is treated as resumed. Nothing in the driver
records that the clocks are now off.

On the next system suspend, tegra_mgbe_suspend() disables the clocks
again without checking their state:

tegra_mgbe_suspend() {
	err = stmmac_suspend(dev);
	if (err)
		return err;

	clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);
	...
}

tegra_mgbe_remove() does the same on unbind:

tegra_mgbe_remove() {
	clk_bulk_disable_unprepare(ARRAY_SIZE(mgbe_clks), mgbe->clks);

	stmmac_pltfr_remove(pdev);
}

Before this patch, a failed deassert left the enable and prepare counts
at 1. The next suspend or remove() brought them back to 0, so the counts
stayed balanced.

With this patch, the error path already drops the counts to 0. The later
suspend or remove() would then hit these warnings in drivers/clk/clk.c
for every entry in mgbe_clks:

clk_core_disable():
	if (WARN(core->enable_count == 0, "%s already disabled\n", core->name))
		return;

clk_core_unprepare():
	if (WARN(core->prepare_count == 0, "%s already unprepared\n", core->name))
		return;

netif_running() is also still true at that point. So the next
tegra_mgbe_suspend()->stmmac_suspend() would access MAC and DMA registers
(stmmac_stop_all_dma(), stmmac_mac_set() or stmmac_pmt()) while the clocks
are gated.

The commit message says:

    The later error paths in the same function (the TX lane timeout and a
    failed stmmac_resume()) already call clk_bulk_disable_unprepare(), so
    the clocks stay enabled only on this one path.

Don't those two paths have the same problem with tegra_mgbe_suspend() and
tegra_mgbe_remove()? If so, this patch copies that pattern and adds a
third path into it.

Would it make sense to track whether the clocks are enabled? Another
option would be for suspend() and remove() to skip the disable after a
failed resume.

>  		return err;
> +	}
>  
>  	/* Enable common interrupt at wrapper level */
>  	writel(MAC_SBD_INTR, mgbe->regs + MGBE_WRAP_COMMON_INTR_ENABLE);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-dwmac-tegra-v1-1-59cafddab58b%40gmail.com
