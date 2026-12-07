Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605589;
	b=JgyLyx7UccTSdJWf4wwkTLyuvHwEzNX6dv1fjauCn8nbI/LDg5Kr6qFd6tzPwqv3iLq+
	 PrQmqPmjSJQeZCtAOIiG+HOBECGaOOlXGq+6oVOe+K7s9SaiT8yQ9SVKQS7p+BI+jtO6P
	 nj9kLC5c6XKqHgNN1PyznAi25dY0R5FGJd7aVf31dW5jVVrbbOWNvVTFvWjsf9Qhr00OW
	 65U8Gx5ydx67rriZElJK7PSwNoT20aNfAJ9w402sxsoNVu8G+t1VWefM5Tg7LcIQrtPaM
	 IBDIc0owdZLPhlFuVqQsXRJ4uQDWcApmgZ+2WiRU2KIfU44rgU0ABBiYT0EP1DpOD0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605589;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A+//U8usByaWYxye2tY64A4D32kqXjlQt8sT7M1BH4s=;
	b=kpWJud+VB7pH5fTdZvlzJZa1fPLp55vNoN5VuS/Qvj85SDSsxQc++vdMngSQd+Ut+NoL
	 h0x4eCA2vpANvgJYY7qByif5cRrwTbG3rBXZGyOtHGqettL2KF8nMaIlTu3XrL7iFeXXt
	 H0remdIFJWdAEEaWVVqDJbgkSeKbeQnJV6dy/js40AHi3+EQBo3IHVzfPHYzEpGCZbb45
	 qKoBB9zYrWy4fY1VBl+08C0eWDpUY6InsV405/eSuJVIhA4759lUMS6nMg0xOR5hdoBp+
	 I2T+nlsludi4dVaeV7z7VKoP1CiFlHy/JbtcSCskveGGoEB6MoS0eKf79DWw7EfBd4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mp7HX09+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F323606A31F;
	Mon,  7 Dec 2026 01:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mp7HX09+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5868E1F00A07;
	Mon,  7 Dec 2026 01:06:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796605588;
	bh=A+//U8usByaWYxye2tY64A4D32kqXjlQt8sT7M1BH4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mp7HX09+oPTnZCwTxeqEsvejDMB224Tvc2a/gzVLEgytBJZU5Dl8hpr/kDKTVagk+
	 Rgoti9CBbuW5IW9Pfa9LD9wESNxexMzjfdm4FF3rYpORtg5fyqc6yzIOowXAENRdfV
	 I2LeSWoUdFHLCkmpq4AQ9Ab8kFwD3J9A2L+WoXvAx+boS0n0nwTtp1NnGXXtYKUcfj
	 9RyNxDL16VmAM4o7H2Nb0nbafubNWURWPeBpbnMaFjEmA3lxktM68+loOe9QTBCqxI
	 q5HlwVo2xWAY9+O34vGN96vqkh0BgdaJAyVZpHzH3pnQ584nnsxyfDjuw/twikNNuV
	 MUwC+O+dUjYbA==
From: Thierry Reding <thierry.reding@kernel.org>
To: Waiman Long <longman@redhat.com>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	jberring@redhat.com
Subject: Re: [PATCH] firmware: tegra: bpmp: Make atomic_tx_lock a raw_spinlock
Date: Mon,  7 Dec 2026 02:06:18 +0100
Message-ID: <20261207010623.877028-1-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20260504163448.1063474-1-longman@redhat.com>
References: <20260504163448.1063474-1-longman@redhat.com>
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

Applied, thanks!

[1/1] firmware: tegra: bpmp: Make atomic_tx_lock a raw_spinlock
      commit: cf747c0738cf

Branch: for-7.5/firmware
