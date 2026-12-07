Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608574;
	b=pcM+yKuof0HW62bmtw/+nXvvU6RqpQE0Ea1v7vt6bDYHcNsPzjb6Z5C6mHbpJAQme78M
	 SdU/+HkzxkT1tGVD0b2V91WTNXtQJietlmuOiLhE/5GiF0/Wgd+DweptlsQ5O6TUQ+ZY0
	 PK4nlNO8DmNOqCLY8wy+YeXQ5uTTVt2XdZyp1EdjeNajvcO0DnXevQu+eOSrQ57SI1+gS
	 JuzoAnm83TnozEd+FWMx+5mzoMtz/hmTjWuCbLIyGY5NnTwbXD3q3H2NkLTB0F4/Fb0uA
	 59XMLGaxdyobXkH+LSgy7wF61mecGXZmD7jpCbUPVwfy36DjgspvlcAX7+rLTDh4ygg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608574;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hjogUd5Q0BZAatxcxWGIapc9XuTYIE/NJ67onaOFXS8=;
	b=gSxSQSOmsMNMqJmfDzgJbvC/8EsxNGr41tuWikxIO+lVIsCDysDAqsX4BP4z5k2yZhhv
	 czQPc0StBgNBavePli++TAs/ABYK8QgPmBXdrsTOpL0JPnr0+fKqFDmxEsrudVIlouVfH
	 hlGIZc049PG/ED2nyBJ6PEiNGl0FVtFjyoYp6EP3Ct0F7uqb1JzqoTn8BeHFGNqe7o+CE
	 Yyu2pQlcX1RPkjG3DSBHjSRfhvtomgzPOVj4IjX5g/0uJibpIpjkHV6C46m862Kgef684
	 ZZeyWWmkXUNb0P4AaH7iRYypLgvn4ddRdRQjO2Qnb7eZaSeK1tPEDHTabZgd/Od9U9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRH6WsH3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11151606A31F
	for <linux-tegra@vger.kernel.org>; Mon,  7 Dec 2026 01:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRH6WsH3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E53911F00A07;
	Mon,  7 Dec 2026 01:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796608573;
	bh=hjogUd5Q0BZAatxcxWGIapc9XuTYIE/NJ67onaOFXS8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PRH6WsH3fb9ld7+jXbxA2p2xNPndQCD0OEPqOaJcedSlAUTYmz/jaPvKtGpUEziqU
	 1BG7wmVLb+oD4xoS5aW8rjDipTqHoVY6KuurexyMMwJmOUvAPqcbpg5jF2eC1217Pj
	 hQqPP1YOtM8AJbqIizOlCstt/bW3rVFFog/BGBjsUStVsf3MkHa0vP+l5ywOvUQXMf
	 XJiaFFtjfKrefqPle7qsSXHDGOdTJy/X1AA16Wx22EFkD3DPskM/ihiiYdsYemt70A
	 SwdNH992L44TpRiy8rIhL0LI0gavqQcjlGfHW3Lkvnj3bbgIGeytNH3l4IFnOr7lUy
	 4t02pcmSIvr/g==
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
Subject: Re: [PATCH 1/3] soc/tegra: fuse: Fix NULL dereference when APBMISC
 is unavailable
From: Thierry Reding <thierry.reding@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, linux-tegra@vger.kernel.org, 
 Kartik Rajput <kkartik@nvidia.com>, Arnd Bergmann <arnd@arndb.de>
In-Reply-To: <20261126063057.3245315-2-jiangtianfeng@linux.alibaba.com>
References: <20261126063057.3245315-1-jiangtianfeng@linux.alibaba.com>
 <20261126063057.3245315-2-jiangtianfeng@linux.alibaba.com>
Date: Mon, 07 Dec 2026 02:55:59 +0100
Message-Id: <179660855921.311732.15227076131493093625.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1003; i=treding@nvidia.com;
 h=from:subject:message-id; bh=KImJbEIP08zqMGGP43SCOuZP0z8Tv/0XYG471xFmgrA=;
 b=owEBbQKS/ZANAwAKAd0jrNd/PrOhAcsmYgBrFhI3weQ/PCUQcaTacSh6gz6GsAvUzdg2ipP/s
 rK+NUpwAmiJAjMEAAEKAB0WIQSI6sMIAUnM98CNyJ/dI6zXfz6zoQUCaxYSNwAKCRDdI6zXfz6z
 ocihD/9AwYmLNVeuWXkmCcAMREfNUUl7qHDdQXO/PdxoU64F8vwV+LuGF3WfBTowrqf0vwZ3uHr
 BZSa9ukRCuPJ8tGV89XffIqy6WsaS88a8LySh1Y6AnAiHlfmQkl/5pq0BIBWg7gAU/j/Pu3cM5w
 b57XnxHGOIjD+kuveXuiK5Mh7wpJl3qvcRtmptOCwJegVXumnUqblLuMieLM2NgMbP1c8HJSvrc
 iLpAZnwS9sOgIkwR/LsmPW08NTE023DsP0BMNdn7MXyAO2y5ejxX2gQVKXCBuA8u8+ebr1I4dKk
 tIJP0HWlTtawHJme+EkD15OTUJg3CAaoLx8par73LbPugkU0WrwVdQ2ioB6D8d2TNhljQSLQsdx
 Iucv19mnYAFemIfQuXxHEoyBYs3vJfSqvfZX8bXGhLkibkR1MHCTQXe3SkocD7p3xGrQo8mDgl1
 Zzlh1FaUsZN7UOjHX5/OnZzvd6ONgK3SpX9Vn9Yy0UBBRcnfXugO8fGshEXEOl/Zr0siJsF7Zzo
 VnUs8JpbQyzJn2NoCkrmTy6O6PD8iUssAFHG8dnYVHD4pvBEaE4fahZPBjV7lVt9+OyasNfV+AC
 mKdxKrYwrwPgpIUTJ/fqic/7NVHbbvvggmGoM7PZBnLumhmduOR7Eu5OhGZzH7HAfZELtKi82KH
 OnOPUoaFHyYbyTw==
X-Developer-Key: i=treding@nvidia.com; a=openpgp;
 fpr=88EAC3080149CCF7C08DC89FDD23ACD77F3EB3A1

> When APBMISC is unavailable, the warning in tegra_read_chipid() does not
> stop execution and the subsequent lazy HIDREV read can dereference a NULL
> apbmisc_base.

That NULL dereference is kind of a feature. On many devices it is
crucial that we can read the chip ID, so continuing past this doesn't
really make sense and things are expected to fall apart anyway. I guess
you could argue that a BUG_ON() here would be the more correct tool for
this case.

Anyway, the WARN here is to let users know that something's amiss. Well,
actually it's more targetted at developers, because if you trigger this
that's a bug in the kernel code that users shouldn't ever see (and if I
recall correctly we've already fixed all the cases that could trigger
this).

So, no, I don't think I'm going to take this. Frankly, I don't know if
there's a way we can annotate this so that AI tools don't keep flagging
this as a potentially problem, because it's really not in practice.

Thierry

-- 

