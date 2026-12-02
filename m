Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233220;
	b=U9qAPLu4fRsOR0/Zno4JbCvnZObDP2oIpFAdZTOr7g6v2/fy1bcF1iXDN1lbB4K8yCIG
	 wT4b4yM5G7tzq2i1QPDI3IbdlATjBJha68o64je338/Hhmg85tzwPaSZ/VjjYLPH+Bt8G
	 wv3VldLkhXsc+bJkJytN7y8jLMiAhUVGNh/69UfNxS1OT7KeILd3uOmDY+gJjGmu2TeeY
	 iuFTQ7SkYPchOlnmgqKJChSHQeRiM2cByGBj7KkLr6ZupBlSH8fALrC/Nw3UEkOtn6UGb
	 6vm8oXFfO6Y+QFVGSwotMmaQfFGzvutcoLbvPXj+93FyTvIMx39bXqtlyKaWRZqZdgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233220;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=smp7i7lPk7kFsx9aim33+zScfWG4XBXQK/E4qge+3d8=;
	b=2qBfZWUo4JbgZOMMeOkZ4v613aiX5P5ny8cV0u+jspmE90Mkd81k83+LIP3AjkbLbGLj
	 Au2lmClRQma4UlqeBPCnUI04bFcIqUV4AZQsgAUMpA1RiWtfLJVor7Dn2PzU7ABJJNrdw
	 d/V+lHvdyrtKY8DagfeusyiKvQGWrllmCPbTiEnSe298MHf3pGirE8+GbsphXDBV7aj0N
	 waAYNsphyr/+nDDp2k+w9Qy+A8NJlzjy81DxYh25kFIIyOp4fjRIDfPqbPWJIvmyPnMGQ
	 GSBr5gEcQa0n/cXqzLasEq+vmAs6zXyMLvFXQ81GgqxCLVK6Qhnkm+01wvR2c3IHNdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHStV8nx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C56606A32D;
	Wed,  2 Dec 2026 17:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHStV8nx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB9F1F00893;
	Wed,  2 Dec 2026 17:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233220;
	bh=smp7i7lPk7kFsx9aim33+zScfWG4XBXQK/E4qge+3d8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PHStV8nx9FQ1tlt+pukeUyvAkEY7YS0BmWpoeFUrK5iy6S76mF0S/h5Ctdyl3QN33
	 +NpniYOWx0KtkAdOGgpKMH9VDqjBesDsbng4igYzAE4gPTzhsC+o+ZidVlx3CzmqY2
	 sCoF8lOsS/uabnHsCyJmABpfFbHunVelGFeOJ8sX3daVXezbfRs4yL+SkL/0Odbfjp
	 SwIRL71Pv77KIw7oYUYENxnXYyePAwaOYTF4VvJ4m6IhCEUwGGBypFHxy0MoYk7QkQ
	 YcScGo3F/Y3h+VEhuG4+W0UaMzxxVjx5XPf3UncB9aKzV8iNVw4zIEB1Y/yj8JAPwk
	 lWg0vKLlS82MQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 39A393553AF4;
	Wed, 02 Dec 2026 17:40:17 +0000 (GMT)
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
Subject: Re: [RFC PATCH v2 2/3] ASoC: tegra: Initialise PCM hardware limits
 at boot for page size
From: Mark Brown <broonie@kernel.org>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-kernel@vger.kernel.org, Ryan Roberts <ryan.roberts@arm.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, linux-sound@vger.kernel.org, 
 linux-tegra@vger.kernel.org
In-Reply-To: <20261202031733.1704898-3-ericcurtin17@gmail.com>
References: <20261202031733.1704898-1-ericcurtin17@gmail.com>
 <20261202031733.1704898-3-ericcurtin17@gmail.com>
Date: Wed, 02 Dec 2026 17:40:09 +0000
Message-Id: <179623320980.888730.2440836235200116191.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1578; i=broonie@kernel.org;
 h=from:subject:message-id; bh=6WzXCYgsAaS8aTfh4smnyfnz8wTao8aVwarZLdvKkaI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFwn99V4nmuhsVXtNuHF0SK8cYcjb85HpxG2W1iylv+
 V0W7m/vKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwERaChkZeqqbjZ+ae84+YVf0
 fcYhgzXnyxOyxPYl8G152n2qSSxyDyPDc5lOn16WX5VfA8+vvNas9VD0/5m2Y385Zt377XWhPeY
 DDwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> tegra_pcm_hardware and tegra_dmaengine_pcm_config use PAGE_SIZE in their
> initialisers, which is not a constant expression with arm64 boot-time
> page size selection.
> 
> Define both with DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(), which keeps a
> normal const initialiser for a fixed page size and otherwise fills them
> in once the page size is known at boot.

It would be easier to submit stuff like this once that macro is
available...

> -static const struct snd_pcm_hardware tegra_pcm_hardware = {
> +static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
> +						tegra_pcm_hardware, {
>  	.info			= SNDRV_PCM_INFO_MMAP |
>  				  SNDRV_PCM_INFO_MMAP_VALID |
>  				  SNDRV_PCM_INFO_INTERLEAVED,
> @@ -34,13 +35,14 @@ static const struct snd_pcm_hardware tegra_pcm_hardware = {
>  	.periods_max		= 8,
>  	.buffer_bytes_max	= PAGE_SIZE * 8,
>  	.fifo_size		= 4,
> -};
> +});

> -static const struct snd_dmaengine_pcm_config tegra_dmaengine_pcm_config = {
> +static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_dmaengine_pcm_config,
> +						tegra_dmaengine_pcm_config, {
>  	.pcm_hardware = &tegra_pcm_hardware,
>  	.prepare_slave_config = snd_dmaengine_pcm_prepare_slave_config,
>  	.prealloc_buffer_size = PAGE_SIZE * 8,
> -};
> +});

Especially for the preallocted buffer why doees it make sense to scale
this with page size, is a system with 64k pages really more likely to
play 8 times more audio?  It'd be good to check if the hardware is
influenced by the MMU configuration here.

-- 
Mark Brown <broonie@kernel.org>
