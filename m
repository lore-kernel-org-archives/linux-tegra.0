Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063363;
	b=dq3tYHTXZtrFEKjI2RyZDZhtOGtUtCAiJHqYPiMMNsGvKKJSMttAWyBQng60NgGx4hGb
	 mQgYSWumPbLQm11wPy05nLIjC8KR813Lcx4aJFYl8jhm0U7AKfP386BAD86OTdcs02fFd
	 xWO9cDY2zoJJ28f6PWh2pjvPnswxHmkgHj9GgWvoBO7gBxn+LifYJOrlSodFLOxjrev4l
	 V3mr3D6yUkqa0nhi2qSgpTEpSVwuA/7BKJ3q0LsK16UEcgaTeGO93bcrWVF+hhHvuwBsA
	 fpVY54qAOtWyVsyGHVlUEJ/tXSLahRnG1gzkq1Jlr8uFGF/sNLu0FdApXkzuayIwykA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063363;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=26RMNzlNVJlueqzQdDoznyhiq4XkPXoJf/8O/bvm2RI=;
	b=rGbIDo8PHtw2csuSYzSd8ff1q4tGNsAauzNiRY5Aw3xeOrX2eYk+PgCCc3tsCQL8Ndss
	 6C3dslQnxmiEmYViTeeGQcsxPGg9/A6VrJTVvoBSs5k6yeGH4HZC908QQVt1NFj25odRf
	 +SUd7/FHHBNmofbJJrljeKykuaMTnq/tlvcuXgfFDUOuqyc3V0gSVgqdrdisaPSZWMU3h
	 /3linGequOHOhUOwGOaCP755hZRKstwzRUjPY1ncRDKNKt92l0KfyefXLYVRgClJzXRPF
	 zg8uX3izRz8Ky5XlYE8E5RqhDnScFCE6MC/G+NbMmE/4K45wkO1cNFp1/izNVVoU65w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw32jZa0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C435D606A331;
	Mon, 30 Nov 2026 18:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw32jZa0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DC111F00898;
	Mon, 30 Nov 2026 18:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796063363;
	bh=26RMNzlNVJlueqzQdDoznyhiq4XkPXoJf/8O/bvm2RI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Pw32jZa0W8nPAcfl2uTPSOVL4nqFHSVdYdPm9BVsqaGDw841PWm3CpHeGQbJazhuU
	 5Qs5yo87ImmGHUZXvKPKw81xoVyEyEao280u2MUr+5RL0ehtsNDy2G2zPAYypMzHGb
	 My5qMKnRVYaan35iEi8kn22MV0JgaHxQQ1C7jjxR0imwf60eveIrTU8K+jLusgTyoL
	 cS6aDlSgh6je9GkvgTYCzWESWCeoDpS1FEhVzGexX0OlUPRx9IJaGD11RFWf+VOAGW
	 ZC0KoVB+k4PA8gMWRTEflf1YGBs7dCOK9M3s2bOzDlD3s+XTfcLl1h0EpPw/pDNAbW
	 iVPL3QZkXLplg==
From: Brian Masney <masneyb@kernel.org>
To: Prashant Gaikwad <pgaikwad@nvidia.com>, Stephen Boyd <sboyd@kernel.org>, 
 Karl Mehltretter <kmehltretter@gmail.com>
Cc: Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Thierry Reding <treding@nvidia.com>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, linux-clk@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261128100809.97430-1-kmehltretter@gmail.com>
References: <20261128100809.97430-1-kmehltretter@gmail.com>
Subject: Re: [PATCH v2] clk: tegra: Fix Tegra210 IQC2 clock lookup
Message-Id: <179606335216.330087.1880026771987055873.b4-ty@b4>
Date: Mon, 30 Nov 2026 13:29:12 -0500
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
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=292; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=LYC01qxoFDssia0nitCP1a5hIqdmgaFcg++MXgKQNLY=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ5D1Qddk4uqtoSPvXUeQ8NtsWynxcv1f/0M856vStz0
 fw4wb3bOkpZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZiIzUZGhlOn1ijusT2++IRV
 1bZ5U9tjEmfovtzalvY9Sf+dilKRQhUjQ3Mwd5nFidk2i0tv3Dytdlh0wbL/9QyxxVm3xP++EbZ
 r5AEA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Sat, 28 Nov 2026 11:08:09 +0100, Karl Mehltretter wrote:
> clk: tegra: Fix Tegra210 IQC2 clock lookup

Applied, thanks!

[1/1] clk: tegra: Fix Tegra210 IQC2 clock lookup
      commit: eb2cf125819e748d401f062100b07a3307a1eddd

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

