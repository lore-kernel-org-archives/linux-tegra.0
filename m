Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048681;
	b=zG31aqlTQdvGyaL+c/le3HYcLqEL8euU0kw/otaFn2T33Zn7GfBWNz7nPlFDfhrU/1m+
	 0y6y1ipDWobIF1zBSjgZ3Oe1HCAGpKOJV5rUojsUHI12Z6yceALZJ2JbppSyUHeEcEsI1
	 qY90dR38SdZVY3ifgrPzz6bXN48R8q9phY874A0deswyeqLdc54Rxsmth6z+fM0SsIyMl
	 YJAx35dPAa/U9JCQ1THC5Ht5BnbyXg+A6EGe3M8uXUSt/0GPFVAA0Iz0SFI3tLY0ow45c
	 tGJSvz7XVDCIJkfiyhEW9GiTNrrK6NiPaCUqNx3zu5dvo0+ZaRolEv5URaahkrnrqEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eeYIlvPgUoWVhVgxd6L8TvmDphMOy7gJl1h0U1j4Bfs=;
	b=cs5vlH2a5Qcj3OalypNpsw1x4Q4SfQ9QvoskQlaP2EapdWErmZD4WKolJWG1NnbEqC2X
	 Oqcuiwi2C1LqL7vFMlqgDVH+MZIewm6s2KWDr/2pIsvwAKGAaqiiID4zJNepS0vmNYAgb
	 c7ko3Vbsq74FEzVqoj5rnOt3VUjd1ERIxRhdfC1S2ORan4rMBJs+oWnS7Od7malwhuVIF
	 RYpvfHVFO6E+MFrUv1kiPGldRw2pK1qF2U0c9b3Gzqn+QpKGV3Sv84+j9gm7W2el5XpNt
	 3yITAFj4aaIrbuMXJRUrjaqFBpBfKgPuxRvPyGnncYGqfoEQ+ECe73QmVLS40vthFSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C396Rhr2;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE0F606A32C
	for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 14:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE0F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C396Rhr2
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb549so416628f8f.1
        for <linux-tegra@vger.kernel.org>; Mon, 30 Nov 2026 06:24:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048679; x=1796653479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eeYIlvPgUoWVhVgxd6L8TvmDphMOy7gJl1h0U1j4Bfs=;
        b=C396Rhr2BkQe6RVrTkQSVPz0dT9o1YKJMDZctOJizvNwS/WoL/HYImnGzWiUfAzIxM
         SK6mn4hXJHtmgKJISzEHAy3zZrUi1kxRSM7TdCLLD52OVFs/syA+nMJtH1a3CkSAsbgw
         srkj9qut0JZ+XuMX+c1mWJciHnw+OdjUYp3jW94He1eDvXvHKPkubeneUqsGch+t8ZS/
         1Oj4lD4+fSyCgdw8AAW0dapAHhJXLgbszbG7alQKXR8D0ibpW2OASCb/j5d3i0AY2hF8
         dwNKzOx7BTE/bAnpjoQwHaiVbF1f5yDCi8G9r1UDEx4qPHJ6NcLbft6b3ijWocB2NEhn
         w6Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048679; x=1796653479;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eeYIlvPgUoWVhVgxd6L8TvmDphMOy7gJl1h0U1j4Bfs=;
        b=LpvpMPpV10M5QdddH19VUpODgXL3p9u39TWzEY+f621ESUc2Ni+TttGvRuGjyKQzmc
         EXvbtHFDAQCsRegHM3Qd2FVN0UKcpxXp6lzDd9KLysqa8ZwjC7xZQqawe3e+xsCzHl9i
         Bj9Q6owG3699THTHGcZBVDbQyMWUmJMJESeP4m2FlmXlXJM+ScnOxfghMslNpCp/wlJk
         e0dK7d5cCx/Bo5sApGG8LXAubelhKoGf1uZ3eRg/waBjyZqEyLVi8Q5I518HWxxZ0LUK
         5Om58U+YWPP7IfDC0DQk/l+lHJEv0B/BNZBRHEC1Xz7JzjXVgK6Eyp5+vdJ3MPzz65oM
         3bTw==
X-Forwarded-Encrypted: i=1; AL+hErHofCUQch7qPH3iRlfLabrV91F9uXqRG4FAQ65MLDnYtkHwkdnsqxTeU02GlEXX/cj68vbF06Hs9j9CnA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8nKr69UwU7KP+JPTRXvMBBlLnURPRMRxN1xiuR1O5LSS/AZEch
	CnVJmDrVE4AHcTuPBk0FgKin6DWHaQHP+im91FTeYSEWWnW7cXqhvOjq
X-Gm-Gg: AZFdTZcjWaxzKO5Mb8h5gM5u+VzYbbpGxrdHhNmP4ac1e3EKVK9KvK1r/HuYEX22W1b
	Vn6VrOJRgCv8/FL9BYB6j8A3ERVDihd8QFIBbssczT2E2By3L4e4EO0/xVPygRRAz+6QaTcdJ91
	TqF534twRqizOMOL8aB5DAxiPiBJqGroKQT6HrujxFOgI6F/VMCkNowL7JEf8fys7BQuMenICrU
	7LdvBk1DY2OGeWJewmK7tS3+nu123NamzZZwQaTsZom6fwAayZ9B3t1VrTVR2q8iuaoI3+FCWzN
	sYz4MQAV2GsTuXaIh8VT8l4nQQ1n8T5AnB6piSYVrddAd1ni9w7px2dgxWBm9HwT1iT0wxWNq8Q
	SajMJb2/zqULEgFfaHOyDaC1n8pBdXsehyl+yCX7rakAiYRZTuEStyc8WEOz/sM5UIj7aD9uWnq
	88I4Ts0LkT/jMBwBvpevQJN1mfP5u49klipFBnrDTVbHPv0W0Tp6jFdKcolx2QTUzrqttfMM1Wk
	NfY97mrFcnLHOb77uvaev4WopmI4Hd/MCzmIC/eS5iCbZ2JbERSCJGIHg7nTT1sQ0It/Ez9dJ1K
	Qx+CgVyb601/7opIHvOaRL4AI051oXPVhXzIcCR2dg==
X-Received: by 2002:a05:6000:4704:b0:491:6a7:b4ac with SMTP id ffacd0b85a97d-4abb5eabd6bmr66754209f8f.56.1796048679259;
        Mon, 30 Nov 2026 06:24:39 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:38 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: [PATCH 0/3] hte, gpio: HTE timestamps in CLOCK_REALTIME on NVIDIA Tegra
Date: Mon, 30 Nov 2026 16:24:32 +0200
Message-ID: <20261130142435.1292201-1-eli.gavril@gmail.com>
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

HTE supports the NVIDIA Tegra Generic Timestamping Engine (GTE), but
only in the GTE's own counter time, not in CLOCK_REALTIME, so it cannot
be used as is to timestamp a GNSS PPS. NVIDIA instead uses its
out-of-tree nvpps driver [1], which reads the GTE through HTE but
reports through its own character device rather than the GPIO API. This
series adds CLOCK_REALTIME timestamps to HTE and the GPIO API.

Patch 1 adds a CLOCK_REALTIME-correlated time to struct hte_ts_data,
patch 2 fills it in the Tegra194 GTE driver, and patch 3 returns it when
user space requests HTE and REALTIME together, which is rejected today.
If a separate flag is preferred over combining the two, I can change it.

Tested on a Jetson Orin NX with a 1 Hz PPS for one hour, on 6.18 with
this series and eba302268a01 ("timekeeping: Provide
ktime_get_snapshot_id()"): no pulse was missed, and consecutive
intervals differed by at most one 32 ns GTE tick in 91% of cases and by
at most 96 ns overall. HTE alone, REALTIME alone and no clock flag
behave as before, both there and with gpio-sim in QEMU.

The series was developed with an LLM coding assistant (Claude Code,
model Claude Opus 5.5), which drafted the code and messages; I reviewed
and tested all of it.

[1] https://gitlab.com/nvidia/nv-tegra/linux-nv-oot/-/tree/jetson_39.2.2_GA/drivers/nvpps

Eli Gavril (3):
  hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
  hte: tegra194: correlate captured timestamps to CLOCK_REALTIME
  gpiolib: cdev: report HTE timestamps in the CLOCK_REALTIME domain

 .../gpio/gpio-v2-get-line-ioctl.rst           |  3 ++-
 drivers/gpio/gpiolib-cdev.c                   | 21 ++++++++-----------
 drivers/hte/hte-tegra194.c                    | 12 ++++++++++-
 include/linux/hte.h                           |  3 +++
 include/uapi/linux/gpio.h                     |  4 +++-
 5 files changed, 28 insertions(+), 15 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

