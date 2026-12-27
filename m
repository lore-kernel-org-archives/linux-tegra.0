Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499144;
	b=Fo4wtrj29gVDxFaSvuTEsdRZwYAkuQ8eT3B9N4bCYlPBHlnKEWeO6N9NlqCcXuMNVkmx
	 wITIxIQ2pdJZe1X/6I+aUdu/Z++v7b3rLoR+H7dcny/A+D1MQwbwMr27uCVtIS9MHHd2L
	 gqvjcIDJ+8Vg7i+hKM3VZKSEjmqNWyc99fRdn/Zjbv7BFokMta4LiVpgvzdKNQsNv8SYd
	 ZWKaWHf0j3O65AGyuEc31N8z1Z1NBHGEG0ilPLWWa0hqFTXE3kAP1+7dDBlwe0JdgvURD
	 +se40XhK4xFfobIT812YNyd3hRJ3fH9ErIlwAa2KAS1k2I4N8B5bx8iFpJi437ZYIUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499144;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=xDrFxgxpps6NQvIK0ZT3qnPuYv2XR8ucBF7EEa2qj/o=;
	b=gVsGDEj0wszZpIh4li6gI0mjR7ftyHQn2mJV0TsHcrIQ65lUs2XyGFmKvYlgx+t5tCps
	 eQ61PVQEhJkyR9+5ljvPWVpEwtW6xyE+ilJmuYu+6kH0ARx3tiWWrFtYiAVlufiSiQUJe
	 F0UC4N2NAvKyxrl1jd+K4vnAyiEBmzsPSuI9AMhFnZ4TzsZHvCU0EQbUulB8i+d0R+gtl
	 yNXneCG9xetMTLkB4IxT5H9nNmVrTBQN6QMhcUijPs0STjRVt/IgR3x4LJmotAubQ0eHn
	 FrP6k32s3oVi7OUIgvwcqHIx92r+yvtMUEkYfXowCbxj06rTHhTM1d+VIf2jXVPxMhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqvyR2JP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA0D606A682;
	Mon, 28 Dec 2026 23:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqvyR2JP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0C2F1F000DB;
	Mon, 28 Dec 2026 23:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499144;
	bh=xDrFxgxpps6NQvIK0ZT3qnPuYv2XR8ucBF7EEa2qj/o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IqvyR2JPC0hjADOFBB3PizMB3NY5x7jlIY7BrRLeqt2gT2xNu9urzD2dW5JXJrm8G
	 uiWi90/XqPpS+28aQuKCiSCkIi4ScpWaAK5UVDodPYuQz4ZBckyd9e83EEDatPuXY6
	 W5p4PtR2P7crVQ9OpYs4r5Qu82rpkbtJ7Lod35MXDH4kYYXv7JWAnVe7EJN93yNFNn
	 zd9HkNt74lAjJbsn+x32khMssVQR/rfFUi6aOaQ0+zYH75H6yJ9F18/7xg1Xt96Vxy
	 kW8M4YjlG40b3jCqyuKNMztDJMCgMm9CjRCtQmfp+XKbbi3oRFesHT5wsi0CQVFZWC
	 rVSQF4uf5WpDQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id B7E5F436364F;
	Mon, 28 Dec 2026 23:05:41 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Sheetal <sheetal@nvidia.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Sameer Pujar <spujar@nvidia.com>, 
 Mohan Kumar <mkumard@nvidia.com>, linux-tegra@vger.kernel.org, 
 linux-sound@vger.kernel.org
In-Reply-To: <20261217093247.3984225-1-sheetal@nvidia.com>
References: <20261217093247.3984225-1-sheetal@nvidia.com>
Subject: Re: [PATCH] ASoC: tegra: Avoid resetting an active AMX
Message-Id: <179833466737.962067.14732954829826211696.b4-ty@b4>
Date: Sun, 27 Dec 2026 01:24:27 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1097; i=broonie@kernel.org;
 h=from:subject:message-id; bh=f0BepHegg7I2djKYKvS22PUO32lhNl79tqlcoUqRc7Q=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNXrvyBiy+ySL57Mt7Z9e6yqcLV7Tt3fJ7kv2yg096Y
 8PCtnBld5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiEzoYGRatKF1pfYipVEUx
 +lTKhodfefWXcCztq4+5tXpV5LklcqcZGRbEBk5e0zwrwV3OLSvv3ZlVtn8LVpXLCjZdP2eecy+
 blRMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 17 Dec 2026 09:32:47 +0000, Sheetal wrote:
> ASoC: tegra: Avoid resetting an active AMX

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: tegra: Avoid resetting an active AMX
      https://git.kernel.org/broonie/sound/c/e5dac27c4329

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

