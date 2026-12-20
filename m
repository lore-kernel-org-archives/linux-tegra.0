Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797742516;
	b=Oe5dWanFFMZUXofzKOpasj8f0VrHUV/Zb6TUh9MskCkJ9NGG1y2R7abM7oKaJl9HgqW1
	 6Qu1zQde9fonO5qy0PgnWnPSLWocZ4iGjgr0/bfcqHAdwKxmu4Chaz76i5ce9KKLJUFGu
	 B8y5Ylzxzu5x0dW2ZeAvGI7G5+vgVt7zHaIAl9ciMzGLCsYgKdO/k+k7C374pvxVICZ0e
	 9rz5/3cv0nmhiQ5kFv1fRaZFfc6FHnXQ+vDcREErRtLKRsRczGacUL5saZTwXAkSQB8n2
	 Bi+FmuISDmG05sbNxMtZv6nWNephl5PgSti7fw65q6wokO42KwcYxCpOfl9ZYLInljQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742516;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0i8G/EKkYKKnfJSz0VmG0zVHRp6bbBCw+FpcmypbOSs=;
	b=vZGFGnnGUs/+G/ZM3wCU9V0e4rCX4yS3p5iOsFCLcbIXcPA01XFmWfTS02xm6TjGRvrG
	 DibZzHy6qG1SAHaGdHwKaRQ1O5lDU9oXQyh5r3NiyI/20bUq6yH3JY0URMjGQv+4kau1b
	 V7XMkf3oR0a4zAVGw3Ee1Y/T6YU+KkUQXuM9bNlURNcX+1vaRWBlltQDSzEr5SkDHWFrj
	 KgdkyI1pJowRRT51oP29A+xFdcHGlRbwn0fKvTcFjFbvqKwR6hGNwUWunz3RD/Pf2rcoi
	 QirCYJLheNC4xAp77zOqLh8Wzsy9DJN0yJ6Xsu3+x5JMtoPLb2YH82zksmtPEnlMJQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCLVAT5A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282A0606A31A;
	Sun, 20 Dec 2026 04:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCLVAT5A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797742515;
	b=GUGUl3BdB75w/WT5ire+61DbRXElLBre3vn3GD52hhK343r09+vxyRt5X+N7oHNBPNML
	 WtYKw239Te2jfKbEfc3/ivHrumu6u0sI7ZBD5UjM85YksT2iddPPv9QGU4GhjExaVUoFO
	 tB5VwWfVzH6K+YxReOSWzkVt4dvIm84NVCdaUHCGmvNc1Z71Yt3JNMvMjm0F/J14cpLAl
	 sy5pC+UKlLyEqAOeGwN2ZhKp6Xsay3ccPX2pO3EhmhgjBgTkcaQYoly4Ste+oiXJvhvxY
	 50Ow8ZmNEY1fqBPVHJ5iIWGz9IXKMQ8kXEbis7T7nobpy0pwuFGfdX/x1tW4Frzn3Hw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797742515;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0i8G/EKkYKKnfJSz0VmG0zVHRp6bbBCw+FpcmypbOSs=;
	b=VOhYKgKTl+lTBCe0FJI9HudEALMe2YGF1g3h0LLUmZmkIu1CUyYVzqmewVvGmuHOVPsj
	 9zJ5GhF/OBHRUoRXJdSzTCkODOjZNFLwBRDCZp1VMf44tQ+zF/hF/7qc+tO17FPzbjDu8
	 BHOyn5Giofhj22aYD2t6Am7vpGnpCZ1O0zDc+GpgjW/jOEqjiiVr3/glKhYPhsqx+NWkY
	 Dd0mQ8HJpmWOHL+to8TY3NEaomudlZSP8KcDSaoH4yQBE1LG2W/LEP4iXXosJ66wFqoxk
	 WZNv8C8aTWmha2sqpzHY+TSRnnH1u7U54sJ2WtRZSdcCEHC91UtijRW6nI+0eR6fqPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3E9E31F000DA;
	Sun, 20 Dec 2026 04:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797742515;
	bh=0i8G/EKkYKKnfJSz0VmG0zVHRp6bbBCw+FpcmypbOSs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=dCLVAT5AdCQGAQ4i7YsDUzu7n7wPsKrmtALjRGwDOU0ewQhWIfKmbX+MjQkhAhsr8
	 PjeSDFEk/e6YwWIlRBmkcBu6fuD3Vs53qwcSOPVia/RLsIIwBQWqILssNVYtSdQXLB
	 KSH26lFQnj1bm1Fln8gp1vboF7XeXqnNresjUF4UyZIWHhfX6WST2emhSzP2zRQ5LM
	 Hr8dPZ/qZ9cl+zZuoD/acSDa9nImxwEnfME3MfC0VduL+nLnxaWRkLJwpGsS8RW4cx
	 8JXyPL+BSrbWy2FBmixp+62kYw6S1ivlsTVpP/fyea8FfNCBoCm6uZfqLmGr/NUPG4
	 w1N7/QNyNZMrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 98B0955B0A;
	Sun, 20 Dec 2026 04:55:14 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Subject: [PATCH 0/4] drm/panel: Dedicated driver for the LG LH500WX1-SD03
Date: Sun, 20 Dec 2026 11:55:12 +0700
Message-Id: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMTQrCMBAG0KuEWXdgMlTRXEVcxPi1HQmxJP4US
 u8u6vJt3koN1dAouJUqXtbsXig43zlKUywj2K4UHKno3qsK55HztBN5L57nWJD5CPSHAUkl9tQ
 5misGW37n6fx3e15uSI9vRNv2AWUCIq51AAAA
X-Change-ID: 20261220-lg-lh500wx1-panel-9ee48fec20a4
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
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797742513; l=1526;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=a7DcSDfrXNFB7AlD6o88EqCfBE1fvC5QlquhbXir4VA=;
 b=xRs3gKoeU48usSExXH/F14weMCFOuaGu7cQQDZOsi1FKYAVZ+s5ZrUeOr7oosqMbEpWoMCMey
 gFkOuvyeNa3CyIaPprNGTZZiSwLbmwFSd/Hrw4Z4bqoqSHCSHiWZqKn
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com

The LG LH500WX1-SD03 of the NVIDIA SHIELD Portable (roth) is handled by
panel-simple, which only works while the bootloader setup lasts: after
a reset or a power cycle the picture is smeared.

Same approach as for the LG LD070WX3-SL01 (88a18859791e, 02349a513683):
own binding with both supplies, a driver with the downstream init
sequence, and the 2.8 V rail handed to the panel instead of always-on.

Tested on a SHIELD Portable over panel off/on cycles. Patches 3 and 4
are for the Tegra tree.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
Alexandre Hamamdjian (4):
      dt-bindings: display: panel: Document LG LH500WX1-SD03 properly
      drm/panel: Add LG LH500WX1-SD03 panel driver
      ARM: tegra: roth: Add the panel reset GPIO
      ARM: tegra: roth: Hook up both panel supplies

 .../bindings/display/panel/lg,lh500wx1-sd03.yaml   |  66 ++++++
 .../bindings/display/panel/panel-simple-dsi.yaml   |   2 -
 arch/arm/boot/dts/nvidia/tegra114-roth.dts         |   9 +-
 drivers/gpu/drm/panel/Kconfig                      |  12 +
 drivers/gpu/drm/panel/Makefile                     |   1 +
 drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c     | 241 +++++++++++++++++++++
 drivers/gpu/drm/panel/panel-simple.c               |  31 ---
 7 files changed, 325 insertions(+), 37 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261220-lg-lh500wx1-panel-9ee48fec20a4

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


