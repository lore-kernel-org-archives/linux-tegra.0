Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698442;
	b=Mz2R69kxXFS/r52UJLiRpsytFAVle7fO36sazTcgYGSDP8euBH3/dtKSOkgQn0C6K7mj
	 OfJNCwYTwKOJR6tL4z0g5IBhTnulpOWPQHpCMPCRLXmNRoX+aXIIyVqC7hj+XVV71+Oh3
	 7szCoVxGsP2VtJ96iQVIXWJHL5r7niu3ahW61TUxZzxMjkE+FAy/YfjecPrs7LwBB+v6X
	 qCmMFMUHhjrp8W4kPjPfzkA15aWTbjpFm/EdxMcN17xz4awsOVYv6UF0unQfM2UjDTphu
	 8bOWHRMaa+5U23mHD2KxS5V1Xs/HxE7OYFlusiRKc5WkvLwFo7IQyNLhI6X7EwvQa3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698442;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=U3dtjwZ/Ne4t+IlWaFHq35kJAc+73fnkl3aLZaj7xh4=;
	b=KZeLLfoHMPAH2REET/876jUalG+KQuiZKtPhy/FYiexShca5ycSCm0DjnfJxG/vyMFA7
	 SjNRu8SnR+halP1W7EteEm9x7fOG+CV8J1no2k/t8sjrEfAGMFfFoaKeEzuC5KmZh5yLr
	 vCv4k5i5VDGg+EloET0SUWGcVcHYsNiKjM4OPVkr2BqR37cKfGFAu4nRDM6WeMnn2tXAT
	 aVz7V1sK9mn7/kGhKwDcl/ULY9l23XPzGz+3RhV9QSxQrGLBLUMyI5aIBqHdw/lvwPyZl
	 R4Z05FMxn4VuCb8LMtXh5RGRx6GolExS0NdU0tfU5ziVqvdhWlocC9LwvaAkWlTBOJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KawzztMi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBF3606A68F;
	Sat, 19 Dec 2026 16:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KawzztMi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3CC1F000D9;
	Sat, 19 Dec 2026 16:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698442;
	bh=U3dtjwZ/Ne4t+IlWaFHq35kJAc+73fnkl3aLZaj7xh4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KawzztMiHJmNOlU7+uN6NYx4k9vkgNLnlUvMOLCBvduU7Tn9rPkXBOUvtnQ83/ai7
	 9zlxVbeMCtbBtdkhRl3QmgH4bbJpi1wN400CcQGXqoCh/IFem9dK4GqajnNKQwpzX7
	 87gEggWDaxON/EuRAztHZr1BLYg8LRX5vsa/Te46JLFoM7o9jIU3K6wELJTy8Pxqa7
	 5GoTXl2x/yFFVFtbyeY/Q2tCcLxPA2TVl5Qk0xbeV0LISzpuO6hjUqTlNqr4ZTElu9
	 kfFCaZmd8C1qKE+V47ppLuPHnzPGfAs3yMW+0sGbwdjPcBmpTSQwdL+HzJf8RpBfVy
	 pLMoZbUi8PV0A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B7D39D0C2D;
	Sat, 19 Dec 2026 16:40:42 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-tegra: Disable clocks if
 reset deassert fails in resume
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769844082.2390732.14397345451896724160.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:40:40 +0000
References: <20261211-dwmac-tegra-v2-1-ae1957265cf6@gmail.com>
In-Reply-To: <20261211-dwmac-tegra-v2-1-ae1957265cf6@gmail.com>
To: Suyuan Wang <shyckless@gmail.com>
Cc: jonathanh@nvidia.com, davem@davemloft.net, kuba@kernel.org,
 p.zabel@pengutronix.de, maxime.chevallier@bootlin.com, pabeni@redhat.com,
 edumazet@kernel.org, mcoquelin.stm32@gmail.com, thierry.reding@kernel.org,
 alexandre.torgue@foss.st.com, andrew+netdev@lunn.ch,
 linux-arm-kernel@lists.infradead.org, james.hilliard1@gmail.com,
 linux-stm32@st-md-mailman.stormreply.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 13:18:49 +0000 you wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> tegra_mgbe_resume() enables the MGBE clocks first and then deasserts
> the MAC reset. If reset_control_deassert() fails, the function returns
> without disabling the clocks again:
> 
> 	err = reset_control_deassert(mgbe->rst_mac);
> 	if (err < 0)
> 		return err;
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: stmmac: dwmac-tegra: Disable clocks if reset deassert fails in resume
    https://git.kernel.org/netdev/net-next/c/52d2d38366a7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


