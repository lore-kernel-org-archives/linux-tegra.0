Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908656;
	b=5HnqruTsaokCr7RAj7n6wC3ZXD5YdCBlUBjSFR0i+HHiuj8W/YXywRnM6hpzahLfR2U7
	 rXL5qtBQgf9xdKtwtfVi6UgPYtmX6KVAfRfOx3DU4Tb+SBuw/wlwLKIRQIfXthTUVW6xs
	 2ajC8uYHg97nLr5KUbqKRjwewnlJ2/f6dCwPC/7Mh8lntz+LbPiyIhWMAuMHeBmgY6pKc
	 mzbsE6k/ia7UHtyPKtmO9Y7QX7CmhTcBeht4wioE6s7wlu8Tazds2sLRKRPoF0UymBVEi
	 2biwv70MgMbnw4aGAFylGFqu48OOcyZYYKhFyKxW/SDn1qe1SOcrbaqGgPBW5Ml+3cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908656;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=j8oEjyN1Biz0AE5gqk77ubUOdVdagJ2ZREtEliSo1ms=;
	b=i64w8x+d/oS3G64k0bc0o2unkRJ97CcDHdNZlO02I54RRmkPI5La0jPSi8PeWzcTrbhu
	 bQgFPsiGYNxCW0VFz2DKK0ZA2+4E06+mOoagMiSHgyzJmQlV4vgXAhzfWXzcE/wo6xrvT
	 2ludXHUWZ1qmgXQhnTkTUQ56qKnzGT/PMZw7to5pxTBCvkaClmKthcyofrYq+ZiUy6xf1
	 R3njfBqYrThNMAYK5FghnAWbcnl8LeLYzYFhaUMeTKDGo+pPHQXp5bb6yU9ntYABvTOpZ
	 NieXCgPkcaO9XS5UUjTJDT9KTB1+3VwbB3gUIYH2tJBxliQJVfcMeiT1iE1lUTrYi3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpPMH03Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8601F606A31D
	for <linux-tegra@vger.kernel.org>; Thu, 10 Dec 2026 13:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpPMH03Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8471F00A11
	for <linux-tegra@vger.kernel.org>; Thu, 10 Dec 2026 13:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908656;
	bh=j8oEjyN1Biz0AE5gqk77ubUOdVdagJ2ZREtEliSo1ms=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OpPMH03ZArjmlJp1E0/F8sERpxDna6XFnRYRLPGeuk/TaBuTS4R5kx5meX4cim8Zu
	 bEY7bkVKv0ikC2CAg7YDGndJcL5VCR9PmRBr+lk7DDrstDP6nFj1WV2S2iyqrq4+bm
	 zyM+yRcRlqLccVc+plEt5nAOUQ06mX9xLqmS4lB0wyShSMStNa304pZv1nL+C9K/Kb
	 woRgnWu9fVTthQOWFQlLClxE1V9p/+7mcOPrn4bSRm9AvPOFClGetoRHx9dFRDLmCa
	 x+G88hs5kPpc0t36KCzl5K3GA0nnki30mAnq77OxijbGC2DSPs/4bVodrKuB2MEzZt
	 9vUGFwk9TvQTQ==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso18121651fa.0
        for <linux-tegra@vger.kernel.org>; Thu, 10 Dec 2026 05:17:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHIl8vvM8NulV1YvuxL93KHbr4bQ1e4m3yvBX0dMcO7CUOEfUx80k9eOxlGxsRBEIS7GoflpfLA//K44w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/3sZSa1zqT9JNyWeussZUAiJQCmSvI2khj9I9Rhi8BHqJwUb5
	WMXcJJTAnWmNhxMtBcB8z2+GhaY50OmnEROqDhbRn2Q4F+6bk3PfRSj2O5xCQ8S27nr/gGRXC1p
	8MzZKDPQVEyM24Hg8NxJOCFWzQHH9Oec=
X-Received: by 2002:a05:6512:1103:b0:5c3:9bae:198e with SMTP id
 2adb3069b0e04-5c3b4c1a817mr1477627e87.29.1796908655178; Thu, 10 Dec 2026
 05:17:35 -0800 (PST)
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065249.2425224-1-praagarwal@nvidia.com>
In-Reply-To: <20261119065249.2425224-1-praagarwal@nvidia.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:17:22 +0100
X-Gmail-Original-Message-ID: <CAD++jLn4xM0C3FdkRzXHWWGk8eKU5XR9npwb0eBgAG0Kx4mvhQ@mail.gmail.com>
X-Gm-Features: Aa3M54pgZUIf3eQxd_EnuKD64-RjlsD1ldGP9pWyukK7psewj2DktWgvGf0wYyQ
Message-ID: <CAD++jLn4xM0C3FdkRzXHWWGk8eKU5XR9npwb0eBgAG0Kx4mvhQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] Add Tegra268 pinmux support
To: Prateek Agarwal <praagarwal@nvidia.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thierry Reding <thierry.reding@kernel.org>, 
	Jon Hunter <jonathanh@nvidia.com>, Prathamesh Shete <pshete@nvidia.com>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Prateek,

On Thu, Nov 19, 2026 at 7:53=E2=80=AFAM Prateek Agarwal <praagarwal@nvidia.=
com> wrote:

> This series adds pinctrl support for the three pin controllers (MAIN, UPH=
Y
> and AON) found on Tegra268. The pin, function and pin group data is
> self-contained in the new driver.
>
> Patch 1 adds the ARCH_TEGRA_268_SOC Kconfig symbol. This symbol gates the
> Tegra268 specific support code, and PINCTRL_TEGRA268 in patch 3 uses it a=
s
> its default. It is kept as a separate patch because drivers/soc/tegra is
> merged through the Tegra tree rather than the pinctrl tree.
>
> Patch 2 documents the three compatible strings and describes the pins and
> functions they provide. Patch 3 adds the driver and the PINCTRL_TEGRA268
> Kconfig symbol.
>
> Patches 2 and 3 build without patch 1. PINCTRL_TEGRA268 only references
> ARCH_TEGRA_268_SOC in a "default m if" expression, and Kconfig treats an
> unknown symbol in that position as false, so the driver simply defaults t=
o
> off if patch 1 is not present. Patches 2 and 3 can therefore be applied t=
o
> the pinctrl tree independently of patch 1, and no temporary build break
> occurs if the trees are merged in either order.
>
> There is no Tegra268 device tree in the tree yet. The device tree nodes f=
or
> these controllers will be posted together with the Tegra268 device tree
> once that work is ready. If it is preferred that the bindings land
> alongside their first consumer instead, patch 2 can be held back and
> reposted with the device tree.
>
> Changes in v3:

The v3 patch set applied!

Sashiko have some moanings on the last patch. Look into this
and if there is something to it, follow-up with additional patches.

Yours,
Linus Walleij
