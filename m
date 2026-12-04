Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641866;
	b=ZpVQKkUtjXavgU+5ZHpHWD9YnyUOc3CVcsBMXDbOpgUdsBva/c0QPHYojFHVNoVXQ43S
	 xOBy6i5zxBEsLcTSPlHXsZ3ZqHK9OKi5ZPfcz2BAOJYYY3WUyw+rqA1qV5HVBuYDCFlyB
	 l9IKd9UGV64Rt0DMltSd9vmPTTVig7GSj32MV7d8vM6c46nqJYCpG/BXolLq6Ual48Iv4
	 2K/+0ZhYKVwod6xEjuOpk8Gs6UnV6b/72EFkXTi5klyFs4UXDpJqyzr9LzFsS5rbEVJVN
	 cVt3/4+N0ZNM0KLphJHE1u+FUQf5rx8tJLimS/b/CnX+gcrhVtVbw5Yq1HvVFA/9/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641866;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7u6CfG81SvUYfUbfKGNCSMBlQEFAW9VLz+7t1b6Ie24=;
	b=qam9bFfqjZmeyaVK+CuAC1TsCid96b6pX6nA9V8fYapGm4SAkIlyyAq3szsdoAGHeD/t
	 4BdrqBnk5r050L5HKQ7f5i0T837OgxMAB9yi5LbjD1Bba5Ng3vSPFGJYDZJd0+Zc6YJEG
	 eE3vdSq5+42YHxF2OfXQRBD13OTAEKT7pe7PjBKx4vuDq7lyU6RTOigC+cWu+zzlsUs3t
	 uQYAQzKVj2k4BgLWxtf5u4EkYbctE7RjfQ90ASBl+ThkKAc8PhTIhDoFaQtJoxklzCESv
	 6M2EhV63ervlK+utnSzv3gcn73IDwHCgZ5TEyz0K5S0+S2XzP8N+CpkQ1qqkIrRb+1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftHZIooL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF55606A322;
	Mon,  7 Dec 2026 11:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftHZIooL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E88E1F00A10;
	Mon,  7 Dec 2026 11:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641866;
	bh=7u6CfG81SvUYfUbfKGNCSMBlQEFAW9VLz+7t1b6Ie24=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ftHZIooLG47//RYrUoIMkMJGhNLp7yH/CkG63Y7UIqtJjvtZW8Ziuo7tOX9NtbaR1
	 ebCH+pufefBRNmBmRUJY53tGj0OCavGSc3gMbX8EUVQ4nRNR99QQEiabPgWXVqUwwo
	 na9NKE15+Y6MixriLJigPDnLtpgr8UNmq+O1w5j48mkJHbnPtftiimUT0dJQZcCiKl
	 j1LkmtepZg2COzgf/LMbJGoo/QYRcarEuJAC5qx46DEtkf+mqJRN5GxkTjvR36CdTc
	 R0aQSxzYfGtZvsafpHNQQi4VJp7nCyv5gFCVb4H3XCNkbev2YV7ojTe/prLD8mhMza
	 RVHTY/pw8BOzg==
From: Mark Brown <broonie@kernel.org>
To: Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Sheetal <sheetal@nvidia.com>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Kees Cook <kees+treewide@kernel.org>, u.kleine-koenig@baylibre.com, 
 Danilo Krummrich <dakr@kernel.org>, Rosen Penev <rosenp@gmail.com>, 
 Piyush Patle <piyushpatle228@gmail.com>, Chen Ni <nichen@iscas.ac.cn>, 
 HyeongJun An <sammiee5311@gmail.com>, 
 Anupama Kunkulagunta <akunkulagunt@nvidia.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bjorn Helgaas <bhelgaas@google.com>, linux-tegra@vger.kernel.org, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204112220.63695-1-phucduc.bui@gmail.com>
References: <20261204112220.63695-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH 00/11] ASoC: tegra: Use devm_pm_runtime_enable()
Message-Id: <179639734969.164407.3380878027266705516.b4-ty@b4>
Date: Fri, 04 Dec 2026 15:15:49 +0000
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2567; i=broonie@kernel.org;
 h=from:subject:message-id; bh=JEYaI+/EVVuNhAfVkh1PjsToNmtMlCQ+f+JSdAYt8wE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFprgkCYam3dj5li1B4m6snY3puvDwCCOLI7Mj3/xpV
 TKZLvq3o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABO5vp6R4eyE20E8s9I+OJz/
 eMzCfcG/6lc7a1/u7OAy5fzmKOd0T5KRYdntXn7+bbkS4nO//r+bIHtv3tQTed+8P976efzDEb5
 4DyYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 04 Dec 2026 18:22:09 +0700, phucduc.bui@gmail.com wrote:
> ASoC: tegra: Use devm_pm_runtime_enable()
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> Use devm_pm_runtime_enable() in the Tegra drivers and drop
> the corresponding remove callbacks.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[01/11] ASoC: tegra: asrc: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/b2335b2fee09
[02/11] ASoC: tegra: tegra186_dspk: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/26d2e9268125
[03/11] ASoC: tegra: tegra210_adx: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/b968f6aba653
[04/11] ASoC: tegra: tegra210_ahub: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/b7316080f4e4
[05/11] ASoC: tegra: tegra210_amx: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/014bf30f429f
[06/11] ASoC: tegra: tegra210_dmic: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/8a70b8f27ce5
[07/11] ASoC: tegra: tegra210_i2s: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/b4bf2744349f
[08/11] ASoC: tegra: tegra210_mixer: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/f40692727df9
[09/11] ASoC: tegra: tegra210_mvc: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/597b996b5625
[10/11] ASoC: tegra: tegra210_ope: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/a250628d1f3e
[11/11] ASoC: tegra: tegra210_sfc: Use devm_pm_runtime_enable()
        https://git.kernel.org/broonie/sound/c/2136007e394f

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

