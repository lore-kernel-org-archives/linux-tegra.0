Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798182905;
	b=KEK3iFJ1YUMwpkxEMLNtWbYsj+sxMlDQo7HVWlYNZeVAOt28fpbVayEU1S23b4HWsgD1
	 OXPyf+oKzGQmpGhZ8v2A2CVE5V+E3gdybMjo6WZ3cjkdn9On6750ImwK2TKGeo/Mx5azb
	 01ScZ/EBjwY2x69cY3J8vkincQdh5GMEA8zu+oturvzcmMlFuY5sd99eX6s9Yv/uBxknE
	 0el/ddwqeTvotb8DPbSvU7WIlgKHSeYq6tNb2TZNryT+Kb1NUMkL+gXU9qvQ8Em1l9hPf
	 Ooz4H2Uj3QY4trPtPBt6JZg9w42Jmm0UDWdCgpzkvFiLdZtjm+3UxCv7NedIpfbMttg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182905;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6we2OldVPvVadSAuri11PmmRgzoZN9u8IJEueSg3dRI=;
	b=SaYBENmTJlzMgG5mYcrNkzXDLehWtJcDVIxgadCg/gbZPwcgZZnBZuF76kaWC181vkie
	 qE18hHvJCPsKsyiYp9/GNVbnryr66JfkLQV761id3cBc8ymORuAZB5wRy9O1qdDu2eupn
	 u3fd0fD2EWez8keYjVEnpcRDxMqscU6Sm+eljMEu+trRih9cg3P6MViVg7WiSiJKJJ+p0
	 eUU/U2JkkhwhEkjy2F4pW8O6pr57qo4fND6S4isYIiVsigl49cpgybxuZWBZ8ZXnrNyGV
	 H36S1o+3jjwHWKKrLvTO/ElC/Gt83mlxCsb0e9U9btD2ixosSbjBXat9K4o27lrjLrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XiR/sLRh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E968606A33F;
	Fri, 25 Dec 2026 07:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiR/sLRh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798182905;
	b=eKboywJCM2woTnA/1rkXG7s38xjqwHjGINXfjgh8xhCQHf2rUm4hJBsCthgzssbl20Rn
	 zHE/zX8qP6XlxmT/6zgTtjPYcxzIpCkS8cIWNdfGlKc/vxKI5SZdNgoJ6X0ibv2nh2FeT
	 oyCK6bJMKCiKaim26Li658C8vihHPX3GvIqqk/LPqGBRtQDfcJIcA41FRe0X2qpdiTpMH
	 tTvfyhzKFAA9O33F7+O8qPiwddciXT705BEDXgQKQmcnwIB5EVwajm4SgSIbJ9SeNpmIj
	 fRbKI4XdKmhObHGT+avYh/uSQWe5jEARcwPNYSHiGeZHdoOs3rcHPYZnn9m4hEv18LQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798182905;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6we2OldVPvVadSAuri11PmmRgzoZN9u8IJEueSg3dRI=;
	b=QgI45wBfT1Xeu2AYGgZj5LkO33Y/EVlci2DZJ8264ocNnDLGCPY5UpRZVPFxhKLArT/J
	 BATL0Xvbw810CbB3QyJEgzGWfGigEObdwI4iwZXJYWTrcAUq8eQKH9Fd9ST+3w+j/aah1
	 ZfOscRdGjjkj+woFwGzCTis1U87dh6vqsznVVw8tH0nZaKZVRh88tQwAUoVKhbza6ucLr
	 tkLyZd2JlQwzYOxs50U8JXoOBhk9RH4bG3zNy2fvBPtez8pRIcyGyBluisuWpx1ClhKzl
	 44vswrOF44FCPQJwqiPue2mb3igVPNDA+TOTuKdzj2/zTTWT0bknfD55xhhVAD9SvsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E8E01F000DE;
	Fri, 25 Dec 2026 07:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798182905;
	bh=6we2OldVPvVadSAuri11PmmRgzoZN9u8IJEueSg3dRI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XiR/sLRh3XA4Ldocav8Yt1SAy/v0PflktHHnbz1jihyp5s1FnY0jmjIBvuUsa3HIN
	 KaYwh/27PxWh8IkiUItzbSm3tV5/4KZi79XRB7J0eyOvAeG0k6kjiXBr7qzVvupH0F
	 oUnwEIoe4VpDrFj9bdHGVJfs1FL5r4NaNnMmvl10TId/03p1mHjYgUKijH9GVapf5O
	 x3DbK7I57bNN40mIQvb57M1rc6ovksSMEiTn1XVWfWgWUPwFNlWvGldOQCFzHA3z/y
	 AcmMcsLE8FSRdU4jqzi8TFtjZEO2lrC9JOjniA7IGzf0tL73+yCHhMoPsjn1iWHHjx
	 lw5GtBFVu4xOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 27558578A3;
	Fri, 25 Dec 2026 07:15:04 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 14:15:04 +0700
Subject: [PATCH v3 4/4] ARM: tegra: roth: Add simple-framebuffer node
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
Message-Id: <20261225-lg-lh500wx1-panel-v3-4-bba2e4f7432e@gmail.com>
References: <20261225-lg-lh500wx1-panel-v3-0-bba2e4f7432e@gmail.com>
In-Reply-To: <20261225-lg-lh500wx1-panel-v3-0-bba2e4f7432e@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798182901; l=1769;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=fdogzlE4aKIRLbmlm5o8W+yX8kmlUY7GFwrp2pnDqKg=;
 b=XX1S+9RWr3Jc0ip6AUVo90xAOkesZSlbPlcFb922iMOwAH8KxkLQALoz9yJVlKvGOpY1CNq88
 beEOW9VCL/rANgHWlebJs7TUZenPAYVgsZP3Y07devLkHwEsUc1Anzr
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

Describe the bootloader-initialized 720x1280 a8r8g8b8 framebuffer at
0xace23000 via a page-aligned (3600 KiB) no-map reserved-memory region,
along with its display clocks, power domain, and panel supplies so
simpledrm can keep the display active until tegra-drm takes over.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 arch/arm/boot/dts/nvidia/tegra114-roth.dts | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
index dcae5bc66911..e936a2782dfa 100644
--- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
+++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
@@ -14,6 +14,23 @@ chosen {
 		/* SHIELD's bootloader will place initrd at this address */
 		linux,initrd-start = <0x82000000>;
 		linux,initrd-end = <0x82800000>;
+
+		framebuffer {
+			compatible = "simple-framebuffer";
+			memory-region = <&framebuffer_reserved>;
+			width = <720>;
+			height = <1280>;
+			stride = <(720 * 4)>;
+			format = "a8r8g8b8";
+			clocks = <&tegra_car TEGRA114_CLK_DISP1>,
+				 <&tegra_car TEGRA114_CLK_DSIA>,
+				 <&tegra_car TEGRA114_CLK_DSIALP>,
+				 <&tegra_car TEGRA114_CLK_PLL_D_OUT0>;
+			power-domains = <&pd_core>;
+			vcc-supply = <&vdd_lcd>;
+			vdd-supply = <&vdd_2v8_display>;
+			display = <&dsia>;
+		};
 	};
 
 	aliases {
@@ -33,6 +50,17 @@ memory@80000000 {
 		reg = <0x80000000 0x79600000>;
 	};
 
+	reserved-memory {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges;
+
+		framebuffer_reserved: framebuffer@ace23000 {
+			reg = <0xace23000 (720 * 1280 * 4)>;
+			no-map;
+		};
+	};
+
 	host1x@50000000 {
 		dsi@54300000 {
 			status = "okay";

-- 
2.56.1


