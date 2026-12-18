Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611803;
	b=LWdV6wCHGufWnHNq09fo/q0DP9dHv5PH+JKoNDklUtM8ryT7CEBZLX6F0flRdOBEq49O
	 1sZg8RPU9IprOyTSN5gLvLOALIqI49B+g5ZCG1wPatLCJrRsHQ8IixSd+aUjAoZKlcDrp
	 x4E7PNOEYKVYWgm4vUw1sVZSxOQREiIzklo6ZEsPlPw7xVRyoizvCS1ylkojxJKT7Neej
	 WWbOaJn3hIV/L09YovaDZpm4V5iewG+d9yGSf3TjHG4cUamjUO1leCWR+TkLFHO7A/1FY
	 wMIdBfPXTKJyfFE+LVnoGOcTxKvnJi7jzGIhe3OHePvh/4iAfcAZD2l9O1PTnFxS8uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611803;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lNtsaFjG7A9EBhKXDwd6tZTglGQZ3Ttgh9ieq0dYCfg=;
	b=wbU0Y6EL8cpfEscyEu95f9dWh46WPFQ/d7nZIl2GCJketLiFejL5y9z5gXt5Lkm+W30j
	 LxZY59Ngr1EMX1WgQR/01kqqzT8wvsBvIEJtq1GmgMf9sy+NLmZCFsjJw+B0K0hS50xvI
	 mMHSOcjb7kHQsa/yIs+ia+a1r135YYQ0IzOpaUrcWgiDL3G1F0+JPRPCwtwXNg6UxJFth
	 A2gIfNs3PKjOdDw2aMbqnIVCLjkChe47cL/YsPTY1O1bpOpOrPmLVkkTrQ3w18BC/+83p
	 kYAFvBYlvmCFhOZCrcoGMXAvENY+vLllGKfHGS1NAWgzNGtrGy+T0sO8IYXyKAeWFoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPGtTHXj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D872C606A33E;
	Fri, 18 Dec 2026 16:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPGtTHXj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797611803;
	b=CKULMNr4vBoh37Up3Thd4f+TI4f3WhtrfDeJs5ayLhWe5aqKt4sgIEAKz+A2OJAzxzkw
	 PTGNY3sFQ1c08hr/Z0H/wnl9O3eWdiiy5ioyfFpUMRF8r6jSkhppXL28Mmm12Ks036hZ0
	 3Wkzqs/mutX+cRlWl5rBaYlXiNyUMAyqEXvfI6q+Lt1cTVH6EmWQNvAKwogIWHpuRl/QM
	 qeY4H8xsFn0ekwvDwT85MdJ+1p2QDx54bU63dv+YX3ww2zKTB1Bq2khV9kdCnqdXOu9N4
	 f4b+JB10fAyT9IDx7SBGkh/8gxpJPJdcAKe0ncU3stS131WTJfcUVN5fJO9xaoCm25w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797611803;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lNtsaFjG7A9EBhKXDwd6tZTglGQZ3Ttgh9ieq0dYCfg=;
	b=JwaURN5CwccZv/RTyk4amrZvuP8Lqr7yysLcKbxuvuJnO2LVAXU1+mQ4dVJJxmpAOHUU
	 n941HKWNFMLRy26sD1mebGB3DavfHK17iSS2GNmHflKnAATokgGVtogLZcbqex8Bp/bAs
	 crytU8BK/e5Q0HLPJhehXg8iZHYFwnWH5Ys1RKPdyE0JnzKDZ9M6tsBUrtV0zNgx/90Uv
	 GK1Hptd9a+OWN4j0pLBE2lz16EvWoQazBzX5Jl3/+1L/bSfO3z99l4erTpaoRx+VSwAij
	 7cvO+Krh/AXXfUIPNJwU8iW/PP7+k8eIwHeEGlo1Hha9NURhWUW4MOSXfQMDVKPf3iw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EBFFB1F000DE;
	Fri, 18 Dec 2026 16:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611803;
	bh=lNtsaFjG7A9EBhKXDwd6tZTglGQZ3Ttgh9ieq0dYCfg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kPGtTHXjpFHXpg95fX9mFx12nVp4rbpKRxSex/H2VMnzuHa2oTmkY1vvmnOCouPp/
	 LnDz3k8Pq/OmYqPgAW068YcZJsQ3I1WA+ua8qQnqG9y9LHvzDX4olxCxUItAf57yNr
	 ZxAW49PNWMeOY/yjC+GoBIQkrIOGLNPgGj0khibeEspHsdN7BKTrxSXZDQsNrg+IAX
	 5V+ST6CgkYL+If0+5M55z62JvpQ3YcrM8IAwSAat16KKZB9/o/b39ByZ4gXtL55LJ8
	 vv341X9J+L+YNWKIMT0AVz2tOPWRx0Laok53y6CwdFFvCllFBt3KU5vwmXictsK/x5
	 fVLcobF6WeQCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7578D553D9;
	Fri, 18 Dec 2026 16:36:42 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 23:36:42 +0700
Subject: [PATCH 2/3] ASoC: tegra: machine: Read nvidia,audio-codec as a
 list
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
Message-Id: <20261218-tegra-rt5640-amps-v1-2-8c1d66b818e2@gmail.com>
References: <20261218-tegra-rt5640-amps-v1-0-8c1d66b818e2@gmail.com>
In-Reply-To: <20261218-tegra-rt5640-amps-v1-0-8c1d66b818e2@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: Thierry Reding <thierry.reding@gmail.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611800; l=2247;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=vXA9lgWQxILBigx+MsZyS904RTveH2429CkDMXxOoBs=;
 b=MdnqlJ2pT+JiE1zJXhufXQn9wAhJ0+xvCy5yRaiGXE5ES9lbEP0JKcunik92dI5a56E9Yy0Lf
 8B2ycG38+giBsnQqh8AEdDAc2GioPj6s9FIhPyjNLALW8ohq/dDYaoI
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

Fill every codec slot of the DAI link from nvidia,audio-codec instead of
the first one only. Cards with a single codec are unaffected.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 sound/soc/tegra/tegra_asoc_machine.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra_asoc_machine.c b/sound/soc/tegra/tegra_asoc_machine.c
index fcb5ff58414c..b73a6fbee70b 100644
--- a/sound/soc/tegra/tegra_asoc_machine.c
+++ b/sound/soc/tegra/tegra_asoc_machine.c
@@ -454,12 +454,12 @@ static void tegra_machine_node_release(void *of_node)
 }
 
 static struct device_node *
-tegra_machine_parse_phandle(struct device *dev, const char *name)
+tegra_machine_parse_phandle(struct device *dev, const char *name, int index)
 {
 	struct device_node *np;
 	int err;
 
-	np = of_parse_phandle(dev->of_node, name, 0);
+	np = of_parse_phandle(dev->of_node, name, index);
 	if (!np) {
 		dev_err(dev, "Property '%s' missing or invalid\n", name);
 		return ERR_PTR(-EINVAL);
@@ -572,23 +572,26 @@ static int tegra_asoc_machine_probe(struct platform_device *pdev)
 		if (err)
 			return err;
 
-		np_ac97 = tegra_machine_parse_phandle(dev, "nvidia,ac97-controller");
+		np_ac97 = tegra_machine_parse_phandle(dev, "nvidia,ac97-controller", 0);
 		if (IS_ERR(np_ac97))
 			return PTR_ERR(np_ac97);
 
 		card->dai_link->cpus->of_node = np_ac97;
 		card->dai_link->platforms->of_node = np_ac97;
 	} else {
-		np_codec = tegra_machine_parse_phandle(dev, "nvidia,audio-codec");
-		if (IS_ERR(np_codec))
-			return PTR_ERR(np_codec);
+		for (int i = 0; i < card->dai_link->num_codecs; i++) {
+			np_codec = tegra_machine_parse_phandle(dev, "nvidia,audio-codec", i);
+			if (IS_ERR(np_codec))
+				return PTR_ERR(np_codec);
 
-		np_i2s = tegra_machine_parse_phandle(dev, "nvidia,i2s-controller");
+			card->dai_link->codecs[i].of_node = np_codec;
+		}
+
+		np_i2s = tegra_machine_parse_phandle(dev, "nvidia,i2s-controller", 0);
 		if (IS_ERR(np_i2s))
 			return PTR_ERR(np_i2s);
 
 		card->dai_link->cpus->of_node = np_i2s;
-		card->dai_link->codecs->of_node = np_codec;
 		card->dai_link->platforms->of_node = np_i2s;
 	}
 

-- 
2.56.1


