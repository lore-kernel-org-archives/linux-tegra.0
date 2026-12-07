Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608576;
	b=ssRKxSmueWYF2x/nO+Brya1Y/5sob4z12F3DcRI18wk21zUHgsOZO3MEOodNUyU1j+3i
	 XN0iu4LfUy4l9L4h+OxBL5suCYQwwQIqfU5nqazb+nQxA5UUFkGbi9B5iw9krUSLfrajw
	 E4tNbSo1bKSG4YiuFbrLrpIcYNKzBf2oyoGrYRyv5XqezIWni+ZHUUI+kS0DOVE5Fz8uS
	 d+nbXTtX6CnXseSYdn3GVkHm6orkMT1CVQCB5coAQsQIA5Nqm5DNbGLOa3JdFdSAYefwK
	 olu8Hszgi2q9QDoHWP5OeS6p6qpjnIhfvLA5OZDUAgnv7Pi2vM+Q01z6H/CUm45wlTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608576;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QcnQ3D6jDq+lgkw8JTfcIRDQP0loI8i39TKG65E0VTk=;
	b=YQ5TflyHPazr5Ozxr4CpPDOfF7fXT+bHbqRKh63BJPlrZtvcZHrYJ2CMMYMSkIfjaELO
	 wTglhHYWCN0Gr92WsAcLdQhEjeMwVbs9Wzmy1T8b9qow5mOeF+KwWpNwLX4wdRuDPy/71
	 NXFSv4VSDDM1q6EBExWU1pHAmeAdqyTSLl4lUJXYKoI03fdMFrPNc57yNCMo3Gki+zh33
	 Hfw3a89lJqGueAir/KNsnG10E10bciH32El1sdI2IkIieBIqcEWtx6MA1ZCtSZcaBqgsg
	 pexv9o9H6lM8Ke0Dm51diTJyj9i346/9/mPiFpZqkC/aT3QdeSKmCIi3cV6k874FwBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzG8mteh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B68A606A31F
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 01:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzG8mteh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9B3C1F00936;
	Mon,  7 Dec 2026 01:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796608576;
	bh=QcnQ3D6jDq+lgkw8JTfcIRDQP0loI8i39TKG65E0VTk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=LzG8mtehmF5+yQlm45EL/jQ1ATEWolWAbX1SXXDAeqEpNkcqf66YgEUy7Zm0PC9ex
	 foFdTMOgxvyMpbUac6IkZ8q9MISRKqIGNFL7NPY3ytgIkCXZJpcd+ML77dcrgnyEAh
	 BMNpZUN1WgpWw05Y4Ijsu7t0I6uiKyMzRyhHqQQVNAMboQZa93SosZOhT2l8vbqBgu
	 SQ/oK8RFx6nwn1qVv6RngGf4dC/0N6RMP9s2sTssH9ouht0DuniVkmuDt/VOumDiec
	 ZukHcEitNRfZTiYR9FDiZDU8U1sC0ppGWvwtV0IWiTeYF68L7vKABXqhzhwyScVI6d
	 /nwknUmaTyYgA==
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
Subject: Re: [PATCH 2/3] soc/tegra: fuse: Clean up nvmem lookups on probe
 failure
From: Thierry Reding <thierry.reding@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, linux-tegra@vger.kernel.org, 
 Kartik Rajput <kkartik@nvidia.com>, Arnd Bergmann <arnd@arndb.de>
In-Reply-To: <20261126063057.3245315-3-jiangtianfeng@linux.alibaba.com>
References: <20261126063057.3245315-1-jiangtianfeng@linux.alibaba.com>
 <20261126063057.3245315-3-jiangtianfeng@linux.alibaba.com>
Date: Mon, 07 Dec 2026 02:55:59 +0100
Message-Id: <179660855921.311732.2333986785791418409.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1283; i=treding@nvidia.com;
 h=from:subject:message-id; bh=ot/3JnmNydwxBe3IJM136+HP79xpvpDq7Fd6w2dMlGk=;
 b=owEBbQKS/ZANAwAKAd0jrNd/PrOhAcsmYgBrFhI6TXXZtDUoFwHGOKcScc8AyzGvMhOy+LsO2
 SR+/NsCD5CJAjMEAAEKAB0WIQSI6sMIAUnM98CNyJ/dI6zXfz6zoQUCaxYSOgAKCRDdI6zXfz6z
 ob3PD/9TmpsvGkieQZTwCEUf5Uq7hIvHu+71/jrx9jnGCZN8f5pF7y/p1WsS17rXb9Ats9zy7sq
 Wk/xUi9sQFTLYOuca/c3/IlvrSzM63P+JVKpQk5bef8L1V2ZKYFDB0o+Xu4Kcbx4NyJ7hAaYRla
 XjdTLuPjIs2juAZGATgXsOzUsqWBuHSt2A79UqsqjQdwlGeUuqFjmvYlIwRHZiyAUShh2xHbLee
 3Bf7kW5+TtBcxOmX4vFxnkhJiMFZ/MB8g2IV/ewamnjptbeEW/hSoUlfrbYYS4L4bmNV88WGQi+
 6KZ0RtSDqAfzbcJnmXmglpjhCwK/04BJL6pKna9g5UG84wj3Nhy2oyWllQBnZtCIq7+NyjMnTZl
 vX+QzbJpdEMhXQxNbe3U0yOch6ebR/QZAxctFWKB0N51ZdAtRMgxMaGBWr/fkUJ9ZLDFkRPG30p
 QYeGDfAd2fipLXmSfCZmKiAyCUrXa6cJpuaWwdnmanmb413cdbrFKr8RMBSJpNzyVl8zFkr7Qcz
 bL2VWo9P/d+f2MqbquYskFIMB1NBAA4+3o2p7iC4zYfd1cLw+Mmvj162lr1+gCq5C/tiCmF62ts
 /Ct5Q5SK8MP4W6rOGqhz/JGkigzFosiwGp/4cmVBYyblR037GblpBSwbWy+RGngC4CJX4WQepUE
 IhEbMscFYtYIO8g==
X-Developer-Key: i=treding@nvidia.com; a=openpgp;
 fpr=88EAC3080149CCF7C08DC89FDD23ACD77F3EB3A1

> Lookup registration in the common probe path can be followed by a probe
> failure, leaving the entries on the global lookup list. A subsequent probe
> allocates a new array and overwrites fuse->lookups, leaking the old array
> and adding duplicate entries on every retry.
> 
> Add a devres cleanup that removes the entries and frees the array. Using
> devm_add_action_or_reset() also cleans up correctly if registering the
> cleanup action itself fails.
> 
> The issue was identified by Kitta automated review. Qoder AI coding
> assistant was used to analyze the problem and draft this fix and changelog.
> 
> Fixes: 8a3571618c2e ("soc/tegra: fuse: Register nvmem lookups at probe")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

This is another one of those that, quite frankly, isn't relevant. If any
of the operations (mostly reset) after this fail, it means that there's
something really wrong with the clock and reset (CAR) controller or BPMP
and in that case the same problem is going to prevent everything else
from working, because they are just that crucial. Chances are that if
the BPMP or CAR don't work you won't even get to this, so adding this
cleanup just for the sake of it isn't worth it, in my opinion.

Thierry

-- 

