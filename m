Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.128.194.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019908;
	b=3uVSCXBEQzqtf8awHTlSB98+yRtv8T7iP4gebgaqyHr8cPNa7hox8FKu410IBW4yFnuz
	 sNmAXOl4hP5eTORTQgtOPPWRrpI8PjjrLIa5YOrbTRG4tESa7rQW1/XaqTAGRqYChM5AR
	 EcTMcbO/95CJlwDHJ51Aw8oEHM0H2d+W1uqd5/mKuLDJJ2JmMGEeDdZ9RGyXlK5nBsk5s
	 S6TwUp2VyhJXh4vLbUCVe5zzQcpweJodQ2GqNraKgBXs0FUl2dCpNK2OD4IXAT1ZilRam
	 Flwi4MY9oBkZZsKjgE4F9I1Qh58M2gC/yXkvNpkqzCjuFwKHgT/j4BWjDXhQnRDfJuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019908;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b6ROEvOg2vgXn2vzni0mXSo+/BEggHH9YScuiNduQDg=;
	b=y7NluBi8u3z7xHpVH8Fx1RjFO5k6uywpLK13NU5zBa3re6b9Yhj1NFVga/vO3NdtU2qx
	 mSbOXkKnjfV2JAjTsk1081mPxf+0FJnTEqCk8VRHj5B8fE5V4r8JRl8bWblE3nrONeqRA
	 QVx/16yA9tVJLqsEs4wx9gFqnDrWPZ5Wu9kvfC9hWN3O9pp+lsXdg1PEE+ELNVzHwJZH5
	 zMSFYBRbPd8RWHmy7fRMc7Wwr4GPrdufoeh+iUXluZ+thaW96ZdNapqxMC7SEkIg8qLNw
	 Q0iaDyWdDRfkdQRyIPIATKeUSd2yZ3Dh98qMIUj2pz5utl+w1Ne0F6Ptaor9nYj3QGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ucgroup.io;
	spf=pass smtp.mailfrom=ucgroup.io;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=SQeSvFyu;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=HvTQm4TC;
	arc=none smtp.remote-ip=49.128.194.67
Received: from starwalt.ucgroup.io (starwalt.ucgroup.io [49.128.194.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FF7606A31A;
	Wed, 23 Dec 2026 09:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54FF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ucgroup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=ucgroup.io header.i=@ucgroup.io header.a=ed25519-sha256 header.s=v1-ed25519-20260727 header.b=SQeSvFyu;
	dkim=pass (2048-bit key, unprotected) header.d=ucgroup.io header.i=@ucgroup.io header.a=rsa-sha256 header.s=v1-rsa-20260727 header.b=HvTQm4TC
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798019889; bh=b6ROEvOg2vgXn2vzni0mXSo
	+/BEggHH9YScuiNduQDg=; b=SQeSvFyu/gWJMW8TSKA31yssc9vusoaZ1CUpOfRDb+uw7pOFrN
	3fjxSCjrDLLFx7/peqYtzZ4JUkQxuAOIWXAA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260727; d=ucgroup.io; c=relaxed/relaxed; r=y;
	h=Message-ID:Date:Subject:To:From; t=1798019889; bh=b6ROEvOg2vgXn2vzni0mXSo
	+/BEggHH9YScuiNduQDg=; b=HvTQm4TCAx3chYkCiNSQZwcMgbkf2/C9skmr6CURmQqHrlVWHq
	G/o3ydvtIISsXU/OfECqIXfojtgTS5q1FGOXvB7JTyvZ/iW7bXhYztnEZzZGUd5L7T23fvvHl8X
	c6fhfoCXUm3XzYkDK4wOynCGRnUWZhhOIdgf4nSj5OiOTVGZzGiFqtrjP4C09mmhKn60KIje2ii
	2n+7UtzSaWy6U7PE0WPGj7CKT0znR8tQkc5d5Thw/+mrW1dbcBVUOJbbK1RaZ3s2SJ8HXd+2pTG
	9taeo2dQ0YBr3X9zOA5MQGIKTd6eOfx+krlQXw6GuVujCZ/oEuBCtvRd6K3/7PtUbTw==;
From: Bongjin Jeong <raum.jeong@ucgroup.io>
To: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: tegra: Fix VDD_3V3_AO voltage on Jetson Orin NX/Nano module
Date: Wed, 23 Dec 2026 18:58:01 +0900
Message-ID: <20261223095801.1353-1-raum.jeong@ucgroup.io>
X-Mailer: git-send-email 2.43.0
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

The fixed regulator VDD_3V3_AO on the P3767 module is described with
33000000 microvolts (33 V). The rail is 3.3 V, as its name says and as
the same rail is described for P3701.

Fixes: 13b0aca303e9 ("arm64: tegra: Support Jetson Orin NX")
Signed-off-by: Bongjin Jeong <raum.jeong@ucgroup.io>
---
 arch/arm64/boot/dts/nvidia/tegra234-p3767.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/nvidia/tegra234-p3767.dtsi b/arch/arm64/boot/dts/nvidia/tegra234-p3767.dtsi
index 9e9e80d57..8dd479f43 100644
--- a/arch/arm64/boot/dts/nvidia/tegra234-p3767.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra234-p3767.dtsi
@@ -165,8 +165,8 @@ vdd_1v8_ao: regulator-vdd-1v8-ao {
 	vdd_3v3_ao: regulator-vdd-3v3-ao {
 		compatible = "regulator-fixed";
 		regulator-name = "VDD_3V3_AO";
-		regulator-min-microvolt = <33000000>;
-		regulator-max-microvolt = <33000000>;
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
 		regulator-always-on;
 		vin-supply = <&vdd_5v0_sys>;
 	};
-- 
2.43.0

