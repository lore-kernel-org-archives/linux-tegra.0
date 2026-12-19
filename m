Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677128;
	b=UI4trAYYr/FDnXSiLyINMRhPcTcAbNmO8LffPDd8GVU2aKHI+1+KolyZJR2XgdCOlr0k
	 BWl3JhSdx/IflZ2D77/iopvtYp1dDIdNyI4OB4EWlrCdPKY/a5EqGPf71bMRiHKLUKPm0
	 1bKERUZnzkQi2wyiNSTmbMWlyIgaOCwheCOuMO0RlbNqRmE0mmO4uW+eHc7DCegZDUzyS
	 vEhlBeJNLf+JWW3lqi1uSd4T+Lu6eJoosTjHVsyvfaqASFSFES88BcbgWtH02FCh4OI4i
	 IoED0wGpJ6xTgs5W0Ic1s9du4G4mIZ3msnNPyyfMR9Rm/xfnR9BSZHLTfGod1C3eDcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677128;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lXeinsHc47gQrzy0HkXCluzRiEIM4xlJFih8uIfpJRY=;
	b=x3zRuTVrjkMcLr5LIrBqtcAGY/a3zF9cEMvUG3DuHbhNm0JVSSsdOlc4Y9gCFRcuUR1T
	 ix5E1THLI/RtQbLM+2VZc+49bbzewsVSw2dKAscB/75LTbkAn1SCqcnI/kHHYjGv3cfN3
	 c1Bs0OdRjEaY2NNyV7HRKzu9Ar8WANPE8iHMti471/mLSfISXROr6Qn+IMpL6/pchMerU
	 ZwPP2nhv4tqBSgawQpDa0zS6skBRYDvTIUVKajrHzFBFAjPFn3A3DgQW7CEY8kiwMcOPC
	 R461EFbnXVfkWUTK6EQbNaA4ZgT+60eotlaNOEukkyiSKM5OwB2f8eTySUwZSJU5yXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXyuCC9s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C931606A336;
	Sat, 19 Dec 2026 10:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXyuCC9s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677127;
	b=I3/JzqChAvgInlEtl/8NyuZ3DkE+J7j2q5+OkCjnneTDn7KDUKNiqnprJEfHW6paxSPV
	 sHHfk0Y3Pa2kXPszoOYKgUh3AaOeelnErqxrWo0r/hAOE+mzboX8ASiRz0AAH4Ovro54S
	 Cci0Z28b5KNGiYNNT1wmqyCRwFVR8P6iOeUAghS66KadbcqG+pbhBZigCsDCbwEA2QXs8
	 DWuqeF79dc8WkzmYftiqm1RSHN2wanlOZeJ1PhjBvh6rZ76b0Kq1lFaX8X0irTsxALmPQ
	 LlytTHJ/X0hoElU2p82pGmCFSOI6JxnAeGrvH7Q1kQ6/X17PrkgVYBybTr6Qiyo8GyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677127;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lXeinsHc47gQrzy0HkXCluzRiEIM4xlJFih8uIfpJRY=;
	b=G2OoX7rLQAIzvu/XaMXv0+XJmejRaDXlmLcWIsSsb+IhMsrnLOAyp54IPiKAkbKKaovw
	 jnM5sOVW1eVcqIFqypWWck/DcJPuNdl5PMCBqfYpcx2eUg71+OQIhNutC9uD31ZXHNWcF
	 EtOa1NypWLzPWvq6TIXQH4+wypngenE6g7NdWt7c8WmbjNog/aUUZCq7koYjAYYsrECtC
	 EYXbWYG2YPxDRbvH40cJ8Pf1UxXsKenZUoIHajuX9Fggq/c5NTnqV4YLPi7BLZafR5d7o
	 2SOphxhpz7yDARa5jCnU/WPW5OoWqrbxrO8GcCtfPlpUBNm1ZpB0EwYcdIcxw5S7G1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 072E61F000D9;
	Sat, 19 Dec 2026 10:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677127;
	bh=lXeinsHc47gQrzy0HkXCluzRiEIM4xlJFih8uIfpJRY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=GXyuCC9s3G8BhbY7n/O1Twqn1cjm9tmuIsNx7ILAILfgTx9gZK3BifJYR2Rccs2ur
	 jEWYCiMWDd9l3vD0OkuVsgsZW0swHihcHvFx2CgIUhxvSL0WQolku+v1rAYoVR4zWS
	 gzclhLjLbiPnphSGIa+0mOZcOs+nKEfYMVsr6eHMqq5lPC5QYXhON5dbaAjg+mboQP
	 d0/DHSc6LrsDIEeY3hsAF3LNwM0JZ5NyJpEk8UkONNSF/W9JHgS66lA/nEIYNBhVjJ
	 FKda9c/Tn9eHxJOJbrWeyR4RW8V6F9Hj4HrZsntU/6DgZ426qUhzuC10iYaR7zU8Cq
	 rfVBY1v+IVcMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5FF9255811;
	Sat, 19 Dec 2026 10:45:26 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Subject: [PATCH 0/2] usb: misc: onboard_usb_dev: Add the NVIDIA SHIELD
 Portable controller
Date: Sat, 19 Dec 2026 17:45:25 +0700
Message-Id: <20261219-shield-portable-controller-v1-0-3cd2ef619009@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMwQrCMAwA0F8JOa9gi4jtr4iHposuUtqRVBHG/
 l3U47u8DY1V2DDBhsovMekNE/gJsCy53dnJjAkwHMLJBx+dLcJ1dmvXkamyK70N7bWyunykWKh
 EOnvCCXBVvsn7l1+uf9uTHlzGd8R9/wDPApVBfgAAAA==
X-Change-ID: 20261219-shield-portable-controller-a4b9cbc9b81b
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>, 
 Matthias Kaehlcke <mka@chromium.org>
Cc: linux-tegra@vger.kernel.org, linux-usb@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677125; l=1504;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=WczOK/gatHs/VN2N453dhF0oQ48LJYxvQqeCCO8SBRs=;
 b=Ibku+RF06tNh0kz1bJCz0xHj2YrxWbX9st4Ks8MT6Uv00IBSFGaMpleoqPzvaYZ/tYcYaSNyV
 B86hMi8P9YED4A0Xuw6dm/NOzqSL8xhabZopOW3tW1IgJlQHedQkeVk
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com

The gamepad of the NVIDIA SHIELD Portable (Tegra114, roth) is a
microcontroller on a USB host port of the SoC, with its reset line on a
GPIO. It locked up here once and then failed to enumerate on every boot
until the reset line was pulsed by hand, since nothing drives that line
on mainline.

Patch 1 adds a binding for it, patch 2 adds it to onboard_usb_dev so it
gets a reset pulse on every boot. The roth device tree with the node will
follow through the Tegra tree.

Tested on the SHIELD Portable on top of v7.4-rc7: the controller
enumerates at boot, and rebinding the onboard_usb_dev platform device
resets it and brings it back. On linux-next the series is build tested
only.

I wrote the driver change. The binding was written by the Claude AI
assistant, which also drafted the commit messages and ran the builds and
the tests on the device; I reviewed all of it.

---
Alexandre Hamamdjian (2):
      dt-bindings: usb: Add the NVIDIA SHIELD Portable controller
      usb: misc: onboard_usb_dev: Add the NVIDIA SHIELD Portable controller

 .../usb/nvidia,shield-portable-controller.yaml     | 49 ++++++++++++++++++++++
 drivers/usb/misc/onboard_usb_dev.c                 |  2 +
 drivers/usb/misc/onboard_usb_dev.h                 |  7 ++++
 3 files changed, 58 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-shield-portable-controller-a4b9cbc9b81b

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


