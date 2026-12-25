Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183811;
	b=GTtA3tFJwafUPuf0Z/o5Dfd8hh46lVybLOgwUOmONcbjrZJqqXt2tCsiE70WN+mibLtj
	 xIoUTgm07UruL0MTU/8pBrneNVkYsToWIEr1jrQQRGT0ybJMhTxAj94hSAkepaR8rRVrF
	 KUGL5M6CavYmOpUQdx1vEfJwBcJYpmU4Knj6c3FSkt/yT3iLOuL57jkkS9RMsW6LzvDx7
	 XBp8aUZctfgO3Oim5Zb30D7r8eWOSwEMmhG3gz4QoH+ybq/auDf5xGPYIjxNKzR/3YU+P
	 XSc5Z09hSH5gyJYMq5miyCXqXK0JmY+Am4V0oMgtjiPNB4INtaIdgg4zHlyg8BnCBYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wywnpu0RMbv7zviq+07qZKOpIVFMuzvdUV+HNJi+8iE=;
	b=T53hZtrGiQ0QBrhGcE8mybbU80nuY6sMwxxltY7aR9qR8B5OlvvQuZ5dNOmvZz49ABIe
	 nvNXW3ilJB3bWs86t9+XMeYANswm/UBB6PXPg3+cTHzK/2eIUF7eNqa/HjgC9jvJ6NmGx
	 H+ok1OTyzs8Pan2eYk6BkfuJg4LaEkhtNxNQIAuZt1BUZqYV3hdZlxqfGffsoO8l0wfed
	 j1FgBGXoG1UoQ5UEW7vzm5iOqDf/navYNByPx5pTX1LP9IMzSrYtJPL3K0GFWkbeJsyVG
	 86b/UqGJEAmd1PDRmt+KFuJ5JT2Gxm+rGD9ULvt3fW6IvTkor9Y2lMBqv7wPVTIKduw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSM42D6b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF9C606A321;
	Fri, 25 Dec 2026 07:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSM42D6b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA961F000DA;
	Fri, 25 Dec 2026 07:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183811;
	bh=wywnpu0RMbv7zviq+07qZKOpIVFMuzvdUV+HNJi+8iE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bSM42D6bd6K+mYzWO9ohxwpyFgOAg5OK9WEiiQ77XgHQziMICyURfZp7o9GLTO/sK
	 X4YCNjEM7b8DAcSnOG6ucC6vLi5m/7ENWGw/50eVjzGKlnPAh3Jkc78WZ/hgeo+x2I
	 GMBh/l4xtQuLEJMGD+ktsLolFIu5LWJz81Pth4fTGt07T7V+1qt4prB6IcbPpJKW2O
	 uSFLz+MMGGAl8KHbLy+B8GQlZmGCuHuXK/80i9JsyvrCknIx8HGGWuirEhG5X8erdK
	 rsQSDz/Mu05V36olPIvGkJZ7lbhuQMEYq4nf66t8HtxNPhc1R79phHgi69hEXLUBrN
	 80Dll6esyElHQ==
Message-ID: <sashiko-outbox-287982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] dt-bindings: display: panel: Document LG
 LH500WX1-SD03 properly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-lg-lh500wx1-panel-v3-1-bba2e4f7432e@gmail.com>
References: <20261225-lg-lh500wx1-panel-v3-0-bba2e4f7432e@gmail.com>
 <20261225-lg-lh500wx1-panel-v3-1-bba2e4f7432e@gmail.com>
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
Date: Fri, 25 Dec 2026 07:30:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: panel: missing reg in required for
  lg,lh500wx1-sd03
--

commit e93b1e9f645ebdd1fb22927ff1744c63cf68543a
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

dt-bindings: display: panel: Document LG LH500WX1-SD03 properly

This commit moves the LG LH500WX1-SD03 DSI panel out of
panel-simple-dsi.yaml into its own DT binding schema with separate
vdd-supply and vcc-supply regulators and an optional reset-gpios
property.

> diff --git a/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-=
sd03.yaml b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd0=
3.yaml
> new file mode 100644
> index 0000000000000..ab56fbab63665
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd03.ya=
ml

[ ... ]

> +required:
> +  - compatible
> +  - vdd-supply
> +  - vcc-supply

[Severity: Low]
Should reg be listed in required right after compatible?

panel-simple-dsi.yaml previously required reg for lg,lh500wx1-sd03, and
mipi_dsi_host_register() skips DSI child nodes that lack a reg property.
Omitting reg from required lets an invalid panel node without a DSI virtual
channel pass schema validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-lg-lh500wx=
1-panel-v3-0-bba2e4f7432e@gmail.com?part=3D1
