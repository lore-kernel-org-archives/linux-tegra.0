Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796996889;
	b=DF33EfxGCV4GUoBobJYC/DlaTa9dct22CAw6koAPLcRhm9zoKZE7lKnj/Z4sj3M9SqpW
	 sCuyrF2ly+QwqIeI6Btn7GdW8AHhtKqo36y7ibZbBw6+7cv6cf1s9N3nTGXMyI9QeQMqt
	 RWBRRvj3PwlHnwM9SOaZDmqWvKVbUhoUbffPf9OTY2xmZcRISPwOs/TbAIUR0pUdxA46g
	 2MijEinzDi6nJ8nM8002n9GcW2GkdG7DP/L2O1tkVmuBCGigcHv+QCvmFiMkqeNsE6dja
	 bwaqXDeQ7UFP0hU8ZtoAn1bdlCJamQlcj1daDwhixo4Lf2dx9Kly1RRANqdXUz7PVwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996889;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=5yfVd3A1Vlfb9+UTsjqUxo9nqhp3OuNEaxPWjyTEtsY=;
	b=Ukni/CUGCcAhgype+G/+4KferOiwU3wd1vj9cb8vS2OyNU+BXP12awr1aOEPufdjTskG
	 g2XyeU8g58DlvWEokJTc+URDPdlvnYipztqyURbzAcRDdZTg8BSAXAzWc2D8JkBBVJq9G
	 41cKusGc3mYEI3an6utrG1+ufDgPhk54VtCbgqNvyDGrrEt2j0ddL5rotppjNnLDRAddo
	 dnMQpyaX2+fVDXhRLhh67BzlQQ46hxjPiW2+HjZAhpPmslAemlrmv0MdoE8ck/ofTlhay
	 tgWPqLpZfxigown8PWEVT0q0CIoQDBHHjJpqQE7IOgodCa55sb3f/ZiC4SlBIWGqRhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SZ4o+99J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC75606A31A
	for <linux-tegra@vger.kernel.org>; Fri, 11 Dec 2026 13:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SZ4o+99J
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 28C052007E0;
	Fri, 11 Dec 2026 14:48:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796996886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5yfVd3A1Vlfb9+UTsjqUxo9nqhp3OuNEaxPWjyTEtsY=;
	b=SZ4o+99JaD/QroR+HJIR9/4/+PNeTIIPwrsm5DTnMPbK8atocd6e+Tn0XITY0Xuxiw7IRm
	VhPKYevL1lC25MjC5UT1a7xmyILDmgQ3OMba+kEjv2K3MEgIkxFnV17sIQDJCO1vNE08tX
	e6Cgc6iSlMtuhzfMoae6v9jAaMme8aTAq+gvZ9BsP/jvc8aGLNIy4VTDVKJL65O+eYj/aZ
	aFYbtDnWXXuZrTqFguDu6gQGSTXpNb7k+64iVboxhJKhLCdePLfjNOEiQCjUV4dPq+dkgr
	CqOYilVBNmCWZEhFEEoe93XxF9gSw1drUjq0uvy+1B3+gv6c5isPTIWDNyFtyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796996886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5yfVd3A1Vlfb9+UTsjqUxo9nqhp3OuNEaxPWjyTEtsY=;
	b=EYetKNbmaYA49q5A8ZmjqhxxXVbxwAUMkBHsouz4j4ZjrxcMGWT/mHiRJdgXfk1614rRNU
	JCVoqmkFVNm2rizYfBPlhd5sxp/k0+kCeFATxTniu9ueyz9qkyZm2V8FMQEhcLN+l62ZPY
	PHiSMAtK7BCBimKY1RuARDpa+gpfSS086YMRWVFRJOs6xrnRL7SzW++afIkDvNni15DRYZ
	lA030fn1ROUu9KfIFi5RXj7jHQqDF01UqO+85I3YKjsKaa3qW9qU6uKc+QlAduh0ni6aCb
	8XgFx7LTgTs3KP2NFiqrN4k7/SJOuE3J70hC6Ho9v5hSpB8McLVACEj75Ctrlg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796996886; a=rsa-sha256;
	cv=none;
	b=gK0oHbIm8Rvo9ijxZwwKnGwq9omYUDXJhuXbQB92i62fgEb+lzcgtybsPTvrYto3EAm/WG
	79wIpLgmzT3fQ6HA9EC46naDcYAS8wcp2UksExU6o6TVl9spxRJWZjkX0KVO9cPlUGplWp
	rZZA9fTJuABJt+XEsoF2kOIUQecPOgfLIx0CZa/D0BWgg5+dlbZqFhrvBP1L4xmtfxpyRJ
	0hPimPG2l4II9zsLT9UAuQOJQosbZ5L4nTIYLSw4+VsY3aD8DD4tax4aTtC3ZLYbxm7t9I
	6cDW5BpHR1R1pel9Q2tnc2f5ysxqwq1Vkl4lmW+Br1PmsyEl1IYZYDl8SJBHMw==
Message-ID: <d788cb9fe829a07410c2e8867aeafe2993dfdfeb.camel@pengutronix.de>
Subject: Re: [PATCH] reset: tegra-bpmp: Set can_sleep for shared reset
 serialization
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Jon Hunter <jonathanh@nvidia.com>, Thierry Reding
	 <thierry.reding@kernel.org>
Cc: linux-tegra@vger.kernel.org
Date: Fri, 11 Dec 2026 14:48:06 +0100
In-Reply-To: <20261211-tegra-bpmp-v1-1-92951fea044a@nvidia.com>
References: <20261211-tegra-bpmp-v1-1-92951fea044a@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fr, 2026-12-11 at 13:37 +0000, Jon Hunter wrote:
> Commit bd357ffa1145 ("reset: core: Serialize concurrent deassert/reset
> of shared resets") added a 'can_sleep' flag to indicate if the reset
> operations for a reset provider can sleep in order to serialize shared
> reset operations. The Tegra BPMP reset operations can sleep while
> waiting for IPC completion and therefore, set the 'can_sleep' flag for
> this provider to serialize shared reset operations.
>=20
> Signed-off-by: Jon Hunter <jonathanh@nvidia.com>

Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>

regards
Philipp
