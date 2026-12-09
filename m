Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834913;
	b=CBKgbowQMiyI7wV+QDCm6rmQ1ko6f3Vlrz3hTV5RhlVAqQaBTyr4nIWGf6e/Pb1M5ruD
	 ybG0dfl9BNLx0T/evlYzMmuP+By33VNeswEmJcie4FXKxvn3nb7/XImY+vQdKIC2llqK/
	 f+Zjl6lIIBI2o9XK4tTfJ9nOjpvero0iCr8X3FFblEGxfI3j6cTQ98kD/aQSsDeV5ymhX
	 L/bEgDfEt4JqUFeRez+LXJqCZ37h1NjWN7Aput6BPca7kIzXXBtMVAO3C1NiKaJG40ir8
	 6ZKKqzivoWlfzcXu2Hq/CNKU4psS9Qd9TEOuqhf3yaFlUvdimOub2Vv+D4obcgNZ2Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834913;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=F+EbJNeXdy44+AqdAOqxS00ZFDxWa2CXYejz+PM5GAg=;
	b=bLTVsgtg+nmBn/zzr0IUcmWQ/Rp5LO/OUQjxK72TjLDU7A/0e8ibJNAMbcaWxlm2vAFg
	 IZxdg5I7kSZ68FnKAcH4MhDnuDbZhtgt21f4VuOFO8EvxiDgoTniB0GlTT072+qTkidRI
	 gw/5xxD0bSD9E8i9Sm7W1ch/EehgqksboS1F5pCgRP/G1e37gbJ/Db2RVxrkHFoMOEEld
	 9bdmCZLPMH8G7aRGp/tFEwmkzxNs8V/DK21Lv5RQc3GoUajeDAJ+wYXtQpeTrrJ99gkVA
	 krndjvJg36DzK+cZ4A2Mn2szb7Y1o6ha2ulsLcoynaYHsRztVmw2dBksczZCcXzgDlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mo9j1gAw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475E7606A31D;
	Wed,  9 Dec 2026 16:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mo9j1gAw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D2971F0092B;
	Wed,  9 Dec 2026 16:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834913;
	bh=F+EbJNeXdy44+AqdAOqxS00ZFDxWa2CXYejz+PM5GAg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Mo9j1gAwbIPYgblqV+NHamjTmu+g8xcO/5VgSWsLRRTjVhZAENcuv25JwoLXAqGyU
	 /tzEyfLBNarw7DRCK13wRAcTib67yiu4mNg0oyNAi2QBonsiqzBy/clrqVGt88FPtM
	 6Zgx4VgD630Rnl23SntIg5Kykb+3ZqtCmag422UG5FAxF9mzdvkfiVTJoJJ+lCdTRB
	 BTYE/0+1khJ+tQhOmFKKDexAnScy+EpfJtdi0HLcMQTeaxtYToOZ6cMfaBQRXktrHg
	 bQHptJLcQ408B8XwjXOC66koUHtqlELjiOrDN7r3lIl6d3yRNV1U6iYXdw4ghUIWKi
	 7XDZKUigSnd5Q==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Hans Verkuil <hverkuil@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, 
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Artur Kowalski <arturkow2000@gmail.com>
Cc: mfd@lists.linux.dev, linux-tegra@vger.kernel.org, 
 Thierry Reding <treding@nvidia.com>, linux-media@vger.kernel.org, 
 clamor95@gmail.com
In-Reply-To: <20261128-t20-soft-reset-v1-1-0db458c5996b@gmail.com>
References: <20261128-t20-soft-reset-v1-1-0db458c5996b@gmail.com>
Subject: Re: (subset) [PATCH 1/4] mfd: tps6586x: Leave warm and soft
 restarts to other handlers
Message-Id: <179683490870.96709.12656815223578209941.b4-ty@b4>
Date: Wed, 09 Dec 2026 16:48:28 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Sat, 28 Nov 2026 16:34:57 +0100, Artur Kowalski wrote:
> The restart handler resets the PMIC, which power cycles the whole
> system, including RAM, so a ramoops/pstore log of a crash doesn't
> survive the restart. Its priority is above that of the Tegra PMC
> restart handler, which resets the SoC and keeps the RAM contents, so the
> PMIC handler is always used.
> 
> Let the reboot mode select between them: return without resetting the
> PMIC for warm and soft restarts, so the next handler performs them.
> Cold restarts, the default, keep using the PMIC.
> 
> [...]

Applied, thanks!

[1/4] mfd: tps6586x: Leave warm and soft restarts to other handlers
      https://git.kernel.org/lee/mfd/c/05940604fdbc

--
Lee Jones [李琼斯]

