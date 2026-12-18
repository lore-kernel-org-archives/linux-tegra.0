Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607866;
	b=sieubIdpaC8fJr4DhyLVJNvyv8M9+VWQhjDpHGlIngoJZBq14A1FUhVovQFGQiUcgejW
	 n5FqBLR/5yXebyV4JK4aMtjeAxvEkKUY9TjV2zbMBJBN2PA22wYvuhapfmYvD1JFafQ9L
	 OFFvkBHmgyre3BJgkoS0KRyktnmb0vZGtYDGtYXh3rjeAzLQupl96QkoZwiO42XBRco+V
	 fbzcy5nKAdm3RXVvtDza09VCCaW+hwkLaGQNZFY5Yc0z3NTEsOUvNF3eP+FpBn5E9ORO7
	 FU7Qk4RoWFUAI+Y12Yhef71kElgsCQSlX7XdGvinh7uybGp0Lhcxo9TKSD7hK1A5Fwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607866;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WnsfPbYT8FQm/7Da1f3Yzxv2B11eMsVs3gMUYed+0eE=;
	b=14RzXJ3JxhboE3FjRDNQG+YuMZ6nW9Zr1UAPUJG74E4G7/LppmWYd2zbgo0Q3+efuZuK
	 cxVIsGeQ6TQyFrzwRgCjYfmdCCsFFPp29WsTEiaSp9jacvPP20CIZSYjZ5+jHVbXWwU5n
	 flxkDrSpkcGxuh9ifio8Hn/N7Yk63IMnl1CHlKj1q8Gb6S4aI8vz46hbqTCwpk8XMDgF7
	 f0bqmV6J2nLxB64rk7/xxI1H9AP9C0knafPpRjgIUDkVLmnT2UcAGgHvCwBVqTKwIVptE
	 KhcrP3fCkSHnxMaUJf2RE6GFUKscbRCXMMHCbCC32DeA21kMpBZwVkWKFm7oe3Cot5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJgnniGe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C28606A681;
	Fri, 18 Dec 2026 15:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJgnniGe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797607866;
	b=j0NjgQ033YsmQaGju/WcFgxSL0FTmgWChvn5SgZQB90iqhGUhQHozlIbTkhPvIsSWRAA
	 TsVBxhALBSi+caf1oFQHnln5Bx2PHULVJAguqxngCMoRIl4lyHMdiOhZKB5bgwo6p6hsE
	 lDUEyE0yp3X8TmqlO7oiMgBn6qFKSG2Jo7yJO/s8HJYd9pxDlMTPg1T1PXqj1+OoIs0qp
	 G3m0kkPri3AGEy7KNf6FAXMWQCQ/VIXM3ziuySDF1XTDDqKISdE8SUK/jiaVPm66w7bVS
	 7uKCqw24acmdNFfbz3p/QolsP2mEIZgyYFQIBkJ8DyDUvUQT/5mUauFkJzEXl/awt0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797607866;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WnsfPbYT8FQm/7Da1f3Yzxv2B11eMsVs3gMUYed+0eE=;
	b=BVPCBiIPFX4avLz4XiI1nPy0/zwIcc9i/F7C6O0KPhpBV+wQcuIUy4MnqEoFqCyQ05gV
	 36PfgfmdkB+hHAKsF2zN4pL5so1QPZTWXtP7QAE/E+bGb4enYr8prL90mla20TBTHDsAZ
	 Rw2RMyz44BHVhr2uW9t4Ub8uNK2PQi0XEhqvBjaYAAg96IY0e3K4P+gWKr2cxbUSX7QSL
	 CP+GzwcEkHtspSFwOjP37mEVfTox2d2W/imwXt2snoS17UujxNiDaEHLZvyWHuJ+6rZY4
	 sbY5EEkRx93cX4A6QG9wFfxNdZzZreo3wooDKfZifXvI4RkFZTM47O9ioBgenT4BlUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B8C01F000DB;
	Fri, 18 Dec 2026 15:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607866;
	bh=WnsfPbYT8FQm/7Da1f3Yzxv2B11eMsVs3gMUYed+0eE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YJgnniGeaXBflo3IsnWDPNKvGbx5yqLu8mt6gba6U7TlpPEuCkzMeeyLTKXqqLzLm
	 o1TE9KIyCoBf1T3din6m6OOfCZoC4dqeLb0MYq02x2cNY6ftFbk6GrabdQh53gYuKg
	 ognaBJJzXgDvwD1p8FuJIh5wdryAnvslnBXyTQ3L1YmL4IUmSP6JIGj6YeXhX8mrDO
	 DAHSpVYPn4reTDN7+e5MYwcD2KU/ONEnLkt2Z3O/BELeEJs/qxR9Xr51y1mmZlHz5g
	 yEFMFwcapviOrVnY2OkUV2qBod+1SM3bIV6VDhUcqoCYIa29+APMBvHvZ+yfgdTWy9
	 mmQrUEMWuq0Kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63E7555373;
	Fri, 18 Dec 2026 15:31:05 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 22:31:05 +0700
Subject: [PATCH] ASoC: dt-bindings: nxp,tfa989x: Add TFA9887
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
Message-Id: <20261218-tfa9887-binding-v1-1-4f0f3c6c4096@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQ6CMBAF0KtM/pomdJRSexXjAsoUxkU1LRoTw
 t0Nunybt6FKUakItKHIW6s+MgLZhhCXIc9idEIgcMvOsvVmTcPF+96MmifNs+EUHZ87cSfp0RC
 eRZJ+fuP19nd9jXeJ69Fg37/170rncwAAAA==
X-Change-ID: 20261218-tfa9887-binding-2fc6245e63e7
To: Stephan Gerhold <stephan@gerhold.net>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797607864; l=1567;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=Ts26a7EPqTvoUG8h1LEPOXLPy76cDlGcC+ZbHllJNXQ=;
 b=CKiv+/wWxwK8nttM5Bz8TX9wXpdvmoqnP5gylcU9MdxySyfs9GvuVsUa1HZYZgMSEdWEGUb6y
 JkX1RMNQgtHDRf6v45GjvhU4NSKXMW9gjtb8pdrQ1Qtr4HwUqUBEMxm
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

The two TFA9887 amplifiers on the NVIDIA SHIELD Portable report the same
revision as the TFA9895 (0x12) and play with its setup, so describe the
TFA9887 with a fallback to nxp,tfa9895.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
The NVIDIA SHIELD Portable (Tegra114, roth) drives its speakers with two
TFA9887. Tested there on v7.4-rc7 with the existing tfa989x driver through
the nxp,tfa9895 fallback: both amplifiers probe and play.

The board side depends on an upcoming Tegra series: a multi-codec link in
tegra_asoc_machine and the roth device tree.
---
 Documentation/devicetree/bindings/sound/nxp,tfa989x.yaml | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/nxp,tfa989x.yaml b/Documentation/devicetree/bindings/sound/nxp,tfa989x.yaml
index fd2415e231eb..d3e2abd16037 100644
--- a/Documentation/devicetree/bindings/sound/nxp,tfa989x.yaml
+++ b/Documentation/devicetree/bindings/sound/nxp,tfa989x.yaml
@@ -14,10 +14,14 @@ allOf:
 
 properties:
   compatible:
-    enum:
-      - nxp,tfa9890
-      - nxp,tfa9895
-      - nxp,tfa9897
+    oneOf:
+      - enum:
+          - nxp,tfa9890
+          - nxp,tfa9895
+          - nxp,tfa9897
+      - items:
+          - const: nxp,tfa9887
+          - const: nxp,tfa9895
 
   reg:
     maxItems: 1

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-tfa9887-binding-2fc6245e63e7

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


