Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071887;
	b=lwSFRczHygO7FU1ltAF8bA+sDEebm3QIA6QET4cV6j6Em+QRRpfGTRDka4FcLEet0Zk9
	 rTu63n7O9iBSakbfpIJ8FCKFIcDv2X6vA4CHOg4ICsc7wFdnh173HcD1NtkcWmnC66Zxt
	 W9Ysg+Sd86kvaP7BYDqwHLmmyA8e8RyH8PoPdipud9Bs286pqfyITlDuhBWdbf0ziiBfM
	 LXMAsrWLkZ/XfqE4CmkIm3dRqmakS2uvKy1YYab2gTfETybatCU1lCjHTzp9UEvHYPWsx
	 AgyPDUMUUZVAPQXrxttyqDuN0OEkUk0vyRpg7AhQbcgEX24q3SGAdK5geGyDFGmOpwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071887;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=YbDqE12s6NlggYPogtn4PiI7T5H8j3Svbq6Pc29djf4=;
	b=JlvfO31YdYRbpjohqU/EkcVrykvvBpHbkjHsBnHfpi9YgAt46PKjukqRNChY50fFLvOH
	 Y1XbBiItcYoxL1m+iwByWftJF1fPBXgxfseSI0A+tCfWSCfB/XjSiUj63zRhQpKLOuH9t
	 sYHCnKkddqHJIhEzS/QhpZ3qoYKjlVy65ajOrteUxG+Zjjmdr/0+rGwu6U9XAKpXqeWZN
	 YxrwvH0kzudWXTLcnohS6PBEryvkAiU5QN+i9sG45uIO8RoPylrhPT2LNuYDHfulZHI1i
	 yuRvKWRhQjGKtDoWVZa7uQ/8H857TPThah4JfyOHWzv9fuQ4v7e0DuDq/fFJgAjvGDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNi+8n9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F99B606A327
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 20:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNi+8n9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAE0A1F00924
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 20:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796071886;
	bh=YbDqE12s6NlggYPogtn4PiI7T5H8j3Svbq6Pc29djf4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cNi+8n9nsfvaY/ZKMBHIuQL7dxwu6aBCm/WR5N3UJhTWi3erAxfsr11321dC/BFW1
	 X5bhvapqpTw1sMNyHqMyJvyH9US9ytdc/uTEdrUNBeenN8iigtZk5EwRiBSQCkdqbf
	 0Rtnq9m+X6hKBgVta/ATnR/MZDpV2XcsbzsokAcYXRlk8DLDwgF3tOtr7PvFmVEEzn
	 LRezyQZTXtiVkJLriXf3x/1rYd0MxZs99QY4hTIRW8nMm2x7Zyrpzml+giBJAhO1BE
	 cFs0H0bBhaH7bJG8OR2yvVH7qbQ3iXjWSQQS82il2SOvK2S1qIy6+ybDM3l44Yxuqj
	 OtYOnZHjPpGXg==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so5851338e87.1
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 12:51:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG7H5Iq+Y4Rli//lTAGjqDKzuuf20gOTva5Atg+p1emaO3mKYoTOUaxWY7kMG2yj5V9f824Fo+rm7M9QA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+wCml3fJXtKdDY8MmuitdVdgJa86ZlYprabqKJQuo7xF/ZznCn
	4yTXgkEeHMYsWfycVvcIXS7Kb661jpYglXwjAt9ge/vm5VwEGiPxv2RVYY6vSdFLcw0WpCv7c7Q
	YM1QS1Lhl+jMopbgznj/eeYghMVmeU8Y=
X-Received: by 2002:a05:6512:3d8a:b0:5c1:4ede:6fc8 with SMTP id
 2adb3069b0e04-5c1bc808c91mr10642290e87.45.1796071885516; Mon, 30 Nov 2026
 12:51:25 -0800 (PST)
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
Date: Mon, 30 Nov 2026 21:51:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLmji3yuSLxAG-6YLvxy6hipE8o0z_m883kC-9uCsoCo4w@mail.gmail.com>
X-Gm-Features: Aa3M54qPUpkbVt7BBLuVrY_o0SJxVl028C29rEeiz1A9evzdtiMhlm2hURMtkSg
Message-ID: <CAD++jLmji3yuSLxAG-6YLvxy6hipE8o0z_m883kC-9uCsoCo4w@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] Add Tegra268 pinmux support
To: Prateek Agarwal <praagarwal@nvidia.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thierry Reding <thierry.reding@kernel.org>, 
	Jon Hunter <jonathanh@nvidia.com>, Prathamesh Shete <pshete@nvidia.com>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Prateek,

thanks for your pathes, I'm waiting for some review from the Tegra
maintainers and DT maintainers on these.

If nothing happens for another week ping me and I'll have a look
myself and possibly just apply them.

Yours,
Linus Walleij
