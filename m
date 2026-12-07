Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660908;
	b=VYXo3x/096cHDwpDkuY6wZqj/VDHWI2GXMJqFAVJceMt9Ne2oWsoBBT0ZJfaLa7lDg9V
	 PKXAYpDft5HEURUCqg5EP97vyVlXiWDayNuUnscujHeEe2kYLCSt9xFIkwQpeY4jQ3CBM
	 4ymh8wfcnY2ulx3ISGDJCAdn+7p2xhX01XKvk/3kSYHf50luW5tjPsEGgCf0XZCi0vgcw
	 Jk4NsExTRoOr6pl+z702fzFno+yx2D4X1ShdGyDAyDXDIfX+10TIvuWfI5Xs/aP+upD8O
	 nqkuSg2pUhNMo59+xH/k3nfY5NOtvatYAxaILdSPjuf6fMnLVjHsFo3rS66fOIW2+MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660908;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=Iqn+a0sbMybn7PSFnsry5hH6b1qAuVu+3g066YqB5NE=;
	b=VkRXC36/lACWVswvrwyK8cShkt2JEjp87o8kmvrjzdRQp4wRzpg7x+TLE5W43slAfq48
	 niy4DdC9L+9sAHj/Detlsc/t0SKZOpWvmF7n7a3xkc0t3Mj18lTyibg8YZTTgmQSQe9E2
	 5wNMT/y3CLZh5Uk4/xGrzqgFF0CVA1UCnFDDCwKkQz8vSV4xWuAmG4VC3crZej3Jx78p7
	 MIONlH8ljnd+O0d2v8zEL4leqkTuWvYlaIq6BKG475Y2VkovYcJv+E+80p0mv8s6uO9D3
	 nLOhP5KieIPhqPOwinCiFk5LO4kW6tkGQfuptOKbZasoRqE5+sikwLSfP39oh+zMYdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjEfKmXU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2061E606A31D;
	Mon,  7 Dec 2026 16:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjEfKmXU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19EDC1F00936;
	Mon,  7 Dec 2026 16:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660907;
	bh=Iqn+a0sbMybn7PSFnsry5hH6b1qAuVu+3g066YqB5NE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hjEfKmXUrE73bdMb/Hf3fouW4ECNMC6gUAgK7ljki5BYL7ZHSpVpC26iv4GQ4EATR
	 JRBkIicGrFBASR4ljBOPc+csqApPgbDBED9E0rVmY16XK9kV0caapMB+lBjG4S+HMR
	 yzaQCobBC2VMEt/hCJ6lqxiGj3F0a4akQwpaW/XTJdIJTcRS5NdqAgk8O8N53/HMPf
	 NVBN1u86mLM2eESBcqGLAkS6joLLPxRRoj3H+vSuLZLc7022PTP/MfO0DwgPRZVH7d
	 VTmZNkw5jh2xyPQFkkWEO+nMh1zVnIoXtoMwzwM48HL2UnXoZvZBtJHp6dudP+pd0d
	 7/4pBa4YeU7Fg==
Date: Mon, 7 Dec 2026 11:28:25 -0500
From: Brian Masney <masneyb@kernel.org>
To: Thierry Reding <thierry.reding@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: Re: [GIT PULL] clk: tegra: Changes for v7.5-rc1
Message-ID: <axbeqazBLFXOERTc@x1g10>
References: <20261207131032.1406877-1-thierry.reding@kernel.org>
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207131032.1406877-1-thierry.reding@kernel.org>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Mon, Dec 07, 2026 at 02:10:31PM +0100, Thierry Reding wrote:
> From: Thierry Reding <thierry.reding@gmail.com>
> 
> Hi Stephen, Brian, Jerome,
> 
> The following changes since commit e6c898ae950542b8be9ee0c549af3c3039d29d97:
> 
>   firmware: tegra: bpmp: Add per-SoC EMC clock ID (2026-11-27 15:21:58 +0100)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/for-7.5-clk
> 
> for you to fetch changes up to 975410b484406d25bfc34ff95c871cd0372a7f9e:
> 
>   clk: tegra: bpmp: Do not cache the EMC clock rate (2026-11-27 15:23:49 +0100)
> 
> Thanks,
> Thierry
> 
> ----------------------------------------------------------------
> clk: tegra: Changes for v7.5-rc1
> 
> This contains a patch to make the EMC clock rate uncached. It depends on
> changes in the BPMP driver which will be shared between the ARM SoC and
> the clock trees.
> 
> ----------------------------------------------------------------
> Johnny Liu (1):
>       clk: tegra: bpmp: Do not cache the EMC clock rate
> 
> Thierry Reding (1):
>       Merge branch 'for-7.5/firmware' into for-7.5/clk
> 
>  drivers/clk/tegra/clk-bpmp.c | 3 +++
>  1 file changed, 3 insertions(+)

Pulled into clk-next

Brian
