Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989699;
	b=sjRs/q40cnIXjPPNpZc0OI8I7D3odg0zFsalQKO7Rxwr3e7xaXZ6fzBHt1tHWR3rtTEn
	 klhXM66v46pezeUlXkudYT/JR8BFsxRc2X/h/bF1suBKuiGiEc8JKqAiZzQ8PivgTOlBC
	 Z3Z7INwG8Il3fupt7QToOSqZHLZdrZggN0t63TfG1o7EpDYOSI952JLxY7LFp41xBU8Jn
	 IoMRANvs6NHOxm/RA9p4/6gNiGtjMC3iB4gR3bQUn356kii+/y6r5e1YnWwsM1Gf2H8D/
	 cTLIdUDb1Z4IdopeCfmkeOJ9BIrDaMr+sRKE4f47JUJ3yENTtEVzQRBHecOSCq9epSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989699;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Lz3A6/vywK8Ojtepf1HAdyZDJTKiNCT7N31DAKNsb6Y=;
	b=0HhrT/kI7S/jDqWMND50v2fYuDbRD5Lh4z2MHLmhlzS6EcOO24xvEgSZDkOCmfBZOsBu
	 o8tUGXlhW3OKolN3aYkRn6ZwjrwklwE6e7+2oAno2yfbflpQ6FS6bvIgZNN+6QYJSoCuA
	 pJdMNmYcStcs6seejzWfzVqxrCVjvam1rVKB7n6aKloYyqu4Cxe8J8q4eEBr8t0cbXneq
	 zdzpyaegGKZek2ba1ljzdVedvU608lA9WWNup8kn9MZkFW9AGw7nE+bS1qmiBzGlaX/bm
	 ryttXpTfkjqYvTS5ASa+5HI1gkofcCMmr0O4du7WZNwa5Od1BaRqSXbQSLGwO1cwg0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gznSv4Et;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098FC606A33A;
	Wed, 23 Dec 2026 01:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gznSv4Et
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6031F000DA;
	Wed, 23 Dec 2026 01:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797989698;
	bh=Lz3A6/vywK8Ojtepf1HAdyZDJTKiNCT7N31DAKNsb6Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gznSv4EtkSMNy8bo05IW2gdKTXgxnWkyuxH026Po+uvH0zpFMc7e+Kv2z9BbCkpkP
	 AZmom6KpKFbdiKQ2DNFa1h6h62Xp3iVMyE2dT/KGRW30mIdb3PoEHowzf8wnj3DC24
	 EC1RSI6e0EwjkDv8NID/0zqSTiTsb8vPup+N2r4E6CzYzYhA6GlWTDjgEqhOlyTF7G
	 ZPwgif+0EzUnAIZfAj4z/sgUa/nKgP3RG8yBG4/gDDK2HQg2TOmcnRVuYgHqIojLMP
	 QrfqXcDeV5IKOhVkh53cV5I0xp+lU8j0UYL6Koh6iyCPnSDJHclId+FMUBQxAla4BU
	 d+alsEaGR0cBA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 1880B3AE1769;
	Wed, 23 Dec 2026 01:34:57 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Stephan Gerhold <stephan@gerhold.net>, 
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-tfa9887-binding-v1-1-4f0f3c6c4096@gmail.com>
References: <20261218-tfa9887-binding-v1-1-4f0f3c6c4096@gmail.com>
Subject: Re: [PATCH] ASoC: dt-bindings: nxp,tfa989x: Add TFA9887
Message-Id: <179794985587.962067.5421827924864276332.b4-ty@b4>
Date: Tue, 22 Dec 2026 14:30:55 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1112; i=broonie@kernel.org;
 h=from:subject:message-id; bh=16427QqpPRw5yfbLjnk6fk9HWSI75OpdZ1UDKV8FDW8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK1VR3OGahZnW/eyBKjVHZ17+vTu417CyI1eCZ2bN30U
 f239FrPjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEwk4j0jwyPxfu+eguoT7/Zt
 5Hy6a5OGRsAWn33nORyP1C2TcNHeEcDIcNbGSGuz+YcVXj3vWjgqolfLBUvscAltaXgXV1GnH6T
 MAAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 18 Dec 2026 22:31:05 +0700, Alexandre Hamamdjian wrote:
> ASoC: dt-bindings: nxp,tfa989x: Add TFA9887

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: dt-bindings: nxp,tfa989x: Add TFA9887
      https://git.kernel.org/broonie/sound/c/06e606f47e88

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

