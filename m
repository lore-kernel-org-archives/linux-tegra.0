Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797875646;
	b=zkziaCnkHBnZSxBX4DsEDuqUqRE2ErZyZlCeYYfnkAr3y3Ds4sMgwa8wYbxnJx232SjR
	 9Y+erVz6u5zM82SH2a2Dx7eSfxdm7kiiVovce3p4dHLc52DSrYoigrOp9um9y/CiuPT7q
	 L7G5a/LEndbcWeqHS4k3lqXcMbIwdbNTSZuxwNGP/QCYKCObhuOK08MfbtT5InrnSSWrf
	 jGBBYUS/LkKc62/C6c9pm32NQQb/tUE04rYUynsfSYbjgFyNz5kZIBvjhMfd1XznyMpvO
	 iXjm5PQ6lBQVnx7soJDZkTGHW5+aklz4xIcEGA31G3iUVtmtiPpFz7tk9t9fk49G95g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875646;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ueXw+S+Im84kbgj+K2T99cXYChJ9d+4TrIIrWYKfm6M=;
	b=k99SfZx0Zipf4tNkq1G/6EgcUZ8lcqFdu+QGipdfSuWckLab2zR8X06B0cYZeucvMlZ5
	 f3xD6RMvYUHrqnfqunK1yIw10tHISycrbpJxgIMZpx4vgUXuIf+VxdZb/2FxwBwDpL1z1
	 zTtcacdpB/mn0/Jx5ljYU8kC8S47o7J/WgD7q3H67Mwila9bNNfY3WA+BIz+X6t+wQxZZ
	 1/Ep+Q/QXL/SAdGEaZITzFZFWk5SEusTyLBzX25h064+ZRva5W8fSrwcrdGAaemEvRLVH
	 sPcN34UgleM6WD7kjWXYQ+XnoGXHHSnE4hXJl3olv7ULhSfbBie0Vnk12ShioWax9Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5Goe7Ay;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16EA606CB85;
	Mon, 21 Dec 2026 17:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5Goe7Ay
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797875646;
	b=nn+xRALzkde0069Ol0mEiRq7FEwNZLP+IeBQMK344FE4cCYvLHxWKBWKlULh9qicxQPS
	 b8+RGypdXMYZkAvCvKzrD92VTtKkadSgTDKLMzQYQgzDaxLlPhYT+cQ/tkF8tjpYMA4Ch
	 1dG/ZQEp/mw7BmbJJJw2eoRQBgP3PXKavqJcAE87aUV/ijo7sDdsSTA9UtW/kbAYcEmdg
	 pk04lTgmlslf6F9SwuPHi8AueOTgx3W8W7ZT8Cjv6msAj6Su9qUTveK6pVRspm3voeO2l
	 uR5alhC6h8sEKlgNiXaV6MpAHh1R3rlhuDvH/00o2HMFHRldJWLbzNqmr/swDhyVMJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797875646;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ueXw+S+Im84kbgj+K2T99cXYChJ9d+4TrIIrWYKfm6M=;
	b=XZ+StrS7xhDa8Mc9c+gCTByuNORmC0UKQluFtXjMdpK4y8v5WbooPptHIpPXV51dJSAH
	 szeHR/MQ2h4zDnz52RyPATjgrcIixKVWwK8rNXmq0Mh74VwKIa0ManutgXfnmxCrrXP0B
	 6WO7OEGl1PWwJNeIAVClY4aphJa4l6VcjWiZLAio8/1FKqwO+DaTohduaP551y6CXh7+l
	 bygbQZAV0vGSH11FKZFUgiHz1qAlSeWKt1enqoROvmPzSW/Jtsij8dVokX63wIBmOKLhU
	 p9AOPBXe70/wgeEyCzMg7oZUR09K+s4tn8IM4bNFTTtFSWEhWRktyZLgWs0kSACdp4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D18221F008B4;
	Mon, 21 Dec 2026 17:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875646;
	bh=ueXw+S+Im84kbgj+K2T99cXYChJ9d+4TrIIrWYKfm6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b5Goe7AyXJZqEQfDBc9Ucy3PMrYJazF8VtAXGu6WN3dAGJzj2Lvy9oIcXFQs3bzJP
	 QzxAxMDMyTixEAMEKO3QR+3xYXRD8mLNl37DYG+YuyDGEjECrmoWtHKHwyb9oQOf43
	 /C9eEBYZg12I+feLdW6IkjfB73PhQQ3ERWQSIAD094FCsctDaHtJerckakM+zHNIhv
	 CCqID+z80wqZnhA4igPfJiKeiM0rhVsaxk4bX6oOhCkeCcZ+XU8zDVxxhfZ/yttPII
	 HvZkhXHIm+9Fkyg9yO4+wq8P5GOzpjNVB26ATvCW5X1qVBVtQhXgBsuOglRXe4oRMp
	 GnNXZYL5kZHjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D511563E1;
	Mon, 21 Dec 2026 17:54:05 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 00:54:06 +0700
Subject: [PATCH v2 3/4] ARM: tegra: roth: Add panel reset GPIO and power
 supplies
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
Message-Id: <20261222-lg-lh500wx1-panel-v2-3-6d3c57df97a5@gmail.com>
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797875643; l=1372;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=nXmzTrJNVSs8cU6TFSuMOeB/Xq1wCWmFRm07EkucXCI=;
 b=sqprB1TiWIutpo2XgKzr3D82EcWHkKjPTY9LH8X9FEsUe96OwZKMZDHfAvfTR/MjNLfHVNf4p
 qG7UhfEyXqzDdNjcxB8AdF+GpCrhB0Fbtn4vdVmUPohhw5ltiIJWIBH
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

Update the LG LH500WX1-SD03 panel node for the dedicated driver: describe
the PH3 reset line from the NVIDIA downstream board file, hook up both
vcc (1.8 V) and vdd (2.8 V) supplies, and drop regulator-always-on from
vdd-2v8-display so it powers down with the panel.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 arch/arm/boot/dts/nvidia/tegra114-roth.dts | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
index f48d5c37e848..dcae5bc66911 100644
--- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
+++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
@@ -43,8 +43,11 @@ panel@0 {
 				compatible = "lg,lh500wx1-sd03";
 				reg = <0>;
 
-				power-supply = <&vdd_lcd>;
+				vcc-supply = <&vdd_lcd>;
+				vdd-supply = <&vdd_2v8_display>;
+
 				backlight = <&backlight>;
+				reset-gpios = <&gpio TEGRA_GPIO(H, 3) GPIO_ACTIVE_LOW>;
 			};
 		};
 	};
@@ -876,12 +879,10 @@ smps10_out2 {
 						regulator-boot-on;
 					};
 
-					ldo2 {
+					vdd_2v8_display: ldo2 {
 						regulator-name = "vdd-2v8-display";
 						regulator-min-microvolt = <2800000>;
 						regulator-max-microvolt = <2800000>;
-						regulator-always-on;
-						regulator-boot-on;
 					};
 
 					vdd_1v2_ap: ldo3 {

-- 
2.56.1


