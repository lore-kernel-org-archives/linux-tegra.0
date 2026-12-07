Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605592;
	b=T5reIVL59rLWWaxWA28POz0auUbDCCfhHkuPyqGacE7oNDIf1s8H5Mt2uUoMP9WrJUCG
	 2ciBZGye42r885YqEYNrZbA7UYLlg5I72UVUlYDnXd4nB6C4tCaKy4P769y1TgQhLFYdc
	 EilkUmqv93/K8ykTo5+W8jqdveoc4AyyDFG7HgsgdpAcgeN91WJThjNAY7z1EHTRUbP1u
	 HU3abt+WGXfOWh/T9v2jPCIPVzk++p7YmYzbTMt99sYKfrpmlOJ3GZOaH3xpwZP82W/Ed
	 vO2MEMK+8cAUGiRuuouAcbCyJJ5S+ymfUzNW1EfDQrduAHtQ6bCfS2XdBi3/d1Ps9FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605592;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CL3dLvY+EgG6S/TmNhK8Em6zw7OLBgYEF5dysbw2vjw=;
	b=WXiO0UMPqv85U1lVysuL8jiQQtQIvrQ9fwrKiD4T/s1oXE8w7IdAaTFgM7m52+XzdK2r
	 4QhQ2KkxsrExpVTuohqbKjH08Q5AypJeS4YTuexdI9BZkl7rAuVFD2TxgV7Ob63eqRXVU
	 861143gYknrszf4OUW40K4JroKl8qGuFThoox58c4DTGSCT7uDA7VCV5iwB8nGibiciqa
	 qAkTbFly5av4YO2NYm02MJljlIGrbfj3tHoGJMNPI9CCECp157UYrbJZ1aoei/ghhmlXk
	 YL5NSSlkwfWEU3pImODoqgaPhIBRXJ/cyZHgkayNdEq0GKi+plDoueVs3hkM/zvj1bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5ubIhXw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0422606A322;
	Mon,  7 Dec 2026 01:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5ubIhXw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2849A1F00936;
	Mon,  7 Dec 2026 01:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796605591;
	bh=CL3dLvY+EgG6S/TmNhK8Em6zw7OLBgYEF5dysbw2vjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V5ubIhXwdM4wNvcF/FfOCiqWU80TIHDZiHbLYKru5AHEAGsWBOmf5lz6Y7u8O0lMc
	 xKfZb1d5ekCvUKxVdYTPw4fJHR8vAUQjbe/jlnZuirBkefNRiCbHp2JqNxrJUURIfK
	 f74mnSOGt8rAICNy0UN0Zlnt0kvG0vh8dn9TYodQ203zLBx8IhxIU8Ol3Kd7Mrh0O/
	 HWE7rOPZwVJM3IXJDMZgmtkJ+S1NQvhlQUJ3PegFa6RG/CRr2ERyQFDs/tqvdcnXH8
	 lGW7mHwKO583veIGGS2/AJN2MDbqyRyy13cP+D3xMhWLvV5zkrxEEYvZVbzaWqVCxJ
	 +97wa1Xl37yKA==
From: Thierry Reding <thierry.reding@kernel.org>
To: Hemanth Selam <hemanth.selam@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ARM: tegra: fix typo "fuction" in comment
Date: Mon,  7 Dec 2026 02:06:19 +0100
Message-ID: <20261207010623.877028-2-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261006060149.44677-1-hemanth.selam@gmail.com>
References: <20261006060149.44677-1-hemanth.selam@gmail.com>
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

On Tue, 06 Oct 2026 11:31:48 +0530, Hemanth Selam wrote:
> Fix a typo in a comment, reported by scripts/checkpatch.pl using the
> misspelling list in scripts/spelling.txt.  Only a comment is touched,
> there is no code change.

Applied, thanks!

[1/1] ARM: tegra: fix typo "fuction" in comment
      commit: 80d074abc61b

Branch: for-7.5/arm/core
