Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021490;
	b=Z0aoDNDDxSJ6XiMvBLqQ0fyd/CO7M2yJAtLTj/74Hur6lxKNx+fwC0+lkVUvs0SLApRb
	 UZa72LylKZzH0CQMmUUzZIIwJoTheq3LJCD4EyF3bNIfDyOIBWtP+PU0N3rQtTW7bgplR
	 aYOaSoh9G1TlZLsxLNm0pC0ao/L8VA9enPiXweqNVor8krF16Mcbbu4M72N7vx8X6V6dI
	 f5qTJMrVUz1K2hu5a7FXqQ/2qfkcF6y8tQ9kVdGhJqqleiEPh61VRP2GwIIWeuAcuBIWu
	 jl9+G3cDHrT9n7sWz+I0+xx6glfQSSN8s7BJT3wWliKO0i8uETFA/H3lxey8cAUgcjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kzvwHjHhHa8xuRWUJK1ex2bQZCihMWhJFuIZlKTZw6A=;
	b=qIignGVwSwJyThwafB3eMms54eQ8AnJM4E4Xm2qwmUs/zsFfam902vSFNW2q2mnknS/l
	 iOpCWvf0fdF3SEcQzfzFkwMOjwOHbxGJf4ukF0pYTTYuloNC0tA78qLdPWi9KSxEqv/tu
	 II4sFpgqmwOqaefXcpKecn66DAi6Xm3p67fEISjJCrMLG+QcG/RDvMUjmarDk+L6fdfcq
	 CAkoUrDYaKrdXZ7WsFCXmCZKliNRhhbmK81mjSchzOVMO+2wTh/Q+E4ty5WEJ60tFDdlv
	 kpe/pcUwF3wHlJ29bjRp0DSB0C+AOyhaIfHhVCzFUzRygMju5EypIjQPOsqNn+ky0+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4Z48pya;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5673F606A31A
	for <linux-tegra@vger.kernel.org>; Wed, 23 Dec 2026 10:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4Z48pya
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E321B1F000D9;
	Wed, 23 Dec 2026 10:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021490;
	bh=kzvwHjHhHa8xuRWUJK1ex2bQZCihMWhJFuIZlKTZw6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g4Z48pyaUiMjqvuUQj/oYPX4723NL03OS5D/A74e8kLi1dR6zZLsT4ORS5/Rl5Fgy
	 IXIMWNA0V20jcJDAyLZU6g2B6VudD7lUaUMG3W4Py0Y/Duziqo5fNCblsowbA+7fPk
	 RD+CHmTVXwzNzmOxjlEv4hka39onE8iGGQ7B5ecMLyKUQSKVIk0YTkOA8YSF27EHog
	 KxlJWoMZOwK6Hrg3kjMfJQhy7zJT7KY9boNX6gIFAn12GcUOZiyqot7jygRiNbdUFb
	 PZY0y7bDbXGoFlUCBLqKewm1DG3XuDjTkS8CRT3tdycj4XybbE4bOt9+Y7DYyBu0e0
	 p2eB7mDQ7wMpg==
Message-ID: <sashiko-outbox-285917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] iommu/iova: Remove the iova_pfn() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vishnu Reddy" <busanna.reddy@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261223-remove_iova_pfn_helper-v1-1-86ba615ee43e@oss.qualcomm.com>
References: <20261223-remove_iova_pfn_helper-v1-1-86ba615ee43e@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 10:24:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iommu/dma: stale iova_pfn() reference in iova_reserve_range()
  comment
--

commit 13ffb96375005d04a4ffb8edf1fdb571c867f22d
Author: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

iommu/iova: Remove the iova_pfn() helper

This commit removes the iova_pfn() inline helper from include/linux/iova.h
and replaces its callers with direct right shifts by iova_shift().

Link: https://lore.kernel.org/all/axLKody1BAlHudmx@willie-the-truck/

[ ... ]

> diff --git a/include/linux/iova.h b/include/linux/iova.h
> index d2c4fd923efab..c06531b7213f2 100644
> --- a/include/linux/iova.h
> +++ b/include/linux/iova.h
> @@ -75,11 +75,6 @@ static inline dma_addr_t iova_dma_addr(struct iova_dom=
ain *iovad, struct iova *i
>  	return (dma_addr_t)iova->pfn_lo << iova_shift(iovad);
>  }
> =20
> -static inline unsigned long iova_pfn(struct iova_domain *iovad, dma_addr=
_t iova)
> -{
> -	return iova >> iova_shift(iovad);
> -}
> -
>  #if IS_REACHABLE(CONFIG_IOMMU_IOVA)
>  int iova_cache_get(void);
>  void iova_cache_put(void);

[Severity: Low]
Should the comment above iova_reserve_range() in drivers/iommu/dma-iommu.c
also be updated now that iova_pfn() is removed?  It still says "iova_pfn()
would truncate the range", which refers to a helper that no longer exists.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-remove_iov=
a_pfn_helper-v1-1-86ba615ee43e@oss.qualcomm.com?part=3D1
