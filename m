Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606344;
	b=ZWElb70syewwc6f8TC+2kQfuo8e12Eq8/YYId5paN31OgAlv7QJ5Qq94XknOQieT/06X
	 nbYpYa1LgXFITSgGdgH8LuHZWSOR8dAfh538pReUDbvUiS4/stBH6V5FrneEWOCGE1EbZ
	 jiRhllDUl0a1X4HzSdIdB1krmekxo+HRzTV0jB8pevv5u1bo+X+mbw5HhkGWvqc7lz9vB
	 xqUMEAQD7y2p3o4T2BtSaEwsh+tpGM1AUoU2ZAfLjyZMlYI2wFMQHUOCZW4ue7Ztv/szp
	 hlqrAl36fUeP9u6ZmaUp53HyxoLGW1GzDLKYDyAbKvgceLmmn0du9MMK8j/BSQUTrHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aM+DKg9RUSSJUScLvCgOxzeubwySZfSUqcEGIHL74ck=;
	b=U+oHP5PdD/lb9jBSTWJdHFVPY2gtZqyMxV+IwE46r7Q9Edp+fawBvHAa5Vd+EZ+XDQm7
	 mymXxHWyWVYP9A2bFhEnbj/6BV4qoo5tGOlk3nwxJKXTcYMSjY5LW8l6srn4vmkf6DpJS
	 I5yIQMkNoX7VYEiJhxIkkX1G0HWIaw1Pfijg6R+5bfgBlG9W/nvbHxbo6EfaIj2KsPaLo
	 U8yJt9azOOdPx1eWw0rOxG3ra5Xi8IinWm9LYc+WkfucLKLiMDa6jb4G2DA3jDVssacGC
	 uW8TWWPo+pOAFdlRH9Fo/k/GAxRG1AW8ecK809UhwO7zaktc+0CFtxreBEAc+dj7F+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orXCA5Ur;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B135D606A31F;
	Mon,  7 Dec 2026 01:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orXCA5Ur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 072171F0093B;
	Mon,  7 Dec 2026 01:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796606344;
	bh=aM+DKg9RUSSJUScLvCgOxzeubwySZfSUqcEGIHL74ck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=orXCA5UrAsyYIActt/+GwP6KPB3xkTkBTI6grewxlGvESKh/wNHiXHeyxaaHvuskf
	 oWnj0mhKNwqL07UumI6kuIW08G23W8MA0Ycmij9xekopOlpSu7Yldud3x/YvG2ebuK
	 Q7vIyUB7Dir5yZe4Qp8JFCT3QfN+ee/fz2aEabHbXguJwrpvGXX6XfsxJbRazuxc2w
	 WqE1Tx1ym64y/bz4Hk6mjpdUhuOQzVc4mkgozGGaxrtXKrQjajjaRxYVbjhOw/bV+r
	 iN1yW1j9dEnrL7cKn97r/OQL1FGVI+G1g5yRnddT/2Atm9djhCkgyNvknEZ06conpJ
	 SuObSEzQMOmjw==
From: Thierry Reding <thierry.reding@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Frank Li <Frank.Li@nxp.com>,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	vkoul@kernel.org
Subject: Re: [PATCH 1/1] soc: tegra: use dmaengine_desc_set_callback()
Date: Mon,  7 Dec 2026 02:18:56 +0100
Message-ID: <20261207011858.887248-1-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261102175034.3944745-1-Frank.Li@oss.nxp.com>
References: <20261102175034.3944745-1-Frank.Li@oss.nxp.com>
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

From: Thierry Reding <treding@nvidia.com>

On Mon, 02 Nov 2026 12:50:30 -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
> 
> Replace open-coded assignments to callback and callback_param fields
> of struct dma_async_tx_descriptor with a call to the
> dmaengine_desc_set_callback() helper.
> 
> No functional change intended. Prepare make to struct
> dma_async_tx_descriptor private to the DMA engine.
> 
> [...]

Applied, thanks!

[1/1] soc: tegra: use dmaengine_desc_set_callback()
      commit: 268c78449c60

Branch: for-7.5/soc
