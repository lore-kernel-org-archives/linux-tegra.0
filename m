Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648081;
	b=bHNyVpNIyysFxvO+IjyS2NlWCLf9PgBar1VRCp8JNdHi3+k9ldWrMRKY4a0PIKnHM05L
	 BuIsPTzKsBrpncYeb43y6ZExFftz7he7F2TQEllxvhtzOZC6GIQPpt/xxxsbytU5c5UCF
	 oWFxqvFEFDtRMhgc+upmNQXvOTpaZWY0eZIjuRXqcKIDuyfHw9rvj3MCS/vd6eToTNhPI
	 i4JLECoBjIAEvKDboMvtCJSwAiyuQcq35dTPUULLQx6FKDa4wXU+4gdc+72jIQEACZHvo
	 g7poZ4rMXgBYhaa8BauSXOLORUot5fqnMgAdritc36EintJ2/ZxmI6WIZ91V/VDblqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648081;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=74cRM1WKk06Vu/QkVwgt4WTz/D5CF56n4lvynRsYVyI=;
	b=VA9O7x3u1InWuZ4OalDP4cIlEAsGA3lL6rIMjtTktJCR959gxH9Jjb8wuMaRFRYzHM2O
	 tzRV9mRJA30fOPMDHe860uXzo62rGxlFeS6nuKGjoe5E+b46y3sAstBOOamHg6+IOEAVC
	 /GM7SmWA0jjvGzh9ABHaa9CXcFrFT61eqoZ3C+rYPNGXFpVdS51FFEtacc3J4RyzjEQqP
	 vb+TqCvRDUXJgPg/Nk7NbHmGI8mno9tjC4SVYNQV709sHTh1w2Cq0VA7z/dC2WfwwAQF4
	 BTVDTn+XyqD0EzdMA7N3occjvZhMBhmsfaMKNceEgWtMacA8Blse25NaY/uyrzSw1hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrQwemA+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29188606A321;
	Mon,  7 Dec 2026 12:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrQwemA+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3E461F00A13;
	Mon,  7 Dec 2026 12:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648081;
	bh=74cRM1WKk06Vu/QkVwgt4WTz/D5CF56n4lvynRsYVyI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OrQwemA+DVyig0ylF4qJFQL7zFOuxVqYNUsqKcRH7lTYmsoOyVtEZvFLMEqGDM0uT
	 JHzFiET0MRo9bpU/ul3PjdYodpBMHy+8VK9AYkewJlxHdupUSNKgozV8mJ4p3Lz3sT
	 gz20A4Q0VcWWbwGIySCw2fbIbLji+/diUR1CMxDogMv3VtRmPzC1ZhSd0WaYIF5PRo
	 gkOtDo8Cd/mFKqKCSZcOZpLNwG4KcxwieusZ2DtBhjXubontPM6vJNXydPIZbYzSS0
	 e9jYCJzYncxsQpCEhbuFteE/mgprHd59/DASUOF+HK8x4QmviGK9sGSZ0RJAQ6f786
	 2Ct2CbSJpcYvw==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 =?utf-8?q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Sasha Levin <sashal@kernel.org>, Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-tegra@vger.kernel.org
In-Reply-To: <20261127164436.292585-1-clamor95@gmail.com>
References: <20261127164436.292585-1-clamor95@gmail.com>
Subject: Re: [PATCH v2 0/3] ASoC: tegra: Consolidate and update
 tegra_asoc_machine
Message-Id: <179641024519.164407.11738555699465575788.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:50:45 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1805; i=broonie@kernel.org;
 h=from:subject:message-id; bh=s8AICW9kN/i1A4BJhMzIQHm9qg2AAdjPXh1PeURovEk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1vQ6cTo/C3oa5rlmzS/TwnQxp57lj6Vi+Qu8Txo2H
 1upwOLSUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIm8OM/I8OLSv1eKa0peWpis
 uDDD9/Er1q8/VZ49XCk9J/l944ziWHNGhh3ezE+XWk+9dONlnrqK6iWrY++kzDc9XTSvLSzW7FD
 RKT4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 27 Nov 2026 18:44:31 +0200, Svyatoslav Ryhel wrote:
> ASoC: tegra: Consolidate and update tegra_asoc_machine
> 
> Patch set consolidates remaining wm8903, wm8962 and wm8994 partial machine
> implementations into tegra_asoc_machine which now is possible thanks to
> conversion of codecs to use unified .set_jack callback.
> 
> Second patch removes repetitive, boilerplate codec-specific initialization
> functions with similar content.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/3] ASoC: tegra: Consolidate remaining separate codec machine drivers into tegra_asoc_machine
      https://git.kernel.org/broonie/sound/c/0b0e565788c2
[2/3] ASoC: tegra: Generalize forced DAPM pin enabling via tegra_asoc_data
      https://git.kernel.org/broonie/sound/c/a13a8b2861f1
[3/3] ASoC: tegra: Reorder the codec structures and sort the machine OF match table alphabetically
      https://git.kernel.org/broonie/sound/c/19845ee62afe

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

