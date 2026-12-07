Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606347;
	b=MsQ+mZw1gLSur5dCbWLXvDdyGBeQXYSRAQ0L5/o3znNpmQFAs5g88uNb/BtBXed3Jh9L
	 fjLav2piDapWQDeMp8vmHlctVianc7wxizvKZmiIG4ASL/wwHAUVkXTy5r9lusJ0NhDjY
	 kGfUEzxSc3pcuBNJo8I5fvjUW5KGUKLpaDcKQetRoQzB0kJQ9QucCK8Xl1XqMw8hX9YdF
	 mFtCgzoXvElm+PzcOEizHKmCNmFM+XbbcMZUXYLIkp8XxL+lKYLm/rPPfaVjwciANt68U
	 rZGbDpJ4w8+QB34u0BLqYW9LATom9qxj8osMrvBBThONZoopMx5WmoqShGuCpa9dCxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E4v5pMbnGSY5XuB04iKbQ7Rbo64k4xPB2msaggCTQkM=;
	b=AkyL4x6EFbwAN8FUX3YPQbBq6Exz26+n79v0dT17CVhkLBduLgvHtExO3La7pJ619EEB
	 o8PAMvZVJGpiecqqIGhjsKf+q2k4TsKYY8mIloR9Vhu6+qdzS6j4yD1kbdRZ9MZbQRwZU
	 WLFPFEVCtqx6MOuT1s60tyIBr6sAex0c6VM9895pzkmhlWzMh6tc+MtXV4FV0Eb7izcss
	 p+JJVKmhJ5LRFvZ8BM4dHUCG0cXpqzY24kv5KJ5p3/AbZn7NM7GxzCvJ3kXPuot6xvGHk
	 QjNH4v+h5PgpOf+RiUUkDk6fTwMsinauunKiETNkkH16lzP6E7tFHEos0/ApJMYjzcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kA0KrMsS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B900606A680;
	Mon,  7 Dec 2026 01:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kA0KrMsS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C05511F00A11;
	Mon,  7 Dec 2026 01:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796606347;
	bh=E4v5pMbnGSY5XuB04iKbQ7Rbo64k4xPB2msaggCTQkM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kA0KrMsSOFlCWJqW+pWSVWGJ4dqoztkKeJK3RMVjqyyrmy9Yo2MAHQp45tPYt9FB8
	 gSY6eLtWgu6Azu5bLnkshfsR5R1I7mkFdnQmLewCsidDHeKZ3K6Ot0X0TrPK4O54Qk
	 nxwZqW2O4IpY8FOS2g5NzRpgQJel6eErJq5A40LY/Y3u8bOWfz1ETt4KFKBcnklaaL
	 G4FuOf9NObHq+RK5+ZO3deQzzrH1etfsAwrjfLeFBon27o6bOZKjGUimtcMfvj42BR
	 5+JDlFWmD8NC75eP7zXyzsyer/kVspC4K0Fqsl55XFiAoONVUdfTeOeVE9qY7giaTg
	 q7Gv/tEu5Lugg==
From: Thierry Reding <thierry.reding@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Frank Li <Frank.Li@nxp.com>,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	vkoul@kernel.org
Subject: Re: [PATCH 1/1] soc: fuse-tegra20: replace chan->device->dev with dmaengine_get_provider_device()
Date: Mon,  7 Dec 2026 02:18:57 +0100
Message-ID: <20261207011858.887248-2-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261103215701.1818638-1-Frank.Li@oss.nxp.com>
References: <20261103215701.1818638-1-Frank.Li@oss.nxp.com>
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

On Tue, 03 Nov 2026 16:56:57 -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
> 
> Use the dmaengine_get_provider_device() API instead of directly
> accessing chan->device->dev to get the DMA provider device.
> 
> No functional change. Prepare make to struct dma_device private to the DMA
> engine.
> 
> [...]

Applied, thanks!

[1/1] soc: fuse-tegra20: replace chan->device->dev with dmaengine_get_provider_device()
      commit: 2634720d330d

Branch: for-7.5/soc
