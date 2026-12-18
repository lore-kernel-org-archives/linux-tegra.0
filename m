Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611803;
	b=b0bugd2IvY7sqrSJ4Hz4+8LGR5O3Z4Byi8TEqaBjGUq5hphRt8eE0ElQwa/PCbahD2uZ
	 4yZRel3AgXN9XBTE5AFEPFplKJqpTy5KXbhxgGZJ2Bla1XIvmbmUahLl0vOmyt7JRCJ64
	 vboI2EwbKzM2+1ntiSominmm3R4uwGkMOzJ8/IkQOa5plB+nDE//8K6f54k1UxeK2EzUo
	 jThIAzfNe1pFJTvhfCAz3dxDzGxlbu0l2tHXi1jCsulFaLLCtYTk053h5N05a+BZWFv52
	 6iUmGeZikp9lpbDUkVeiMD8Sku0/ik5B21O0rA6hA9qUgFib2GNRDoBX0jfM9p+xISA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611803;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p9ccgDlZ0YhoALjATEPsg31hLxOAURx/FinYxMUlbsQ=;
	b=rCIa6MnAK9FRqEyazxodNK6ooPkn55zj/cXU6iBnRw80MvxkvIbzsSwJDGq6m1QrojTO
	 hYFQxqv2TZND0YNF2snyT/OX6LoZIZLowRyiZNNmNXupP2xfF3TPWaUwFG0jFj6tRoDJa
	 fb+R0qKP5IhUMVV7dodK0tTVzaR7ut/sDN8023SStPsFdRmNGDW+OB6RvSASNqYLoIO/Y
	 XEV1sA86rpSYURiIpJVGf0BRTFRSDSlkXNWP/+ZujdmXlz2PtQdSzfQhay3DnTeGBD2yP
	 CWCayTdOUHnBBQbqWZKCl/Mc0ZsroZNu0cXR23M3xiKoTkUl1p6372CekQ0w/OxtcIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OCQZBOhm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FE8606A32E;
	Fri, 18 Dec 2026 16:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OCQZBOhm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797611803;
	b=JgLbpbzmxvgxy0c2kf/I1o2ILUmrtHpDt8A2rUaUm7YCMDf4xrmpKvdgpysjVJsHdQLs
	 AwFAjOau45j9ewyUDvTe/2sKTDDCqT+46FbRcxBiLNAfbifI5BxY3ZPyIax6pdWOFgxmp
	 a18P20f1mne014zNlWY35QFO47UGN+Lxirsm3AYRcgUMYOZTShCm6DkyalJ2x1dvWKUcC
	 GjDXhPTZYnEu7AxZiBemOgqE8jRNKsVu6t6Ltixz6oplwsElPsQ3/f91Xu39MtcjvFZCe
	 hFa05sxvGAFba0DWTHFk6CyrVfi+jqlqUDURoIpgQy0JpZietET5POMNP/hyIojMNiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797611803;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=p9ccgDlZ0YhoALjATEPsg31hLxOAURx/FinYxMUlbsQ=;
	b=TuUEXsYk3ER35YmZ8YENB20wBE9WIP7blqxQjQIEIaubEuiO66Xnx/zxmQy0Hinosj0d
	 eQFzGFNJvD6HXv7dm1Or1LivH4vgh4vJEI2aFGJ3Y5nYsbwB1RmHOxai5/HtNS+6h3B4g
	 1jzNV7N9S/TXgfeRvU1pi+Aq1jNfy1Of0PzDe4pzrTeU02ddPxKYFoHz6cfQ4XTOG78KD
	 B/CglmBGKMbddYGSc5VZVGBMiXByT4TajgMBICNU8XsySpuKnEWbJf09Hs65pGZWYPiPo
	 B44pMu30hVxz7sFFs8xMRd3ht7Mf7I01is+sAFgK1/R2Jq4vtdJ/q0R04nvK9lYw6Mg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B5A2D1F000DB;
	Fri, 18 Dec 2026 16:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611803;
	bh=p9ccgDlZ0YhoALjATEPsg31hLxOAURx/FinYxMUlbsQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OCQZBOhmY6Yypcd8gwDBoKXrnzEnHBe6shKEtfNVQWCRZfSxvNb1M9Nyp5oWJHxuS
	 5sdc6O0nhcQUgUvocpyGrXxbPepmehCrNH6bcIVYocXGqkV7/u0dVUU6nCO9ui8Glk
	 0/LzHzVaKMLXe3lTYKAeRjnWYAgRi68m6Eter4vNfOBJbgwRDmFi8hJvEOYHqEk/Mq
	 Fh09A5Rfh3GBf3ohE3kgAdqldJ6jJvy7fszfQ5FfeDVaeWNg8i4EMo7v6RWRVomo+h
	 VKdhlfxdS2ZYtMNOUwTP0a/pB8VAoinGt2/4f5B0m6Thsfu0JgHJBUdYbQ4Qq3NsGm
	 RSldo19yMk2mQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F186553CF;
	Fri, 18 Dec 2026 16:36:42 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 23:36:41 +0700
Subject: [PATCH 1/3] ASoC: dt-bindings: nvidia,tegra-audio-complex: Allow
 several codecs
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
Message-Id: <20261218-tegra-rt5640-amps-v1-1-8c1d66b818e2@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611800; l=1674;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=tNWTR1w4PHpZKntVUX5OmScgC5zqBn9MTrowSgEgJYo=;
 b=evu4OfnHDDRbE1cNo4jS79JiI/qX4dmGMH6c70eTN7Z6lEIQq3ux3F9W5stMr+3AECgC3AV0H
 EvtCamEuw5ZDDPyzIDEZCgI8SF+dFCIJfn5csi2ROPBNovgExqmU29k
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

Some boards put speaker amplifiers on the same I2S lines as the codec.
Let nvidia,audio-codec list them after the codec. The first entry stays
the codec the card clocks and configures, so existing device trees keep
their meaning.

nvidia,aux-devs does not fit: such amplifiers get their stream and their
sample rate through the DAI link.

This binding text was drafted with the Claude AI assistant and reviewed
by me.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 .../devicetree/bindings/sound/nvidia,tegra-audio-complex.yaml | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-complex.yaml b/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-complex.yaml
index d5506ff4a4c6..3f558c99a93d 100644
--- a/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-complex.yaml
+++ b/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-complex.yaml
@@ -86,8 +86,15 @@ properties:
     description: The phandle of the Tegra I2S controller
 
   nvidia,audio-codec:
-    $ref: /schemas/types.yaml#/definitions/phandle
-    description: The phandle of audio codec
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    minItems: 1
+    maxItems: 3
+    items:
+      maxItems: 1
+    description:
+      The phandle of the audio codec, optionally followed by the phandles
+      of further codecs sharing its DAI link, such as speaker amplifiers.
+      The first entry is the codec the card clocks and configures.
 
   nvidia,aux-devs:
     $ref: /schemas/types.yaml#/definitions/phandle-array

-- 
2.56.1


