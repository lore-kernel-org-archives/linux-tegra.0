Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403170;
	b=uLSd5fMJ0S8qkJLEAOeqnGLhq04uPTFOaz4w/E9qRi9A6N2zQ770fvxZng23iYwgW+E8
	 5epz80+laslfd+V68faXvkLH/hfugR8RNyJUra2wf2TVJP3M+DBLq9rHMyKl3WcRF0812
	 oSnaLK00pLLlFRZ8Tcv51dqDMxxsTvgWSfsPRUbxwzyw3RMtfjEFap+ZXjXrIJSVEtpyw
	 kg9dzv1wXHIcZGsjW8VxE9JOVziVW2MwCHQni21dUxgyNe8uiaJxO9WlcerUPLG9aL6Bt
	 MXe/5dX/8sdIKoVrEoR0MbwSOplUTilWUQ30ZuScgDUFJukGGk5PN6PbqtbGCvF5JKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403170;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Wjqr+ACGIKnNrt7JK2R82kXhfiS48llWTOlULrNs0Ts=;
	b=oUsSj070zoPFKBejxDXeSwJWNSJBxgVbTSJ4JgeJgHWuLv913RyS2V04vi9uOv5/Hiyr
	 D322CllMl/QkAasA87+KjSZY7MOtU1l/VOxuTkZ8TNoAlDbVIP12SjSg7wDrXMOLhWEsZ
	 8CrvjuoV3Po+JRB+WJ13MBxJEI834lDwuIyZw0x8352oB2bOH1eXzZ/EpD3HJSSNMXM/k
	 6T9TBsDfxHm4S70w6KxC3h44E5DfFoE8+SkveuP6HzjbBEWHfKkBCL63rzezzsnfVBZL8
	 8WtNqcJjq3kMBybz62KVe1ORPfznmnvU0QWrPmqLAq5pKmHt+LLXNjMZ6ArqZS/vVwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TL/WDH2c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A52606A322;
	Fri,  4 Dec 2026 16:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TL/WDH2c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD99C1F000C2;
	Fri,  4 Dec 2026 16:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403169;
	bh=Wjqr+ACGIKnNrt7JK2R82kXhfiS48llWTOlULrNs0Ts=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TL/WDH2c5BmKUQv5rjV31XNM8dVcLyEOCu9oeZkjCt3yyVKtSgRDhLeRkkIbqVEoM
	 bUwwErTRP8WqtiiGhY/dHPZ1wMaN28jlfKRqMOKe6pSBA1nVeJemDH6kTryyV/Ti6Q
	 VVPEHyGykufh9E94/0fP0jIe8V/VozH1IKepFmu4klNt6lnJTGTIG0TCTjxQES1cFB
	 KrpIabF5rdVlbnU15p+46741h7A9lJFOpMLF9qLsQArLAFWns6w+q2c60IWT0CnP1z
	 atg0o4LfEZDWcAVPABkV9sXe+Y0eZ4IH3PhiJ1jEHaVKMwaGCPEFj0drFscQZDOHJ6
	 WjhzP/DoM1qCQ==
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
Subject: Re: [PATCH 6/6] ASoC: tegra: tegra210_ahub: Depopulate child
 devices on remove
From: Mark Brown <broonie@kernel.org>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Sameer Pujar <spujar@nvidia.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-tegra@vger.kernel.org, Wentao Liang <vulab@iscas.ac.cn>
In-Reply-To: <20261201-s2p-asoc-misc-v1-6-eda774714731@mbzuai.ac.ae>
References: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
 <20261201-s2p-asoc-misc-v1-6-eda774714731@mbzuai.ac.ae>
Date: Fri, 04 Dec 2026 16:52:43 +0000
Message-Id: <179640316316.164407.4195422119922229294.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=484; i=broonie@kernel.org;
 h=from:subject:message-id; bh=iqCdmG5DRizktkrrpOYMT4PVKEtrBMsKtXtFFQ6sQpA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKF3t/pEOFydnl0XC9ku0yTgcrxl/sKWzI5Pe84OjhNn
 jazXWl3RykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACay6ysjw7SGKSrGm43yNfJy
 bxumvtGoXM5ydnJQOUP1u3dPovNWz2b4n3nNP3610NXCEL2bL6VKPEumNUu9/qn2Uzdx73Z2g7l
 7OQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> tegra_ahub_probe() creates the AHUB child devices with
> of_platform_populate(), but tegra_ahub_remove() only disables runtime
> PM. The children stay registered and bound to their drivers after the
> AHUB driver is unbound. They also keep using the AHUB as their parent
> while its runtime PM is disabled, and a later probe of the AHUB does
> not create them again.

This doesn't apply against current code, please check and resend.

-- 
Mark Brown <broonie@kernel.org>
