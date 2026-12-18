Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611803;
	b=LBRrjMNy05UURAVULeE6WeYFH2MR+k3e1dUIK0DY3caK+P+vEBqleE+Q2u/4fStOSuRw
	 Z8twAtTlPlNQE4HG0d5Kf+bmcvWtR4JQbTEjBqDG4z0KKIxo8u79LM66NIRBw1uSbZ+WW
	 ufXt/cP5X2B01NzQeWV3jCSeUslAd+GHme2pSZ+359ta+s8z9vVDGxZbhRo8nf9yZ8wM7
	 ULY5ubI+gakshsIJNtnK0/WSqZkkjsl16+5SxUdezKXeE5MF+JHuiV63zlTwrSuTXhv2t
	 sOFj6eXpTaQT/fuuSLwqPy7OQEwVeE3m7yNHuEZeTZi4VPB/qt/ZCcAeKh8pPFiFp4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611803;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=CTrUz9b4EK6jgWzxwIrL2DvgAqTsBeL8L0MLaTs8ZU4=;
	b=T08qh2duA1XQPS4BSDwGxS6S4oxdewnTAQ8ktrZpM+KLLauhdMfL7PwcQcV1AxTM9PaZ
	 ubHn1GAHozxiDUPtnWRvtW6KlGK5X3nIeqcNeOjtm4UEVdSkI+8jEqkNfe8lCLHWwv4TQ
	 POxY8mjeoclph16ct5hmJubjyhHl+AadfeoaSTkZwWgQt7k2jQhrN5kGC5dHdez+ddBaK
	 fBB6qzIkOlUDP4naQN2wTToL+Dizxecj75oQVUxn2Y5bkseS5gYBA808yMhHU9CwYla99
	 OyKCKqAUEy7QT5X+Ce3Ofy7wK5FA9IwtE9mlDDbSGV7rlxcxBjyw2iqGk9puEYL+8SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dvcj4FTb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6EA606A32D;
	Fri, 18 Dec 2026 16:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dvcj4FTb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797611803;
	b=H9bzCqW9vLSihQayr0c02X0u4GgqhZUol3KcUKQE1ISZHqALVA0Z4Z6Xiam9/Gf2mWDv
	 HXBOzYK8vLI74q5Y+C7pa163BTGTZKM/PllRFBlc63Fc1VeCavS6BnR2QWoWBXG0J703y
	 jboOICWWJttr2t3bRMk0tX7qQzsOG+ary6TqgRYDHacVPL25rlBq5Ab1Oo8p031GgN/m/
	 5qxUabKn3ar+72If9C+mVnoYpCJt7ihDCQaKpAKeGg4//VttAvGoJD4mVgdkXC1tydyIj
	 D9Fb7vY1/FOPAQliEgIo6VH4/qF0dTCCyyHS2TjbCFQm6aj2aqEmWNBHx2TxkXkUuMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797611803;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CTrUz9b4EK6jgWzxwIrL2DvgAqTsBeL8L0MLaTs8ZU4=;
	b=MCRLMS8hyPbWxNvGsrOcvQ2/rQEDZTusfWz2moWZG54OL8jglEUjSvdokcu9QPuhbJjv
	 IWNgfinHPI30wzzNrep/fEjHh7Gpho0hPQjyb9wGMLQaD8/DQWUTT9P1h5+agE51ozWfA
	 P11kf0sLp6+u2quaVXT+9yEBbp0AVrIQddr5bluA66i+Z/eF36ipGxed57VlKyUTX/69G
	 6OsHSyhbVdyd4z+lwRmPiuOMZBrzLq7KjnwQLDB0yzOdHTQpTLTUlj4wrGMUM0KymcSm7
	 RwhPD2qqBpAGFVA4iRqcu/RxcKJztg+wpAoOs6uFY9O288xry7GQ6SuKkIlPcYdhQgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E9E61F000E8;
	Fri, 18 Dec 2026 16:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611803;
	bh=CTrUz9b4EK6jgWzxwIrL2DvgAqTsBeL8L0MLaTs8ZU4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Dvcj4FTb+JFwTmgD8ypqrfkJ/6O51ecrMX24lTiXpVL3dB0STpZIoSgqUYbSdV0qZ
	 X9UH/281VQH9pfbIdt9Gh1p9PNBCqwcLDtVJ6k1TWLUTcGKdaZkv5TLUvvMuUWoaMq
	 Soal2D894Q8DKDSmD7FK1x3WPnhz1ZNTCY35GSbwt4WU11BZD9W6948R+4YP9UZgV3
	 VusDQlGc4fWCoEdMkSnAOR5dSL0pjEMVx8u9eB++Dr38pnYg2sbHrLGAQSwXXMKMOJ
	 VVgFi5Lp5Xs3TnEfgqMdIO3QgGmrrL0znAZDwPF2CZI2iGDdvrertzUNb7BYDH4wDK
	 nO2wHhY3bRCgw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E107A553D5;
	Fri, 18 Dec 2026 16:36:41 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Subject: [PATCH 0/3] ASoC: tegra: RT5640 card with speaker amplifiers on
 the link
Date: Fri, 18 Dec 2026 23:36:40 +0700
Message-Id: <20261218-tegra-rt5640-amps-v1-0-8c1d66b818e2@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMwQrCMAwA0F8JOS/QVq3SX5Ed0jbOCs6RVBHG/
 l3U47u8FU20iWGCFVVezdpjxgR+ACxXniehVjEBBheiD/5EXSZl0n6Ie0d8X4x2NUdXObsjFxw
 AF5VLe//O8/i3PfNNSv9GuG0fvm2N5nUAAAA=
X-Change-ID: 20261218-tegra-rt5640-amps-3db60dab07ac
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611800; l=1820;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=XpNmhJxqQkLGu+LWA/bZcWdxqtX1tY09ydw3tgQXKOw=;
 b=SZqJ9Op43wYuFiO79RxBzj+NnjCpdEyhe1YA6Dob7uWBOdnpzpAGg0KdcMSmhYxipTSNTTAmz
 j1UrOZx8MRzB3QZgQH0C1Bt+PLxAgoeIU9w2uq6PJW0YEty+V99qyer
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com

The NVIDIA SHIELD Portable (Tegra114, roth) has an RT5640 for the
headphones and two TFA9887 amplifiers for the speakers. All three sit on
the same I2S port and take their data from the SoC, so the amplifiers
have to be codecs on the RT5640 DAI link: as nvidia,aux-devs they get no
stream and no hw_params.

Patch 1 lets the binding list them, patch 2 fills every codec slot of a
link from nvidia,audio-codec, patch 3 adds the card.

The TFA9887 compatible is in a separate patch [1]. The roth device tree
with the sound node will follow through the Tegra tree.

Tested on the SHIELD Portable on top of v7.4-rc7: speakers and headphones
play, left and right on the right side. Playback on this card is limited
to 48 kHz by the amplifiers, capture is unchanged. Both amplifiers default
to the left channel until "Speaker Right Amp Input" is set. On linux-next
the series is build tested only.

I wrote the machine driver changes. The binding patch and the wording of
the commit messages were drafted with the Claude AI assistant, which I
also used for review and to run the builds and checks.

[1] https://lore.kernel.org/r/20261218-tfa9887-binding-v1-1-de17642863b8@gmail.com

---
Alexandre Hamamdjian (3):
      ASoC: dt-bindings: nvidia,tegra-audio-complex: Allow several codecs
      ASoC: tegra: machine: Read nvidia,audio-codec as a list
      ASoC: tegra: machine: Add the SHIELD Portable RT5640 card

 .../bindings/sound/nvidia,tegra-audio-complex.yaml | 11 ++++-
 sound/soc/tegra/tegra_asoc_machine.c               | 53 ++++++++++++++++++----
 2 files changed, 54 insertions(+), 10 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-tegra-rt5640-amps-3db60dab07ac

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


